"""
LogicQuest AI Tutor ("Py"): hints, Teach me, error explanations and chat, powered by Google Gemini.

Drop-in use from the rest of the backend:

    # main.py: mount every AI Tutor endpoint with one line
    from app.ai_tutor import router as ai_tutor_router
    app.include_router(ai_tutor_router)

    # submissions.py (optional): trust the server's hint count, not the browser's
    from app.ai_tutor import hints_used
    hints = max(request.hints_used, hints_used(request.user_id, request.challenge_id))

The Gemini key lives ONLY in backend/.env as GEMINI_API_KEY.
"""

from .llm import FakeLLM, GeminiClient, TutorUnavailable
from .router import router
from .service import TutorService, get_tutor, set_tutor


def hints_used(user_id: str | None, challenge_id: int) -> int:
    return get_tutor().hints_used(user_id, challenge_id)


__all__ = ["router", "get_tutor", "set_tutor", "hints_used", "TutorService",
           "GeminiClient", "FakeLLM", "TutorUnavailable"]
