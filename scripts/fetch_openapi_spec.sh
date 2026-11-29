#!/usr/bin/env bash
# Rebuilds openapi/hermes-agent.openapi.json from a hermes-agent commit,
# branch or tag (default: main): installs that Hermes into a throwaway
# virtualenv from the uv.lock it ships and dumps the dashboard's FastAPI
# schema in-process, with a throwaway HERMES_HOME.
#
# The spec's info.version is the Hermes release version as semver (0.23.5),
# taken from the vMAJOR.MINOR.PATCH tag that points at the commit; openapi/
# HERMES_VERSION carries the same value and openapi/HERMES_REF the commit it
# was built from. Regenerate the client afterwards
# (scripts/generate_hermes_api_client.sh), which derives its version from it.
#
#   scripts/fetch_openapi_spec.sh [ref]
#
# Requires: gh (authenticated), git, curl and uv.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REF="${1:-main}"
REPO="NousResearch/hermes-agent"
OUT="$ROOT_DIR/openapi/hermes-agent.openapi.json"
VERSION_OUT="$ROOT_DIR/openapi/HERMES_VERSION"
# An explicit template under $TMPDIR: macOS's `mktemp -t` ignores it and puts
# the tree in the system temp dir, out of reach of the guard below and of a
# caller that set TMPDIR.
TMP_BASE="${TMPDIR:-/tmp}"
WORK="$(mktemp -d "${TMP_BASE%/}/hermes-openapi.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
# shellcheck source=profile-names.sh
source "$ROOT_DIR/scripts/profile-names.sh"
# Hermes runs expandvars and expanduser on HERMES_HOME: a TMPDIR that resolves
# to a name with a `$` or `~` in it would send the writes somewhere else.
WORK_CANON="$(canonical_resolved_path "$WORK")" || {
  echo "refusing: $WORK is not a canonical absolute path once resolved (no //, ., .., ~, \$ or backtick)" >&2
  exit 3
}

SHA="$(gh api "repos/$REPO/commits/$REF" --jq .sha)"
echo "==> $REPO@$SHA"

# The release tag that points at this commit, as a bare semver. Hermes only
# carries a real version in its git tags (pyproject.toml says 0.0.0), so a
# commit with no vX.Y.Z tag has no semver to record and is refused rather
# than given an invented one.
VERSION=""
if [[ "$REF" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
  VERSION="${BASH_REMATCH[1]}"
else
  while read -r sha ref; do
    [[ "$sha" == "$SHA" ]] || continue
    case "$ref" in
      refs/tags/v[0-9]*'^{}')
        VERSION="${ref#refs/tags/v}"
        VERSION="${VERSION%'^{}'}"
        ;;
    esac
  done < <(git ls-remote --tags "https://github.com/$REPO")
fi
if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "refusing: no vMAJOR.MINOR.PATCH release tag points at $SHA, so there is no semver to record" >&2
  exit 5
fi
echo "==> hermes-agent $VERSION"

mkdir -p "$WORK/src" "$WORK/home"
curl -fsSL --retry 3 --retry-all-errors "https://codeload.github.com/$REPO/tar.gz/$SHA" |
  tar xz -C "$WORK/src" --strip-components=1

echo "==> Installing Hermes into a throwaway virtualenv"
"$ROOT_DIR/scripts/install-hermes-venv.sh" "$WORK/src" "$WORK/venv"

echo "==> Dumping the schema"
(cd "$WORK" && HERMES_HOME="$WORK_CANON/home" "$WORK/venv/bin/python" -I -c '
import json, sys
import hermes_cli.web_server as ws
spec = ws.app.openapi()
spec["info"]["version"] = sys.argv[2]
with open(sys.argv[1], "w") as f:
    json.dump(spec, f, indent=2)
' "$OUT.tmp" "$VERSION")
mv "$OUT.tmp" "$OUT"
echo "$SHA" >"$ROOT_DIR/openapi/HERMES_REF"
echo "$VERSION" >"$VERSION_OUT"
echo "==> Wrote openapi/hermes-agent.openapi.json, openapi/HERMES_REF ($SHA) and openapi/HERMES_VERSION ($VERSION)"
