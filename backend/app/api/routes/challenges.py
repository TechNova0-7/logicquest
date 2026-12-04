
from fastapi import APIRouter, HTTPException

router = APIRouter()

# Temporary question data from Phase 1, Level 1
# IDs will be finalized when the database is integrated.

challenges = [
    {
        "id": 1001,
        "level_id": 101,
        "question_number": 1,
        "question": "Take a number and print whether it’s positive, negative, or zero."
    },
    {
        "id": 1002,
        "level_id": 101,
        "question_number": 2,
        "question": "Check if a number is even or odd."
    },
    {
        "id": 1003,
        "level_id": 101,
        "question_number": 3,
        "question": "Check if a number is divisible by 5."
    },
    {
        "id": 1004,
        "level_id": 101,
        "question_number": 4,
        "question": "Check if a number is divisible by both 3 and 5."
    },
    {
        "id": 1005,
        "level_id": 101,
        "question_number": 5,
        "question": "Check if a given year is a leap year."
    },
    {
        "id": 1006,
        "level_id": 101,
        "question_number": 6,
        "question": "Take two numbers and print the larger one."
    },
    {
        "id": 1007,
        "level_id": 101,
        "question_number": 7,
        "question": "Take three numbers and print the largest."
    },
    {
        "id": 1008,
        "level_id": 101,
        "question_number": 8,
        "question": "Take a temperature value and print “Cold”, “Warm”, or “Hot” using range conditions."
    },
    {
        "id": 1009,
        "level_id": 101,
        "question_number": 9,
        "question": "Take a character and check if it’s a vowel or consonant."
    },
    {
        "id": 1010,
        "level_id": 101,
        "question_number": 10,
        "question": "Take a character and check whether it’s uppercase, lowercase, a digit, or a special character."
    }
]


# Get all available challenges
@router.get("/challenges")
def get_challenges():
    return challenges


# Get challenges belonging to a particular level
@router.get("/levels/{level_id}/challenges")
def get_challenges_by_level(level_id: int):
    result = [
        challenge for challenge in challenges
        if challenge["level_id"] == level_id
    ]

    if not result:
        raise HTTPException(
            status_code=404,
            detail="No challenges found for this level"
        )

    return result


# Get one challenge using its ID
@router.get("/challenges/{challenge_id}")
def get_challenge(challenge_id: int):
    for challenge in challenges:
        if challenge["id"] == challenge_id:
            return challenge

    raise HTTPException(
        status_code=404,
        detail="Challenge not found"
    )
