"""Build and restore-test a private Track C ZIP. Never delete sources or change remotes."""

import argparse
from datetime import date
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile


def require(condition, message):
    if not condition:
        raise SystemExit(f"Shelving stopped. {message}")


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def git(repo, *args):
    return subprocess.check_output(
        ["git", "--no-optional-locks", "-C", repo, *args], text=True
    ).strip()


def references(repo):
    return {ref: sha for sha, ref in
            (line.split() for line in git(repo, "show-ref").splitlines())}


def identity(repo, pilot):
    require((repo / ".git").is_dir(), f"Expected a dedicated checkout at {repo}")
    require(not git(repo, "status", "--porcelain", "-uall"), f"Uncommitted files in {repo}")
    require(git(repo, "rev-parse", "--is-shallow-repository") == "false", f"Shallow clone {repo}")
    require(len(git(repo, "worktree", "list", "--porcelain").split("\n\n")) == 1,
            f"Check additional worktrees in {repo}")
    refs = references(repo)
    if pilot:
        require(not git(repo, "remote"), f"Pilot has a remote at {repo}")
        require(all(r.startswith("refs/heads/") for r in refs), f"Check non-branch refs in {repo}")
    return {"commit": git(repo, "rev-parse", "HEAD"), "tree": git(repo, "rev-parse", "HEAD^{tree}"),
            "branch": git(repo, "symbolic-ref", "HEAD"), "refs": refs}


def copy_records(src, dest, *, pilot=False):
    """Preserve nested evidence. The adviser checks the contents before staging."""
    require(src.is_dir() and not src.is_symlink(), f"Expected a real directory at {src}")
    for path in src.iterdir():
        require(not path.is_symlink(), f"Review linked input {path}")
        if pilot and path.name == "c3-packet" and path.is_dir():
            continue  # The adviser stages its manifest and any unique material separately.
        require(path.name not in {".git", "local.json"} and not path.name.startswith(".env"),
                f"Remove private configuration from staged evidence at {path}")
        require(not any(c in path.name for c in "\n\r\\"), f"Unsupported filename {path!r}")
        target = dest / path.name
        if path.is_dir():
            target.mkdir()
            copy_records(path, target)
        else:
            require(path.is_file(), f"Review non-file input {path}")
            shutil.copyfile(path, target)
            require(digest(path) == digest(target), f"Copy mismatch for {path}")


def pack_pilots(tmp, root, slug, pilots):
    # Reuse the shared deduplicating archiver for Git only. Its default report
    # selection is deliberately shallow, so take the reviewed output trees ourselves.
    args = []
    for label, repo in pilots.items():
        args.extend(["--workspace", f"{label}={repo}"])
        output = repo / "output"
        if output.exists() or output.is_symlink():
            dest = root / "reports" / label
            dest.mkdir(parents=True)
            copy_records(output, dest, pilot=True)
    script = Path(__file__).resolve().with_name("archive-pilot-clones.sh")
    archive = tmp / "pilots.zip"
    subprocess.run(["bash", script, "--project", slug, "--output", archive, *args],
                   check=True, stdout=subprocess.DEVNULL)
    with zipfile.ZipFile(archive) as z:
        for name in ("RESTORE.sh", "git/pilots.bundle", "git/refs.txt"):
            with z.open(f"{slug}-pilot-archive/{name}") as f, (root / name).open("xb") as out:
                shutil.copyfileobj(f, out)


