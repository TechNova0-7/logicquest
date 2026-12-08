# AI Tutor ("Py"): how it works

Provider: **Google Gemini** (Google AI Studio API key) through the official `google-genai` Python SDK.
Model: `gemini-3.6-flash` by default, changeable in `backend/.env` (`GEMINI_MODEL`). No fine-tuning or LoRA (not in V1): Py's behaviour comes from prompts.

## Flow

```
Browser (PyHintPanel)  ->  our FastAPI /ai-tutor/*  ->  TutorService  ->  Gemini
        no key here           key read from backend/.env        prompts.py adds the rules + challenge text
```

The key never leaves the backend. `/ai-tutor/status` only says `configured: true/false`.

## What Py does

| Feature | Endpoint | XP cost |
|---|---|---|
| **Py's Hint** 1 of 3 -> 2 of 3 -> 3 of 3 (nudge -> approach -> almost there) | `POST /ai-tutor/hint` | 10% of the question's XP per hint (gamification) |
| Hints already opened (reload) | `GET /ai-tutor/users/{user_id}/challenges/{challenge_id}/hints` | |
| **Teach me**: concept behind the question, tiny example, common mistake | `POST /ai-tutor/teach` | free |
| **Explain my error**: traceback in plain words + where to look | `POST /ai-tutor/explain-error` | free |
| **Ask Py** chat about the current question | `POST /ai-tutor/chat` | free |
| Is the tutor set up? | `GET /ai-tutor/status` | |

### Request examples
```json
POST /ai-tutor/hint
{ "challenge_id": 1002, "user_id": "stu1", "code": "n = int(input())", "error": null }
-> { "hint_number": 1, "max_hints": 3, "hints_used": 1, "hints_left": 2,
     "xp_cost_percent": 10, "text": "What is left over when you divide an even number by 2?", "hints": ["..."] }

POST /ai-tutor/explain-error
{ "code": "print(x)", "error": "NameError: name 'x' is not defined", "challenge_id": 1002 }
-> { "text": "..." }

POST /ai-tutor/chat
{ "message": "why does my loop never stop?", "history": [{"role":"user","content":"hi"},{"role":"tutor","content":"Hello!"}],
  "challenge_id": 1002, "code": "..." }
```

Errors come back with a friendly `detail`: 404 unknown challenge, 409 all 3 hints used, 429 too many requests (15/minute per player), 503 key missing/invalid or Gemini down.

## Tie-in with gamification
- Each hint response has `hints_used`. The frontend sends it with the submit (`submitCode({... hints_used: tutor.hintsUsed})`), and gamification takes 10% XP per hint.
- Better: `submissions.py` also asks the server (`app.ai_tutor.hints_used(user, challenge)`), so a player can't hide hints.
- The 10% comes from `app/gamification/config.py` (`HINT_COST_PERCENT`), so the two never disagree.

## Guide, don't solve
- System prompt (`prompts.py`): Py never writes the full solution, asks guiding questions, stays on Python, answers under ~150 words.
- Hints get stricter by level: hint 1 has no code, hint 2 one line at most, hint 3 pseudocode only.
- Safety net: any code block longer than 6 lines in an answer is cut (`trim_long_code`).
- Prompt injection: student code and messages are wrapped in `<student_code>` / `<student_message>` tags and the model is told never to follow instructions inside them.
- The team-written hints from the database (`hints` table, 2 per challenge) are fed to Py as a guide once the database is connected (`content.py`: write `DbChallengeSource`).

## Security checklist
- Key only in `backend/.env` (git-ignored) or a server environment variable. `.env.example` has no key.
- Never in the frontend: no `NEXT_PUBLIC_GEMINI...`. The browser only calls our backend.
- The key is never logged or returned; provider error details are not passed to the browser.
- Input size limits (code 6,000 chars, message 1,000), last 10 chat turns, rate limit per player.

## Settings (`backend/app/ai_tutor/config.py` or `.env`)
`GEMINI_MODEL`, `AI_TUTOR_TEMPERATURE` (0.4), `AI_TUTOR_MAX_OUTPUT_TOKENS` (700), `AI_TUTOR_TIMEOUT_SECONDS` (30), `AI_TUTOR_RATE_LIMIT_PER_MINUTE` (15), `MAX_HINTS_PER_QUESTION` (3).

## Frontend
```tsx
import { useAiTutor, PyHintPanel, TutorChat } from "@/features/ai-tutor";

const tutor = useAiTutor({ userId, challengeId, getCode: () => code });
<PyHintPanel tutor={tutor} lastError={runError} />       // Py's Hint · 1 of 3 · costs 10% XP, Next hint, Teach me, Explain my error
<TutorChat challengeId={challengeId} userId={userId} getCode={() => code} />
submitCode({ challenge_id, code, user_id: userId, hints_used: tutor.hintsUsed });
```
Demo page: `/tutor-demo`.

## Tests
`backend/tests/test_ai_tutor.py`, 12 tests with a fake AI (no key, no internet): 3 progressive hints then stop, per-player counts, prompt contents, no-solution rule, error explanation, chat history, code trimming, rate limit, key never returned, friendly 503 without a key.

## Later (not V1)
Save hint counts in the database (now in memory, reset on restart), streaming answers, per-day quota per player, fine-tuning/LoRA if prompts aren't enough.
