# hermes_api

A typed Dart client for the [Hermes Agent](https://github.com/NousResearch/hermes-agent)
dashboard REST API, generated with [OpenAPI Generator](https://openapi-generator.tech/)
in `dart-dio` mode from the backend's own OpenAPI schema.

The schema describes roughly 300 routes. Routes that declare a request or
response model get typed methods and models here; the rest are not generated
at all, and a caller that needs one writes its own request.

Published on [pub.dev](https://pub.dev/packages/hermes_api).

## Install

```yaml
dependencies:
  hermes_api: ^1.0.0
```

## Use

The generated entry point is `HermesApi`, which owns a `Dio` instance and the
auth interceptors. Pass your own `Dio` to share a client (and its
interceptors, cookies and timeouts) with the rest of an app:

```dart
import 'package:dio/dio.dart';
import 'package:hermes_api/hermes_api.dart';

Future<void> main() async {
  final hermes = HermesApi(
    dio: Dio(BaseOptions(baseUrl: 'http://localhost:8765')),
  );
  final api = hermes.getDefaultApi();
  final response = await api
      .achievementsApiPluginsHermesAchievementsAchievementsGet();
  print(response.data);
}
```

Method names are generated from HTTP methods and paths, so they are long and
mechanical. The per-route documentation is under [`doc/`](doc).

## Generation

`openapi/hermes-agent.openapi.json` is the OpenAPI 3.1 schema for
`hermes_cli.web_server:app`, pinned to the hermes-agent commit in
`openapi/HERMES_REF`. Every generated file comes from the spec — never edit
`lib/`, `test/` or `doc/` by hand. When the generator mis-renders something,
fix it in the patch scripts and regenerate:

```bash
scripts/fetch_openapi_spec.sh [ref]     # rebuild openapi/ from a hermes-agent ref
scripts/generate_hermes_api_client.sh   # regenerate lib/, test/ and doc/
```

The generator runs from a temporary directory and only replaces the trees it
owns, so `pubspec.yaml`, `README.md`, `CHANGELOG.md`, `LICENSE`, `.gitignore`,
`example/`, `scripts/`, `openapi/` and `.github/` are hand-owned. The patch
scripts are:

- `scripts/patch_openapi_for_dart.py` — spec constructs the `dart-dio`
  template cannot render.
- `scripts/patch_generated_dart_client.py` — template bugs in the generated
  sources (non-constant collection defaults, broken enum defaults, unused
  imports, untyped `Object` deserialization).

CI runs the same script and fails if it produces a diff, so a spec update
without a regenerated client cannot land. `pubspec.lock` is committed on
purpose, so that check does not depend on what a transitive dependency
resolved to between two runs.

The `Update Hermes OpenAPI spec` workflow does the fetch-and-regenerate every
Monday against the latest hermes-agent stable release and opens a pull
request with the spec diff.

## Versioning and publishing

[release-please](https://github.com/googleapis/release-please) maintains
`CHANGELOG.md` and the version in `pubspec.yaml` from Conventional Commit
messages. Its release pull request is merged like any other; merging it creates
the `v<version>` tag and release.

Publishing runs from `push` of that tag (pub.dev refuses automated publishing
from any other trigger), through
[trusted publishing](https://dart.dev/tools/pub/automated-publishing) — no
tokens live in the repository.

Two things this cannot do for you:

- The **first** version must be published by hand (`dart pub publish`), because
  pub.dev can only be told about a repository and tag pattern for a package
  that already exists. Order: publish 1.0.0 by hand, then merge the
  `release 1.0.0` pull request release-please opens (`release-as` in
  `release-please-config.json` pins that first version). Its tag is a no-op in
  `publish.yml`, and it gives release-please the baseline every later release
  is measured from. Enable automated publishing at
  `pub.dev/packages/hermes_api/admin` with repository
  `cedricziel/dart-hermes-api` and tag pattern `v{{version}}`; from then on
  publishing runs itself from the tag.
- `RELEASE_PLEASE_TOKEN` (a fine-grained PAT allowed to open pull requests) is
  recommended: a pull request or tag created with the repository's own
  `GITHUB_TOKEN` starts no workflow, so neither its checks nor `publish.yml`
  run. Without it, merge the release pull request and push the tag yourself
  (`git tag v1.0.1 && git push origin v1.0.1`).

## Related

The Flutter app this client was written for, and which used to contain it, is
[cedricziel/hermes-app](https://github.com/cedricziel/hermes-app).

## License

Apache 2.0 — see [LICENSE](LICENSE).
