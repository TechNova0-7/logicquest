"""
Level unlocking: which levels and questions a player can open.

Rules (numbers in config.py):
- Phase 1 Level 1 is always open.
- The next level opens after LEVEL_UNLOCK_SOLVES questions are solved in the
  level before it (levels run in order through all phases: P1L1 ... P1L5, P2L1 ...).
- With PHASE_UNLOCK_NEEDS_FULL_CLEAR, the first level of a new phase also
  needs every question of the previous phase solved.
- With QUESTIONS_UNLOCK_IN_ORDER, inside an open level question N opens after
  question N-1 is solved. Solved questions always stay open.
"""

from . import config
from .content import ContentProvider


def ordered_levels(content: ContentProvider) -> list[dict]:
    """Levels that have questions, in play order, each with its phase number."""
    phase_order = {p["id"]: p.get("number", p["id"]) for p in content.phases()}
    phase_title = {p["id"]: p["title"] for p in content.phases()}
    out = []
    for lv in content.levels():
        ids = content.challenge_ids_for_level(lv["id"])
        if not ids:
            continue
        out.append({**lv,
                    "phase_number": phase_order.get(lv["phase_id"], lv["phase_id"]),
                    "phase_title": phase_title.get(lv["phase_id"], ""),
                    "challenge_ids": list(ids)})
    out.sort(key=lambda lv: (lv["phase_number"], lv["number"]))
    return out


def build_map(content: ContentProvider, solved: set[int], stars: dict[int, int]) -> list[dict]:
    """The world map: every level with unlocked/locked and every question's status."""
    result: list[dict] = []
    prev: dict | None = None
    phase_all_solved: dict[int, bool] = {}

    for lv in ordered_levels(content):
        ids = lv["challenge_ids"]
        done = sum(1 for c in ids if c in solved)
        ph = lv["phase_number"]
        phase_all_solved[ph] = phase_all_solved.get(ph, True) and done == len(ids)

        if prev is None:
            unlocked = True
        else:
            unlocked = prev["unlocked"] and prev["solved"] >= prev["solve_to_unlock_next"]
            if ph != prev["phase_number"] and config.PHASE_UNLOCK_NEEDS_FULL_CLEAR:
                unlocked = unlocked and phase_all_solved.get(prev["phase_number"], False)
        # a level where something is already solved stays open, even if rules change later
        unlocked = unlocked or done > 0

        nodes = []
        current_given = False
        for order, cid in enumerate(ids, start=1):
            if cid in solved:
                status = "done"
            elif not unlocked:
                status = "locked"
            elif not config.QUESTIONS_UNLOCK_IN_ORDER:
                status = "current"
            elif not current_given:
                status = "current"
                current_given = True
            else:
                status = "locked"
            nodes.append({"challenge_id": cid, "order": order, "status": status,
                          "stars": stars.get(cid, 0)})

        need = min(config.LEVEL_UNLOCK_SOLVES, len(ids))
        entry = {
            "level_id": lv["id"],
            "phase_id": lv["phase_id"],
            "phase_number": ph,
            "phase_title": lv["phase_title"],
            "number": lv["number"],
            "title": lv["title"],
            "unlocked": unlocked,
            "solved": done,
            "total": len(ids),
            "solve_to_unlock_next": need,
            "remaining_to_unlock_next": max(0, need - done),
            "stars": sum(stars.get(c, 0) for c in ids),
            "max_stars": 3 * len(ids),
            "nodes": nodes,
        }
        result.append(entry)
        prev = entry
    return result


def is_challenge_open(map_levels: list[dict], challenge_id: int) -> bool:
    for lv in map_levels:
        for n in lv["nodes"]:
            if n["challenge_id"] == challenge_id:
                return n["status"] != "locked"
    return False
