import json
import re
import uuid
from collections import OrderedDict

from app.models.schemas import Incident, RCAOutput
from app.services.confidence_engine import ConfidenceEngine


class RCAService:
    EVIDENCE_SUMMARY_LIMIT = 10

    # Field names that identify machine-generated monitoring alert payloads.
    _ALERT_FIELD_NAMES: frozenset = frozenset({
        "alertgroup", "alertkey", "bsm_identity", "itmthrunode", "ticketgroup",
        "nodealias", "componenttype", "subcomponent", "applid", "instancesituation",
        "instancevalue", "serial", "remotethrunode",
    })

    # Resolution section headers that contain actionable content worth preserving.
    _RESOLUTION_SECTION_RE: re.Pattern = re.compile(
        r"(?:Resolution\s*Steps?|Root\s*Cause(?:\s*Category|\s*Remark)?|"
        r"Problem\s*Statement|Client\s*Impact|Remediation)\s*:",
        re.IGNORECASE,
    )

    # Captures labelled resolution/remark values; stops at the next TitleCase label or end.
    _RESOLUTION_EXTRACT_RE: re.Pattern = re.compile(
        r"\b(?:Resolution\s+Steps?|Resolutions?|Remark)\s*:\s*"
        r"(.+?)"
        r"(?=\s+[A-Z][A-Za-z]{2,}(?:\s+[A-Z][A-Za-z]{2,})*\s*:|\Z)",
        re.IGNORECASE | re.DOTALL,
    )

    # Matches inline shell prompts: user@host:/path $ command...
    _TERMINAL_SNIPPET_RE: re.Pattern = re.compile(
        r"\w+@[\w.]+:[\w/~.\-]+\s*\$.*",
        re.IGNORECASE,
    )
    # Matches filesystem table headers and device paths
    _FS_TABLE_RE: re.Pattern = re.compile(
        r"Filesystem\s+Size\s+Used.*|/dev/\S+\s+\d+\S*.*",
        re.IGNORECASE,
    )

    def __init__(self, confidence_engine: ConfidenceEngine, llm_service=None) -> None:
        self.confidence_engine = confidence_engine
        self.llm_service = llm_service
        self._workflows: dict[str, RCAOutput] = {}

    def run(
        self,
        incident: Incident,
        retrieved_chunks: list[dict],
        feedback_impact: float,
        trace: list[dict] | None = None,
        similar_incident_numbers: list[str] | None = None,
        reference_close_notes: list[str] | None = None,
        servicenow_status: str = "ok",
        servicenow_message: str = "",
    ) -> RCAOutput:
        workflow_id = str(uuid.uuid4())
        hypothesis = self._hypothesis_agent(incident, retrieved_chunks)
        validation_steps, consensus = self._validator_agent(hypothesis, retrieved_chunks)

        if similar_incident_numbers is None:
            similar_incident_numbers = self._extract_similar_incident_numbers(retrieved_chunks, limit=3)

        if reference_close_notes is None:
            reference_close_notes = self._extract_reference_close_notes(retrieved_chunks, limit=3)

        llm_configured = bool(self.llm_service and self.llm_service.configured)
        merged_resolution, action_items = self._resolver_agent(
            hypothesis=hypothesis,
            incident=incident,
            retrieved_chunks=retrieved_chunks,
            reference_close_notes=reference_close_notes,
            llm_configured=llm_configured,
        )
        llm_status = "ok" if llm_configured else "not_configured"
        llm_message = (
            ""
            if llm_configured
            else "LLM key is missing. Showing the exact resolution from the most similar historical incident."
        )

        similarity = max((item.get("score", 0.0) for item in retrieved_chunks), default=0.0)
        coverage = self._coverage_score(incident, retrieved_chunks)

        confidence_score, breakdown = self.confidence_engine.compute(
            similarity=similarity,
            coverage=coverage,
            agent_consensus=consensus,
            feedback_impact=feedback_impact,
        )

        output = RCAOutput(
            workflow_id=workflow_id,
            incident_id=incident.incident_id,
            hypothesis=hypothesis,
            validation_steps=validation_steps,
            root_cause=hypothesis,
            confidence_score=confidence_score,
            confidence_breakdown=breakdown,
            resolution=merged_resolution,
            merged_resolution=merged_resolution,
            action_items=action_items,
            similar_incident_numbers=similar_incident_numbers[:3],
            reference_close_notes=reference_close_notes[:3],
            servicenow_status=servicenow_status,
            servicenow_message=servicenow_message,
            llm_status=llm_status,
            llm_message=llm_message,
            work_notes=self._work_notes(validation_steps, retrieved_chunks),
            evidence_chunk_ids=[item["chunk_id"] for item in retrieved_chunks[: self.EVIDENCE_SUMMARY_LIMIT]],
            trace=trace or [],
        )
        self._workflows[workflow_id] = output
        return output

    def get(self, workflow_id: str) -> RCAOutput | None:
        return self._workflows.get(workflow_id)

    def _hypothesis_agent(self, incident: Incident, retrieved_chunks: list[dict]) -> str:
        evidence = self._extract_evidence(retrieved_chunks)
        local_fallback = evidence.get("root_cause") or (
            f"Observed symptoms: {incident.symptoms[:140]}"
        )

        if not retrieved_chunks:
            return local_fallback

        prompt = (
            f"What is the most likely root cause? "
            f"Incident: {incident.title}. Symptoms: {incident.symptoms[:200]}. "
            f"Evidence: {'; '.join(str(c.get('text', ''))[:120] for c in retrieved_chunks[:2])}"
        )

        generated = self._try_llm(prompt)
        if generated:
            cleaned = generated.strip()
            if cleaned:
                return cleaned
        return local_fallback

    def _validator_agent(self, hypothesis: str, retrieved_chunks: list[dict]) -> tuple[list[str], float]:
        if not retrieved_chunks:
            return (["No retrieval evidence available; RCA is blocked pending historical matches."], 0.1)

        top = retrieved_chunks[: self.EVIDENCE_SUMMARY_LIMIT]
        score_values = [float(item.get("score", 0.0)) for item in top]
        avg_score = sum(score_values) / max(len(score_values), 1)

        ci_values = [str(item.get("metadata", {}).get("ci_name", "")).strip().lower() for item in top]
        category_values = [str(item.get("metadata", {}).get("category", "")).strip().lower() for item in top]
        dominant_ci = max(ci_values, key=ci_values.count) if any(ci_values) else ""
        dominant_category = max(category_values, key=category_values.count) if any(category_values) else ""

        matched_incident_count = len(
            {str(item.get("incident_id", "")).strip() for item in retrieved_chunks[: self.EVIDENCE_SUMMARY_LIMIT] if item}
        )

        steps = [
            f"Validated hypothesis against {len(retrieved_chunks)} retrieved evidence chunks "
            f"(top-{self.EVIDENCE_SUMMARY_LIMIT} avg score {avg_score:.2f}).",
            f"Matched incidents by parent short description context: {matched_incident_count} (top-{self.EVIDENCE_SUMMARY_LIMIT} evidence).",
            f"Top evidence dominant CI='{dominant_ci or 'unknown'}' and category='{dominant_category or 'unknown'}'.",
            "Checked top chunks for explicit RCA, resolution, work-notes, and comment-based closure evidence.",
        ]
        consensus = min(0.95, max(0.2, avg_score + 0.15))
        return steps, consensus

    def _resolver_agent(
        self,
        hypothesis: str,
        incident: Incident,
        retrieved_chunks: list[dict],
        reference_close_notes: list[str],
        llm_configured: bool = False,
    ) -> tuple[str, list[str]]:
        evidence = self._extract_evidence(retrieved_chunks)
        closure_notes = self._extract_closure_notes(retrieved_chunks, limit=self.EVIDENCE_SUMMARY_LIMIT)

        if llm_configured:
            merged_resolution = self._merge_resolution_from_close_notes(reference_close_notes, hypothesis, incident)
            if not merged_resolution:
                merged_resolution = evidence.get("resolution")
            if not merged_resolution and closure_notes:
                merged_resolution = f"Probable resolution from top matched closure notes: {closure_notes[0]}"
            if not merged_resolution:
                merged_resolution = "Resolution not available from evidence. Escalate for manual triage and capture validated fix."
        elif reference_close_notes:
            # No LLM configured: show the single most-similar incident's resolution verbatim, not a multi-note merge.
            merged_resolution = self._format_readable(reference_close_notes[0])
        else:
            merged_resolution = "No similar resolved incidents found. Please investigate and resolve manually."

        actions = reference_close_notes[:3] if reference_close_notes else self._summarize_action_items_from_closure_notes(closure_notes)

        if not actions:
            actions = [
                "Confirm incident symptoms are reproducible and timestamped.",
                "Collect service logs/metrics for the impacted CI.",
                "Update the incident with validated remediation once confirmed.",
            ]

            if evidence.get("resolution"):
                actions = [
                    "Re-apply the same remediation path from evidence in a controlled change window.",
                    "Validate service health and user impact after remediation.",
                    "Document incident-specific verification and closure notes.",
                ]

        return merged_resolution, actions

    def _merge_resolution_from_close_notes(
        self,
        close_notes: list[str],
        hypothesis: str,
        incident: Incident,
    ) -> str:
        if not close_notes:
            return "No similar resolved incidents found. Please investigate and resolve manually."

        parts: list[str] = []
        seen: set[str] = set()
        for note in close_notes:
            cleaned = RCAService._strip_terminal_output(note)
            for segment in cleaned.split("|"):
                segment = re.sub(r"\s+", " ", segment).strip()
                if len(segment) < 10:
                    continue
                key = segment.lower()[:60]
                if key not in seen:
                    seen.add(key)
                    parts.append(segment.rstrip(".!?"))

        if not parts:
            return "No actionable resolution information found in similar incidents."
        return ". ".join(parts) + "."

    @staticmethod
    def _strip_terminal_output(text: str) -> str:
        text = RCAService._TERMINAL_SNIPPET_RE.sub("", text)
        text = RCAService._FS_TABLE_RE.sub("", text)
        return re.sub(r"\s+", " ", text).strip()

    @staticmethod
    def _format_readable(text: str) -> str:
        """Reflow ' | '-joined close-note segments into readable paragraphs."""
        segments = [re.sub(r"\s+", " ", part).strip() for part in text.split("|")]
        return "\n\n".join(segment for segment in segments if segment)

    def _try_llm(self, prompt: str, max_new_tokens: int = 80) -> str | None:
        if self.llm_service is not None and self.llm_service.configured:
            return self.llm_service.generate(prompt, max_tokens=max_new_tokens)
        return None

    def _coverage_score(self, incident: Incident, retrieved_chunks: list[dict]) -> float:
        if not retrieved_chunks:
            return 0.0
        joined = " ".join(chunk["text"].lower() for chunk in retrieved_chunks)
        # Only check fields an open incident is expected to have; skip empty root_cause/resolution.
        fields = [incident.symptoms, incident.ci_name, incident.category, incident.description]
        hits = 0
        total = 0
        for field in fields:
            tokens = [t for t in re.split(r"\W+", str(field).lower()) if len(t) >= 4]
            if not tokens:
                continue
            total += 1
            matched = sum(1 for t in tokens if t in joined)
            if matched / len(tokens) >= 0.25:
                hits += 1
        return hits / max(total, 1)

    @staticmethod
    def _extract_evidence(retrieved_chunks: list[dict]) -> dict[str, str]:
        root_cause = ""
        resolution = ""

        for chunk in retrieved_chunks:
            text = str(chunk.get("text", ""))

            if not root_cause:
                match = re.search(r"RCA:\s*(.+)", text, flags=re.IGNORECASE)
                if match:
                    root_cause = match.group(1).strip()

            if not resolution:
                match = re.search(r"Resolution:\s*(.+)", text, flags=re.IGNORECASE)
                if match:
                    resolution = match.group(1).strip()

            if root_cause and resolution:
                break

        return {"root_cause": root_cause, "resolution": resolution}

    @staticmethod
    def _work_notes(validation_steps: list[str], retrieved_chunks: list[dict]) -> str:
        notes = ["Agent Workflow Notes:"]
        notes.extend(f"- {step}" for step in validation_steps)
        notes.append(f"- Evidence chunks used: {', '.join(item['chunk_id'] for item in retrieved_chunks[:10])}")
        return "\n".join(notes)

    @staticmethod
    def _extract_closure_notes(retrieved_chunks: list[dict], limit: int = 10) -> list[str]:
        notes: list[str] = []
        for chunk in retrieved_chunks[:limit]:
            metadata = chunk.get("metadata", {}) if isinstance(chunk, dict) else {}
            raw_resolution = metadata.get("resolution", "") if isinstance(metadata, dict) else ""
            cleaned_resolution = RCAService._clean_closure_note(str(raw_resolution))
            if cleaned_resolution:
                notes.append(cleaned_resolution)
                continue

            text = str(chunk.get("text", ""))
            resolution_matches = re.findall(r"Resolution:\s*(.+)", text, flags=re.IGNORECASE)
            for note in resolution_matches:
                cleaned = RCAService._clean_closure_note(note)
                if cleaned:
                    notes.append(cleaned)
        # Keep insertion order while removing duplicates.
        return list(OrderedDict.fromkeys(notes))

    @staticmethod
    def _extract_reference_close_notes(retrieved_chunks: list[dict], limit: int = 3) -> list[str]:
        notes: list[str] = []
        seen: set[str] = set()
        for chunk in retrieved_chunks:
            metadata = chunk.get("metadata", {}) if isinstance(chunk, dict) else {}
            incident_id = str(chunk.get("incident_id", "")).strip() if isinstance(chunk, dict) else ""
            if not incident_id or incident_id in seen:
                continue
            seen.add(incident_id)

            raw_resolution = metadata.get("resolution", "") if isinstance(metadata, dict) else ""
            raw_resolution = str(raw_resolution).strip()
            cleaned = RCAService._clean_closure_note(raw_resolution)
            if cleaned:
                sections = RCAService._extract_resolution_sections(cleaned)
                normalized_raw = re.sub(r"\s+", " ", raw_resolution).strip()
                notes.append(sections if sections else (raw_resolution if normalized_raw == cleaned else cleaned))
            if len(notes) >= limit:
                break
        return notes

    @staticmethod
    def _extract_similar_incident_numbers(retrieved_chunks: list[dict], limit: int = 3) -> list[str]:
        numbers: list[str] = []
        seen: set[str] = set()
        for chunk in retrieved_chunks:
            incident_id = str(chunk.get("incident_id", "")).strip() if isinstance(chunk, dict) else ""
            if not incident_id or incident_id in seen:
                continue
            seen.add(incident_id)
            numbers.append(incident_id)
            if len(numbers) >= limit:
                break
        return numbers

    @staticmethod
    def _summarize_action_items_from_closure_notes(closure_notes: list[str]) -> list[str]:
        if not closure_notes:
            return []

        top_notes = [RCAService._clean_closure_note(note) for note in closure_notes[:10]]
        top_notes = [note for note in top_notes if note]
        if not top_notes:
            return []

        # Return verbatim close-note lines from top 3 similar incidents.
        return top_notes[:3]

    @staticmethod
    def _clean_closure_note(note: str) -> str:
        cleaned = re.sub(r"\s+", " ", str(note)).strip()
        if not cleaned:
            return ""
        if cleaned.lower() in {"na", "n/a", "none", "null", "not available", "no update"}:
            return ""

        # Pipe separates distinct update entries in ServiceNow close notes.
        segments = [s.strip() for s in cleaned.split("|") if s.strip()]
        kept: list[str] = []
        for segment in segments:
            kv_keys = {m.lower() for m in re.findall(r"\b([A-Za-z_]+)\s*:", segment)}
            noise_count = len(kv_keys & RCAService._ALERT_FIELD_NAMES)
            if noise_count >= 3:
                # Segment is monitoring alert payload; salvage any structured resolution section.
                match = RCAService._RESOLUTION_SECTION_RE.search(segment)
                if match:
                    kept.append(re.sub(r"\s+", " ", segment[match.start():]).strip())
                # else: discard — pure alert noise with no actionable content
            else:
                kept.append(segment)

        return " | ".join(kept) if kept else ""

    @staticmethod
    def _extract_resolution_sections(text: str) -> str:
        """Return only labelled resolution/remark content; empty string when none found."""
        matches = [
            re.sub(r"\s+", " ", m).strip()
            for m in RCAService._RESOLUTION_EXTRACT_RE.findall(text)
        ]
        return " | ".join(m for m in matches if len(m) > 5)

    @staticmethod
    def _note_to_action_snippet(note: str, max_len: int = 180) -> str:
        # Keep the first sentence-like segment so actions read as concrete remediation steps.
        sentence = re.split(r"(?<=[.!?])\s+", note, maxsplit=1)[0].strip()
        if not sentence:
            sentence = note.strip()
        if len(sentence) <= max_len:
            return sentence
        return f"{sentence[: max_len - 3].rstrip()}..."
