"""Rebuild an original Blender asset without relying on a live MCP connection.

Usage: python tools/blender_background_build.py assets/blender/EternalGuardian/build_guardian.py
Set BLENDER to the local blender executable; otherwise 'blender' must be on PATH.
"""
from pathlib import Path
import os
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
script = (ROOT / sys.argv[1]).resolve()
if not script.is_relative_to(ROOT):
    raise SystemExit("Asset script must be inside this project")
source = script.read_text(encoding="utf-8").replace("__PROJECT_ROOT__", str(ROOT))
with tempfile.TemporaryDirectory() as tmp:
    resolved = Path(tmp) / "build_resolved.py"
    resolved.write_text(source, encoding="utf-8")
    subprocess.run(
        [os.environ.get("BLENDER", "blender"), "--background", "--python", str(resolved)],
        check=True,
    )
