from typing import Literal

from fastapi import APIRouter, HTTPException, Request
from pydantic import BaseModel, Field

from . import config
from .service import ChallengeNotFound, NoMoreHints, RateLimited, TutorUnavailable, get_tutor

router = APIRouter(prefix="/ai-tutor", tags=["ai-tutor"])

# NOTE: user_id is in the body until login exists. When the auth team adds
# login, take user_id from the logged-in user instead.

def Code():
    return Field(default=None, max_length=config.MAX_CODE_CHARS * 2)


class HintRequest(BaseModel):
    challenge_id: int
    user_id: str | None = Field(default=None, max_length=100)
    code: str | None = Code()
    error: str | None = Field(default=None, max_length=config.MAX_MESSAGE_CHARS * 3)
    previous_hints: list[str] = Field(default_factory=list, max_length=config.MAX_HINTS_PER_QUESTION)  # only used without user_id


class TeachRequest(BaseModel):
    challenge_id: int | None = None
    concept: str | None = Field(default=None, max_length=config.MAX_MESSAGE_CHARS)  # e.g. "for loops"
    code: str | None = Code()
    user_id: str | None = Field(default=None, max_length=100)


class ErrorRequest(BaseModel):
    code: str = Field(min_length=1, max_length=config.MAX_CODE_CHARS * 2)
    error: str = Field(min_length=1, max_length=config.MAX_MESSAGE_CHARS * 3)  # traceback / stderr
    challenge_id: int | None = None
    user_id: str | None = Field(default=None, max_length=100)


class ChatTurn(BaseModel):
    role: Literal["user", "tutor"]
    content: str = Field(max_length=config.MAX_MESSAGE_CHARS * 4)


class ChatRequest(BaseModel):
    message: str = Field(min_length=1, max_length=config.MAX_MESSAGE_CHARS)
    history: list[ChatTurn] = Field(default_factory=list, max_length=50)
    challenge_id: int | None = None
    code: str | None = Code()
    user_id: str | None = Field(default=None, max_length=100)


def _who(request: Request, user_id: str | None) -> str:
    """Rate-limit key: the player, or their IP for anonymous use."""
    return f"user:{user_id}" if user_id else f"ip:{request.client.host if request.client else '?'}"


def _run(fn):
    try:
        return fn()
    except RateLimited:
        raise HTTPException(429, "Py needs a breather. Try again in a minute.")
    except NoMoreHints:
        raise HTTPException(409, "You've used all 3 hints for this question. Try 'Teach me' instead!")
    except ChallengeNotFound:
        raise HTTPException(404, "Challenge not found.")
    except ValueError as e:
        raise HTTPException(400, str(e))
    except TutorUnavailable as e:
        raise HTTPException(503, str(e))


# Is the tutor switched on? (never returns the key)
@router.get("/status")
def status():
    return {"configured": config.is_configured(), "model": config.GEMINI_MODEL,
            "max_hints": config.MAX_HINTS_PER_QUESTION}


# "Py's Hint": next hint (1 -> 2 -> 3) for the open question. Each costs 10% XP.
@router.post("/hint")
def next_hint(body: HintRequest, request: Request):
    return _run(lambda: get_tutor().next_hint(
        _who(request, body.user_id), body.user_id, body.challenge_id,
        body.code, body.error, body.previous_hints))


# Hints already opened (to redraw the panel after a page reload)
@router.get("/users/{user_id}/challenges/{challenge_id}/hints")
def hints_so_far(user_id: str, challenge_id: int):
    return get_tutor().hints_so_far(user_id, challenge_id)


# "Teach me": explain the concept behind the question (or any concept). Free, no XP cost.
@router.post("/teach")
def teach(body: TeachRequest, request: Request):
    return {"text": _run(lambda: get_tutor().teach(
        _who(request, body.user_id), body.challenge_id, body.concept, body.code))}


# Explain an error / traceback in plain words
@router.post("/explain-error")
def explain_error(body: ErrorRequest, request: Request):
    return {"text": _run(lambda: get_tutor().explain_error(
        _who(request, body.user_id), body.challenge_id, body.code, body.error))}


# Free chat with Py about the current question
@router.post("/chat")
def chat(body: ChatRequest, request: Request):
    return {"text": _run(lambda: get_tutor().chat(
        _who(request, body.user_id), body.challenge_id, body.code,
        [t.model_dump() for t in body.history], body.message))}
