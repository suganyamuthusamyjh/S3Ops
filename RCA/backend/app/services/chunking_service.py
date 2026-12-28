from dataclasses import dataclass


@dataclass
class Chunk:
    chunk_id: str
    incident_id: str
    text: str
    order: int
    metadata: dict


class ChunkingService:
    def __init__(self, chunk_size: int = 500, overlap: int = 50) -> None:
        self.chunk_size = chunk_size
        self.overlap = overlap

    def build_knowledge_text(self, incident: dict) -> str:
        return "\n".join(
            [
                f"Short Description: {incident.get('title', '')}",
                f"Symptoms: {incident.get('symptoms', '')}",
                f"Description: {incident.get('description', '')}",
                f"CI: {incident.get('ci_name', '')}",
                f"Assignment Group: {incident.get('assignment_group', '')}",
                f"Application: {incident.get('application_name', '')}",
                f"Category: {incident.get('category', '')}",
                f"RCA: {incident.get('root_cause', '')}",
                f"Resolution: {incident.get('resolution', '')}",
                f"Work Notes: {incident.get('work_notes', '')}",
                f"Comments: {incident.get('comments', '')}",
            ]
        )

    def chunk_text(self, incident_id: str, text: str, metadata: dict) -> list[Chunk]:
        if len(text) <= self.chunk_size:
            return [
                Chunk(
                    chunk_id=f"{incident_id}-0",
                    incident_id=incident_id,
                    text=text,
                    order=0,
                    metadata=metadata,
                )
            ]

        line_chunks = self._split_by_lines(text)
        chunks: list[str] = []
        for line in line_chunks:
            if len(line) <= self.chunk_size:
                chunks.append(line)
            else:
                chunks.extend(self._split_by_words(line))

        overlapped = self._apply_overlap(chunks)

        final_chunks: list[Chunk] = []
        for idx, chunk_text in enumerate(overlapped):
            final_chunks.append(
                Chunk(
                    chunk_id=f"{incident_id}-{idx}",
                    incident_id=incident_id,
                    text=chunk_text,
                    order=idx,
                    metadata=metadata,
                )
            )
        return final_chunks

    def _split_by_lines(self, text: str) -> list[str]:
        lines = [line.strip() for line in text.split("\n") if line.strip()]
        if not lines:
            return [text]
        return lines

    def _split_by_words(self, text: str) -> list[str]:
        words = text.split()
        chunks: list[str] = []
        current: list[str] = []

        for word in words:
            if len(word) > self.chunk_size:
                if current:
                    chunks.append(" ".join(current))
                    current = []
                for start in range(0, len(word), self.chunk_size):
                    chunks.append(word[start : start + self.chunk_size])
                continue

            candidate = " ".join(current + [word])
            if len(candidate) <= self.chunk_size:
                current.append(word)
            else:
                if current:
                    chunks.append(" ".join(current))
                current = [word]

        if current:
            chunks.append(" ".join(current))

        return chunks

    def _apply_overlap(self, chunks: list[str]) -> list[str]:
        if not chunks:
            return []

        result = [chunks[0]]
        for idx in range(1, len(chunks)):
            prev_tail = chunks[idx - 1][-self.overlap :] if self.overlap > 0 else ""
            candidate = f"{prev_tail} {chunks[idx]}".strip()
            if len(candidate) > self.chunk_size:
                candidate = candidate[: self.chunk_size]
            result.append(candidate)
        return result
