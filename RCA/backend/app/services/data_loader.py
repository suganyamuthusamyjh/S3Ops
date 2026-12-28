import logging
import random
import re
import uuid
from typing import Any

from app.config import Settings
from app.db.vector_store import VectorRecord, VectorStore
from app.models.schemas import Incident
from app.services.chunking_service import ChunkingService
from app.services.embedding_service import EmbeddingService
from app.services.servicenow_client import ServiceNowClient

logger = logging.getLogger(__name__)


class DataLoader:
    def __init__(self, settings: Settings) -> None:
        self._settings = settings
        self._incidents: dict[str, Incident] = {}
        self._historical: list[Incident] = []
        self.data_source: str = "servicenow-unavailable"
        self.servicenow_status: str = "unavailable"
        self.servicenow_message: str = "ServiceNow not initialized"
        self.reload()

    def find_similar_solved_from_live_incident(
        self,
        incident_id: str,
        batch_size: int | None = None,
        max_batches: int | None = None,
        similarity_threshold: float | None = None,
        top_match_limit: int = 3,
    ) -> dict[str, Any]:
        if not self._settings.servicenow_enabled:
            raise RuntimeError("ServiceNow is not configured")

        client = self._build_servicenow_client()
        row = client.fetch_incident_by_number(incident_id, fields=self._settings.servicenow_fields)
        if not row:
            raise LookupError("Incident not found in ServiceNow")

        source_incident = self._map_servicenow_rows([row])[0]
        assignment_group = source_incident.assignment_group
        if not assignment_group:
            raise RuntimeError("Source incident has no assignment group")

        inferred_app, app_source = self._infer_application_name(source_incident)
        if not inferred_app.strip():
            raise RuntimeError("Unable to infer application name from short description")
        source_ci = source_incident.ci_name.strip()

        effective_batch_size = max(1, int(batch_size or self._settings.servicenow_solved_batch_size))
        effective_max_batches = max(1, max_batches or self._settings.servicenow_solved_max_batches)
        threshold = similarity_threshold
        if threshold is None:
            threshold = self._settings.servicenow_similarity_threshold
        match_limit = max(1, int(top_match_limit))

        candidates: list[Incident] = []
        batches_searched = 0
        total_candidates_scanned = 0
        stop_reason = "max-batches-reached"
        temp_store: VectorStore | None = None

        # Probe each tier at offset=0; first to return rows determines the active query.
        query_cascade = self._build_query_cascade(
            assignment_group=assignment_group,
            source_ci=source_ci,
            category=source_incident.category,
            subcategory=source_incident.subcategory,
            keywords=self._extract_title_keywords(source_incident.title),
            inferred_app=inferred_app,
            app_source=app_source,
        )
        active_query = query_cascade[-1][1]
        active_tier = query_cascade[-1][0]
        first_batch_rows: list[dict] = []
        for tier_name, tier_query in query_cascade:
            probe = client.fetch_incidents_page(
                query=tier_query,
                fields=self._settings.servicenow_fields,
                limit=effective_batch_size,
                offset=0,
            )
            if probe:
                active_query = tier_query
                active_tier = tier_name
                first_batch_rows = probe
                break

        try:
            for batch_index in range(effective_max_batches):
                offset = batch_index * effective_batch_size
                if batch_index == 0:
                    rows = first_batch_rows  # reuse rows already fetched during tier probe
                else:
                    rows = client.fetch_incidents_page(
                        query=active_query,
                        fields=self._settings.servicenow_fields,
                        limit=effective_batch_size,
                        offset=offset,
                    )

                batches_searched += 1
                if not rows:
                    stop_reason = "no-more-records"
                    break

                incidents = self._map_servicenow_rows(rows)
                for candidate in incidents:
                    if candidate.incident_id == source_incident.incident_id:
                        continue
                    candidates.append(candidate)

                if len(rows) < effective_batch_size:
                    stop_reason = "exhausted-last-page"
                    break

            if not candidates:
                stop_reason = "no-candidates"
                return {
                    "source_incident": source_incident,
                    "matches": [],
                    "diagnostics": {
                        "query_incident_id": source_incident.incident_id,
                        "assignment_group": assignment_group,
                        "inferred_application_name": inferred_app,
                        "application_inference_source": app_source,
                        "batch_size": effective_batch_size,
                        "max_batches": effective_max_batches,
                        "batches_searched": batches_searched,
                        "total_candidates_scanned": 0,
                        "query_tier": active_tier,
                        "stop_reason": stop_reason,
                    },
                }

            inferred_app_normalized = inferred_app.strip().lower()
            filtered_by_app: list[Incident] = []
            for candidate in candidates:
                candidate_text = (
                    f"{candidate.application_name} {candidate.title} {candidate.description}"
                ).lower()
                if inferred_app_normalized in candidate_text:
                    filtered_by_app.append(candidate)

            fallback_flags: list[str] = []
            candidate_pool = filtered_by_app
            if not candidate_pool:
                # Fallback to assignment-group candidates when application inference is too strict.
                candidate_pool = candidates
                fallback_flags.append("application-filter-relaxed")

            if source_ci:
                filtered_by_ci: list[Incident] = []
                for candidate in candidate_pool:
                    if self._ci_matches(source_ci, candidate.ci_name):
                        filtered_by_ci.append(candidate)
                if filtered_by_ci:
                    candidates = filtered_by_ci
                else:
                    candidates = candidate_pool
                    fallback_flags.append("ci-filter-relaxed")
            else:
                candidates = candidate_pool

            total_candidates_scanned = len(candidates)

            chunking_service = ChunkingService(
                chunk_size=self._settings.chunk_size,
                overlap=self._settings.chunk_overlap,
            )
            embedding_service = EmbeddingService()
            temp_collection_name = f"tmp_live_{uuid.uuid4().hex}"
            temp_store = VectorStore(
                persist_dir=self._settings.chroma_persist_dir,
                collection_name=temp_collection_name,
            )

            incident_lookup: dict[str, Incident] = {incident.incident_id: incident for incident in candidates}
            for incident in candidates:
                incident_data = incident.model_dump(mode="json")
                text = chunking_service.build_knowledge_text(incident_data)
                metadata = {
                    "ci_name": incident.ci_name,
                    "category": incident.category,
                    "priority": incident.priority,
                    "assignment_group": incident.assignment_group,
                    "application_name": incident.application_name,
                    "resolution": incident.resolution,
                }
                chunks = chunking_service.chunk_text(incident.incident_id, text, metadata)
                for chunk in chunks:
                    vector = embedding_service.embed(chunk.text)
                    temp_store.upsert(
                        VectorRecord(
                            chunk_id=chunk.chunk_id,
                            incident_id=chunk.incident_id,
                            text=chunk.text,
                            vector=vector,
                            metadata=chunk.metadata,
                        )
                    )

            source_query = f"{source_incident.title} {source_incident.symptoms} {source_incident.description}".strip()
            source_vector = embedding_service.embed(source_query)
            top_k = min(200, max(20, len(candidates) * 3))
            raw_results = temp_store.query(source_vector, top_k=top_k)

            best_by_incident: dict[str, float] = {}
            for record, score in raw_results:
                candidate_id = record.incident_id
                if not candidate_id:
                    continue
                current = best_by_incident.get(candidate_id)
                if current is None or score > current:
                    best_by_incident[candidate_id] = float(score)

            matches: list[dict[str, Any]] = []
            for candidate_id, score in best_by_incident.items():
                if score < threshold:
                    continue
                candidate_incident = incident_lookup.get(candidate_id)
                if not candidate_incident:
                    continue
                matches.append(
                    {
                        "incident": candidate_incident,
                        "similarity_score": round(score, 4),
                    }
                )

            matches.sort(key=lambda item: item["similarity_score"], reverse=True)
            top_matches = matches[:match_limit]
            if top_matches:
                stop_reason = "match-found"
            else:
                stop_reason = "below-threshold"

            return {
                "source_incident": source_incident,
                "matches": top_matches,
                "diagnostics": {
                    "query_incident_id": source_incident.incident_id,
                    "assignment_group": assignment_group,
                    "inferred_application_name": inferred_app,
                    "application_inference_source": app_source,
                    "batch_size": effective_batch_size,
                    "max_batches": effective_max_batches,
                    "batches_searched": batches_searched,
                    "total_candidates_scanned": total_candidates_scanned,
                    "query_tier": active_tier,
                    "stop_reason": stop_reason,
                    "fallbacks_applied": fallback_flags,
                },
            }
        finally:
            if temp_store is not None:
                temp_store.drop_collection()

    def reload(self) -> None:
        if not self._settings.servicenow_enabled:
            self._incidents = {}
            self._historical = []
            self.data_source = "servicenow-unavailable"
            self.servicenow_status = "unavailable"
            self.servicenow_message = "ServiceNow credentials are not configured"
            return

        loaded = self._load_from_servicenow()
        if loaded:
            self.data_source = "servicenow"
            self.servicenow_status = "ok"
            self.servicenow_message = "ServiceNow incidents loaded"
            return

        self._incidents = {}
        self._historical = []
        self.data_source = "servicenow-unavailable"
        self.servicenow_status = "unavailable"
        self.servicenow_message = "ServiceNow fetch failed"

    def get_incident(self, incident_id: str) -> Incident | None:
        return self._incidents.get(incident_id)

    def get_incident_live(self, incident_id: str) -> Incident | None:
        if not self._settings.servicenow_enabled:
            return None
        safe_id = incident_id.strip()
        if not safe_id:
            return None

        try:
            client = self._build_servicenow_client()
            row = client.fetch_incident_by_number(safe_id, fields=self._settings.servicenow_fields)
        except Exception as exc:
            logger.warning("Live incident fetch failed for %s: %s", safe_id, exc)
            return None

        if not row:
            return None

        incidents = self._map_servicenow_rows([row])
        if not incidents:
            return None

        incident = incidents[0]
        self._incidents[incident.incident_id] = incident
        return incident

    def list_incidents(self) -> list[Incident]:
        return list(self._incidents.values())

    def random_incident(self) -> Incident | None:
        incidents = self.list_incidents()
        if not incidents:
            return None
        return random.choice(incidents)

    def historical_incidents(self) -> list[Incident]:
        return self._historical

    def _load_from_servicenow(self) -> bool:
        client = self._build_servicenow_client()
        try:
            rows = client.fetch_incidents(
                query=self._settings.servicenow_query,
                fields=self._settings.servicenow_fields,
                limit=self._settings.servicenow_limit,
            )
        except Exception as exc:
            logger.exception("ServiceNow fetch failed: %s", exc)
            self.servicenow_status = "unavailable"
            self.servicenow_message = f"ServiceNow fetch failed: {exc}"
            return False

        incidents = self._map_servicenow_rows(rows)
        if not incidents:
            self.servicenow_status = "unavailable"
            self.servicenow_message = "ServiceNow returned no incidents"
            return False

        self._incidents = {incident.incident_id: incident for incident in incidents}
        # Keep full ServiceNow pull in historical retrieval corpus to improve match recall.
        self._historical = incidents
        self.servicenow_status = "ok"
        self.servicenow_message = f"Loaded {len(incidents)} incidents from ServiceNow"
        return True

    def _map_servicenow_rows(self, rows: list[dict[str, Any]]) -> list[Incident]:
        incidents: list[Incident] = []
        for row in rows:
            incident_id = self._as_text(row.get("number")) or self._as_text(row.get("sys_id"))
            if not incident_id:
                continue

            priority = self._normalize_priority(self._as_text(row.get("priority")), self._as_text(row.get("severity")))
            category = self._as_text(row.get("category")) or "uncategorized"
            ci_name = self._as_text(row.get("cmdb_ci")) or self._as_text(row.get("configuration_item"))
            assignment_group = self._as_text(row.get("assignment_group"))
            description = self._as_text(row.get("description"))
            title = self._as_text(row.get("short_description")) or incident_id
            application_name = self._infer_application_name_from_text(title, description, ci_name)
            resolution = self._as_text(row.get("close_notes"))
            work_notes = self._as_text(row.get("work_notes"))
            comments = self._as_text(row.get("comments"))
            root_cause = (
                self._as_text(row.get("u_root_cause"))
                or self._as_text(row.get("u_cause_what_caused_the_symptoms"))
                or self._as_text(row.get("u_itil_root_cause_category"))
            )

            incident_payload = {
                "incident_id": incident_id,
                "title": title,
                "description": description or title,
                "symptoms": description or title,
                "ci_name": ci_name,
                "assignment_group": assignment_group,
                "application_name": application_name,
                "category": category,
                "subcategory": self._as_text(row.get("subcategory")),
                "priority": priority,
                "created_date": self._normalize_datetime(self._as_text(row.get("opened_at"))),
                "resolved_date": self._normalize_datetime(
                    self._as_text(row.get("resolved_at")) or self._as_text(row.get("closed_at"))
                ),
                "resolution": resolution,
                "root_cause": root_cause,
                "work_notes": work_notes,
                "comments": comments,
                "service_now_id": self._as_text(row.get("sys_id")) or None,
                "tags": [tag for tag in [category, priority, ci_name] if tag],
                "affected_users_count": self._to_int(row.get("u_number_customer_impacted")),
            }
            try:
                incidents.append(Incident(**incident_payload))
            except Exception as exc:
                logger.debug("Skipping invalid incident payload for %s: %s", incident_id, exc)
        return incidents

    @staticmethod
    def _as_text(value: Any) -> str:
        if value is None:
            return ""
        if isinstance(value, dict):
            display = value.get("display_value")
            if display:
                return str(display).strip()
            dict_value = value.get("value")
            if dict_value:
                return str(dict_value).strip()
            return ""
        return str(value).strip()

    @staticmethod
    def _to_int(value: Any) -> int:
        if value is None:
            return 0
        digits = "".join(ch for ch in str(value) if ch.isdigit())
        if not digits:
            return 0
        try:
            return int(digits)
        except ValueError:
            return 0

    @staticmethod
    def _normalize_datetime(value: str) -> str | None:
        if not value:
            return None
        return value.replace(" ", "T")

    @staticmethod
    def _normalize_priority(priority: str, severity: str) -> str:
        if priority:
            digits = "".join(ch for ch in priority if ch.isdigit())
            if digits:
                return f"P{digits[0]}"
            upper = priority.upper().strip()
            if upper.startswith("P"):
                return upper

        sev_digits = "".join(ch for ch in severity if ch.isdigit())
        if sev_digits:
            return f"P{sev_digits[0]}"
        return "P3"

    def _build_servicenow_client(self) -> ServiceNowClient:
        return ServiceNowClient(
            base_url=self._settings.servicenow_base_url,
            username=self._settings.servicenow_username,
            password=self._settings.servicenow_password,
            timeout_seconds=self._settings.servicenow_timeout_seconds,
        )

    @staticmethod
    def _escape_query_value(value: str) -> str:
        return value.replace("^", " ").strip()

    def _build_solved_query(
        self,
        assignment_group: str,
        ci_name: str = "",
        category: str = "",
        subcategory: str = "",
        keywords: list[str] | None = None,
    ) -> str:
        clauses = ["resolved_atISNOTEMPTY"]
        safe_group = self._escape_query_value(assignment_group)
        if safe_group:
            clauses.append(f"assignment_group.name={safe_group}")
        safe_ci = self._escape_query_value(ci_name)
        if safe_ci:
            clauses.append(f"cmdb_ci.name={safe_ci}")
        safe_cat = self._escape_query_value(category)
        if safe_cat and safe_cat.lower() not in ("unknown", "uncategorized"):
            clauses.append(f"category={safe_cat}")
            safe_subcat = self._escape_query_value(subcategory)
            if safe_subcat:
                clauses.append(f"subcategory={safe_subcat}")
        for kw in (keywords or [])[:2]:
            safe_kw = self._escape_query_value(kw)
            if safe_kw and len(safe_kw) >= 4:
                clauses.append(f"short_descriptionLIKE{safe_kw}")
        clauses.append("ORDERBYDESCresolved_at")
        return "^".join(clauses)

    _KEYWORD_STOPWORDS: frozenset = frozenset({
        "a", "an", "the", "is", "in", "on", "at", "to", "for", "of", "and", "or",
        "not", "with", "has", "was", "are", "be", "this", "that", "it", "from",
        "by", "as", "error", "issue", "problem", "incident", "please", "unable",
        "failed", "failure", "cannot", "does", "when", "after", "during", "have",
        "been", "will", "would", "should", "could", "there", "into", "over",
    })

    @staticmethod
    def _extract_title_keywords(title: str, max_keywords: int = 2) -> list[str]:
        tokens = re.split(r"[^a-z0-9]+", title.lower())
        meaningful = [
            t for t in tokens
            if t and len(t) >= 4 and t not in DataLoader._KEYWORD_STOPWORDS
        ]
        meaningful.sort(key=len, reverse=True)
        return meaningful[:max_keywords]

    def _build_query_cascade(
        self,
        assignment_group: str,
        source_ci: str,
        category: str,
        subcategory: str,
        keywords: list[str],
        inferred_app: str,
        app_source: str,
    ) -> list[tuple[str, str]]:
        cascade: list[tuple[str, str]] = []
        # Tier 1: group + CI (same application/system — strongest signal)
        if source_ci:
            cascade.append(("group+ci", self._build_solved_query(assignment_group, ci_name=source_ci)))
        # Tier 2: group + category (+ subcategory when present)
        safe_cat = self._escape_query_value(category)
        if safe_cat and safe_cat.lower() not in ("unknown", "uncategorized"):
            label = "group+category+subcategory" if subcategory else "group+category"
            cascade.append((label, self._build_solved_query(assignment_group, category=category, subcategory=subcategory)))
        # Tier 3: group + short description keywords
        if keywords:
            cascade.append(("group+keywords", self._build_solved_query(assignment_group, keywords=keywords)))
        # Tier 4: group + app name inferred from description text (skip if already covered by keywords)
        if inferred_app and app_source == "text":
            app_kw = self._escape_query_value(inferred_app)
            already_covered = any(app_kw.lower() == kw.lower() for kw in keywords)
            if not already_covered and len(app_kw) >= 4:
                cascade.append(("group+app_name", self._build_solved_query(assignment_group, keywords=[app_kw])))
        # Tier 5: group only — final fallback, always returns results
        cascade.append(("group_only", self._build_solved_query(assignment_group)))
        return cascade

    @staticmethod
    def _tokenize(text: str) -> set[str]:
        return {token for token in re.split(r"[^a-z0-9]+", text.lower()) if token}

    @staticmethod
    def _ci_matches(source_ci: str, candidate_ci: str) -> bool:
        source = source_ci.strip().lower()
        candidate = candidate_ci.strip().lower()
        if not source:
            return True
        if not candidate:
            return False
        return source == candidate or source in candidate or candidate in source

    def _infer_application_name(self, incident: Incident) -> tuple[str, str]:
        from_text = self._infer_application_name_from_text(incident.title, incident.description, "")
        if from_text:
            return from_text, "text"
        if incident.ci_name:
            return incident.ci_name, "ci_name"
        return "", "unknown"

    @staticmethod
    def _infer_application_name_from_text(short_description: str, description: str, ci_name: str) -> str:
        text = f"{short_description} {description}".strip()
        if text:
            hashtag_match = re.search(r"#([A-Za-z0-9_.-]+)", text)
            if hashtag_match:
                return hashtag_match.group(1)

        known_keywords = [
            "servicenow",
            "oracle",
            "sql",
            "sap",
            "chrome",
            "genelco",
            "csms",
            "epos",
            "digitexx",
            "clearpass",
            "netcool",
            "windows",
            "linux",
            "exchange",
            "sharepoint",
            "teams",
        ]
        normalized = text.lower()
        for keyword in known_keywords:
            if keyword in normalized:
                return keyword

        if ci_name:
            return ci_name
        return ""

    def _similarity_score(self, source: Incident, candidate: Incident, inferred_app: str) -> float:
        source_text = f"{source.title} {source.description} {source.ci_name}".strip()
        candidate_text = f"{candidate.title} {candidate.description} {candidate.ci_name}".strip()
        source_tokens = self._tokenize(source_text)
        candidate_tokens = self._tokenize(candidate_text)
        if not source_tokens or not candidate_tokens:
            return 0.0

        overlap = len(source_tokens & candidate_tokens)
        union = len(source_tokens | candidate_tokens)
        jaccard = overlap / union if union else 0.0

        app_boost = 0.0
        inferred_lower = inferred_app.lower().strip()
        if inferred_lower:
            app_text = f"{candidate.application_name} {candidate.title} {candidate.description} {candidate.ci_name}".lower()
            if inferred_lower in app_text:
                app_boost = 0.2

        return min(1.0, jaccard + app_boost)

