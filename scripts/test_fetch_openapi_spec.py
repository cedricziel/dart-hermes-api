"""scripts/fetch_openapi_spec.sh gives Hermes a canonical throwaway home.

Hermes runs expanduser(expandvars(...)) on HERMES_HOME, so a temp directory
whose name looks like `$X` or `~`, or a symlink onto one, would send Hermes'
writes somewhere else. The script resolves TMPDIR first and refuses when it
does not come out as a plain absolute path; these tests drive it with stubs
and check both the refusal and the resolved value Hermes receives.
"""

import os
import pathlib
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parent.parent
BASH = shutil.which("bash")


class FetchOpenApiSpec(unittest.TestCase):
    def setUp(self):
        self.tmp = (
            pathlib.Path(tempfile.mkdtemp(prefix="hermes-openapi-spec.")).resolve()
        )
        self.addCleanup(shutil.rmtree, self.tmp, ignore_errors=True)
        self.bin = self.tmp / "bin"
        self.bin.mkdir()
        self.log = self.tmp / "calls.log"

    def stub(self, name, body):
        path = self.bin / name
        path.write_text("#!/usr/bin/env bash\n" + body)
        path.chmod(0o755)
        return path

    def run_script(self, script, *args, **env_extra):
        env = {
            "PATH": f"{self.bin}:{os.environ['PATH']}",
            "LANG": "C",
            "HOME": str(self.tmp / "home"),
            "STUB_LOG": str(self.log),
        }
        env.update(env_extra)
        return subprocess.run(
            [BASH, str(script), *args],
            env=env,
            capture_output=True,
            text=True,
            timeout=60,
        )

    def logged(self):
        return self.log.read_text() if self.log.exists() else ""

    def layout(self, parent, files):
        """Copies scripts into [parent]/repo/scripts and returns the repo."""
        repo = parent / "repo"
        (repo / "scripts").mkdir(parents=True)
        for name in files:
            shutil.copy(ROOT / "scripts" / name, repo / "scripts" / name)
        return repo

    def fetch(self, tmpdir, lock=True, tag="0.9.9"):
        repo = self.layout(
            self.tmp / "fetch",
            ["fetch_openapi_spec.sh", "install-hermes-venv.sh", "profile-names.sh"],
        )
        (repo / "openapi").mkdir()
        tree = self.tmp / "tree"
        tree.mkdir()
        if lock:
            (tree / "uv.lock").write_text("version = 1\n")
        tarball = self.tmp / "tree.tgz"
        subprocess.run(["tar", "czf", str(tarball), "-C", str(tree), "."], check=True)
        self.stub("gh", "echo 0123456789abcdef0123456789abcdef01234567\n")
        self.stub("curl", f'cat "{tarball}"\n')
        # The release tag at the pinned commit is where the semver comes from.
        self.stub(
            "git",
            "" if not tag else
            f'printf "%s\\t%s\\n" 0123456789abcdef0123456789abcdef01234567 '
            f'"refs/tags/rc.1-v{tag}^{{}}"\n'
            f'printf "%s\\t%s\\n" 0123456789abcdef0123456789abcdef01234567 '
            f'"refs/tags/v{tag}^{{}}"\n',
        )
        # `uv sync` puts the interpreter in $UV_PROJECT_ENVIRONMENT; it is a
        # stub that records its HERMES_HOME and writes the schema.
        self.stub(
            "uv",
            'if [[ "$1" == sync ]]; then\n'
            '  dir="$UV_PROJECT_ENVIRONMENT"; mkdir -p "$dir/bin"\n'
            '  printf \'#!/usr/bin/env bash\\necho "python HERMES_HOME=$HERMES_HOME" >>"$STUB_LOG"\\necho {} >"$4"\\n\' >"$dir/bin/python"\n'
            '  chmod +x "$dir/bin/python"\n'
            "fi\n",
        )
        return self.run_script(
            repo / "scripts" / "fetch_openapi_spec.sh",
            TMPDIR=str(tmpdir),
            X="../outside",
        )

    def test_fetch_gives_hermes_the_resolved_temp_dir(self):
        tmpdir = self.tmp / "plain"
        tmpdir.mkdir()
        result = self.fetch(tmpdir)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertRegex(
            self.logged(),
            rf"HERMES_HOME={re.escape(str(tmpdir))}/hermes-openapi\.\w+/home\n",
        )

    def test_fetch_records_the_release_version_as_semver(self):
        tmpdir = self.tmp / "plain"
        tmpdir.mkdir()
        result = self.fetch(tmpdir)
        self.assertEqual(result.returncode, 0, result.stderr)
        # The packed release object is skipped; the vX.Y.Z tag is taken.
        self.assertEqual(
            (self.tmp / "fetch" / "repo" / "openapi" / "HERMES_VERSION").read_text(),
            "0.9.9\n",
        )

    def test_fetch_refuses_a_commit_with_no_release_tag(self):
        tmpdir = self.tmp / "plain"
        tmpdir.mkdir()
        result = self.fetch(tmpdir, tag=None)
        self.assertEqual(result.returncode, 5, result.stderr)
        self.assertIn("no vMAJOR.MINOR.PATCH release tag", result.stderr)
        self.assertEqual(self.logged(), "", "hermes ran")

    def test_fetch_refuses_a_temp_dir_whose_name_hermes_would_expand(self):
        tmpdir = self.tmp / "$X"
        tmpdir.mkdir()
        result = self.fetch(tmpdir)
        self.assertEqual(result.returncode, 3, result.stderr)
        self.assertIn("refusing", result.stderr)
        self.assertEqual(self.logged(), "", "hermes ran")

    def test_fetch_refuses_a_temp_dir_that_resolves_to_a_name_hermes_would_expand(self):
        target = self.tmp / "t" / "$X"
        target.mkdir(parents=True)
        (self.tmp / "t" / "link").symlink_to(target)
        result = self.fetch(self.tmp / "t" / "link")
        self.assertEqual(result.returncode, 3, result.stderr)
        self.assertEqual(self.logged(), "", "hermes ran")

    def test_fetch_names_a_missing_lockfile_instead_of_resolving_from_scratch(self):
        tmpdir = self.tmp / "plain"
        tmpdir.mkdir()
        result = self.fetch(tmpdir, lock=False)
        self.assertEqual(result.returncode, 4, result.stderr)
        self.assertIn("uv.lock", result.stderr)
        self.assertEqual(self.logged(), "", "hermes ran")


if __name__ == "__main__":
    unittest.main()
