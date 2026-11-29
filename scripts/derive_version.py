#!/usr/bin/env python3
"""Sets pubspec.yaml's version from the Hermes release the client is for.

The package version tracks the backend it was generated from: Hermes 0.23.5's
first generated client is 0.23.5+1, and a regeneration that brings the same
Hermes version (a patch-script fix, say) keeps that version. A different
Hermes version starts again at +1.

Deterministic on purpose: the same openapi/ and pubspec give the same version,
so the regenerate-and-diff check in CI cannot fail on a bump.

usage: derive_version.py <pubspec.yaml> <hermes-version>
"""

import re
import sys
from pathlib import Path

SEMVER = re.compile(r"^[0-9]+\.[0-9]+\.[0-9]+$")


def main() -> int:
    if len(sys.argv) != 3:
        print(f"usage: {sys.argv[0]} <pubspec.yaml> <hermes-version>", file=sys.stderr)
        return 1
    pubspec, hermes = Path(sys.argv[1]), sys.argv[2]
    if not SEMVER.match(hermes):
        print(f"{pubspec}: expected a bare semver Hermes version, got {hermes!r}",
              file=sys.stderr)
        return 2

    text = pubspec.read_text()
    match = re.search(r"^version:[ \t]*(\S+)[ \t]*$", text, re.MULTILINE)
    if match is None:
        print(f"{pubspec}: no version line", file=sys.stderr)
        return 2
    current = match.group(1)

    core, _, build = current.partition("+")
    version = current if core == hermes and build else f"{hermes}+1"
    if version != current:
        text = text[:match.start(1)] + version + text[match.end(1):]
        pubspec.write_text(text)
        print(f"{pubspec}: {current} -> {version}")
    else:
        print(f"{pubspec}: {version} (unchanged)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
