# AI Tutor: file structure

`+` = new file. Nothing existing is changed (main.py / submissions.py edits come later, see STEPS.md).

```
logicquest/
├── backend/
│   ├── .env.example                  + GEMINI_API_KEY= (copy to .env, never commit .env)
│   ├── requirements-ai.txt           + google-genai, python-dotenv
│   ├── app/ai_tutor/                 + the whole feature lives here
│   │   ├── __init__.py               + public API: router, hints_used(), get_tutor()
│   │   ├── config.py                 + model, limits, reads the key from .env
│   │   ├── llm.py                    + GeminiClient (google-genai) + FakeLLM for tests
│   │   ├── prompts.py                + Py's personality and every prompt (hint 1/2/3, teach, error, chat)
│   │   ├── service.py                + hint counting, rate limit, no-solution trimming
│   │   ├── content.py                + reads the challenge text (hard-coded list now, database later)
│   │   └── router.py                 + the /ai-tutor endpoints
│   ├── scripts/try_ai_tutor.py       + checks your key works, no server needed
│   └── tests/test_ai_tutor.py        + 12 tests (fake AI, no key needed)
├── frontend/src/
│   ├── types/ai-tutor.ts             + response shapes
│   ├── lib/ai-tutor-api.ts           + calls to our backend (no key in the browser)
│   ├── hooks/useAiTutor.ts           + hints, teach me, explain error state
│   ├── components/tutor/             + PyHintPanel, TutorChat, TutorText
│   ├── features/ai-tutor/index.ts    + one import for everything
│   └── app/tutor-demo/page.tsx       + try-it page (delete once the question page uses the panel)
└── docs/ai-tutor/                    + AI_TUTOR.md, FILE_STRUCTURE.md
```
