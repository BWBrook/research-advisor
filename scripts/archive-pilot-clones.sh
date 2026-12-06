#!/usr/bin/env bash
set -euo pipefail

# Package temporary multi-model pilot workspaces into one minimal, lossless zip archive,
# verify Git object integrity (git fsck --full --strict) and zip integrity before finishing,
# and optionally remove the temporary workspaces.
#
# Modes:
#   - With --base-repo <path> (recommended once work has landed upstream):
#       Subtracts every Git object already present in the upstream repo's permanent refs
#       (origin/* + tags, or local branches + tags if remote-free), packs only strictly
#       unique pilot Git objects into a single packfile, writes RESTORE.sh, and proves
#       lossless restoration via git fsck --full --strict against an isolated base clone.
#   - Without --base-repo:
#       Deduplicates all pilot workspaces into a single aggressively packed git bundle
#       (no duplicate checked-out working trees) and verifies it with git bundle verify
#       plus a round-trip git fsck --full --strict check.
#
# Usage:
#   scripts/archive-pilot-clones.sh \
#     --project palaeokit-cycle1 \
#     --output projects/palaeo-agent/work/palaeokit-cycle1-pilot-archive.zip \
#     [--base-repo /path/to/upstream-repo] \
#     --workspace codex="$HOME/codex/palaeo-agent" \
#     --workspace claude="$HOME/claude/palaeo-agent" \
#     --workspace gemini="$HOME/gemini/palaeo-agent" \
#     [--workspace integration="$HOME/codex/palaeo-agent-integration"] \
#     [--workspace audit="$HOME/claude/palaeo-agent-audit"] \
#     [--adviser-work projects/palaeo-agent/work] \
#     [--delete-sources]

PROJECT=""
OUTPUT=""
BASE_REPO=""
ADVISER_WORK=""
DELETE_SOURCES=0
WORKSPACES=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project) PROJECT="$2"; shift 2 ;;
    --output) OUTPUT="$2"; shift 2 ;;
    --base-repo) BASE_REPO="$2"; shift 2 ;;
    --workspace) WORKSPACES+=("$2"); shift 2 ;;
    --adviser-work) ADVISER_WORK="$2"; shift 2 ;;
    --delete-sources) DELETE_SOURCES=1; shift ;;
    -h|--help)
      sed -n '3,31p' "$0"
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

