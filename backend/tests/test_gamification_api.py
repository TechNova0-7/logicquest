from fastapi.testclient import TestClient

from app.gamification import set_engine
from app.gamification.content import default_content
from app.gamification.engine import GamificationEngine
from app.gamification.store import InMemoryStore
from app.main import app

client = TestClient(app)


def setup_function():
    set_engine(GamificationEngine(InMemoryStore(), default_content()))


def test_catalog_endpoint():
    data = client.get("/gamification/achievements").json()
    # today's hard-coded backend data has only Level 1 of Phase 1 (10 questions)
    assert any(a["code"] == "p1_l1_clear" and a["name"] == "If You Say So" for a in data)


def test_submit_result_open_and_profile():
    assert client.post("/gamification/users/stu1/challenges/1001/open").status_code == 200
    r = client.post("/gamification/users/stu1/submission-result",
                    json={"challenge_id": 1001, "passed": True, "client_time": "2026-12-07T21:15:00+05:30"}).json()
    assert r["first_solve"] and r["stars"] == 3 and r["xp_gained"] == 15
    assert any(a["code"] == "solved_1" for a in r["new_achievements"])

    profile = client.get("/gamification/users/stu1/profile").json()
    assert profile["total_xp"] == 15 and profile["solved"] == 1

    progress = client.get("/gamification/users/stu1/progress").json()
    assert progress == [{"challenge_id": 1001, "solved": True, "stars": 3, "attempts": 1,
                         "failed_attempts": 0, "xp_earned": 15}]

    ach = client.get("/gamification/users/stu1/achievements").json()
    assert next(a for a in ach if a["code"] == "solved_1")["earned"] is True


def test_submissions_hook_passes_rewards():
    from app.grading import set_executor, set_test_case_source
    set_test_case_source(lambda challenge_id: [])          # no test cases: "ran without errors" = pass
    set_executor(lambda code, timeout_seconds: {
        "status": "success", "stdout": "ok\n", "stderr": "", "execution_time_ms": 1, "exit_code": 0})
    r = client.post("/submissions", json={"challenge_id": 1001, "code": "print('ok')", "user_id": "stu2"}).json()
    assert r["passed"] is True and r["rewards"]["xp_gained"] == 15
    # without user_id nothing changes for anonymous runs
    r = client.post("/submissions", json={"challenge_id": 1002, "code": "print('ok')"}).json()
    assert "rewards" not in r
    set_executor(None)
    set_test_case_source(None)


def test_map_and_unlocked_endpoints():
    m = client.get("/gamification/users/stu3/map").json()
    assert m[0]["unlocked"] is True and m[0]["nodes"][0]["status"] == "current"
    assert client.get("/gamification/users/stu3/challenges/1001/unlocked").json()["unlocked"] is True
    assert client.get("/gamification/users/stu3/challenges/1002/unlocked").json()["unlocked"] is False
