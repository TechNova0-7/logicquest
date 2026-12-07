"""
LogicQuest gamification: stars, XP, daily streaks, achievements.

Drop-in use from the rest of the backend:

    # main.py: mount every gamification endpoint with one line
    from app.gamification import router as gamification_router
    app.include_router(gamification_router)

    # submissions.py: one call after a submit is graded
    from app.gamification import on_submission
    rewards = on_submission(user_id, challenge_id, passed, status, hints_used, client_time)

    # optional: refuse locked questions
    from app.gamification import is_unlocked
    if not is_unlocked(user_id, challenge_id): raise HTTPException(403, "Level locked")
"""

from datetime import datetime

from .engine import GamificationEngine
from .engine_access import get_engine, set_engine
from .router import router


def on_submission(user_id: str | None, challenge_id: int, passed: bool,
                  status: str = "success", hints_used: int = 0,
                  client_time: datetime | None = None) -> dict | None:
    """Record a graded submit. Returns the rewards dict, or None when there is no user."""
    if not user_id:
        return None
    return get_engine().record_submission(
        user_id, challenge_id, passed=passed, status=status,
        hints_used=hints_used, client_time=client_time,
    ).to_dict()


def is_unlocked(user_id: str | None, challenge_id: int) -> bool:
    """True if the player may open this question (anonymous runs are always allowed)."""
    if not user_id:
        return True
    return get_engine().is_challenge_open(user_id, challenge_id)


__all__ = ["GamificationEngine", "get_engine", "set_engine", "router", "on_submission", "is_unlocked"]
