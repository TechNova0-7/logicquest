"""The one shared engine instance (kept separate to avoid circular imports)."""

from .engine import GamificationEngine
from .store import InMemoryStore

_engine: GamificationEngine | None = None


def get_engine() -> GamificationEngine:
    global _engine
    if _engine is None:
        from .content import default_content
        _engine = GamificationEngine(InMemoryStore(), default_content())
    return _engine


def set_engine(engine: GamificationEngine) -> None:
    """Swap the engine (tests, or a database-backed store later)."""
    global _engine
    _engine = engine
