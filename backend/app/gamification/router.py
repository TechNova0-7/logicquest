
from datetime import date, datetime

from fastapi import APIRouter
from pydantic import BaseModel, Field

from .engine_access import get_engine

router = APIRouter(prefix="/gamification", tags=["gamification"])

# NOTE: user_id is in the URL until login exists. When the auth team adds
# login, take user_id from the logged-in user instead and drop it from the URL.


class SubmissionResultRequest(BaseModel):
    challenge_id: int
    passed: bool
    status: str = "success"                 # success / error / timeout / output_limit
    hints_used: int = Field(default=0, ge=0)
    client_time: datetime | None = None     # student's local time, e.g. 2026-12-07T21:15:00+05:30


# All achievements (gags show as ??? )
@router.get("/achievements")
def list_achievements():
    engine = get_engine()
    return [a.public_dict(earned=False) for a in engine.catalog.values()]


# XP, level, stars and streak for the header / profile
# Pass ?today=YYYY-MM-DD (the player's local date) so "done today" is right in every time zone
@router.get("/users/{user_id}/profile")
def get_profile(user_id: str, today: date | None = None):
    return get_engine().profile(user_id, today)


# Achievements page: every achievement with earned / not earned
@router.get("/users/{user_id}/achievements")
def get_user_achievements(user_id: str):
    return get_engine().achievements(user_id)


# Stars per question for the world map
@router.get("/users/{user_id}/progress")
def get_user_progress(user_id: str):
    return get_engine().progress(user_id)


# World map: levels unlocked/locked, "solve 7 to open the next level", question circles
@router.get("/users/{user_id}/map")
def get_world_map(user_id: str):
    return get_engine().world_map(user_id)


# Is this question open for this player? (frontend/backend can block locked ones)
@router.get("/users/{user_id}/challenges/{challenge_id}/unlocked")
def is_unlocked(user_id: str, challenge_id: int):
    return {"challenge_id": challenge_id, "unlocked": get_engine().is_challenge_open(user_id, challenge_id)}


# Call when the student opens a question (starts its timer for the time gags)
@router.post("/users/{user_id}/challenges/{challenge_id}/open")
def open_challenge(user_id: str, challenge_id: int):
    return get_engine().open_challenge(user_id, challenge_id)


# Report a graded result directly (for testing, or if grading lives elsewhere)
@router.post("/users/{user_id}/submission-result")
def submission_result(user_id: str, request: SubmissionResultRequest):
    rewards = get_engine().record_submission(
        user_id,
        request.challenge_id,
        passed=request.passed,
        status=request.status,
        hints_used=request.hints_used,
        client_time=request.client_time,
    )
    return rewards.to_dict()
