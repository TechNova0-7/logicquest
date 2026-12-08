from datetime import datetime

from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field

from app.ai_tutor import hints_used
from app.gamification import is_unlocked, on_submission
from app.grading import grade

router = APIRouter()

# Temporary storage for submissions
submissions = []


# Structure of a student's code submission
class SubmissionRequest(BaseModel):
    challenge_id: int
    code: str = Field(min_length=1, max_length=100_000)
    language: str = "python"
    # --- gamification (optional until login and hint tracking exist) ---
    user_id: str | None = None              # TODO(auth): take from the logged-in user
    hints_used: int = Field(default=0, ge=0)
    client_time: datetime | None = None     # student's local time with UTC offset


# Receive, run and grade a student's code
@router.post("/submissions")
def create_submission(request: SubmissionRequest):

    # Currently, only Python is supported
    if request.language.lower() != "python":
        raise HTTPException(
            status_code=400,
            detail="Only Python language is supported."
        )

    # Locked levels can't be submitted (anonymous runs are always allowed)
    if not is_unlocked(request.user_id, request.challenge_id):
        raise HTTPException(status_code=403, detail="This question is still locked.")

    # Run the code in the Docker sandbox against the challenge's test cases
    try:
        result = grade(request.challenge_id, request.code)
    except ValueError as error:
        raise HTTPException(status_code=400, detail=str(error))

    # Prepare submission response
    submission = {
        "submission_id": len(submissions) + 1,
        "challenge_id": request.challenge_id,
        "code": request.code,
        "language": request.language,
        "status": result.status,
        "passed": result.passed,
        "message": result.message,
        "tests": {
            "total": result.cases_total,
            "passed": result.cases_passed,
            "cases": result.cases,
        },
        "execution_result": result.execution_result,
    }

    # Gamification: stars, XP, streak and achievements
    rewards = on_submission(
        request.user_id,
        request.challenge_id,
        passed=result.passed,
        status=result.sandbox_status,
        # count hints on the server too, so a player can't hide hints they opened
        hints_used=max(request.hints_used, hints_used(request.user_id, request.challenge_id)),
        client_time=request.client_time,
    )
    if rewards:
        submission["rewards"] = rewards

    submissions.append(submission)

    return submission


# Get all submissions
@router.get("/submissions")
def get_submissions():
    return submissions


# Get one submission
@router.get("/submissions/{submission_id}")
def get_submission(submission_id: int):

    for submission in submissions:
        if submission["submission_id"] == submission_id:
            return submission

    raise HTTPException(
        status_code=404,
        detail="Submission not found."
    )
