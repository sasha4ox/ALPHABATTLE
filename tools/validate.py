#!/usr/bin/env python3
"""Rewrite Roblox module requires and run Phase 2 data validation with the Luau CLI."""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SHARED = ROOT / "src" / "shared"
TEST_FILE = ROOT / "tools" / "validate_catalog.luau"
REQUIRE_PATTERN = re.compile(r"require\(\s*script((?:\.[A-Za-z_][A-Za-z0-9_]*)+)\s*\)")


def find_luau() -> Path:
    env_path = os.environ.get("LUAU")
    candidates = []
    if env_path:
        candidates.append(Path(env_path))
    which = shutil.which("luau")
    if which:
        candidates.append(Path(which))
    temp_luau = Path(os.environ.get("TEMP", "/tmp")) / "luau-tools" / "luau.exe"
    candidates.append(temp_luau)
    candidates.append(Path("/tmp/luau-tools/luau"))
    for candidate in candidates:
        if candidate.exists():
            return candidate
    raise SystemExit("Luau CLI not found. Set LUAU to luau.exe or install the Luau toolchain.")


def rewrite_requires(source: str, file_path: Path, shared_root: Path) -> str:
    def replace(match: re.Match[str]) -> str:
        parts = match.group(1).split(".")[1:]
        if not parts or parts[0] != "Parent":
            raise SystemExit(f"Unsupported require path in {file_path}: script{match.group(1)}")
        # In Roblox, script.Parent is the folder that contains the module.
        current = file_path.parent
        index = 1
        while index < len(parts) and parts[index] == "Parent":
            current = current.parent
            index += 1
        target = current.joinpath(*parts[index:])
        relative = Path(os.path.relpath(target, file_path.parent)).as_posix()
        if not relative.startswith("."):
            relative = "./" + relative
        return f'require("{relative}")'

    rewritten = REQUIRE_PATTERN.sub(replace, source)
    if "require(script" in rewritten:
        raise SystemExit(f"Unrewritten Roblox require remains in {file_path}")
    return rewritten


def copy_shared(destination: Path) -> None:
    for source in SHARED.rglob("*.luau"):
        relative = source.relative_to(SHARED)
        target = destination / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        rewritten = rewrite_requires(source.read_text(encoding="utf-8"), source, SHARED)
        target.write_text(rewritten, encoding="utf-8")


def main() -> int:
    luau = find_luau()
    with tempfile.TemporaryDirectory(prefix="alphabattle-validate-") as temp_dir:
        temp_root = Path(temp_dir)
        copy_shared(temp_root / "shared")
        shutil.copyfile(TEST_FILE, temp_root / "validate_catalog.luau")
        completed = subprocess.run(
            [str(luau), "validate_catalog.luau"],
            cwd=temp_root,
            check=False,
            text=True,
            encoding="utf-8",
        )
        return completed.returncode


if __name__ == "__main__":
    sys.exit(main())
