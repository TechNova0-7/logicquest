
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field

from sandbox.runner import execute_code

router = APIRouter()

# Temporary storage for submissions
submissions = []


# Structure of a student's code submission
class SubmissionRequest(BaseModel):
    challenge_id: int
    code: str = Field(min_length=1, max_length=100_000)
    language: str = "python"


# Receive and execute a student's code
@router.post("/submissions")
def create_submission(request: SubmissionRequest):

    # Currently, only Python is supported
    if request.language.lower() != "python":
        raise HTTPException(
            status_code=400,
            detail="Only Python language is supported."
        )

    # Execute code inside Docker
    try:
        execution_result = execute_code(
            request.code,
            timeout_seconds=3.0
        )
    except ValueError as error:
        raise HTTPException(status_code=400, detail=str(error))

    # Prepare submission response
    submission = {
        "submission_id": len(submissions) + 1,
        "challenge_id": request.challenge_id,
        "code": request.code,
        "language": request.language,
        "status": execution_result["status"],
        "execution_result": execution_result,
        "message": (
            "Code executed successfully."
            if execution_result["status"] == "success"
            else "Code execution did not complete successfully."
        )
    }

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
