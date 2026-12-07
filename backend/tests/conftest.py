import sys
from pathlib import Path

# backend/ (for "app") and the repo root (for "sandbox") on the import path
BACKEND = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(BACKEND), str(BACKEND.parent)]
