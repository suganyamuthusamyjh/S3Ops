import math
import re
from collections import Counter


class BM25Service:
    def __init__(self, k1: float = 1.5, b: float = 0.75) -> None:
        self.k1 = k1
        self.b = b
        self.corpus_tokens: list[list[str]] = []
        self.doc_freq: Counter[str] = Counter()
        self.doc_lens: list[int] = []
        self.avg_doc_len: float = 0.0
        self.doc_ids: list[str] = []

    def fit(self, docs: list[tuple[str, str]]) -> None:
        self.corpus_tokens = []
        self.doc_freq = Counter()
        self.doc_lens = []
        self.doc_ids = []

        for doc_id, text in docs:
            tokens = self._tokenize(text)
            self.doc_ids.append(doc_id)
            self.corpus_tokens.append(tokens)
            self.doc_lens.append(len(tokens))
            for token in set(tokens):
                self.doc_freq[token] += 1

        self.avg_doc_len = sum(self.doc_lens) / max(len(self.doc_lens), 1)

    def query(self, text: str, top_k: int = 20) -> list[tuple[str, float]]:
        query_tokens = self._tokenize(text)
        n_docs = len(self.corpus_tokens)
        scores: list[tuple[str, float]] = []

        for i, doc_tokens in enumerate(self.corpus_tokens):
            token_counts = Counter(doc_tokens)
            doc_len = self.doc_lens[i]
            score = 0.0
            for token in query_tokens:
                n_t = self.doc_freq.get(token, 0)
                if n_t == 0:
                    continue
                idf = math.log((n_docs - n_t + 0.5) / (n_t + 0.5) + 1)
                tf = token_counts[token]
                denom = tf + self.k1 * (1 - self.b + self.b * doc_len / max(self.avg_doc_len, 1.0))
                score += idf * ((tf * (self.k1 + 1)) / max(denom, 1e-9))
            scores.append((self.doc_ids[i], score))

        scores.sort(key=lambda item: item[1], reverse=True)
        return scores[:top_k]

    @staticmethod
    def _tokenize(text: str) -> list[str]:
        return re.findall(r"[a-zA-Z0-9_]+", text.lower())
