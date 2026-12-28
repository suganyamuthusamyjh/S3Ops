import re


class RerankerService:
    def score(self, query: str, candidate: str) -> float:
        query_tokens = set(re.findall(r"[a-zA-Z0-9_]+", query.lower()))
        candidate_tokens = set(re.findall(r"[a-zA-Z0-9_]+", candidate.lower()))
        if not query_tokens:
            return 0.0
        overlap = len(query_tokens.intersection(candidate_tokens))
        return overlap / len(query_tokens)

    def rerank(self, query: str, candidates: list[dict], top_k: int = 5) -> list[dict]:
        rescored = []
        for item in candidates:
            score = self.score(query, item["text"])
            updated = dict(item)
            updated["rerank_score"] = score
            rescored.append(updated)

        rescored.sort(key=lambda x: x["rerank_score"], reverse=True)
        return rescored[:top_k]
