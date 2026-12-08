"""
End to end through the REAL Docker sandbox: submit -> container -> grade -> rewards.
Skipped automatically when Docker or the logicquest-python-runner:dev image is missing.
"""

import shutil
import subprocess

import pytest
from fastapi.testclient import TestClient

from app.gamification import set_engine
from app.gamification.content import default_content
from app.gamification.engine import GamificationEngine
from app.gamification.store import InMemoryStore
from app.grading import set_executor, set_test_case_source
from app.main import app


def _image_ready() -> bool:
    if not shutil.which("docker"):
        return False
    r = subprocess.run(["docker", "image", "inspect", "logicquest-python-runner:dev"],
                       capture_output=True, timeout=20)
    return r.returncode == 0


pytestmark = pytest.mark.skipif(not _image_ready(), reason="Docker image logicquest-python-runner:dev not available")

client = TestClient(app)

SIGN = 'n = int(input("Enter a number: "))\nprint("Positive" if n > 0 else "Negative" if n < 0 else "Zero")\n'


def setup_function():
    set_executor(None)              # the real sandbox.runner.execute_code
    set_test_case_source(None)      # test cases from database/logicquest_backup.sql
    set_engine(GamificationEngine(InMemoryStore(), default_content()))


def test_wrong_then_right_answer_in_docker():
    r = client.post("/submissions", json={"challenge_id": 1001, "code": "print('Positive')", "user_id": "e2e"}).json()
    assert r["passed"] is False and r["execution_result"]["status"] == "success"
    assert r["tests"]["passed"] == 1 and r["rewards"]["xp_gained"] == 0

    r = client.post("/submissions", json={"challenge_id": 1001, "code": SIGN, "user_id": "e2e"}).json()
    assert r["passed"] is True, r
    assert r["rewards"]["first_solve"] and r["rewards"]["stars"] == 2 and r["rewards"]["xp_gained"] > 0


def test_endless_loop_is_stopped_in_docker():
    r = client.post("/submissions", json={"challenge_id": 1001, "code": "while True: pass", "user_id": "loop"}).json()
    assert r["passed"] is False and r["status"] in ("timeout", "error")
