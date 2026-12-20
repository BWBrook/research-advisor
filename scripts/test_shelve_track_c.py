"""Offline smoke tests for shelve-track-c.py using throwaway local repositories."""

import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
import zipfile


SCRIPTS = Path(__file__).resolve().parent


class ShelvingTest(unittest.TestCase):
    def setUp(self):
        scratch = tempfile.TemporaryDirectory(prefix="track c ")
        self.addCleanup(scratch.cleanup)
        self.home = Path(scratch.name)
        self.env = dict(os.environ, HOME=str(self.home), GIT_CONFIG_GLOBAL=os.devnull,
                        GIT_CONFIG_NOSYSTEM="1", GIT_ALLOW_PROTOCOL="file",
                        GIT_AUTHOR_NAME="Example", GIT_AUTHOR_EMAIL="test@example.org",
                        GIT_COMMITTER_NAME="Example", GIT_COMMITTER_EMAIL="test@example.org")
        self.records = self.home / "selected"
        self.records.mkdir()
        (self.records / "README.md").write_text("Read the reports and check the decisive comparison.")
        (self.records / "DECISION.md").write_text("Shelve. The control already answers our question.")
        self.shelf = self.home / "archive/shelved_ideas"
        self.command = [sys.executable, SCRIPTS / "shelve-track-c.py", "--project", "example",
                        "--records", self.records]

    def call(self, *args, ok=True):
        result = subprocess.run(args, cwd=self.home, env=self.env, text=True, capture_output=True)
        self.assertEqual(result.returncode == 0, ok, result.stdout + result.stderr)
        return result.stdout.strip()

    def test_records_only_and_no_overwrite(self):
        self.call(*self.command)
        archive, = self.shelf.glob("*.zip")
        original = archive.read_bytes()
        self.call(*self.command, "--output", archive, ok=False)
        self.assertEqual(archive.read_bytes(), original)
        self.assertEqual(archive.stat().st_mode & 0o777, 0o600)
        with zipfile.ZipFile(archive) as z:
            self.assertEqual({Path(k).name for k in z.namelist()},
                             {"SHA256SUMS", "DECISION.md", "README.md", "ORIGINS.json"})

    def test_unreviewed_inputs(self):
        self.call(*self.command, "--source-repo", SCRIPTS.parent, ok=False)
        link = self.records / "link"
        link.symlink_to(self.records / "README.md")
        self.call(*self.command, ok=False)
        link.unlink()
        self.call(*self.command, "--output", self.records / "inside.zip", ok=False)
        (self.records / "local.json").write_text("{}")
        self.call(*self.command, ok=False)
        self.assertFalse(list(self.shelf.glob("*")))

    def test_c1_stop_with_no_science_repository(self):
        question = self.records / "INPUT.md"
        question.write_text("Opening question")
        self.call("bash", SCRIPTS / "build-isolated-clones.sh", "--workflow", "C",
                  "--input-md", question, "--baseline-dir", self.home / "baseline",
                  "--dest-root", self.home, "--project", "study")
        args = self.command.copy()
        for family in ("codex", "claude", "gemini"):
            repo = self.home / family / "study"
            (repo / "output/C1-conception.md").write_text(family)
            args.extend(["--workspace", f"{family}={repo}"])
        self.call(*args)
        archive, = self.shelf.glob("*.zip")
        with zipfile.ZipFile(archive) as z:
            reports = [n for n in z.namelist() if n.endswith("/C1-conception.md")]
            self.assertEqual({z.read(n).decode() for n in reports}, {"codex", "claude", "gemini"})
            self.assertFalse(any(n.endswith("science.bundle") for n in z.namelist()))

    def test_six_rooms_and_separate_science(self):
        baseline = self.home / "base"
        question = self.records / "INPUT.md"
        question.write_text("Could sampling alone explain the pattern?")
        shared = self.home / "shared"
        shared.mkdir()
        (shared / "reference.txt").write_text("External resource")
        builder = ["bash", SCRIPTS / "build-isolated-clones.sh", "--workflow", "C",
                   "--baseline-dir", baseline, "--dest-root", self.home]
        self.call(*builder, "--project", "study", "--input-md", question, "--resources-dir", shared)
        self.call(*builder, "--project", "study-c3", "--clones-only")
        science = self.home / "science"
        self.call("git", "clone", "-q", baseline, science)
        self.call("git", "-C", science, "tag", "seed")
        (science / "audit.md").write_text("Independent check")
        self.call("git", "-C", science, "add", "audit.md")
        self.call("git", "-C", science, "commit", "-qm", "Audit")
        args = [*self.command, "--source-repo", science]
        expected = {}
        for family in ("codex", "claude", "gemini"):
            for suffix in ("", "-c3"):
                repo = self.home / family / ("study" + suffix)
                args.extend(["--workspace", f"{family}{suffix}={repo}"])
                if not suffix:
                    self.call("git", "-C", repo, "branch", "previous/design")
                    (repo / "model.txt").write_text(family)
                    self.call("git", "-C", repo, "add", "model.txt")
                    self.call("git", "-C", repo, "commit", "-qm", "Model")
                else:
                    packet = repo / "output/c3-packet"
                    packet.mkdir()
                    (packet / "staged.txt").write_text("Duplicate")
                (repo / "output/report.md").write_text(family)
                expected[family + suffix] = self.call("git", "-C", repo, "rev-parse", "HEAD")
        evidence = self.home / "claude/study/output/evidence/cases.json"
        evidence.parent.mkdir()
        evidence.write_text("[42]")
        dirty = self.home / "codex/study/untracked.txt"
        dirty.write_text("Keep me")
        self.call(*args, ok=False)
        self.assertEqual(dirty.read_text(), "Keep me")
        self.assertFalse(list(self.shelf.glob("*")))
        dirty.unlink()
        self.call(*args)
        archive, = self.shelf.glob("*.zip")
        with zipfile.ZipFile(archive) as z:
            dest = self.home / "restored"
            z.extractall(dest)
            self.assertFalse(any("staged.txt" in n or "reference.txt" in n for n in z.namelist()))
        root, = dest.iterdir()
        for line in (root / "SHA256SUMS").read_text().splitlines():
            sha, path = line.split("  ", 1)
            self.assertEqual(hashlib.sha256((root / path).read_bytes()).hexdigest(), sha)
        origins = json.loads((root / "ORIGINS.json").read_text())
        self.assertEqual({k: v["commit"] for k, v in origins.items() if k != "science"}, expected)
        self.assertEqual((root / "reports/claude/evidence/cases.json").read_bytes(), evidence.read_bytes())
        self.assertEqual(self.call("git", "-C", science, "remote"), "origin")
        self.assertEqual((shared / "reference.txt").read_text(), "External resource")
        # Exercise the documented commands once the original locations are unavailable.
        for name in ("codex", "claude", "gemini", "science", "base", "selected"):
            (self.home / name).rename(self.home / (name + "-aside"))
        self.call("git", "clone", "-q", root / "git/science.bundle", "recovered")
        self.assertEqual((self.home / "recovered/audit.md").read_text(), "Independent check")
        self.call("bash", root / "RESTORE.sh", "pilots.git")
        for label, sha in expected.items():
            ref = f"refs/pilots/{label}"
            self.assertEqual(self.call("git", "-C", "pilots.git", "rev-parse", ref), sha)


if __name__ == "__main__":
    unittest.main()
