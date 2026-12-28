from typing import Any

import httpx


class ServiceNowClient:
    def __init__(
        self,
        base_url: str,
        username: str,
        password: str,
        timeout_seconds: float = 20.0,
    ) -> None:
        normalized_base = base_url.strip().rstrip("/")
        incident_path = "/api/now/table/incident"
        if normalized_base.lower().endswith(incident_path):
            self._incident_url = normalized_base
        else:
            self._incident_url = f"{normalized_base}{incident_path}"
        self._auth = (username, password)
        self._timeout = timeout_seconds

    def _httpx_timeout(self) -> httpx.Timeout:
        # httpx float timeout applies independently to connect/read/write/pool,
        # which can multiply total wait time. Split the configured budget across
        # phases to keep a tighter overall upper bound per request.
        per_phase = max(0.5, float(self._timeout) / 4.0)
        return httpx.Timeout(connect=per_phase, read=per_phase, write=per_phase, pool=per_phase)

    def _fetch(self, params: dict[str, str]) -> list[dict[str, Any]]:
        with httpx.Client(timeout=self._httpx_timeout(), auth=self._auth) as client:
            response = client.get(self._incident_url, params=params, headers={"Accept": "application/json"})
            response.raise_for_status()
            payload = response.json()

        result = payload.get("result", []) if isinstance(payload, dict) else []
        if not isinstance(result, list):
            return []
        return [item for item in result if isinstance(item, dict)]

    def fetch_incidents(self, query: str, fields: str, limit: int = 50) -> list[dict[str, Any]]:
        params = {
            "sysparm_query": query,
            "sysparm_fields": fields,
            "sysparm_display_value": "true",
            "sysparm_exclude_reference_link": "true",
            "sysparm_limit": str(limit),
        }
        return self._fetch(params)

    def fetch_incidents_page(
        self,
        query: str,
        fields: str,
        limit: int = 100,
        offset: int = 0,
    ) -> list[dict[str, Any]]:
        params = {
            "sysparm_query": query,
            "sysparm_fields": fields,
            "sysparm_display_value": "true",
            "sysparm_exclude_reference_link": "true",
            "sysparm_limit": str(limit),
            "sysparm_offset": str(max(0, offset)),
        }
        return self._fetch(params)

    def fetch_incident_by_number(self, number: str, fields: str) -> dict[str, Any] | None:
        safe_number = number.strip()
        if not safe_number:
            return None

        query = f"number={safe_number}"
        rows = self.fetch_incidents(query=query, fields=fields, limit=1)
        return rows[0] if rows else None
