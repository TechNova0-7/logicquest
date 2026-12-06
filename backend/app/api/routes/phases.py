
from fastapi import APIRouter, HTTPException

router = APIRouter()

# Temporary phase data
# This will be fetched from Supabase PostgreSQL after database integration.

phases = [
    {
        "id": 1,
        "title": "Conditional Thinking",
        "description": "If-Else and Boolean Logic"
    },
    {
        "id": 2,
        "title": "Looping & Patterns",
        "description": "Iteration and Flow"
    },
    {
        "id": 3,
        "title": "Recursion",
        "description": "Thinking in Self-Reference"
    },
    {
        "id": 4,
        "title": "Basic Arrays",
        "description": "Iterative Logical Thinking"
    },
    {
        "id": 5,
        "title": "Strings",
        "description": "Basic String Handling"
    },
    {
        "id": 6,
        "title": "Mixed Logical Challenges",
        "description": "Combining Different Logical Concepts"
    }
]


# Get all available phases
@router.get("/phases")
def get_phases():
    return phases


# Get one phase using its ID
@router.get("/phases/{phase_id}")
def get_phase(phase_id: int):
    for phase in phases:
        if phase["id"] == phase_id:
            return phase

    raise HTTPException(
        status_code=404,
        detail="Phase not found"
    )
