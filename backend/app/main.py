import sys
from pathlib import Path

# Make the repo root importable so "from sandbox.runner import execute_code" works
# no matter which folder uvicorn is started from.
REPO_ROOT = Path(__file__).resolve().parents[2]
if str(REPO_ROOT) not in sys.path:
    sys.path.insert(0, str(REPO_ROOT))

from fastapi import FastAPI  # noqa: E402
from fastapi.middleware.cors import CORSMiddleware  # noqa: E402

from app.api.routes import challenges, phases, levels, submissions  # noqa: E402
from app.gamification import router as gamification_router  # noqa: E402
from app.ai_tutor import router as ai_tutor_router  # noqa: E402

# Step 1: Create FastAPI application
app = FastAPI(
    title="LogicQuest API",
    description="Backend for LogicQuest",
    version="1.0.0"
)

# Step 2: Register routers
app.include_router(challenges.router)
app.include_router(phases.router)
app.include_router(levels.router)
app.include_router(submissions.router)
app.include_router(gamification_router)
app.include_router(ai_tutor_router)

# Let the Next.js dev server (localhost:3000) call this API
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],
    allow_methods=["*"],
    allow_headers=["*"],
)


# Step 3: Root endpoint
@app.get("/")
def home():
    return {"message": "Welcome to LogicQuest!"}


# Step 4: Health check
@app.get("/health")
def health_check():
    return {"status": "healthy"}
