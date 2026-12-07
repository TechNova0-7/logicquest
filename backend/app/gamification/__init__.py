"""
LogicQuest gamification: stars, XP, daily streaks, achievements.

Drop-in use from the rest of the backend:

    # main.py: mount every gamification endpoint with one line
    from app.gamification import router as gamification_router
    app.include_router(gamification_router)

    # submissions.py: one call after a submit is graded
    from app.gamification import on_submission
    rewards = on_submission(user_id, challenge_id, passed, status, hints_used, client_time)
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


__all__ = ["GamificationEngine", "get_engine", "set_engine", "router", "on_submission"]
