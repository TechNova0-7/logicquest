"""
Every achievement in LogicQuest (139 with the full question bank).

Level and phase badges are generated from the content, so a new level gets
badges automatically (it falls back to its own title if it has no funny name).

Icons: every achievement uses the same trophy icon (supplied by the frontend),
so there is no icon field here. The tier decides the trophy's colour.
kind  = level | phase | completion | mythic | milestone | combo | comeback |
        streak | gag | secret
tier  = bronze < silver < gold < platinum < mythic   (frontend colours the frame)
Hidden achievements (gags and secrets) show as "???" with a teaser until earned.
"""

from dataclasses import dataclass, asdict

from . import config
from .content import ContentProvider

# (phase number, level number) -> funny badge name
LEVEL_NAMES = {
    (1, 1): "If You Say So",
    (1, 2): "Inception, But Make It If",
    (1, 3): "The Numbers Don't Lie",
    (1, 4): "AND/OR Therapy",
    (1, 5): "Big Brain Energy",
    (2, 1): "Round and Round",
    (2, 2): "Count Dracula",
    (2, 3): "Pattern Recognition Unlocked",
    (2, 4): "Star Struck",
    (2, 5): "Loop-de-Loop",
    (3, 1): "To Understand Recursion, See Badge 1",
    (3, 2): "Call Me Maybe (Again)",
    (3, 3): "Mirror, Mirror",
    (3, 4): "String Theory",
    (4, 1): "Index Zero Hero",
    (4, 2): "Where's Waldo?",
    (4, 3): "Shape Shifter",
    (4, 4): "Bigger Is Better (Usually)",
    (4, 5): "Array of Sunshine",
    (5, 1): "No Strings Attached",
    (5, 2): "Letter Counter-Strike",
    (5, 3): "Racecar Driver",
    (5, 4): "Word Wizard",
    (5, 5): "Wordsmith-ish",
    (6, 1): "Number Cruncher",
    (6, 2): "Strings & Things",
    (6, 3): "Loop Through It All",
    (6, 4): "Nesting Instinct",
    (6, 5): "Real Life Unlocked",
}

PHASE_NAMES = {
    1: "Decision Fatigue Survivor",
    2: "Groundhog Day Champion",
    3: "Stack Overflow Survivor",
    4: "Off-By-One No More",
    5: "Knot a Problem",
    6: "Final Boss Energy",
}

# Three versions of every level and phase badge
VARIANTS = [
    # suffix in code, suffix in name, tier for level, tier for phase, rule text
    ("clear", "", "bronze", "silver", "Solve every question in {where}."),
    ("nohints", ": No Hints Needed", "silver", "gold", "Clear {where} without opening a single hint."),
    ("flawless", ": Flawless", "gold", "platinum", "Get 3 stars on every question in {where}."),
]


@dataclass(frozen=True)
class Achievement:
    code: str
    name: str
    description: str
    kind: str
    tier: str
    hidden: bool = False
    tease: str = ""                 # shown instead of the description while hidden
    scope: str | None = None        # e.g. "p2_l3" or "p2" for level / phase badges

    def public_dict(self, earned: bool) -> dict:
        d = asdict(self)
        if self.hidden and not earned:
            d.update(name="???", description=self.tease)
        return d


def level_scope(phase_number: int, level_number: int) -> str:
    return f"p{phase_number}_l{level_number}"


def phase_scope(phase_number: int) -> str:
    return f"p{phase_number}"


def scoped_code(scope: str, variant: str) -> str:
    return f"{scope}_{variant}"          # e.g. p2_l3_flawless, p4_clear


GRAND_COMPLETE = "go_touch_grass"
MYTHIC = "legend_of_zero_bugs"
BUG_HUNTER = "bug_hunter"
FREEZE_USED = "ice_ice_baby"
FREEZER_FULL = "cold_storage"


def solved_code(n: int) -> str:
    return f"solved_{n}"


def streak_code(n: int) -> str:
    return f"streak_{n}"


def combo_code(n: int) -> str:
    return f"combo_{n}"


def comeback_code(n: int) -> str:
    return f"comeback_{n}"


SOLVED_NAMES = {1: "Hello, World!", 10: "Getting the Hang of It", 25: "Quarter Pounder",
                50: "Half-Century", 100: "Triple Digits Club", 200: "Basically a Senior Dev"}
STREAK_NAMES = {3: "Habit Forming", 7: "One Whole Week!", 14: "Fortnight Fighter",
                30: "Monthly Subscriber", 60: "Can't Stop, Won't Stop", 100: "Streak Freak"}
COMBO_NAMES = {3: "Hat Trick", 5: "On Fire", 10: "Are You Even Human?", 25: "Cheat Codes Suspected"}
COMEBACK_NAMES = {5: "Never Gonna Give You Up", 10: "Cue the Rocky Theme"}

