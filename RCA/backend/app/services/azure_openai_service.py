"""Optional Azure OpenAI-backed text generation, used only when fully configured."""
from __future__ import annotations

import logging
from typing import Optional

logger = logging.getLogger(__name__)


class AzureOpenAIService:
    """Thin wrapper around the Azure OpenAI chat completions API.

    Never raises: any configuration or call failure is logged and surfaced as `None`,
    letting callers fall back to deterministic/evidence-based behavior.
    """

    def __init__(
        self,
        api_key: str,
        endpoint: str,
        deployment: str,
        api_version: str,
        system_prompt: str = "",
    ) -> None:
        self.api_key = api_key
        self.endpoint = endpoint
        self.deployment = deployment
        self.api_version = api_version
        self.system_prompt = system_prompt
        self._client = None
        self._failed = False

    @property
    def configured(self) -> bool:
        return bool(self.api_key and self.endpoint and self.deployment)

    def _ensure_client(self) -> None:
        if self._client is not None or self._failed or not self.configured:
            return
        try:
            from openai import AzureOpenAI

            self._client = AzureOpenAI(
                api_key=self.api_key,
                azure_endpoint=self.endpoint,
                api_version=self.api_version,
            )
        except Exception as exc:
            logger.warning("AzureOpenAIService: could not create client: %s", exc)
            self._failed = True

    def generate(self, prompt: str, max_tokens: int = 300) -> Optional[str]:
        if not self.configured:
            return None
        self._ensure_client()
        if self._client is None:
            return None
        try:
            messages = []
            if self.system_prompt:
                messages.append({"role": "system", "content": self.system_prompt})
            messages.append({"role": "user", "content": prompt})

            response = self._client.chat.completions.create(
                model=self.deployment,
                messages=messages,
                max_tokens=max_tokens,
                temperature=0.0,
            )
            text = str(response.choices[0].message.content or "").strip()
            return text or None
        except Exception as exc:
            logger.warning("AzureOpenAIService: generation failed: %s", exc)
        return None
