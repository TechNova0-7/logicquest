"""
Where the tutor reads the current challenge (question text + team-written hints).

Today the backend keeps questions in a hard-coded list (routes/challenges.py) and
has no hints, so StaticChallengeSource reads that list. When the database team
connects PostgreSQL, write a DbChallengeSource with the same two methods
(challenges + hints tables) and pass it to set_challenge_source(). Nothing else changes.
"""

from typing import Protocol


class ChallengeSource(Protocol):
    def get(self, challenge_id: int) -> dict | None: ...    # {"id", "title"?, "question"/"description", "instructions"?}
    def hints(self, challenge_id: int) -> list[str]: ...    # team-written hints in order (hints table)


class StaticChallengeSource:
    def __init__(self, challenges: list[dict], hints: dict[int, list[str]] | None = None):
        self._by_id = {c["id"]: c for c in challenges}
        self._hints = hints or {}

    def get(self, challenge_id: int) -> dict | None:
        return self._by_id.get(challenge_id)

    def hints(self, challenge_id: int) -> list[str]:
        return self._hints.get(challenge_id, [])


def default_source() -> StaticChallengeSource:
    try:
        from app.api.routes.challenges import challenges
    except ImportError:          # branch without the backend routes yet
        challenges = []
    return StaticChallengeSource(challenges)
