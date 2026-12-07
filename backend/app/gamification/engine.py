"""
The gamification engine: stars, XP, streaks and achievements.

The rest of the backend talks to it through four calls:

    engine.open_challenge(user_id, challenge_id)            # student opens a question (starts the timer)
    engine.record_submission(user_id, challenge_id, passed,  # after every submit is graded
                             status, hints_used, client_time)
    engine.profile(user_id)                                  # header: XP, level, streak
    engine.achievements(user_id)                             # Achievements page
"""

import threading
from datetime import date, datetime, timezone
from typing import Callable

from . import config
from . import catalog as cat
from .content import ContentProvider
from .models import ChallengeProgress, Rewards, StreakState, StreakUpdate, UserStats
from .store import GamificationStore
from . import unlocking


def _utcnow() -> datetime:
    return datetime.now(timezone.utc)


def _aware(dt: datetime) -> datetime:
    return dt if dt.tzinfo else dt.replace(tzinfo=timezone.utc)


class GamificationEngine:
    def __init__(self, store: GamificationStore, content: ContentProvider,
                 clock: Callable[[], datetime] = _utcnow):
        self.store = store
        self.content = content
        self.clock = clock
        self.catalog = cat.build_catalog(content)
        self._lock = threading.RLock()

    # ------------------------------------------------------------------ events

    def open_challenge(self, user_id: str, challenge_id: int) -> dict:
        """Call when the student opens a question. Starts its timer (first open only)."""
        with self._lock:
            p = self.store.get_progress(user_id, challenge_id)
            if p.first_opened_at is None:
                p.first_opened_at = self.clock()
                self.store.save_progress(p)
            return {"challenge_id": challenge_id, "first_opened_at": p.first_opened_at.isoformat()}

    def record_submission(self, user_id: str, challenge_id: int, passed: bool,
                          status: str = "success", hints_used: int = 0,
                          client_time: datetime | None = None) -> Rewards:
        """Call after every graded submit.

        passed       True only if ALL test cases passed (grading team supplies this).
        status       sandbox status: success / error / timeout / output_limit.
        hints_used   hints the student opened on this question so far.
        client_time  student's local time with UTC offset; decides the streak day
                     and the Night Owl gag. Server UTC is used if missing.
        """
        with self._lock:
            now = self.clock()
            local = _aware(client_time) if client_time else now
            p = self.store.get_progress(user_id, challenge_id)
            open_before = {lv["level_id"] for lv in self.world_map(user_id) if lv["unlocked"]}

            timer_started = p.first_opened_at is not None
            if not timer_started:
                p.first_opened_at = now

            p.attempts += 1
            p.hints_used = max(p.hints_used, max(0, hints_used))
            if status == "timeout":
                p.timeouts += 1

            rewards = Rewards(passed=passed)
            events: set[str] = set()

            if not passed:
                p.consecutive_fails += 1
                if not p.solved:
                    p.failed_attempts += 1
                    stats = self.store.get_stats(user_id)
                    stats.first_try_run = 0          # a mistake on a new question breaks the combo
                    self.store.save_stats(stats)
                if p.consecutive_fails >= config.GAG_STUBBORN_FAILS_IN_A_ROW:
                    events.add("gag_stubborn")
            else:
                if p.consecutive_fails > 0:
                    events.add(cat.BUG_HUNTER)
                p.consecutive_fails = 0

                if not p.solved:
                    rewards.first_solve = True
                    p.solved = True
                    p.solved_at = now
                    p.stars = config.stars_for(p.failed_attempts)
                    p.solved_without_hints = p.hints_used == 0
                    p.xp_earned = config.xp_for(p.hints_used)
                    self.store.add_xp(user_id, p.xp_earned, "challenge_solved", challenge_id, now)
                    rewards.xp_gained = p.xp_earned
                    events |= self._time_gags(p, now, timer_started)
                    if p.hints_used >= config.GAG_HINT_HOARDER_HINTS:
                        events.add("gag_hint_hoarder")
                    for n in config.COMEBACK_FAILS:
                        if p.failed_attempts >= n:
                            events.add(cat.comeback_code(n))
                    if local.hour in config.SECRET_EARLY_BIRD_HOURS:
                        events.add("secret_early_bird")
                    self._count_first_solve(user_id, p, local.date())

                rewards.stars = p.stars
                if local.hour in config.GAG_NIGHT_OWL_HOURS:
                    events.add("gag_night_owl")

                update = self._update_streak(user_id, local.date())
                rewards.streak = update.to_dict()
                if update.freezes_used:
                    events.add(cat.FREEZE_USED)

            self.store.save_progress(p)

            if rewards.streak is None:
                rewards.streak = self.streak_view(user_id, local.date())

            rewards.new_achievements = self._award(user_id, events, now)
            if rewards.first_solve:
                rewards.unlocked_levels = [
                    {k: lv[k] for k in ("level_id", "phase_number", "number", "title", "phase_title")}
                    for lv in self.world_map(user_id)
                    if lv["unlocked"] and lv["level_id"] not in open_before
                ]
            rewards.total_xp = self.store.total_xp(user_id)
            rewards.player_level = config.player_level(rewards.total_xp)
            return rewards

    # ------------------------------------------------------------------ reads

    def profile(self, user_id: str, today: date | None = None) -> dict:
        today = today or self.clock().date()
        xp = self.store.total_xp(user_id)
        progress = self.store.list_progress(user_id)
        all_ids = self._all_challenge_ids()
        earned = self.store.earned_achievements(user_id)
        return {
            "user_id": user_id,
            "total_xp": xp,
            "player_level": config.player_level(xp),
            "xp_into_level": xp % config.XP_PER_PLAYER_LEVEL,
            "xp_per_level": config.XP_PER_PLAYER_LEVEL,
            "solved": sum(1 for p in progress if p.solved),
            "total_questions": len(all_ids),
            "stars": sum(p.stars for p in progress),
            "max_stars": 3 * len(all_ids),
            "streak": self.streak_view(user_id, today),
            "first_try_combo": self.store.get_stats(user_id).first_try_run,
            "levels_unlocked": sum(1 for lv in self.world_map(user_id) if lv["unlocked"]),
            "levels_total": len(unlocking.ordered_levels(self.content)),
            "achievements_earned": len(earned),
            "achievements_total": len(self.catalog),
        }

    def world_map(self, user_id: str) -> list[dict]:
        """Every level (in play order) with unlocked/locked and each question's status."""
        progress = self.store.list_progress(user_id)
        solved = {p.challenge_id for p in progress if p.solved}
        stars = {p.challenge_id: p.stars for p in progress if p.solved}
        return unlocking.build_map(self.content, solved, stars)

    def is_challenge_open(self, user_id: str, challenge_id: int) -> bool:
        """Can this player open this question? Use it to block locked questions."""
        return unlocking.is_challenge_open(self.world_map(user_id), challenge_id)

    def achievements(self, user_id: str) -> list[dict]:
        earned = self.store.earned_achievements(user_id)
        out = []
        for code, a in self.catalog.items():
            d = a.public_dict(code in earned)
            d["earned"] = code in earned
            d["earned_at"] = earned[code].isoformat() if code in earned else None
            out.append(d)
        return out

    def progress(self, user_id: str) -> list[dict]:
        return [
            {"challenge_id": p.challenge_id, "solved": p.solved, "stars": p.stars,
             "attempts": p.attempts, "failed_attempts": p.failed_attempts, "xp_earned": p.xp_earned}
            for p in sorted(self.store.list_progress(user_id), key=lambda p: p.challenge_id)
        ]

    def streak_view(self, user_id: str, today: date) -> dict:
        s = self.store.get_streak(user_id)
        current = s.current_days
        done_today = s.last_active_date == today
        if s.last_active_date is None:
            current = 0
        else:
            gap = (today - s.last_active_date).days
            # Still alive if they solve today, using freezes for any missed days.
            if gap > 1 and gap - 1 > s.freezes:
                current = 0
        return {
            "current_days": current,
            "longest_days": s.longest_days,
            "freezes": s.freezes,
            "freezes_max": config.STREAK_FREEZE_MAX,
            "done_today": done_today,
            "last_active_date": s.last_active_date.isoformat() if s.last_active_date else None,
        }

    # ------------------------------------------------------------------ internals

    def _update_streak(self, user_id: str, today: date) -> StreakUpdate:
        s: StreakState = self.store.get_streak(user_id)
        upd = StreakUpdate(s.current_days, s.longest_days, s.freezes)

        if s.last_active_date == today:
            return upd                                   # already counted today

        if s.last_active_date is None:
            s.current_days = 1
        else:
            gap = (today - s.last_active_date).days
            if gap < 0:
                return upd                               # clock went backwards; ignore
            missed = gap - 1
            if missed == 0:
                s.current_days += 1
            elif missed <= s.freezes:
                s.freezes -= missed
                s.freezes_used_total += missed
                upd.freezes_used = missed
                s.current_days += 1
            else:
                s.current_days = 1
                upd.reset = True

        upd.extended = True
        s.last_active_date = today
        s.longest_days = max(s.longest_days, s.current_days)

        if (s.current_days % config.STREAK_FREEZE_EVERY_DAYS == 0
                and s.freezes < config.STREAK_FREEZE_MAX):
            s.freezes += 1
            upd.freeze_earned = True

        self.store.save_streak(s)
        upd.current_days, upd.longest_days, upd.freezes = s.current_days, s.longest_days, s.freezes
        return upd

    def _time_gags(self, p: ChallengeProgress, now: datetime, timer_started: bool) -> set[str]:
        if not timer_started:
            return set()          # we never saw the question open, so no fair timing
        seconds = (now - _aware(p.first_opened_at)).total_seconds()
        found = set()
        if seconds >= config.GAG_SCENIC_ROUTE_SECONDS:
            found.add("gag_scenic_route")
        if seconds <= config.GAG_SPEEDRUN_SECONDS:
            found.add("gag_speedrun")
        if seconds >= config.GAG_COMEBACK_HOURS * 3600:
            found.add("gag_comeback")
        return found

    def _all_challenge_ids(self) -> set[int]:
        ids: set[int] = set()
        for lv in self.content.levels():
            ids.update(self.content.challenge_ids_for_level(lv["id"]))
        return ids

    def _state_achievements(self, user_id: str) -> set[str]:
        """Achievements that follow from saved state (not from a single event)."""
        progress = self.store.list_progress(user_id)
        solved = {p.challenge_id for p in progress if p.solved}
        no_hints = {p.challenge_id for p in progress if p.solved and p.solved_without_hints}
        perfect = {p.challenge_id for p in progress if p.solved and p.stars == 3}
        found: set[str] = set()

        def check(scope: str, ids: set[int]) -> None:
            if ids <= solved:
                found.add(cat.scoped_code(scope, "clear"))
            if ids <= no_hints:
                found.add(cat.scoped_code(scope, "nohints"))
            if ids <= perfect:
                found.add(cat.scoped_code(scope, "flawless"))

        phase_numbers = {p["id"]: p.get("number", p["id"]) for p in self.content.phases()}
        phase_ids: dict[int, set[int]] = {}
        for lv in self.content.levels():
            ids = set(self.content.challenge_ids_for_level(lv["id"]))
            if not ids:
                continue
            ph = phase_numbers.get(lv["phase_id"], lv["phase_id"])
            phase_ids.setdefault(ph, set()).update(ids)
            check(cat.level_scope(ph, lv["number"]), ids)
        for ph, ids in phase_ids.items():
            check(cat.phase_scope(ph), ids)

        all_ids = self._all_challenge_ids()
        if all_ids and all_ids <= solved:
            found.add(cat.GRAND_COMPLETE)
        if all_ids and all_ids <= (perfect & no_hints):
            found.add(cat.MYTHIC)

        for n in config.SOLVED_MILESTONES:
            if len(solved) >= n:
                found.add(cat.solved_code(n))
        if len(solved) >= config.SECRET_ANSWER_SOLVES:
            found.add("secret_42")

        streak = self.store.get_streak(user_id)
        for n in config.STREAK_MILESTONES:
            if streak.longest_days >= n:
                found.add(cat.streak_code(n))
        if streak.freezes >= config.STREAK_FREEZE_MAX:
            found.add(cat.FREEZER_FULL)

        stats = self.store.get_stats(user_id)
        for n in config.COMBO_MILESTONES:
            if stats.best_first_try_run >= n:
                found.add(cat.combo_code(n))
        for day, count in stats.solves_by_date.items():
            if count >= config.SECRET_MARATHON_SOLVES:
                found.add("secret_marathon")
            if count >= config.SECRET_WEEKEND_WARRIOR_SOLVES and date.fromisoformat(day).weekday() >= 5:
                found.add("secret_weekend_warrior")

        if sum(p.timeouts for p in progress) >= config.GAG_INFINITE_LOOP_TIMEOUTS:
            found.add("gag_infinite_loop")
        return found

    def _count_first_solve(self, user_id: str, p: ChallengeProgress, local_day: date) -> None:
        stats: UserStats = self.store.get_stats(user_id)
        if p.failed_attempts == 0:
            stats.first_try_run += 1
            stats.best_first_try_run = max(stats.best_first_try_run, stats.first_try_run)
        else:
            stats.first_try_run = 0
        key = local_day.isoformat()
        stats.solves_by_date[key] = stats.solves_by_date.get(key, 0) + 1
        self.store.save_stats(stats)

    def _award(self, user_id: str, events: set[str], now: datetime) -> list[dict]:
        candidates = events | self._state_achievements(user_id)
        earned = self.store.earned_achievements(user_id)
        new = []
        for code, a in self.catalog.items():           # catalog order = display order
            if code in candidates and code not in earned:
                self.store.add_achievement(user_id, code, now)
                d = a.public_dict(True)
                d["earned_at"] = now.isoformat()
                new.append(d)
        return new
