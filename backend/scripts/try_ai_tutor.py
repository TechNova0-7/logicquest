"""
Check your Gemini key works (no server needed). From the backend folder:

    python scripts/try_ai_tutor.py

It asks Py for hint 1 and a "Teach me" on a sample question and prints the answers.
The key is read from backend/.env and is never printed.
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from app.ai_tutor import TutorService, config  # noqa: E402
from app.ai_tutor.content import StaticChallengeSource  # noqa: E402
from app.ai_tutor.llm import TutorUnavailable  # noqa: E402

SAMPLE = [{"id": 1002, "question": "Check if a number is even or odd."}]

if not config.is_configured():
    sys.exit("GEMINI_API_KEY is empty. Put it in backend/.env (see .env.example).")

print(f"Model: {config.GEMINI_MODEL}\n")
tutor = TutorService(source=StaticChallengeSource(SAMPLE))
code = "n = int(input())\nif n / 2 == 0:\n    print('Even')"
try:
    hint = tutor.next_hint("cli", "cli-user", 1002, code, None)
    print("--- Py's Hint 1 of 3 ---\n" + hint["text"] + "\n")
    print("--- Teach me ---\n" + tutor.teach("cli", 1002, None, None))
except TutorUnavailable as e:
    sys.exit(f"AI Tutor problem: {e}")
