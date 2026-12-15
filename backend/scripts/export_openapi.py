# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
"""Write the FastAPI OpenAPI schema to the repository root for frontend type generation."""

import json
from pathlib import Path

from app.main import app

target = Path(__file__).resolve().parents[2] / "openapi.json"
target.write_text(json.dumps(app.openapi(), indent=2, ensure_ascii=False) + "\n")
