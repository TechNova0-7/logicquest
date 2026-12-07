"""
Tests for the gamification engine. Run from the backend folder:

    python -m pytest tests -q
"""

from datetime import date, datetime, timedelta, timezone

import pytest

from app.gamification import config
from app.gamification.content import StaticContentProvider
from app.gamification.engine import GamificationEngine
from app.gamification.store import InMemoryStore

LEVELS_PER_PHASE = {1: 5, 2: 5, 3: 4, 4: 5, 5: 5, 6: 5}      # 29 levels, like the real bank


def full_content(questions_per_level: int = 10) -> StaticContentProvider:
    phases = [{"id": p, "title": f"Phase {p}"} for p in LEVELS_PER_PHASE]
    levels, challenges = [], []
    for p, n in LEVELS_PER_PHASE.items():
        for l in range(1, n + 1):
            level_id = p * 100 + l
            levels.append({"id": level_id, "phase_id": p, "title": f"Level {l}"})
            for q in range(1, questions_per_level + 1):
                challenges.append({"id": level_id * 100 + q, "level_id": level_id})
    return StaticContentProvider(phases, levels, challenges)


def tiny_content() -> StaticContentProvider:
    """1 phase, 2 levels, 2 questions each."""
    return StaticContentProvider(
        [{"id": 1, "title": "Conditional Thinking"}],
        [{"id": 101, "phase_id": 1, "title": "Simple"}, {"id": 102, "phase_id": 1, "title": "Nested"}],
        [{"id": 1, "level_id": 101}, {"id": 2, "level_id": 101},
         {"id": 3, "level_id": 102}, {"id": 4, "level_id": 102}],
    )


class Clock:
    def __init__(self, start: datetime):
        self.now = start

    def __call__(self) -> datetime:
        return self.now

    def advance(self, **kw) -> None:
        self.now += timedelta(**kw)


IST = timezone(timedelta(hours=5, minutes=30))


@pytest.fixture
def clock():
    return Clock(datetime(2026, 12, 7, 10, 0, tzinfo=timezone.utc))


@pytest.fixture
def engine(clock):
    return GamificationEngine(InMemoryStore(), tiny_content(), clock=clock)


def codes(rewards) -> set[str]:
    return {a["code"] for a in rewards.new_achievements}


# --------------------------------------------------------------------- catalog

def test_full_catalog_has_139_achievements():
    e = GamificationEngine(InMemoryStore(), full_content())
    assert len(e.catalog) == 139
    kinds = {}
    for a in e.catalog.values():
        kinds[a.kind] = kinds.get(a.kind, 0) + 1
    assert kinds == {"level": 87, "phase": 18, "completion": 1, "mythic": 1, "milestone": 7,
                     "combo": 4, "comeback": 2, "streak": 8, "gag": 7, "secret": 4}


def test_hidden_achievements_are_masked_until_earned(engine):
    listed = {a["code"]: a for a in engine.achievements("u1")}
    assert listed["gag_night_owl"]["name"] == "???"
    assert "icon" not in listed["gag_night_owl"]
    assert listed["bug_hunter"]["name"] == "Bug Hunter"


# ----------------------------------------------------------------- stars + XP

@pytest.mark.parametrize("fails,stars", [(0, 3), (1, 2), (2, 2), (3, 1), (9, 1)])
def test_stars_from_failed_submits(engine, fails, stars):
    for _ in range(fails):
        engine.record_submission("u1", 1, passed=False)
    r = engine.record_submission("u1", 1, passed=True)
    assert r.first_solve and r.stars == stars


def test_stars_lock_on_first_pass(engine):
    engine.record_submission("u1", 1, passed=False)
    engine.record_submission("u1", 1, passed=True)          # 2 stars
    r = engine.record_submission("u1", 1, passed=True)      # solving again
    assert not r.first_solve and r.stars == 2 and r.xp_gained == 0


def test_xp_and_hint_cost(engine):
    assert engine.record_submission("u1", 1, passed=True).xp_gained == 15
    assert engine.record_submission("u1", 2, passed=True, hints_used=1).xp_gained == 13   # mockup: 15 - 2
    assert config.xp_for(2) == 12


# --------------------------------------------------------------------- streak

def test_streak_grows_daily_and_earns_freeze(engine, clock):
    for day in range(7):
        r = engine.record_submission("u1", 1 + (day % 4), passed=True)
        clock.advance(days=1)
    assert r.streak["current_days"] == 7
    assert r.streak["freeze_earned"] is True
    assert r.streak["freezes"] == 1


def test_same_day_counts_once(engine):
    engine.record_submission("u1", 1, passed=True)
    r = engine.record_submission("u1", 2, passed=True)
    assert r.streak["current_days"] == 1 and r.streak["extended"] is False


def test_freeze_covers_missed_day_and_awards_ice_ice_baby(engine, clock):
    for _ in range(7):
        engine.record_submission("u1", 1, passed=True)
        clock.advance(days=1)
    clock.advance(days=1)                      # missed one day
    r = engine.record_submission("u1", 1, passed=True)
    assert r.streak["current_days"] == 8
    assert r.streak["freezes_used"] == 1 and r.streak["freezes"] == 0
    assert "ice_ice_baby" in codes(r)


