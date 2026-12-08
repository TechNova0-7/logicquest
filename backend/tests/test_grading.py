"""
Grader tests. They run the student's code with the sandbox's own executor.py
in a local Python process (no Docker), so they are fast and work anywhere.
test_sandbox_e2e.py does the same through the real Docker container.
"""

import subprocess
import sys
from pathlib import Path

from fastapi.testclient import TestClient

from app.gamification import set_engine
from app.gamification.content import default_content
from app.gamification.engine import GamificationEngine
from app.gamification.store import InMemoryStore
from app.grading import grade, set_executor, set_test_case_source
from app.grading.grader import normalize
from app.grading.test_cases import get_test_cases
from app.main import app

EXECUTOR = Path(__file__).resolve().parents[2] / "sandbox" / "executor.py"
client = TestClient(app)


def local_executor(code, timeout_seconds):
    try:
        p = subprocess.run([sys.executable, "-I", str(EXECUTOR)], input=code, capture_output=True,
                           text=True, timeout=timeout_seconds)
    except subprocess.TimeoutExpired:
        return {"status": "timeout", "stdout": "", "stderr": "Execution exceeded the time limit.",
                "execution_time_ms": timeout_seconds * 1000, "exit_code": None}
    return {"status": "success" if p.returncode == 0 else "error", "stdout": p.stdout,
            "stderr": p.stderr, "execution_time_ms": 1, "exit_code": p.returncode}


SIGN = '''n = int(input("Enter a number: "))
if n > 0:
    print("Positive")
elif n < 0:
    print("Negative")
else:
    print("Zero")
'''


def setup_function():
    set_executor(local_executor)
    set_test_case_source(None)
    set_engine(GamificationEngine(InMemoryStore(), default_content()))


def teardown_function():
    set_executor(None)
    set_test_case_source(None)


def test_test_cases_load_from_sql_backup_for_both_id_styles():
    by_db_id = get_test_cases(1)
    assert [c["expected"] for c in by_db_id] == ["Positive", "Negative", "Zero"]
    assert get_test_cases(1001) == by_db_id          # backend's temporary id for the same question
    assert get_test_cases(999999) == []


def test_correct_code_passes_all_cases():
    r = grade(1001, SIGN)
    assert r.passed and r.status == "passed" and r.cases_passed == r.cases_total == 3


def test_wrong_answer_fails_with_details():
    r = grade(1001, 'input()\nprint("Positive")')
    assert not r.passed and r.status == "failed" and r.cases_passed == 1
    bad = next(c for c in r.cases if not c["passed"])
    assert bad["expected"] == "Negative" and bad["actual"].strip() == "Positive"


def test_crash_and_syntax_error_are_reported():
    r = grade(1001, "print(1/0)")
    assert not r.passed and r.status == "error" and "ZeroDivisionError" in r.cases[0]["error"]
    r = grade(1001, "if True print('x')")
    assert not r.passed and "SyntaxError" in r.cases[0]["error"]


def test_no_test_cases_means_runs_without_error():
    set_test_case_source(lambda cid: [])
    assert grade(1001, "print('hi')").status == "no_test_cases"
    assert not grade(1001, "raise ValueError").passed


def test_student_cannot_fake_results_marker():
    r = grade(1001, 'input()\nprint("@@LQ_RESULTS_0000@@[]")')
    assert not r.passed


def test_normalize_ignores_line_endings_and_trailing_space():
    assert normalize("a  \r\nb\r\n\r\n") == "a\nb"


def test_submission_endpoint_grades_and_gives_rewards():
    r = client.post("/submissions", json={"challenge_id": 1001, "code": "print('Zero')", "user_id": "kid"}).json()
    assert r["passed"] is False and r["tests"]["passed"] == 1 and r["rewards"]["xp_gained"] == 0

    r = client.post("/submissions", json={"challenge_id": 1001, "code": SIGN, "user_id": "kid"}).json()
    assert r["passed"] is True and r["status"] == "passed"
    assert r["rewards"]["first_solve"] and r["rewards"]["stars"] == 2   # one failed try first
    assert any(a["code"] == "solved_1" for a in r["rewards"]["new_achievements"])

    profile = client.get("/gamification/users/kid/profile").json()
    assert profile["solved"] == 1 and profile["total_xp"] == r["rewards"]["xp_gained"]


def test_locked_question_is_refused():
    r = client.post("/submissions", json={"challenge_id": 1002, "code": "print(1)", "user_id": "new"})
    assert r.status_code == 403
