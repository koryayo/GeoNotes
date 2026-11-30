#!/usr/bin/env python3
"""Mirror the authoritative version under .typst_packages into publish targets."""
from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
VERSIONS = ROOT / ".typst_packages" / "local" / "geonotes"
CURRENT = ROOT / ".typst_packages" / "CURRENT"


def package_source(version: str | None) -> tuple[str, Path]:
    selected = version or CURRENT.read_text(encoding="utf-8").strip()
    source = VERSIONS / selected
    manifest = source / "typst.toml"
    if not manifest.is_file():
        raise SystemExit(f"Package version not found: {source}")
    match = re.search(r'(?m)^version\s*=\s*"([^"]+)"', manifest.read_text(encoding="utf-8"))
    if not match or match.group(1) != selected:
        raise SystemExit(f"Version mismatch: {manifest} must declare {selected}")
    return selected, source


def files_under(source: Path) -> list[Path]:
    return sorted(p for p in source.rglob("*") if p.is_file() and p.name != ".DS_Store")


def destinations(source: Path, target: Path) -> list[tuple[Path, Path]]:
    return [(p, target / p.relative_to(source)) for p in files_under(source)]


def sync_or_check(label: str, source: Path, target: Path, check: bool) -> bool:
    pairs = destinations(source, target)
    mismatches = [dst for src, dst in pairs if not dst.is_file() or src.read_bytes() != dst.read_bytes()]
    if check:
        if mismatches:
            for path in mismatches:
                print(f"OUT OF SYNC {label}: {path.relative_to(ROOT) if path.is_relative_to(ROOT) else path}")
            return False
        print(f"In sync: {label}")
        return True
    for src, dst in pairs:
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
    print(f"Synced {len(pairs)} package files to {label}")
    return True


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", help="version folder to use (defaults to .typst_packages/CURRENT)")
    parser.add_argument("--project", type=Path, help="also sync into this Oleafly project's typst-packages folder")
    parser.add_argument("--check", action="store_true", help="check mirrors without changing files")
    args = parser.parse_args()

    version, source = package_source(args.version)
    ok = sync_or_check("repository root", source, ROOT, args.check)
    if args.project:
        project = args.project.expanduser().resolve()
        if not project.is_dir():
            raise SystemExit(f"Oleafly project directory not found: {project}")
        target = project / "typst-packages" / "local" / "geonotes" / version
        ok = sync_or_check(f"Oleafly project {project}", source, target, args.check) and ok
    if args.check and not ok:
        print("Run: python3 scripts/sync_typst_package.py", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