GAGS = [
    Achievement("gag_scenic_route", "Scenic Route", "Spent over 30 minutes on one question. Enjoyed the view?", "gag", "bronze", True, "Some journeys take longer than others..."),
    Achievement("gag_speedrun", "Suspiciously Fast", "Solved a question within 20 seconds of opening it. We're watching you.", "gag", "bronze", True, "Blink and you'll miss it."),
    Achievement("gag_stubborn", "Stubborn Coder", "Failed the same question 5 times in a row. Refusing to quit, or refusing to read the error?", "gag", "bronze", True, "If at first you don't succeed..."),
    Achievement("gag_infinite_loop", "To Infinity...", "Your code timed out 3 times. The loop never ends.", "gag", "bronze", True, "Are we there yet?"),
    Achievement("gag_comeback", "It Worked Yesterday", "Solved a question a day or more after first opening it.", "gag", "bronze", True, "Sleep on it."),
    Achievement("gag_night_owl", "Night Owl", "Solved a question between midnight and 4 AM. Go to bed.", "gag", "bronze", True, "The bugs come out at night."),
    Achievement("gag_hint_hoarder", "Hint Hoarder", "Used every hint on one question. Py is flattered.", "gag", "bronze", True, "Just one more hint..."),
]

SECRETS = [
    Achievement("secret_42", "The Answer to Everything", "Solved your 42nd question.", "secret", "silver", True, "Don't panic."),
    Achievement("secret_early_bird", "Early Bird", "Solved a question between 5 and 7 AM.", "secret", "silver", True, "Who's up this early?"),
    Achievement("secret_weekend_warrior", "Weekend Warrior", "Solved 10 questions on a Saturday or Sunday.", "secret", "silver", True, "Rest days are for other people."),
    Achievement("secret_marathon", "Marathon Mode", "Solved 20 questions in one day.", "secret", "gold", True, "Pace yourself... or don't."),
]


def build_catalog(content: ContentProvider) -> dict[str, Achievement]:
    items: list[Achievement] = []
    phase_numbers = {p["id"]: p.get("number", p["id"]) for p in content.phases()}
    phase_titles = {p["id"]: p["title"] for p in content.phases()}

    # --- level / category badges (only levels that have questions) -----------
    for lv in content.levels():
        if not content.challenge_ids_for_level(lv["id"]):
            continue
        ph = phase_numbers.get(lv["phase_id"], lv["phase_id"])
        scope = level_scope(ph, lv["number"])
        base = LEVEL_NAMES.get((ph, lv["number"]), lv["title"])
        where = f"Phase {ph} Level {lv['number']} ({lv['title']})"
        for variant, suffix, tier, _, rule in VARIANTS:
            items.append(Achievement(scoped_code(scope, variant), base + suffix, rule.format(where=where),
                                     "level", tier, scope=scope))

    # --- phase badges ---------------------------------------------------------
    for ph_id, title in phase_titles.items():
        if not phase_challenge_ids(content, ph_id):
            continue
        ph = phase_numbers[ph_id]
        scope = phase_scope(ph)
        base = PHASE_NAMES.get(ph, f"{title} Master")
        where = f"Phase {ph} ({title})"
        for variant, suffix, _, tier, rule in VARIANTS:
            items.append(Achievement(scoped_code(scope, variant), base + suffix, rule.format(where=where),
                                     "phase", tier, scope=scope))

    # --- completion + mythic --------------------------------------------------
    items.append(Achievement(GRAND_COMPLETE, "Go Touch Grass", "Solve every question in LogicQuest.", "completion", "platinum"))
    items.append(Achievement(MYTHIC, "The Legend of Zero Bugs",
                             "Every question solved with 3 stars and no hints: every level, phase and completion badge at its best.", "mythic", "mythic"))

    # --- milestones -----------------------------------------------------------
    for n in config.SOLVED_MILESTONES:
        items.append(Achievement(solved_code(n), SOLVED_NAMES.get(n, f"{n} Solved"),
                                 f"Solve {n} question{'s' if n > 1 else ''}.", "milestone",
                                 "bronze" if n < 50 else "silver" if n < 200 else "gold"))
    items.append(Achievement(BUG_HUNTER, "Bug Hunter", "Pass right after a failed submit.", "milestone", "bronze"))

    # --- combos and comebacks ---------------------------------------------------
    for n in config.COMBO_MILESTONES:
        items.append(Achievement(combo_code(n), COMBO_NAMES.get(n, f"{n}x Combo"),
                                 f"{n} first-try solves in a row.", "combo",
                                 "bronze" if n < 10 else "silver" if n < 25 else "gold"))
    for n in config.COMEBACK_FAILS:
        items.append(Achievement(comeback_code(n), COMEBACK_NAMES.get(n, f"Comeback x{n}"),
                                 f"Solve a question after {n}+ failed submits.",
                                 "comeback", "bronze" if n < 10 else "silver"))

    # --- streaks ----------------------------------------------------------------
    for n in config.STREAK_MILESTONES:
        tier = "bronze" if n < 14 else "silver" if n < 60 else "gold" if n < 100 else "platinum"
        items.append(Achievement(streak_code(n), STREAK_NAMES.get(n, f"{n}-Day Streak"),
                                 f"Keep a {n}-day streak.", "streak", tier))
    items.append(Achievement(FREEZE_USED, "Ice Ice Baby", "A streak freeze saved your streak.", "streak", "bronze"))
    items.append(Achievement(FREEZER_FULL, "Cold Storage",
                             f"Hold the maximum {config.STREAK_FREEZE_MAX} streak freezes at once.", "streak", "silver"))

    items.extend(GAGS)
    items.extend(SECRETS)
    return {a.code: a for a in items}


def phase_challenge_ids(content: ContentProvider, phase_id: int) -> list[int]:
    ids: list[int] = []
    for lv in content.levels():
        if lv["phase_id"] == phase_id:
            ids.extend(content.challenge_ids_for_level(lv["id"]))
    return ids
