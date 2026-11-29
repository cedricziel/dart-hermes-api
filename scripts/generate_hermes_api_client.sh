#!/usr/bin/env bash
# Regenerates the Dart client from openapi/hermes-agent.openapi.json.
#
# The generator writes into a temporary directory and only the trees it owns
# (lib/, test/, doc/ plus build.yaml, analysis_options.yaml and its own
# .openapi-generator metadata) are copied back, so pubspec.yaml, README.md,
# CHANGELOG.md, LICENSE, .gitignore, example/, scripts/, openapi/ and
# .github/ are never touched.
#
# Requires: a JDK (for the openapi-generator-cli jar, run via npx) and the
# Dart SDK (`dart` on PATH) to fetch dependencies and rebuild the
# json_serializable/copy_with_extension output that gets committed alongside
# the generated client.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SPEC="$ROOT_DIR/openapi/hermes-agent.openapi.json"
CONFIG="$ROOT_DIR/scripts/dart-dio-config.yaml"
GEN_DIR="$(mktemp -d -t hermes-api-gen.XXXXXX)"
PATCHED_SPEC="$(mktemp -t hermes-agent-openapi-dart.XXXXXX.json)"
trap 'rm -rf "$GEN_DIR" "$PATCHED_SPEC"' EXIT

echo "==> Patching spec for dart-dio codegen quirks"
python3 "$ROOT_DIR/scripts/patch_openapi_for_dart.py" "$SPEC" "$PATCHED_SPEC"

echo "==> Running openapi-generator-cli (dart-dio)"
# Run from the repository root so openapitools.json pins the CLI version.
(cd "$ROOT_DIR" && npx --yes @openapitools/openapi-generator-cli generate \
  -i "$PATCHED_SPEC" \
  -g dart-dio \
  -o "$GEN_DIR" \
  -c "$CONFIG" \
  --skip-validate-spec)

echo "==> Patching generated sources for dart-dio template bugs"
python3 "$ROOT_DIR/scripts/patch_generated_dart_client.py" "$GEN_DIR"

echo "==> Replacing the generated trees"
for tree in lib test doc; do
  rm -rf "${ROOT_DIR:?}/$tree"
  cp -R "$GEN_DIR/$tree" "$ROOT_DIR/$tree"
done
rm -rf "${ROOT_DIR:?}/.openapi-generator"
cp -R "$GEN_DIR/.openapi-generator" "$ROOT_DIR/.openapi-generator"
cp "$GEN_DIR/build.yaml" "$GEN_DIR/analysis_options.yaml" "$ROOT_DIR/"

echo "==> dart pub get"
(cd "$ROOT_DIR" && dart pub get)

echo "==> Building generated sources (json_serializable, copy_with_extension)"
(cd "$ROOT_DIR" && dart run build_runner build --delete-conflicting-outputs)

echo "==> dart format"
# The generator never ran a formatter over its own templated output (only
# build_runner's json_serializable step formats the .g.dart it writes), so
# do it ourselves — otherwise `dart format --set-exit-if-changed .` in CI
# fails on every commit that regenerates the client.
dart format "$ROOT_DIR/lib" "$ROOT_DIR/test" "$ROOT_DIR/example"

echo "==> dart analyze"
(cd "$ROOT_DIR" && dart analyze)

echo "==> Done. Review the diff before committing."
