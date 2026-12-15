#!/usr/bin/env python3
"""Remove superseded AmneziaWG APKs from a staged GitHub Pages site."""

import hashlib
import json
import re
import sys
from pathlib import Path


PACKAGES = {"amneziawg-tools", "kmod-amneziawg", "luci-proto-amneziawg", "luci-i18n-amneziawg-ru"}
# Older feeds also used release asset names, e.g. kmod-amneziawg_v25.12.0_...apk.
AWG_APK = re.compile(r"(?:" + "|".join(map(re.escape, PACKAGES)) + r")(?:-|_v)[0-9].*\.apk")


def obsolete_apks(directory: Path) -> set[Path]:
    candidates = {p for p in directory.glob("*.apk") if AWG_APK.fullmatch(p.name)}
    if len(candidates) <= len(PACKAGES):
        return set()

    metadata = json.loads((directory / "feed.json").read_text())
    if not isinstance(metadata, dict) or metadata.get("feed") != "awg" or metadata.get("format") != "apk":
        return set()
    packages = json.loads((directory / "index.json").read_text())["packages"]
    if not isinstance(packages, dict) or set(packages) != PACKAGES:
        raise ValueError("unexpected package set")
    active = {f"{name}-{version}.apk" for name, version in packages.items()}
    if not active.issubset({p.name for p in candidates}):
        raise ValueError("missing indexed APK")

    # The signed index, JSON index and current packages must belong to the
    # same publication. Never delete files based on an incomplete overlay.
    required = active | {"packages.adb", "index.json", "feed.json"}
    sums = (directory / "sha256sums.txt").read_text().splitlines()
    expected = set()
    for name in required:
        path = directory / name
        if path.is_symlink() or not path.is_file() or path.stat().st_size == 0:
            raise ValueError(f"missing or invalid {name}")
        expected.add(f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {name}")
    if set(sums) != expected:
        raise ValueError("index or APK checksums do not match")
    return {p for p in candidates if p.name not in active and p.is_file() and not p.is_symlink()}


def main(site: Path) -> None:
    removed = 0
    for manifest in site.glob("*/*/*/sha256sums.txt"):
        directory = manifest.parent
        if not (directory / "packages.adb").is_file() or directory.resolve() != directory:
            continue
        try:
            stale = obsolete_apks(directory)
        except (OSError, ValueError, KeyError, TypeError) as error:
            print(f"::warning::Skipping APK cleanup in {directory}: {error}")
            continue
        for path in stale:
            path.unlink()
        removed += len(stale)
    print(f"Removed {removed} obsolete AmneziaWG APKs")


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
