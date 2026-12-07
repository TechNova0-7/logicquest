"""
Where player state is saved.

InMemoryStore keeps everything in Python dicts: fine for building and demos,
but it resets when the server restarts. When the database is connected, write a
PostgresStore with the same methods (tables are in
database/migrations/001_gamification.sql) and pass it to the engine.
"""

import threading
from datetime import datetime
from typing import Protocol

from .models import ChallengeProgress, StreakState, UserStats


class GamificationStore(Protocol):
    def get_progress(self, user_id: str, challenge_id: int) -> ChallengeProgress: ...
    def save_progress(self, progress: ChallengeProgress) -> None: ...
    def list_progress(self, user_id: str) -> list[ChallengeProgress]: ...
    def get_streak(self, user_id: str) -> StreakState: ...
    def save_streak(self, streak: StreakState) -> None: ...
    def get_stats(self, user_id: str) -> UserStats: ...
    def save_stats(self, stats: UserStats) -> None: ...
    def earned_achievements(self, user_id: str) -> dict[str, datetime]: ...
    def add_achievement(self, user_id: str, code: str, earned_at: datetime) -> None: ...
    def add_xp(self, user_id: str, amount: int, reason: str, challenge_id: int | None, at: datetime) -> None: ...
    def total_xp(self, user_id: str) -> int: ...


class InMemoryStore:
    def __init__(self) -> None:
        self._lock = threading.RLock()
        self._progress: dict[tuple[str, int], ChallengeProgress] = {}
        self._streaks: dict[str, StreakState] = {}
        self._stats: dict[str, UserStats] = {}
        self._achievements: dict[str, dict[str, datetime]] = {}
        self._xp_events: dict[str, list[dict]] = {}

    @property
    def lock(self) -> threading.RLock:
        return self._lock

    def get_progress(self, user_id, challenge_id):
        with self._lock:
            key = (user_id, challenge_id)
            if key not in self._progress:
                self._progress[key] = ChallengeProgress(user_id, challenge_id)
            return self._progress[key]

    def save_progress(self, progress):
        with self._lock:
            self._progress[(progress.user_id, progress.challenge_id)] = progress

    def list_progress(self, user_id):
        with self._lock:
            return [p for (u, _), p in self._progress.items() if u == user_id]

    def get_streak(self, user_id):
        with self._lock:
            return self._streaks.setdefault(user_id, StreakState(user_id))

    def save_streak(self, streak):
        with self._lock:
            self._streaks[streak.user_id] = streak

    def get_stats(self, user_id):
        with self._lock:
            return self._stats.setdefault(user_id, UserStats(user_id))

    def save_stats(self, stats):
        with self._lock:
            self._stats[stats.user_id] = stats

    def earned_achievements(self, user_id):
        with self._lock:
            return dict(self._achievements.get(user_id, {}))

    def add_achievement(self, user_id, code, earned_at):
        with self._lock:
            self._achievements.setdefault(user_id, {}).setdefault(code, earned_at)

    def add_xp(self, user_id, amount, reason, challenge_id, at):
        with self._lock:
            self._xp_events.setdefault(user_id, []).append(
                {"amount": amount, "reason": reason, "challenge_id": challenge_id, "at": at}
            )

    def total_xp(self, user_id):
        with self._lock:
            return sum(e["amount"] for e in self._xp_events.get(user_id, []))
