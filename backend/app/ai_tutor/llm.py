"""
The connection to the language model.

TutorService only needs something with `generate(system, prompt) -> str`, so:
  * GeminiClient  talks to Google Gemini (real use)
  * FakeLLM       returns canned text (tests, or working without a key)
Swapping provider later = write one more class with the same method.
"""

from typing import Protocol

from . import config


class TutorUnavailable(Exception):
    """The AI is not set up (no key) or the provider failed. Shown to the student as a friendly message."""


class LLMClient(Protocol):
    def generate(self, system: str, prompt: str) -> str: ...


class GeminiClient:
    def __init__(self, api_key: str | None = None, model: str | None = None):
        api_key = api_key or config.GEMINI_API_KEY
        if not api_key:
            raise TutorUnavailable("AI Tutor is not configured: set GEMINI_API_KEY in backend/.env")
        from google import genai            # imported here so tests never need the SDK
        from google.genai import types

        self._types = types
        self._model = model or config.GEMINI_MODEL
        self._client = genai.Client(
            api_key=api_key,
            http_options=types.HttpOptions(timeout=config.REQUEST_TIMEOUT_SECONDS * 1000),
        )

    def generate(self, system: str, prompt: str) -> str:
        from google.genai import errors

        try:
            response = self._client.models.generate_content(
                model=self._model,
                contents=prompt,
                config=self._types.GenerateContentConfig(
                    system_instruction=system,
                    temperature=config.TEMPERATURE,
                    max_output_tokens=config.MAX_OUTPUT_TOKENS,
                ),
            )
        except errors.APIError as e:
            # Never echo provider details (they can include request info); log code only.
            code = getattr(e, "code", None)
            if code == 429:
                raise TutorUnavailable("Py is out of breath (rate limit). Try again in a minute.") from e
            if code in (400, 401, 403) and "API key" in str(e):
                raise TutorUnavailable("Gemini API key is not valid: check GEMINI_API_KEY in backend/.env") from e
            if code == 404:
                raise TutorUnavailable(f"Gemini model '{self._model}' not found: set GEMINI_MODEL in backend/.env") from e
            raise TutorUnavailable(f"AI provider error ({getattr(e, 'code', '?')}).") from e
        except Exception as e:  # network, timeout
            raise TutorUnavailable("Could not reach the AI provider.") from e

        text = (response.text or "").strip()
        if not text:
            raise TutorUnavailable("Py had nothing to say. Try rephrasing.")
        return text


class FakeLLM:
    """Records every call and returns a fixed reply. Used by the tests."""

    def __init__(self, reply: str = "Think about what the input looks like first."):
        self.reply = reply
        self.calls: list[tuple[str, str]] = []

    def generate(self, system: str, prompt: str) -> str:
        self.calls.append((system, prompt))
        return self.reply