[[ -n "$PROJECT" && -n "$OUTPUT" && ${#WORKSPACES[@]} -gt 0 ]] || {
  echo "Required: --project, --output, and at least one --workspace label=path" >&2
  exit 2
}

if [[ -e "$OUTPUT" ]]; then
  echo "Refusing to overwrite existing archive: $OUTPUT" >&2
  exit 1
fi

for tool in git zip unzip python3 comm sort awk; do
  command -v "$tool" >/dev/null 2>&1 || { echo "Missing required tool: $tool" >&2; exit 1; }
done

OUT_ABS=$(python3 -c 'import os, sys; print(os.path.abspath(sys.argv[1]))' "$OUTPUT")
mkdir -p "$(dirname "$OUT_ABS")"

STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
ROOT="$STAGE/${PROJECT}-pilot-archive"
mkdir -p "$ROOT/git" "$ROOT/reports"

PILOTS_BARE="$STAGE/pilots.git"
git init --bare -q "$PILOTS_BARE"

MANIFEST="$ROOT/ARCHIVE-MANIFEST.txt"
{
  echo "Project: $PROJECT"
  echo "Archived UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  if [[ -n "$BASE_REPO" ]]; then
    echo "Mode: deduplicated unique-objects pack against --base-repo (zero upstream duplication, zero working-tree copies)"
  else
    echo "Mode: self-contained deduplicated git bundle (zero working-tree copies)"
  fi
  echo ""
} > "$MANIFEST"

DELETABLE_DIRS=()
VERIFY_EXPECT="$STAGE/verify-expect.txt"
: > "$VERIFY_EXPECT"

for entry in "${WORKSPACES[@]}"; do
  label="${entry%%=*}"
  src="${entry#*=}"
  if [[ -z "$label" || -z "$src" || "$label" == "$entry" ]]; then
    echo "Invalid --workspace format (expected label=path): $entry" >&2
    exit 2
  fi
  git -C "$src" rev-parse --git-dir >/dev/null 2>&1 || {
    echo "Not a git repository: $src" >&2
    exit 1
  }

  head_sha=$(git -C "$src" rev-parse HEAD)
  head_tree=$(git -C "$src" rev-parse HEAD^{tree})
  branch=$(git -C "$src" rev-parse --abbrev-ref HEAD)

  git -C "$PILOTS_BARE" fetch -q --no-tags "$src" "HEAD:refs/pilots/$label"
  printf '%s %s %s\n' "refs/pilots/$label" "$head_sha" "$head_tree" >> "$VERIFY_EXPECT"

  extra_branches=0
  while read -r br_name br_sha; do
    [[ -n "${br_name:-}" && -n "${br_sha:-}" ]] || continue
    if [[ "$br_sha" != "$head_sha" ]]; then
      br_tree=$(git -C "$src" rev-parse "${br_sha}^{tree}")
      git -C "$PILOTS_BARE" fetch -q --no-tags "$src" "refs/heads/${br_name}:refs/pilot-branches/${label}/${br_name}"
      printf '%s %s %s\n' "refs/pilot-branches/${label}/${br_name}" "$br_sha" "$br_tree" >> "$VERIFY_EXPECT"
      extra_branches=$((extra_branches + 1))
    fi
  done < <(git -C "$src" for-each-ref --format='%(refname:short) %(objectname)' refs/heads)

  rep_dest="$ROOT/reports/$label"
  mkdir -p "$rep_dest"

  out_count=0
  if [[ -d "$src/output" ]]; then
    while IFS= read -r -d '' f; do
      cp -p "$f" "$rep_dest/$(basename "$f")"
      out_count=$((out_count + 1))
    done < <(find "$src/output" -maxdepth 1 -type f -size -524289c \
      \( -name '*.md' -o -name '*.txt' -o -name '*.py' -o -name '*.R' -o -name '*.json' -o -name '*.csv' -o -name '*.tsv' \) \
      -print0 | LC_ALL=C sort -z)
  fi

  dirty_note="clean"
  if ! git -C "$src" diff --quiet HEAD --; then
    git -C "$src" diff HEAD > "$rep_dest/uncommitted.patch"
    dirty_note="uncommitted.patch saved"
  fi

  if [[ -z "$(ls -A "$rep_dest")" ]]; then
    rmdir "$rep_dest"
  fi

  echo "Workspace: $label | branch: $branch | HEAD: $head_sha | tree: $head_tree | extra_branches: $extra_branches | output_files: $out_count | tracked_diff: $dirty_note" >> "$MANIFEST"
  DELETABLE_DIRS+=("$src")
done

git -C "$PILOTS_BARE" for-each-ref --format='%(objectname) %(refname)' refs/pilots refs/pilot-branches \
  | LC_ALL=C sort -k2 > "$ROOT/git/refs.txt"

git -C "$PILOTS_BARE" rev-list --objects --all | awk '{print $1}' | LC_ALL=C sort -u > "$STAGE/pilot-objs.txt"
PILOT_OBJ_COUNT=$(wc -l < "$STAGE/pilot-objs.txt" | tr -d ' ')

if [[ -n "$BASE_REPO" ]]; then
  git -C "$BASE_REPO" rev-parse --git-dir >/dev/null 2>&1 || {
    echo "Not a git repository (--base-repo): $BASE_REPO" >&2
    exit 1
  }
  BASE_ABS=$(python3 -c 'import os, sys; print(os.path.abspath(sys.argv[1]))' "$BASE_REPO")
  BASE_URL=$(git -C "$BASE_ABS" remote get-url origin 2>/dev/null || echo "(local-only: $BASE_ABS)")
  BASE_HEAD=$(git -C "$BASE_ABS" rev-parse HEAD)

  HAS_ORIGIN=0
  if git -C "$BASE_ABS" for-each-ref --format='%(refname)' refs/remotes/origin | grep -q .; then
    HAS_ORIGIN=1
    BASE_REF_SCOPE="origin/* + tags"
    git -C "$BASE_ABS" rev-list --objects --remotes=origin --tags | awk '{print $1}' | LC_ALL=C sort -u > "$STAGE/base-objs.txt"
  else
    BASE_REF_SCOPE="local branches + tags"
    git -C "$BASE_ABS" rev-list --objects --branches --tags | awk '{print $1}' | LC_ALL=C sort -u > "$STAGE/base-objs.txt"
  fi

  if ! grep -qx "$BASE_HEAD" "$STAGE/base-objs.txt"; then
    echo "Note: --base-repo HEAD ($BASE_HEAD) is not in $BASE_REF_SCOPE; unpushed commits stay in the archive." >&2
  fi

  LC_ALL=C comm -23 "$STAGE/pilot-objs.txt" "$STAGE/base-objs.txt" > "$STAGE/unique-objs.txt"
  BASE_OBJ_COUNT=$(wc -l < "$STAGE/base-objs.txt" | tr -d ' ')
  UNIQUE_OBJ_COUNT=$(wc -l < "$STAGE/unique-objs.txt" | tr -d ' ')

  PACK_NAME="(none - 0 unique objects)"
  if [[ "$UNIQUE_OBJ_COUNT" -gt 0 ]]; then
    PACK_HASH=$(git -C "$PILOTS_BARE" pack-objects --quiet --compression=9 --depth=250 --window=250 \
      "$ROOT/git/pack" < "$STAGE/unique-objs.txt")
    rm -f "$ROOT/git/pack-${PACK_HASH}.rev"
    PACK_NAME="pack-${PACK_HASH}"
  fi

  {
    echo "base_remote_url: $BASE_URL"
    echo "base_head: $BASE_HEAD"
    echo "base_ref_scope: $BASE_REF_SCOPE"
    echo "pilot_objects_total: $PILOT_OBJ_COUNT"
    echo "base_objects_subtracted: $((PILOT_OBJ_COUNT - UNIQUE_OBJ_COUNT))"
    echo "unique_objects_packed: $UNIQUE_OBJ_COUNT"
    echo "pack_prefix: $PACK_NAME"
  } > "$ROOT/git/base-repo.txt"

  cat > "$ROOT/RESTORE.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

# Losslessly restore every archived pilot ref using the upstream repository.
# Usage: ./RESTORE.sh <base-repo-path-or-url> <dest-bare-dir>

BASE="${1:?Usage: $0 <base-repo-path-or-url> <dest-bare-dir>}"
DEST="${2:?Usage: $0 <base-repo-path-or-url> <dest-bare-dir>}"
DIR="$(cd "$(dirname "$0")" && pwd)"

[[ ! -e "$DEST" ]] || { echo "Destination already exists: $DEST" >&2; exit 1; }

git clone --bare "$BASE" "$DEST"
if [[ -d "$BASE" ]] && git -C "$BASE" for-each-ref --format='%(refname)' refs/remotes/origin | grep -q .; then
  git -C "$DEST" fetch -q "$BASE" 'refs/remotes/origin/*:refs/remotes/origin/*'
fi

for p in "$DIR"/git/pack-*.pack; do
  [[ -e "$p" ]] || continue
  cp "$p" "${p%.pack}.idx" "$DEST/objects/pack/"
done

while read -r sha ref; do
  [[ -n "${sha:-}" && -n "${ref:-}" ]] || continue
  git -C "$DEST" update-ref "$ref" "$sha"
done < "$DIR/git/refs.txt"

git -C "$DEST" fsck --full --strict
echo ""
echo "Restored and fsck-verified pilot refs in: $DEST"
git -C "$DEST" for-each-ref --format='  %(refname) -> %(objectname:short)' refs/pilots refs/pilot-branches
echo "To inspect a workspace: git -C \"$DEST\" worktree add /tmp/<label> refs/pilots/<label>"
EOF
  chmod +x "$ROOT/RESTORE.sh"

  # Mandatory isolated round-trip verification (transfers ONLY base permanent refs, never unreferenced objects)
  VERIFY_BARE="$STAGE/verify.git"
  git init --bare -q "$VERIFY_BARE"
  if [[ "$HAS_ORIGIN" -eq 1 ]]; then
    git -C "$VERIFY_BARE" fetch -q --no-tags "$BASE_ABS" 'refs/remotes/origin/*:refs/remotes/origin/*'
  else
    git -C "$VERIFY_BARE" fetch -q --no-tags "$BASE_ABS" 'refs/heads/*:refs/heads/*'
  fi
  if git -C "$BASE_ABS" for-each-ref --format='%(refname)' refs/tags | grep -q .; then
    git -C "$VERIFY_BARE" fetch -q --no-tags "$BASE_ABS" 'refs/tags/*:refs/tags/*'
  fi
  if [[ "$UNIQUE_OBJ_COUNT" -gt 0 ]]; then
    cp "$ROOT/git/${PACK_NAME}.pack" "$ROOT/git/${PACK_NAME}.idx" "$VERIFY_BARE/objects/pack/"
  fi
  while read -r sha ref; do
    [[ -n "${sha:-}" && -n "${ref:-}" ]] || continue
    git -C "$VERIFY_BARE" update-ref "$ref" "$sha"
  done < "$ROOT/git/refs.txt"

  git -C "$VERIFY_BARE" fsck --full --strict --no-progress >/dev/null
  while read -r ref exp_sha exp_tree; do
    got_sha=$(git -C "$VERIFY_BARE" rev-parse "$ref")
    got_tree=$(git -C "$VERIFY_BARE" rev-parse "${ref}^{tree}")
    if [[ "$got_sha" != "$exp_sha" || "$got_tree" != "$exp_tree" ]]; then
      echo "Verification mismatch for $ref: got ($got_sha, $got_tree) expected ($exp_sha, $exp_tree)" >&2
      exit 1
    fi
  done < "$VERIFY_EXPECT"

  {
    echo ""
    echo "Git deduplication:"
    echo "  Base repo URL: $BASE_URL (HEAD $BASE_HEAD; scope: $BASE_REF_SCOPE; $BASE_OBJ_COUNT base objects)"
    echo "  Pilot objects total: $PILOT_OBJ_COUNT | Subtracted (already in base): $((PILOT_OBJ_COUNT - UNIQUE_OBJ_COUNT)) | Unique packed: $UNIQUE_OBJ_COUNT"
    echo "  Round-trip verification: PASSED (git fsck --full --strict + exact commit/tree SHAs on isolated base clone)"
  } >> "$MANIFEST"

else
  git -C "$PILOTS_BARE" gc --aggressive --prune=now --quiet
  git -C "$PILOTS_BARE" bundle create -q "$ROOT/git/pilots.bundle" --all
  git -C "$PILOTS_BARE" bundle verify -q "$ROOT/git/pilots.bundle"

  cat > "$ROOT/RESTORE.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

# Restore every archived pilot ref from the self-contained git bundle.
# Usage: ./RESTORE.sh <dest-bare-dir>

DEST="${1:?Usage: $0 <dest-bare-dir>}"
DIR="$(cd "$(dirname "$0")" && pwd)"

[[ ! -e "$DEST" ]] || { echo "Destination already exists: $DEST" >&2; exit 1; }

git init --bare -q "$DEST"
git -C "$DEST" fetch -q "$DIR/git/pilots.bundle" 'refs/pilots/*:refs/pilots/*'
if git -C "$DEST" bundle list-heads "$DIR/git/pilots.bundle" | grep -q ' refs/pilot-branches/'; then
  git -C "$DEST" fetch -q "$DIR/git/pilots.bundle" 'refs/pilot-branches/*:refs/pilot-branches/*'
fi
git -C "$DEST" fsck --full --strict
echo ""
echo "Restored and fsck-verified pilot refs in: $DEST"
git -C "$DEST" for-each-ref --format='  %(refname) -> %(objectname:short)' refs/pilots refs/pilot-branches
echo "To inspect a workspace: git -C \"$DEST\" worktree add /tmp/<label> refs/pilots/<label>"
EOF
  chmod +x "$ROOT/RESTORE.sh"

  VERIFY_BARE="$STAGE/verify.git"
  git init --bare -q "$VERIFY_BARE"
  git -C "$VERIFY_BARE" fetch -q "$ROOT/git/pilots.bundle" 'refs/pilots/*:refs/pilots/*'
  if git -C "$VERIFY_BARE" bundle list-heads "$ROOT/git/pilots.bundle" | grep -q ' refs/pilot-branches/'; then
    git -C "$VERIFY_BARE" fetch -q "$ROOT/git/pilots.bundle" 'refs/pilot-branches/*:refs/pilot-branches/*'
  fi
  git -C "$VERIFY_BARE" fsck --full --strict --no-progress >/dev/null
  while read -r ref exp_sha exp_tree; do
    got_sha=$(git -C "$VERIFY_BARE" rev-parse "$ref")
    got_tree=$(git -C "$VERIFY_BARE" rev-parse "${ref}^{tree}")
    if [[ "$got_sha" != "$exp_sha" || "$got_tree" != "$exp_tree" ]]; then
      echo "Verification mismatch for $ref: got ($got_sha, $got_tree) expected ($exp_sha, $exp_tree)" >&2
      exit 1
    fi
  done < "$VERIFY_EXPECT"

  {
    echo ""
    echo "Git deduplication:"
    echo "  Self-contained bundle: git/pilots.bundle ($PILOT_OBJ_COUNT total deduplicated objects)"
    echo "  Round-trip verification: PASSED (git bundle verify + git fsck --full --strict + exact commit/tree SHAs)"
  } >> "$MANIFEST"
fi

if [[ -n "$ADVISER_WORK" ]]; then
  [[ -d "$ADVISER_WORK" ]] || { echo "Missing --adviser-work dir: $ADVISER_WORK" >&2; exit 1; }
  adv_dest="$ROOT/adviser-records"
  mkdir -p "$adv_dest"
  adv_count=0

  # Top-level Markdown, manifest, and small structured records (excluding zips/patches/staging dirs)
  while IFS= read -r -d '' f; do
    cp -p "$f" "$adv_dest/$(basename "$f")"
    adv_count=$((adv_count + 1))
  done < <(find "$ADVISER_WORK" -maxdepth 1 -type f -size -524289c \
    \( -name '*.md' -o -name 'manifest.txt' -o -name '*.json' -o -name '*.csv' -o -name '*.tsv' \) \
    -print0 | LC_ALL=C sort -z)

  # Frozen stage records (explicitly pruning unpacked candidate/export trees)
  while IFS= read -r -d '' d; do
    base=$(basename "$d")
    while IFS= read -r -d '' f; do
      rel="${f#"$d"/}"
      mkdir -p "$adv_dest/$base/$(dirname "$rel")"
      cp -p "$f" "$adv_dest/$base/$rel"
      adv_count=$((adv_count + 1))
    done < <(find "$d" \
      \( -type d \( -name 'candidate-*' -o -name 'export' -o -name 'baseline' -o -name 'b3-packet' -o -name 'c3-packet' -o -name 'd3-packet' -o -name '.git' -o -name '.venv' -o -name '__pycache__' -o -name 'node_modules' -o -name 'build' -o -name 'dist' \) -prune \) \
      -o \( -type f -size -524289c \( -name '*.md' -o -name '*.txt' -o -name '*.json' -o -name '*.py' -o -name '*.R' -o -name '*.log' -o -name '*.csv' -o -name '*.tsv' \) -print0 \) \
      | LC_ALL=C sort -z)
  done < <(find "$ADVISER_WORK" -maxdepth 1 -type d -name 'frozen-*' -print0 | LC_ALL=C sort -z)

  echo "Adviser records included from: $(basename "$ADVISER_WORK") ($adv_count files; unpacked candidate/export trees excluded)" >> "$MANIFEST"
fi

(cd "$STAGE" && zip -rq9 "$OUT_ABS" "${PROJECT}-pilot-archive")
unzip -tq "$OUT_ABS" >/dev/null

echo "Archive created and verified: $OUT_ABS ($(du -h "$OUT_ABS" | cut -f1))"

if [[ "$DELETE_SOURCES" -eq 1 ]]; then
  for src in "${DELETABLE_DIRS[@]}"; do
    rm -rf "$src"
    echo "Removed temporary workspace: $src"
  done
fi
