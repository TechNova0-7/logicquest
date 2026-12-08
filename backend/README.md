# Backend

FastAPI server for LogicQuest: challenges, submissions (graded in the Docker
sandbox), gamification and the AI Tutor.

## Run it (Windows PowerShell, from the repo root)

```powershell
docker build -t logicquest-python-runner:dev .\sandbox      # once
backend\.venv\Scripts\Activate.ps1
pip install -r backend\requirements.txt -r backend\requirements-ai.txt
cd backend
python -m uvicorn app.main:app --reload
```

Open http://127.0.0.1:8000/docs and try `POST /submissions`.

## How a submission is graded

`POST /submissions` -> `app/grading` runs the code once per test case inside one
sandbox container (input fed through stdin, `input()` prompts ignored) ->
compares output with `expected_output` -> `app.gamification.on_submission()`
gives stars, XP, streak and achievements when `user_id` is sent.

Test cases are read from `database/logicquest_backup.sql` until the backend is
connected to the database. Challenges without test cases pass if they run
without errors.

## Tests

```powershell
cd backend
python -m pytest -q tests          # includes a real Docker run if the image exists
```
