"""Level unlocking tests. Run from backend/:  python -m pytest tests -q"""

from datetime import datetime, timezone

from app.gamification import config
from app.gamification.engine import GamificationEngine
from app.gamification.store import InMemoryStore
from tests.test_gamification import full_content


def make():
    return GamificationEngine(InMemoryStore(), full_content(),
                              clock=lambda: datetime(2026, 12, 7, 10, tzinfo=timezone.utc))


def level(m, phase, number):
    return next(lv for lv in m if lv["phase_number"] == phase and lv["number"] == number)


def test_only_first_level_open_at_start():
    m = make().world_map("u1")
    assert len(m) == 29
    assert [lv["unlocked"] for lv in m[:2]] == [True, False]
    first = level(m, 1, 1)
    assert first["nodes"][0]["status"] == "current"
    assert all(n["status"] == "locked" for n in first["nodes"][1:])
    assert first["solve_to_unlock_next"] == 7 and first["remaining_to_unlock_next"] == 7


def test_questions_open_in_order():
    e = make()
    e.record_submission("u1", 10101, passed=True)
    nodes = level(e.world_map("u1"), 1, 1)["nodes"]
    assert [n["status"] for n in nodes[:3]] == ["done", "current", "locked"]
    assert nodes[0]["stars"] == 3
    assert e.is_challenge_open("u1", 10102) and not e.is_challenge_open("u1", 10103)


def test_next_level_opens_after_7_solves_and_is_reported():
    e = make()
    for q in range(1, 7):
        r = e.record_submission("u1", 10100 + q, passed=True)
        assert r.unlocked_levels == []
    assert level(e.world_map("u1"), 1, 1)["remaining_to_unlock_next"] == 1
    r = e.record_submission("u1", 10107, passed=True)
    assert [(u["phase_number"], u["number"]) for u in r.unlocked_levels] == [(1, 2)]
    m = e.world_map("u1")
    assert level(m, 1, 2)["unlocked"] and level(m, 1, 2)["nodes"][0]["status"] == "current"
    assert not level(m, 1, 3)["unlocked"]
    assert e.profile("u1")["levels_unlocked"] == 2


def test_next_phase_opens_after_last_level_of_phase():
    e = make()
    for lv in range(101, 106):
        for q in range(1, 8):
            e.record_submission("u1", lv * 100 + q, passed=True)
    assert level(e.world_map("u1"), 2, 1)["unlocked"]


def test_phase_full_clear_option(monkeypatch):
    monkeypatch.setattr(config, "PHASE_UNLOCK_NEEDS_FULL_CLEAR", True)
    e = make()
    for lv in range(101, 106):
        for q in range(1, 8):
            e.record_submission("u1", lv * 100 + q, passed=True)
    assert not level(e.world_map("u1"), 2, 1)["unlocked"]
    for lv in range(101, 106):
        for q in range(8, 11):
            e.record_submission("u1", lv * 100 + q, passed=True)
    assert level(e.world_map("u1"), 2, 1)["unlocked"]


def test_all_questions_open_when_order_is_off(monkeypatch):
    monkeypatch.setattr(config, "QUESTIONS_UNLOCK_IN_ORDER", False)
    nodes = level(make().world_map("u1"), 1, 1)["nodes"]
    assert all(n["status"] == "current" for n in nodes)
