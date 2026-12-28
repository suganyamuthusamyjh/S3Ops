import sqlite3
from pathlib import Path


class FeedbackStore:
    def __init__(self, db_path: Path) -> None:
        self.db_path = db_path
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._init_db()

    def _connect(self) -> sqlite3.Connection:
        return sqlite3.connect(self.db_path)

    def _init_db(self) -> None:
        with self._connect() as conn:
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS feedback (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    workflow_id TEXT NOT NULL,
                    incident_id TEXT NOT NULL,
                    is_helpful INTEGER NOT NULL,
                    user_notes TEXT,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
                """
            )
            conn.commit()

    def add_feedback(self, workflow_id: str, incident_id: str, is_helpful: bool, user_notes: str | None) -> int:
        with self._connect() as conn:
            cursor = conn.execute(
                """
                INSERT INTO feedback (workflow_id, incident_id, is_helpful, user_notes)
                VALUES (?, ?, ?, ?)
                """,
                (workflow_id, incident_id, 1 if is_helpful else 0, user_notes),
            )
            conn.commit()
            return int(cursor.lastrowid)

    def helpful_ratio(self, incident_id: str) -> float:
        with self._connect() as conn:
            cursor = conn.execute(
                """
                SELECT COALESCE(AVG(is_helpful), 0.5) FROM feedback WHERE incident_id = ?
                """,
                (incident_id,),
            )
            value = cursor.fetchone()[0]
            return float(value if value is not None else 0.5)
