"""Local FEED IT checks. Reports missing tools honestly; never edits the place."""
from __future__ import annotations

import json
import pathlib
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).resolve().parents[1]
PLACE = ROOT / "FEED_IT.rbxlx"
CHECKS: list[tuple[str, str, str]] = []


def record(name: str, status: str, detail: str) -> None:
    CHECKS.append((name, status, detail))
    print(f"{status:11} {name}: {detail}")


def mapped_scripts(node: dict, names: tuple[str, ...] = ()):
    for name, child in node.items():
        if name.startswith("$") or not isinstance(child, dict):
            continue
        path = (*names, name)
        if "$path" in child:
            yield path, ROOT / child["$path"]
        yield from mapped_scripts(child, path)


def saved_scripts():
    root = ET.parse(PLACE).getroot()
    found: dict[tuple[str, ...], list[str]] = {}

    def walk(item: ET.Element, parents: tuple[str, ...]) -> None:
        props = item.find("Properties")
        name = None
        source = None
        if props is not None:
            for prop in props:
                if prop.attrib.get("name") == "Name":
                    name = prop.text
                elif prop.attrib.get("name") == "Source":
                    source = prop.text or ""
        path = (*parents, name) if name else parents
        if source is not None:
            found.setdefault(path, []).append(source)
        for child in item.findall("Item"):
            walk(child, path)

    for item in root.findall("Item"):
        walk(item, ())
    return found


def normalized(value: str) -> str:
    return value.replace("\r\n", "\n").replace("\r", "\n").rstrip("\n")


def main() -> int:
    try:
        config = json.loads((ROOT / "default.project.json").read_text(encoding="utf-8"))
        assert config["tree"]["$className"] == "DataModel"
        scripts = list(mapped_scripts(config["tree"]))
        assert scripts, "No mapped scripts"
        assert len({path for path, _ in scripts}) == len(scripts), "Duplicate mapped paths"
        missing = [str(file.relative_to(ROOT)) for _, file in scripts if not file.is_file()]
        assert not missing, f"Missing files: {', '.join(missing)}"
        record("Project mapping", "PASS", f"{len(scripts)} mapped scripts exist; JSON parses")
    except (OSError, ValueError, AssertionError, KeyError, TypeError) as exc:
        record("Project mapping", "FAIL", str(exc))
        scripts = []

    if PLACE.is_file() and scripts:
        try:
            saved = saved_scripts()
            drift = []
            for path, file in scripts:
                copies = saved.get(path, [])
                if len(copies) != 1 or normalized(copies[0]) != normalized(file.read_text(encoding="utf-8-sig")):
                    drift.append("/".join(path))
            if drift:
                record("Saved place source", "FAIL", "Missing or different: " + ", ".join(drift))
            else:
                record("Saved place source", "PASS", f"all {len(scripts)} mapped sources match FEED_IT.rbxlx")
        except (ET.ParseError, OSError) as exc:
            record("Saved place source", "FAIL", str(exc))
    else:
        record("Saved place source", "BLOCKED", "place or script mapping unavailable")

    if shutil.which("rojo"):
        with __import__("tempfile").TemporaryDirectory(prefix="feedit-rojo-") as temp:
            out = pathlib.Path(temp) / "FEED_IT_build.rbxlx"
            run = subprocess.run(["rojo", "build", str(ROOT / "default.project.json"), "-o", str(out)], capture_output=True, text=True, timeout=90)
            record("Rojo project build", "PASS" if run.returncode == 0 and out.is_file() else "FAIL", (run.stdout or run.stderr).strip()[:250])
    else:
        record("Rojo project build", "BLOCKED", "Rojo CLI not installed; saved Studio place is checked above")

    if shutil.which("selene"):
        run = subprocess.run(["selene", "src"], cwd=ROOT, capture_output=True, text=True, timeout=90)
        record("Selene lint", "PASS" if run.returncode == 0 else "FAIL", (run.stdout or run.stderr).strip()[:250] or "no diagnostics")
    else:
        record("Selene lint", "BLOCKED", "Selene not installed")

    if shutil.which("stylua"):
        run = subprocess.run(["stylua", "--check", "src"], cwd=ROOT, capture_output=True, text=True, timeout=90)
        record("StyLua format", "PASS" if run.returncode == 0 else "FAIL", (run.stdout or run.stderr).strip()[:250] or "formatted")
    else:
        record("StyLua format", "BLOCKED", "StyLua not installed")

    result_files = sorted((ROOT / "tests").glob("*results*.json"))
    valid = 0
    for file in result_files:
        try:
            raw = json.loads(file.read_text(encoding="utf-8-sig"))
            payload = raw.get("results", [{}])[0].get("result", {}).get("content", [{}])[0].get("text")
            if payload and isinstance(json.loads(payload), dict):
                valid += 1
        except (OSError, ValueError, KeyError, IndexError, TypeError):
            pass
    record("Studio gameplay tests", "BLOCKED", f"{valid} readable recorded result(s); run current Play-mode suites separately")

    report = {"checks": [{"name": name, "status": status, "detail": detail} for name, status, detail in CHECKS], "failed": sum(status == "FAIL" for _, status, _ in CHECKS)}
    report_path = ROOT / "reports" / "verification.json"
    report_path.parent.mkdir(exist_ok=True)
    report_path.write_text(json.dumps(report, indent=2), encoding="utf-8")
    return 1 if report["failed"] else 0


if __name__ == "__main__":
    sys.exit(main())
