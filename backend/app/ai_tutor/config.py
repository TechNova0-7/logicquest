"""
AI Tutor settings in one place.

The API key is read ONLY from the environment (backend/.env on your laptop).
It is never sent to the frontend and never returned by any endpoint.
"""

import os
from pathlib import Path

from dotenv import load_dotenv

# backend/.env  (this file is git-ignored; copy .env.example to .env and fill it in)
load_dotenv(Path(__file__).resolve().parents[2] / ".env")

# ---------------------------------------------------------------------------
# Gemini (Google AI Studio)
# ---------------------------------------------------------------------------
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY", "").strip()
# Change in backend/.env if Google renames models or your free tier needs another one.
GEMINI_MODEL = os.getenv("GEMINI_MODEL", "gemini-3.6-flash").strip()
TEMPERATURE = float(os.getenv("AI_TUTOR_TEMPERATURE", "0.4"))   # low = steady, teacher-like answers
MAX_OUTPUT_TOKENS = int(os.getenv("AI_TUTOR_MAX_OUTPUT_TOKENS", "700"))
REQUEST_TIMEOUT_SECONDS = int(os.getenv("AI_TUTOR_TIMEOUT_SECONDS", "30"))

# ---------------------------------------------------------------------------
# Hints (mockup: "Py's Hint 1 of 3 · costs 10% XP")
# ---------------------------------------------------------------------------
MAX_HINTS_PER_QUESTION = 3      # hint 1 = nudge, hint 2 = approach, hint 3 = near-step (still no full code)

# ---------------------------------------------------------------------------
# Safety limits (protect the free quota and keep prompts small)
# ---------------------------------------------------------------------------
MAX_CODE_CHARS = 6_000          # student code sent to the model
MAX_MESSAGE_CHARS = 1_000       # one chat message / concept question / error text
MAX_CHAT_HISTORY = 10           # last N chat turns kept
MAX_CODE_LINES_IN_ANSWER = 6    # longer code blocks in an answer are cut (tutor must not hand out solutions)
RATE_LIMIT_PER_MINUTE = int(os.getenv("AI_TUTOR_RATE_LIMIT_PER_MINUTE", "15"))  # per user (or per IP)


def is_configured() -> bool:
    return bool(GEMINI_API_KEY)
