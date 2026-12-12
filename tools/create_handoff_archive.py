"""Create a portable source archive with complete Git history, excluding caches.

Run from any directory: python tools/create_handoff_archive.py [output.zip]
The current checkout must be clean. The archive contains all tracked files,
FEED_IT-history.bundle, and a hash manifest.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else ROOT.parent / "FEED_IT_portable_handoff.zip"
REQUIRED = {
    "FEED_IT.rbxlx",
    "AGENTS.md",
    "CONTINUE_HERE.md",
    "HANDOFF.md",
    "MASTER_DIRECTIVE.md",
    "CURRENT_STATE.md",
    "src/ServerStorage/VillageGenerator.lua",
    "assets/blender/EternalGuardian/EternalGuardian.blend",
    "assets/blender/EternalGuardian/EternalGuardian.glb",
}


def git(*args: str) -> bytes:
    return subprocess.check_output(["git", "-C", str(ROOT), *args])


if git("status", "--porcelain").strip():
    raise SystemExit("Commit or discard local changes before packaging")

commit = git("rev-parse", "HEAD").decode().strip()
paths = [p.decode("utf-8") for p in git("ls-files", "-z").split(b"\0") if p]
missing = REQUIRED - set(paths)
if missing:
    raise SystemExit("Required project files are not tracked: " + ", ".join(sorted(missing)))

OUTPUT.parent.mkdir(parents=True, exist_ok=True)
with tempfile.TemporaryDirectory() as tmp:
    bundle = Path(tmp) / "FEED_IT-history.bundle"
    subprocess.run(["git", "-C", str(ROOT), "bundle", "create", str(bundle), "--all"], check=True)
    subprocess.run(["git", "-C", str(ROOT), "bundle", "verify", str(bundle)], check=True, capture_output=True)

    hashes = {}
    with ZipFile(OUTPUT, "w", compression=ZIP_DEFLATED, compresslevel=6) as archive:
        for relative in paths:
            source = ROOT / relative
            content = source.read_bytes()
            hashes[relative] = hashlib.sha256(content).hexdigest()
            archive.writestr(relative, content)
        archive.write(bundle, "FEED_IT-history.bundle")
        archive.writestr(
            "HANDOFF_MANIFEST.json",
            json.dumps({"commit": commit, "files": hashes}, indent=2) + "\n",
        )

with ZipFile(OUTPUT) as archive:
    bad = archive.testzip()
    if bad:
        raise SystemExit("Archive CRC verification failed: " + bad)
    names = set(archive.namelist())
    if not REQUIRED.issubset(names) or "FEED_IT-history.bundle" not in names:
        raise SystemExit("Archive is missing required content")

print(json.dumps({
    "archive": str(OUTPUT),
    "commit": commit,
    "trackedFiles": len(paths),
    "bytes": OUTPUT.stat().st_size,
    "sha256": hashlib.sha256(OUTPUT.read_bytes()).hexdigest(),
}, indent=2))
