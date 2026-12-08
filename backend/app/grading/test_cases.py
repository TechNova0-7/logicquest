"""
Where the grader finds a challenge's test cases.

Today: parsed once from the SQL backup (database/logicquest_backup.sql), because
the backend has no database driver yet. The backend's temporary challenge ids
(1001, 1002, ... in routes/challenges.py) are matched to the database rows by
phase, level number and question number, so both id styles work.
"""

from functools import lru_cache
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[3]
SQL_BACKUP = REPO_ROOT / "database" / "logicquest_backup.sql"

_override = None


def set_test_case_source(source) -> None:
    """source(challenge_id) -> list[dict]. Pass None to go back to the SQL backup."""
    global _override
    _override = source


def get_test_cases(challenge_id: int) -> list[dict]:
    """[{"number", "input", "expected", "hidden"}] in order; [] when none exist."""
    if _override is not None:
        return _override(challenge_id)
    db_id = _to_db_challenge_id(challenge_id)
    if db_id is None:
        return []
    return _sql_data()["test_cases"].get(db_id, [])


# ---------------------------------------------------------------- helpers

def _unescape(value: str) -> str | None:
    """Undo PostgreSQL COPY text escaping."""
    if value == r"\N":
        return None
    out, i = [], 0
    simple = {"n": "\n", "t": "\t", "r": "\r", "\\": "\\", "b": "\b", "f": "\f", "v": "\v"}
    while i < len(value):
        ch = value[i]
        if ch == "\\" and i + 1 < len(value):
            nxt = value[i + 1]
            out.append(simple.get(nxt, nxt))
            i += 2
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def _copy_rows(lines: list[str], table: str) -> list[list[str | None]]:
    rows, inside = [], False
    for line in lines:
        if not inside:
            inside = line.startswith(f"COPY public.{table} ")
            continue
        if line == "\\.":
            break
        rows.append([_unescape(v) for v in line.split("\t")])
    return rows


@lru_cache(maxsize=1)
def _sql_data() -> dict:
    if not SQL_BACKUP.exists():
        return {"test_cases": {}, "by_position": {}, "ids": set()}
    lines = SQL_BACKUP.read_text(encoding="utf-8").splitlines()

    level_pos = {int(r[0]): (int(r[1]), int(r[2])) for r in _copy_rows(lines, "levels")}  # level_id -> (phase, number)

    by_position, ids = {}, set()
    for r in _copy_rows(lines, "challenges"):
        cid, level_id, qnum = int(r[0]), int(r[1]), int(r[2])
        ids.add(cid)
        if level_id in level_pos:
            by_position[(*level_pos[level_id], qnum)] = cid

    test_cases: dict[int, list[dict]] = {}
    for r in _copy_rows(lines, "test_cases"):
        test_cases.setdefault(int(r[1]), []).append({
            "number": int(r[2]),
            "input": r[3] or "",
            "expected": r[4] or "",
            "hidden": r[5] == "t",
        })
    for cases in test_cases.values():
        cases.sort(key=lambda c: c["number"])

    return {"test_cases": test_cases, "by_position": by_position, "ids": ids}


def _to_db_challenge_id(challenge_id: int) -> int | None:
    data = _sql_data()
    try:
        from app.api.routes.challenges import challenges
    except ImportError:
        challenges = []
    backend = next((c for c in challenges if c["id"] == challenge_id), None)
    if backend is not None:
        level_id = backend["level_id"]                      # temporary ids: 101 = phase 1, level 1
        key = (level_id // 100, level_id % 100, backend["question_number"])
        return data["by_position"].get(key)
    return challenge_id if challenge_id in data["ids"] else None
