"""Plain data objects the gamification engine works with."""

from dataclasses import dataclass, field, asdict
from datetime import date, datetime
from typing import Optional


@dataclass
class ChallengeProgress:
    """One player's record on one question. Mirrors table user_challenge_progress."""
    user_id: str
    challenge_id: int
    attempts: int = 0
    failed_attempts: int = 0        # failed submits before the first pass (decides stars)
    consecutive_fails: int = 0      # current run of failed submits
    timeouts: int = 0
    hints_used: int = 0
    solved: bool = False
    solved_without_hints: bool = False   # for the "No Hints Needed" badges
    stars: int = 0
    xp_earned: int = 0
    first_opened_at: Optional[datetime] = None
    solved_at: Optional[datetime] = None


@dataclass
class StreakState:
    """Mirrors table user_streaks."""
    user_id: str
    current_days: int = 0
    longest_days: int = 0
    last_active_date: Optional[date] = None
    freezes: int = 0
    freezes_used_total: int = 0


@dataclass
class UserStats:
    """Counters for combos and secrets. Mirrors table user_gamification_stats."""
    user_id: str
    first_try_run: int = 0                  # first-try solves in a row right now
    best_first_try_run: int = 0
    solves_by_date: dict = field(default_factory=dict)   # {"2026-12-07": 3} first solves per local day


@dataclass
class StreakUpdate:
    """What changed in the streak after one solve."""
    current_days: int
    longest_days: int
    freezes: int
    extended: bool = False          # streak grew today
    freeze_earned: bool = False
    freezes_used: int = 0
    reset: bool = False             # streak was lost and restarted at 1

    def to_dict(self) -> dict:
        return asdict(self)


@dataclass
class Rewards:
    """Returned to the frontend after every submit (the "Solved!" screen)."""
    passed: bool
    first_solve: bool = False
    stars: int = 0
    xp_gained: int = 0
    total_xp: int = 0
    player_level: int = 1
    streak: Optional[dict] = None
    new_achievements: list = field(default_factory=list)
    unlocked_levels: list = field(default_factory=list)   # levels this solve just opened

    def to_dict(self) -> dict:
        return asdict(self)