def verify_git(root, tmp, identities):
    if "science" in identities:
        bundle = root / "git/science.bundle"
        mirror = tmp / "science.git"
        subprocess.run(["git", "clone", "-q", "--mirror", bundle, mirror], check=True)
        git(mirror, "bundle", "verify", "-q", bundle)
        git(mirror, "fsck", "--full", "--strict")
        expected = identities["science"]
        require(references(mirror) == expected["refs"], "Science refs changed on restore")
        require(git(mirror, "rev-parse", "HEAD", "HEAD^{tree}").splitlines()
                == [expected["commit"], expected["tree"]], "Science checkout mismatch")
    if identities.keys() - {"science"}:
        bare = tmp / "pilots.git"
        subprocess.run(["bash", root / "RESTORE.sh", bare], check=True, stdout=subprocess.DEVNULL)
        for label, info in identities.items():
            if label == "science":
                continue
            ref = f"refs/pilots/{label}"
            require(git(bare, "rev-parse", ref, ref + "^{tree}").splitlines()
                    == [info["commit"], info["tree"]], f"Pilot mismatch for {label}")
            for branch, sha in info["refs"].items():
                if sha != info["commit"]:
                    extra = f"refs/pilot-branches/{label}/{branch.removeprefix('refs/heads/')}"
                    require(git(bare, "rev-parse", extra) == sha, f"Branch mismatch for {label}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", required=True, help="project slug")
    parser.add_argument("--records", type=Path, required=True,
                        help="reviewed folder with README.md, DECISION.md and selected evidence")
    parser.add_argument("--source-repo", type=Path, help="dedicated science checkout only")
    parser.add_argument("--workspace", action="append", default=[], metavar="LABEL=PATH",
                        help="repeat for each pilot. Includes output/ except c3-packet/")
    parser.add_argument("--output", type=Path, help="new ZIP, default ~/archive/shelved_ideas/<slug>-<date>.zip")
    args = parser.parse_args()
    safe = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")
    require(safe.fullmatch(args.project), "Invalid project slug")
    pilots = {}
    for spec in args.workspace:
        label, _, path = spec.partition("=")
        require(path and safe.fullmatch(label) and label != "science" and label not in pilots,
                f"Invalid or duplicate pilot label in {spec}")
        pilots[label] = Path(path).resolve(strict=True)
    repos = pilots.copy()
    if args.source_repo:
        repos["science"] = args.source_repo.resolve(strict=True)
    require(len(set(repos.values())) == len(repos), "Duplicate checkout")
    framework = Path(__file__).resolve().parents[1]
    shared = {framework, (framework / "projects").resolve()}
    require(shared.isdisjoint(repos.values()), "Never include the shared framework or project-state hub")
    name = f"{args.project}-{date.today().isoformat()}"
    out = args.output or Path.home() / "archive" / "shelved_ideas" / (name + ".zip")
    require(out.suffix == ".zip" and not out.exists() and not out.is_symlink(),
            f"Choose a new .zip path, got {out}")
    require(not any(out.resolve().is_relative_to(p.resolve()) for p in [args.records, *repos.values()]),
            "Put the ZIP outside all source directories")
    require(not args.records.is_symlink() and args.records.is_dir(), "Missing reviewed records")
    for filename in ("README.md", "DECISION.md"):
        record = args.records / filename
        require(not record.is_symlink() and record.is_file() and record.stat().st_size,
                f"Missing or empty {filename}")
    for reserved in ("git", "reports", "RESTORE.sh", "ORIGINS.json", "SHA256SUMS"):
        require(not (args.records / reserved).exists(), f"Reserved name {reserved} in records")

    def snapshot():
        return {label: identity(p, label in pilots) for label, p in repos.items()}

    os.umask(0o077)
    origins = snapshot()
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out.parent) as scratch:
        tmp = Path(scratch).resolve()
        root = tmp / name
        root.mkdir()
        copy_records(args.records, root)
        (root / "git").mkdir()
        if pilots:
            pack_pilots(tmp, root, args.project, pilots)
        if "science" in repos:
            git(repos["science"], "bundle", "create", "-q", root / "git/science.bundle", "--all", "HEAD")
        (root / "ORIGINS.json").write_text(json.dumps(origins, indent=2) + "\n")
        paths = sorted(p for p in root.rglob("*") if p.is_file())
        sums = "".join(f"{digest(p)}  {p.relative_to(root)}\n" for p in paths)
        manifest = root / "SHA256SUMS"
        manifest.write_text(sums)
        candidate = tmp / "archive.zip"
        with zipfile.ZipFile(candidate, "x", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
            for p in [*paths, manifest]:
                z.write(p, p.relative_to(tmp))
        restored = tmp / "restored"
        with zipfile.ZipFile(candidate) as z:
            z.extractall(restored)
        recovered = restored / name
        for p in [*paths, manifest]:
            require(digest(recovered / p.relative_to(root)) == digest(p), f"Restore mismatch at {p}")
        verify_git(recovered, tmp, origins)
        require(origins == snapshot(), "Repository changed during the archive")
        os.link(candidate, out)  # Atomic, same filesystem, never replace an earlier archive.
    print(f"{digest(out)}  {out} ({out.stat().st_size} bytes)")
    print("Archive integrity checked. Run project replay and compare the inventory before any cleanup.")


if __name__ == "__main__":
    main()
