
from fastapi import FastAPI
from app.api.routes import challenges, phases, levels, submissions

# Step 1: Create FastAPI application
app = FastAPI(
    title="LogicQuest API",
    description="Backend for LogicQuest",
    version="1.0.0"
)

# Step 2: Register challenge router
app.include_router(challenges.router)
app.include_router(phases.router)
app.include_router(levels.router)
app.include_router(submissions.router)

# Step 3: Root endpoint
@app.get("/")
def home():
    return {"message": "Welcome to LogicQuest!"}

# Step 4: Health check
@app.get("/health")
def health_check():
    return {"status": "healthy"}
