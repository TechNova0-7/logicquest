
from fastapi import APIRouter, HTTPException

router = APIRouter()

# Temporary level data based on the official LogicQuest question bank.
# IDs are temporary until the database is integrated.

levels = [
    # PHASE 1 - CONDITIONAL THINKING
    {"id": 101, "phase_id": 1, "title": "Simple Conditions", "description": "Getting started"},
    {"id": 102, "phase_id": 1, "title": "Nested If & Multiple Conditions", "description": ""},
    {"id": 103, "phase_id": 1, "title": "Math and Number Logic", "description": ""},
    {"id": 104, "phase_id": 1, "title": "Logical Operators & Compound Statements", "description": ""},
    {"id": 105, "phase_id": 1, "title": "Creative / Tricky Logical Scenarios", "description": ""},

    # PHASE 2 - LOOPING & PATTERNS
    {"id": 201, "phase_id": 2, "title": "Basic Looping", "description": "Introductory"},
    {"id": 202, "phase_id": 2, "title": "Number-based Looping Logic", "description": ""},
    {"id": 203, "phase_id": 2, "title": "Mathematical & Logical Patterns", "description": ""},
    {"id": 204, "phase_id": 2, "title": "Pattern Printing (Stars & Numbers)", "description": "Nested loop thinking"},
    {"id": 205, "phase_id": 2, "title": "Logical Loop Combinations", "description": "Includes a reference to a separate star-printing practice PDF"},

    # PHASE 3 - RECURSION
    {"id": 301, "phase_id": 3, "title": "Foundation of Recursion", "description": "Base + Recursive Case"},
    {"id": 302, "phase_id": 3, "title": "Number-based Recursive Thinking", "description": ""},
    {"id": 303, "phase_id": 3, "title": "Pattern & Printing Problems", "description": ""},
    {"id": 304, "phase_id": 3, "title": "String-based Recursion", "description": ""},

    # PHASE 4 - BASIC ARRAYS
    {"id": 401, "phase_id": 4, "title": "Fundamentals of Arrays", "description": ""},
    {"id": 402, "phase_id": 4, "title": "Searching & Counting Logic", "description": ""},
    {"id": 403, "phase_id": 4, "title": "Transformation & Manipulation", "description": ""},
    {"id": 404, "phase_id": 4, "title": "Aggregate & Comparative Thinking", "description": ""},
    {"id": 405, "phase_id": 4, "title": "Logical & Applied Array Problems", "description": ""},

    # PHASE 5 - STRINGS
    {"id": 501, "phase_id": 5, "title": "Basic String Handling", "description": "10 questions"},
    {"id": 502, "phase_id": 5, "title": "Counting & Character Analysis", "description": "10 questions"},
    {"id": 503, "phase_id": 5, "title": "Reversing & Palindromic Thinking", "description": "10 questions"},
    {"id": 504, "phase_id": 5, "title": "Character & Word Manipulation", "description": "10 questions"},
    {"id": 505, "phase_id": 5, "title": "Word-level Thinking", "description": "10 questions"},

    # PHASE 6 - MIXED LOGICAL CHALLENGES
    {"id": 601, "phase_id": 6, "title": "Number-Based Logical Combinations", "description": "10 questions"},
    {"id": 602, "phase_id": 6, "title": "String + Logic Mix", "description": "10 questions"},
    {"id": 603, "phase_id": 6, "title": "Array + Looping Logic", "description": "10 questions"},
    {"id": 604, "phase_id": 6, "title": "Nested Logic & Pattern Flow", "description": "10 questions"},
    {"id": 605, "phase_id": 6, "title": "Applied Reasoning & Real-Life Logic", "description": "10 questions"},
]


# Get all levels belonging to a particular phase
@router.get("/phases/{phase_id}/levels")
def get_levels_by_phase(phase_id: int):
    result = [
        level for level in levels
        if level["phase_id"] == phase_id
    ]

    if not result:
        raise HTTPException(
            status_code=404,
            detail="No levels found for this phase"
        )

    return result


# Get one level using its ID
@router.get("/levels/{level_id}")
def get_level(level_id: int):
    for level in levels:
        if level["id"] == level_id:
            return level

    raise HTTPException(
        status_code=404,
        detail="Level not found"
    )
