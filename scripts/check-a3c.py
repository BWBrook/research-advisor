"""Check an isolated Scrivmark copy-edit against the adviser's recorded inputs."""

import argparse
import hashlib
import json
import subprocess
import tomllib
from pathlib import Path


def require(ok, message):
    if not ok:
        raise SystemExit(f"A3c stopped: {message}")


def run(*args):
    result = subprocess.run(args, cwd=options.workspace, capture_output=True)
    if result.returncode:
        detail = (result.stderr or result.stdout).decode(errors="replace").strip()
        raise SystemExit(f"A3c stopped: {args[0]} {args[1]} failed. {detail}")
    return result.stdout


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("phase", choices=["open", "returned"])
parser.add_argument("workspace", type=Path)
parser.add_argument("base", help="full commit of the approved single-commit packet")
parser.add_argument("round_id", help="assigned Scrivmark round")
parser.add_argument("article_sha256", help="hash of the checked inline manuscript")
parser.add_argument("brief_sha256", nargs="?", help="include only for an editable brief")
options = parser.parse_args()

base = options.base
require((options.workspace / ".git").is_dir(), "expected a dedicated clone")
require(not run("git", "remote"), "clone has a remote")
require(not run("git", "status", "--porcelain"), "uncommitted changes")
status = json.loads(run("scrivmark", "status", "--json"))
review = status["round"]
require(review["id"] == options.round_id, "wrong round")
require(review["status"] == options.phase, "wrong phase")
require(review["base"] == base, f"wrong starting commit {review['base']}")
require(run("git", "rev-list", "--count", base).strip() == b"1", "unexpected history")
require(status["drafts"] == 0 and not status["threads"]["orphaned"], "drafts or lost anchors")

# Hash the starting texts even on return. The working texts should be free to change.
config = tomllib.loads(run("git", "show", f"{base}:scrivmark.toml").decode())
files = config["manuscript"]["files"]
hashes = [options.article_sha256]
if options.brief_sha256:
    hashes.append(options.brief_sha256)
require(len(files) == len(hashes), "unexpected editable file count")
for path, expected in zip(files, hashes):
    actual = hashlib.sha256(run("git", "show", f"{base}:{path}")).hexdigest()
    require(actual == expected, f"wrong starting text for {path}")

allowed = {f"reviews/{options.round_id}.json"}
if options.phase == "open":
    for group in ("threads", "changes", "live_changes"):
        require(not any(status[group].values()), f"round already has {group}")
else:
    exchange = json.loads(run("scrivmark", "exchange", "--json"))
    require(exchange["from"]["commit"] == base, "exchange starts from a different version")
    require(exchange["to"]["commit"] == review["returned"], "wrong returned text")
    head = run("git", "rev-parse", "HEAD").decode().strip()
    require(exchange["to"]["record"] == head, "checkout differs from the frozen return")
    require(exchange["coverage"]["paths"] == "complete", "incomplete exchange")
    allowed.update(files)

changed = run("git", "diff", "--no-renames", "--name-only", "-z", base, "HEAD")
unexpected = set(changed.decode().split("\0")) - {""} - allowed
require(not unexpected, f"changes outside scope: {sorted(unexpected)}")
print(f"A3c {options.phase} verified for {options.round_id} at base {base}: {', '.join(files)}")
