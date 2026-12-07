"""
The AI Tutor logic: progressive hints, Teach me, explain error, chat.

Hints are counted per player and question so the count can go straight into
gamification (each hint costs 10% of the question's XP).
"""

import re
import threading
import time
from collections import defaultdict, deque

from . import config, prompts
from .content import ChallengeSource, default_source
from .llm import GeminiClient, LLMClient, TutorUnavailable

try:  # keep the hint price in sync with gamification
    from app.gamification.config import HINT_COST_PERCENT
except ImportError:
    HINT_COST_PERCENT = 10


class RateLimited(Exception):
    pass


class NoMoreHints(Exception):
    pass


class ChallengeNotFound(Exception):
    pass


_FENCE = re.compile(r"```[^\n]*\n(.*?)```", re.DOTALL)


def trim_long_code(text: str, max_lines: int = config.MAX_CODE_LINES_IN_ANSWER) -> str:
    """Cut code blocks that are long enough to be a full solution."""
    def cut(m: re.Match) -> str:
        body = m.group(1).rstrip("\n").split("\n")
        if len(body) <= max_lines:
            return m.group(0)
        kept = "\n".join(body[:max_lines - 2])
        return f"```python\n{kept}\n# ... (Py stopped here: try writing the rest yourself!)\n```"
    return _FENCE.sub(cut, text)


def _clip(text: str | None, limit: int) -> str | None:
    if text is None:
        return None
    return text[:limit]


class TutorService:
    def __init__(self, llm: LLMClient | None = None, source: ChallengeSource | None = None):
        self._llm = llm
        self.source = source or default_source()
        self._hints: dict[tuple[str, int], list[str]] = defaultdict(list)
        self._calls: dict[str, deque] = defaultdict(deque)
        self._lock = threading.Lock()

    # -- plumbing -------------------------------------------------------------
    @property
    def llm(self) -> LLMClient:
        if self._llm is None:
            self._llm = GeminiClient()       # raises TutorUnavailable when no key
        return self._llm

    def _check_rate(self, who: str) -> None:
        now = time.monotonic()
        with self._lock:
            q = self._calls[who]
            while q and now - q[0] > 60:
                q.popleft()
            if len(q) >= config.RATE_LIMIT_PER_MINUTE:
                raise RateLimited()
            q.append(now)

    def _ask(self, who: str, prompt: str) -> str:
        self._check_rate(who)
        return trim_long_code(self.llm.generate(prompts.SYSTEM_PROMPT, prompt))

    def _challenge(self, challenge_id: int | None) -> dict | None:
        if challenge_id is None:
            return None
        challenge = self.source.get(challenge_id)
        if challenge is None:
            raise ChallengeNotFound()
        return challenge

    # -- hints ----------------------------------------------------------------
    def hints_used(self, user_id: str | None, challenge_id: int) -> int:
        """How many AI hints this player opened on this question (pass to on_submission)."""
        if not user_id:
            return 0
        return len(self._hints.get((user_id, challenge_id), []))

    def hints_so_far(self, user_id: str, challenge_id: int) -> dict:
        given = list(self._hints.get((user_id, challenge_id), []))
        return self._hint_payload(given, text=None)

    def next_hint(self, who: str, user_id: str | None, challenge_id: int, code: str | None,
                  error: str | None, previous_hints: list[str] | None = None) -> dict:
        challenge = self._challenge(challenge_id)
        key = (user_id, challenge_id) if user_id else None
        given = list(self._hints[key]) if key else list(previous_hints or [])[: config.MAX_HINTS_PER_QUESTION]
        if len(given) >= config.MAX_HINTS_PER_QUESTION:
            raise NoMoreHints()
        number = len(given) + 1
        prompt = prompts.hint_prompt(
            challenge, number,
            _clip(code, config.MAX_CODE_CHARS), _clip(error, config.MAX_MESSAGE_CHARS),
            self.source.hints(challenge_id), given,
        )
        text = self._ask(who, prompt)
        given.append(text)
        if key:
            self._hints[key] = given
        return self._hint_payload(given, text)

    @staticmethod
    def _hint_payload(given: list[str], text: str | None) -> dict:
        used = len(given)
        return {
            "hint_number": used,
            "max_hints": config.MAX_HINTS_PER_QUESTION,
            "hints_used": used,
            "hints_left": config.MAX_HINTS_PER_QUESTION - used,
            "xp_cost_percent": HINT_COST_PERCENT,
            "text": text,
            "hints": given,
        }

    # -- other modes ----------------------------------------------------------
    def teach(self, who: str, challenge_id: int | None, concept: str | None, code: str | None) -> str:
        if not challenge_id and not concept:
            raise ValueError("Give a challenge_id or a concept.")
        prompt = prompts.teach_prompt(self._challenge(challenge_id),
                                      _clip(concept, config.MAX_MESSAGE_CHARS),
                                      _clip(code, config.MAX_CODE_CHARS))
        return self._ask(who, prompt)

    def explain_error(self, who: str, challenge_id: int | None, code: str, error: str) -> str:
        prompt = prompts.error_prompt(self._challenge(challenge_id),
                                      _clip(code, config.MAX_CODE_CHARS),
                                      _clip(error, config.MAX_MESSAGE_CHARS * 3))
        return self._ask(who, prompt)

    def chat(self, who: str, challenge_id: int | None, code: str | None,
             history: list[dict], message: str) -> str:
        history = [{"role": h["role"], "content": _clip(h["content"], config.MAX_MESSAGE_CHARS * 2)}
                   for h in history[-config.MAX_CHAT_HISTORY:]]
        prompt = prompts.chat_prompt(self._challenge(challenge_id), _clip(code, config.MAX_CODE_CHARS),
                                     history, _clip(message, config.MAX_MESSAGE_CHARS))
        return self._ask(who, prompt)


_tutor: TutorService | None = None


def get_tutor() -> TutorService:
    global _tutor
    if _tutor is None:
        _tutor = TutorService()
    return _tutor


def set_tutor(tutor: TutorService) -> None:
    """Swap the tutor (tests, or a database-backed hint store later)."""
    global _tutor
    _tutor = tutor


__all__ = ["TutorService", "TutorUnavailable", "RateLimited", "NoMoreHints",
           "ChallengeNotFound", "get_tutor", "set_tutor", "trim_long_code"]
