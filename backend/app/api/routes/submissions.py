
from fastapi import APIRouter
from pydantic import BaseModel, Field

router = APIRouter()

# Temporary storage for submissions
submissions = []


# Structure of a student's code submission
class SubmissionRequest(BaseModel):
    challenge_id: int
    code: str = Field(min_length=1)
    language: str = "python"


# Receive a student's code
@router.post("/submissions")
def create_submission(request: SubmissionRequest):

    submission = {
        "submission_id": len(submissions) + 1,
        "challenge_id": request.challenge_id,
        "code": request.code,
        "language": request.language,
        "status": "received",
        "execution_result": None,
        "message": "Submission received. Waiting for execution engine integration."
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

    return {"message": "Submission not found"}