def test_streak_resets_without_freezes(engine, clock):
    engine.record_submission("u1", 1, passed=True)
    clock.advance(days=1)
    engine.record_submission("u1", 1, passed=True)
    clock.advance(days=3)
    assert engine.profile("u1", clock().date())["streak"]["current_days"] == 0
    r = engine.record_submission("u1", 1, passed=True)
    assert r.streak["current_days"] == 1 and r.streak["reset"] is True


def test_failed_submit_does_not_count_for_streak(engine):
    r = engine.record_submission("u1", 1, passed=False)
    assert r.streak["current_days"] == 0


def test_local_date_decides_the_streak_day(engine, clock):
    # 23:50 in India on 7 Dec is 18:20 UTC; then 00:10 IST on 8 Dec is the next day.
    engine.record_submission("u1", 1, passed=True, client_time=datetime(2026, 12, 7, 23, 50, tzinfo=IST))
    clock.advance(minutes=20)
    r = engine.record_submission("u1", 2, passed=True, client_time=datetime(2026, 12, 8, 0, 10, tzinfo=IST))
    assert r.streak["current_days"] == 2


# --------------------------------------------------------------- achievements

def test_level_phase_completion_and_mythic(engine):
    got = set()
    for cid in (1, 2, 3, 4):
        got |= codes(engine.record_submission("u1", cid, passed=True))
    for c in ["p1_l1_clear", "p1_l1_nohints", "p1_l1_flawless", "p1_l2_flawless",
              "p1_clear", "p1_nohints", "p1_flawless", "go_touch_grass", "legend_of_zero_bugs",
              "solved_1"]:
        assert c in got, c


def test_no_mythic_with_a_mistake_or_hint(engine):
    engine.record_submission("u1", 1, passed=False)
    got = set()
    for cid in (1, 2, 3, 4):
        got |= codes(engine.record_submission("u1", cid, passed=True, hints_used=1 if cid == 3 else 0))
    assert "go_touch_grass" in got
    assert "p1_l1_clear" in got and "p1_l1_flawless" not in got
    assert "p1_l2_nohints" not in got and "p1_l1_nohints" in got
    assert "legend_of_zero_bugs" not in got
    assert "bug_hunter" in got


def test_combo_and_comeback():
    e = GamificationEngine(InMemoryStore(), full_content(), clock=Clock(datetime(2026, 12, 7, 10, tzinfo=timezone.utc)))
    got = set()
    for cid in (10101, 10102, 10103):
        got |= codes(e.record_submission("u1", cid, passed=True))
    assert "combo_3" in got
    for _ in range(10):
        got |= codes(e.record_submission("u1", 10104, passed=False))
    got |= codes(e.record_submission("u1", 10104, passed=True))
    assert {"comeback_5", "comeback_10", "gag_stubborn", "bug_hunter"} <= got
    assert e.profile("u1")["first_try_combo"] == 0


def test_stubborn_gag(engine):
    got = set()
    for _ in range(config.GAG_STUBBORN_FAILS_IN_A_ROW):
        got |= codes(engine.record_submission("u1", 1, passed=False))
    assert "gag_stubborn" in got


def test_timing_gags(engine, clock):
    engine.open_challenge("u1", 1)
    clock.advance(seconds=10)
    assert "gag_speedrun" in codes(engine.record_submission("u1", 1, passed=True))
    engine.open_challenge("u1", 2)
    clock.advance(hours=25)
    got = codes(engine.record_submission("u1", 2, passed=True))
    assert {"gag_scenic_route", "gag_comeback"} <= got


def test_no_timing_gags_without_open(engine):
    assert "gag_speedrun" not in codes(engine.record_submission("u1", 1, passed=True))


def test_night_owl_and_early_bird(engine):
    r = engine.record_submission("u1", 1, passed=True, client_time=datetime(2026, 12, 7, 2, 0, tzinfo=IST))
    assert "gag_night_owl" in codes(r)
    r = engine.record_submission("u1", 2, passed=True, client_time=datetime(2026, 12, 7, 5, 30, tzinfo=IST))
    assert "secret_early_bird" in codes(r)


def test_infinite_loop_gag(engine):
    got = set()
    for _ in range(3):
        got |= codes(engine.record_submission("u1", 1, passed=False, status="timeout"))
    assert "gag_infinite_loop" in got


def test_marathon_weekend_and_42():
    e = GamificationEngine(InMemoryStore(), full_content())
    saturday = datetime(2026, 12, 12, 10, 0, tzinfo=IST)
    got = set()
    all_ids = [lv * 100 + q for lv in (101, 102, 103, 104, 105) for q in range(1, 11)]
    for cid in all_ids[:42]:
        got |= codes(e.record_submission("u1", cid, passed=True, client_time=saturday))
    assert {"secret_weekend_warrior", "secret_marathon", "secret_42", "solved_25"} <= got


def test_achievement_awarded_only_once(engine):
    assert "solved_1" in codes(engine.record_submission("u1", 1, passed=True))
    assert "solved_1" not in codes(engine.record_submission("u1", 2, passed=True))


def test_players_are_separate(engine):
    engine.record_submission("u1", 1, passed=True)
    assert engine.profile("u2")["total_xp"] == 0
