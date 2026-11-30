#!/usr/bin/env python3
"""Sync the user's authoritative package into the versioned repo and publish mirrors."""
from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO_PACKAGES = ROOT / ".typst_packages"
REPO_VERSIONS = REPO_PACKAGES / "local" / "geonotes"
REPO_CURRENT = REPO_PACKAGES / "CURRENT"
HOME_PACKAGES = Path.home() / ".typst_packages"
HOME_VERSIONS = HOME_PACKAGES / "local" / "geonotes"
HOME_CURRENT = HOME_PACKAGES / "CURRENT"


def package_source(version: str | None) -> tuple[str, Path, bool]:
    marker = HOME_CURRENT if HOME_CURRENT.is_file() else REPO_CURRENT
    selected = version or marker.read_text(encoding="utf-8").strip()
    home_source = HOME_VERSIONS / selected
    repo_source = REPO_VERSIONS / selected
    use_home = home_source.is_dir()
    source = home_source if use_home else repo_source
    manifest = source / "typst.toml"
    if not manifest.is_file():
        raise SystemExit(f"Package version not found: {source}")
    match = re.search(r'(?m)^version\s*=\s*"([^"]+)"', manifest.read_text(encoding="utf-8"))
    if not match or match.group(1) != selected:
        raise SystemExit(f"Version mismatch: {manifest} must declare {selected}")
    return selected, source, use_home


def files_under(source: Path) -> list[Path]:
    return sorted(p for p in source.rglob("*") if p.is_file() and p.name != ".DS_Store")


def sync_or_check(label: str, source: Path, target: Path, check: bool) -> bool:
    pairs = [(p, target / p.relative_to(source)) for p in files_under(source)]
    mismatches = [dst for src, dst in pairs if not dst.is_file() or src.read_bytes() != dst.read_bytes()]
    if check:
        if mismatches:
            for path in mismatches:
                print(f"OUT OF SYNC {label}: {path}")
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
    parser.add_argument("--version", help="version folder to use (defaults to ~/.typst_packages/CURRENT)")
    parser.add_argument("--project", type=Path, help="also sync into this Oleafly project's typst-packages folder")
    parser.add_argument("--check", action="store_true", help="check mirrors without changing files")
    args = parser.parse_args()

    version, source, use_home = package_source(args.version)
    ok = True
    repo_source = REPO_VERSIONS / version

    if use_home:
        if args.check:
            if not args.version and REPO_CURRENT.is_file() and REPO_CURRENT.read_text(encoding="utf-8").strip() != version:
                print("OUT OF SYNC: repository .typst_packages/CURRENT differs from ~/.typst_packages/CURRENT")
                ok = False
            ok = sync_or_check("repository version snapshot", source, repo_source, True) and ok
        else:
            if not args.version and HOME_CURRENT.is_file():
                REPO_CURRENT.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(HOME_CURRENT, REPO_CURRENT)
            sync_or_check("repository version snapshot", source, repo_source, False)
    else:
        source = repo_source

    ok = sync_or_check("repository publish mirror", source, ROOT, args.check) and ok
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
