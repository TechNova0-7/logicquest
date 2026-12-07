"""
Where the engine learns which phases, levels and questions exist.

Today the backend keeps this data in hard-coded lists (routes/phases.py,
routes/levels.py, routes/challenges.py), so StaticContentProvider reads those.
When the database team connects PostgreSQL, write a DbContentProvider with the
same four methods and pass it to the engine. Nothing else changes.
"""

from typing import Protocol


class ContentProvider(Protocol):
    def phases(self) -> list[dict]: ...                          # [{"id", "title"}]
    def levels(self) -> list[dict]: ...                          # [{"id", "phase_id", "number", "title"}]
    def challenge_ids_for_level(self, level_id: int) -> list[int]: ...
    def level_of_challenge(self, challenge_id: int) -> int | None: ...


class StaticContentProvider:
    """Content passed in as plain lists (also handy for tests)."""

    def __init__(self, phases: list[dict], levels: list[dict], challenges: list[dict]):
        self._phases = phases
        # "number" is the level's position inside its phase (1-5). The backend's
        # temporary ids are 101..605, so number = id % 100 when it isn't given.
        self._levels = [{**lv, "number": lv.get("number", lv["id"] % 100)} for lv in levels]
        self._by_level: dict[int, list[int]] = {}
        self._level_of: dict[int, int] = {}
        for c in challenges:
            self._by_level.setdefault(c["level_id"], []).append(c["id"])
            self._level_of[c["id"]] = c["level_id"]

    def phases(self) -> list[dict]:
        return self._phases

    def levels(self) -> list[dict]:
        return self._levels

    def challenge_ids_for_level(self, level_id: int) -> list[int]:
        return self._by_level.get(level_id, [])

    def level_of_challenge(self, challenge_id: int) -> int | None:
        return self._level_of.get(challenge_id)


def default_content() -> StaticContentProvider:
    """Read the hard-coded lists the backend uses today."""
    from app.api.routes.challenges import challenges
    from app.api.routes.levels import levels
    from app.api.routes.phases import phases

    return StaticContentProvider(phases, levels, challenges)
