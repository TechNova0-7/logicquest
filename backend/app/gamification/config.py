"""
Gamification rules in one place.

Change the numbers here to tune the game. Nothing else needs editing.
"""

import math

# ---------------------------------------------------------------------------
# XP
# ---------------------------------------------------------------------------
XP_PER_QUESTION = 15          # mockup: "+15 XP" per question
HINT_COST_PERCENT = 10        # mockup: each hint costs 10% of the question's XP
XP_PER_PLAYER_LEVEL = 200     # 1,240 XP -> player level 7 (matches the mockup)

# ---------------------------------------------------------------------------
# Stars (mistake-based only, no timer)
# Stars are decided by the number of failed submits BEFORE the first pass.
# ---------------------------------------------------------------------------
THREE_STAR_MAX_FAILS = 0      # 0 failed submits          -> 3 stars
TWO_STAR_MAX_FAILS = 2        # 1 or 2 failed submits     -> 2 stars
                              # 3 or more failed submits  -> 1 star

# ---------------------------------------------------------------------------
# Level unlocking (mockup: "2 of 10 done · solve 7 to open Level 3")
# ---------------------------------------------------------------------------
LEVEL_UNLOCK_SOLVES = 7               # solve 7 questions in a level to open the next level
PHASE_UNLOCK_NEEDS_FULL_CLEAR = False # False: the next phase opens like any next level
                                      #        (7 solves in the last level of the phase)
                                      # True:  every question in the previous phase must be solved
QUESTIONS_UNLOCK_IN_ORDER = True      # inside an open level, question N opens after N-1 is solved
                                      # (the map's done / current / locked circles)

# ---------------------------------------------------------------------------
# Daily streak
# ---------------------------------------------------------------------------
STREAK_FREEZE_EVERY_DAYS = 7  # earn 1 streak freeze at every 7-day milestone
STREAK_FREEZE_MAX = 2         # most freezes a player can hold at once
STREAK_MILESTONES = [3, 7, 14, 30, 60, 100]

# ---------------------------------------------------------------------------
# Milestones (questions solved)
# ---------------------------------------------------------------------------
SOLVED_MILESTONES = [1, 10, 25, 50, 100, 200]

# ---------------------------------------------------------------------------
# Combos and comebacks
# ---------------------------------------------------------------------------
COMBO_MILESTONES = [3, 5, 10, 25]     # first-try solves in a row
COMEBACK_FAILS = [5, 10]              # solved after this many failed submits

# ---------------------------------------------------------------------------
# Secret achievements
# ---------------------------------------------------------------------------
SECRET_ANSWER_SOLVES = 42
SECRET_EARLY_BIRD_HOURS = range(5, 7)       # 05:00-06:59 local time
SECRET_WEEKEND_WARRIOR_SOLVES = 10          # on one Saturday or Sunday
SECRET_MARATHON_SOLVES = 20                 # in one day

# ---------------------------------------------------------------------------
# Gag achievements
# ---------------------------------------------------------------------------
GAG_SCENIC_ROUTE_SECONDS = 30 * 60   # 30+ minutes on one question
GAG_SPEEDRUN_SECONDS = 20            # solved within 20 s of opening it
GAG_STUBBORN_FAILS_IN_A_ROW = 5      # 5 failed submits in a row on one question
GAG_INFINITE_LOOP_TIMEOUTS = 3       # 3 timed-out submits in total
GAG_COMEBACK_HOURS = 24              # solved 24+ hours after first opening it
GAG_NIGHT_OWL_HOURS = range(0, 4)    # solved between 00:00 and 03:59 local time
GAG_HINT_HOARDER_HINTS = 2           # every hint on one question (the DB has 2 hints per question)


def stars_for(failed_attempts: int) -> int:
    """Stars for a question, from failed submits before the first pass."""
    if failed_attempts <= THREE_STAR_MAX_FAILS:
        return 3
    if failed_attempts <= TWO_STAR_MAX_FAILS:
        return 2
    return 1


def xp_for(hints_used: int, base_xp: int = XP_PER_QUESTION) -> int:
    """XP for a first solve. Each hint costs HINT_COST_PERCENT, rounded up.

    15 XP with 1 hint -> 15 - ceil(1.5) = 13 (matches the mockup).
    """
    hints_used = max(0, hints_used)
    cost = math.ceil(base_xp * HINT_COST_PERCENT * hints_used / 100)
    return max(0, base_xp - cost)


def player_level(total_xp: int) -> int:
    return 1 + total_xp // XP_PER_PLAYER_LEVEL
