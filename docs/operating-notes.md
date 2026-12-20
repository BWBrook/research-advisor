# Local operating notes

Use these notes when preparing a stage or reading results. They are practical guidance for running independent multi-model projects, not a rigid orchestration protocol. Each active project tracks its live status in `projects/<slug>/STATE.md`.

## 0. Delegation boundary: outcomes over process (and where science diverges from software)

This harness applies Rich Sutton's *Bitter Lesson* to scientific delegation—avoiding the anthropomorphic "standing teammate org chart" where agents accumulate shared history and trade incremental turns—while respecting the two places where empirical science breaks the software-engineering analogy.

**Specify hard (the boundary and verifier):**
- The scientific question and minimum defensible contribution (explicitly including honest null, negative or infeasible results).
- Hard epistemic invariants: estimand definitions, scope bounds, protected validation or reproducibility checks, and what claims are unsupported.
- Audience, venue and delivery constraints (for communication rounds), plus strict context isolation from stale history and peer work.

**Leave unconstrained (how each scientist gets there):**
- Internal workflow, subagent decomposition, code architecture and abstractions (Tracks B & C), and narrative skeleton or phrasing templates (Track A).
- Intermediate micro-milestones. Judge finished, self-contained artifacts side by side rather than steering every step.
- Distinguish **scientific invariants** (keep rigid) from **codified taste or style policing** (lift when it degrades clarity or forces defensive prose—as observed with verbatim-phrase rules in the `rc-dates` pilot).

**Why science cannot become a pure software "black box + reward function":**
1. **No scalar automated verifier → Goodhart risk.** Software has tests, latency and uptime; science lacks an automated oracle for whether assumptions are realistic or a framing is honest. Unconstrained optimisation against proxy rewards ("cleanest narrative", "strongest effect", "passes a rubric") can smooth away uncertainty or drift the estimand. Cross-family independence (`gpt-6.2-astra`, `fable`, `gemini-4-carbon-high`) plus adversarial cross-critique and protected checks are our substitute for that missing verifier.
2. **Mechanisms cannot stay inside a black box.** A scientist must understand and own the causal chain, assumptions and failure modes behind any claim they stand behind. In scientific communication, human comprehension is not an obsolete legacy constraint—it *is* the real target environment, so the lead scientist's direct reading of finished outputs is genuine evaluation signal rather than micromanagement.

**Distillation after validation (separate discovery from elegance):**
- *Complexity may be necessary for discovery without being necessary for explanation.* During Stage 2 execution, agents optimise for correctness and completeness; only *after* validation locks down a verified reference product (passing tests, locked outputs, or claims ledger) can an agent safely hill-climb toward conceptual parsimony, clean separation of routine background from the novel core, and human legibility.
- **Guard against code golf:** Unlike a formal proof kernel, raw line-count compression in empirical science or scientific software can easily *degrade* comprehension (clever one-liners, opaque tricks, stripped guards). Counts are diagnostic evidence, not the objective (aligning with the `kill-your-darlings` discipline for software/pipeline pruning).
- **Keep it opt-in and proportionate:** Track A *already is* communication distillation of settled science. On Tracks B, C and D, run an optional bounded distillation pass ([prompts/distillation.md](../prompts/distillation.md)) only when complexity actually accumulated or when simplifying a validated Track C model might expose a cleaner governing mechanism—using **one builder + one short legibility/oracle diff check** by default (reserving parallel multi-family distillation for major Track C theoretical/model questions where competing simpler explanations could exist), with explicit permission to conclude *"already near minimal."*

**When to skip the 3-family loop (proportionality triage):**
- **Sound manuscript spine + bloated prose:** run `sci-edit` directly with `diff_invariants.py` (no Track A needed).
- **Patch releases, UX/presentation polish, or focused art drops between cycles:** run a **1-builder + 1-auditor** (or in-house + single-critic challenge) pass rather than a full 3-family cycle.
- **Short exploratory spikes or routine maintenance:** use an ordinary single session directly in the target repo.
- **Reserve the full 3-family loop** for work where independent architectural, conceptual, or adversarial red-teaming signal genuinely changes the outcome.

For Track B, [decide whether another cycle is warranted](../workflows/B-project-rebase.md#is-another-cycle-warranted) at cycle close and before staging B1. Reassess after B1 before B2. Compare the gain over the current version and a smaller intervention with the cost of development and ongoing support.

For Track C, [judge novelty, scientific interest and opportunity cost](../workflows/C-tabula-rasa.md#is-the-next-round-worth-it) after C1, after verifying C2 and after adjudicating C3. Keep the original question, the closest comparison and the value of a well-resolved null visible. A stop is a legitimate outcome at any stage.

## 1. Locate the project and register local paths

Inspect the local filesystem through your normal tools—start from a path the user supplies or neighbouring project directories. Never ask the user to paste reports or file trees that you can read directly.

Each active project lives in `projects/<slug>/` (with `brief.md`, `STATE.md`, optional `charter.md`, and local-only `local.json` and `work/`). Because `/projects/` is gitignored in `research-advisor`, you can keep `projects/` purely local on one machine or clone your own separate project-state Git repository directly into `projects/` (committing state updates with `git -C projects`) so multiple machines stay in sync without Git submodules or polluting the generic framework repository. Record machine-specific absolute paths in gitignored `projects/<slug>/local.json` copied from `local.example.json` (only paths actually observed on disk), and record stable source commits and portable project-relative references in `projects/<slug>/STATE.md`.

**Cross-machine continuity:** When switching hosts between cycles, pull `research-advisor` and `git -C projects pull --ff-only`, recreate a fresh host-specific `projects/<slug>/local.json` (never commit host paths), and sync any persistent read-only `~/shared/<slug>` reference/data pool onto the new host (via shared storage or script) before staging the next cycle's fresh isolated clones.

Before working in a scientific repository, read its own `AGENTS.md` / `CLAUDE.md` and `README.md`. An existing instruction to keep developing the science may conflict with Workflow A's writing-only brief—surface and resolve that conflict under the live user's direction rather than silently altering the scientific repo's instructions.

## 2. Establish a clean common baseline

Inspect the source repository before choosing a baseline commit:

```bash
git -C "$research_repo" status --short
git -C "$research_repo" rev-parse HEAD
git -C "$research_repo" worktree list
```

Record any relevant uncommitted or untracked files; never stash, reset, clean or commit unrelated work just to obtain a tidy baseline. The essential requirement is identical inputs for all three scientists.

For **Track A** (manuscript composition & rescue: **A-Rescue** or **A-Fresh**), write a neutral `INPUT.md` stating the Track A mode, allowed files, baseline commit, audience/venue/length constraints, the recommended evidence-first reading order, a short inventory of any excluded Supplement, and explicit exclusions. In **A-Fresh**, run a brief Stage A0 notes-vs-code triage first and include the final analysis/plotting scripts read-only alongside saved outputs and active decision notes so stale memos cannot mislead the writers; never preload one scientist's preferred narrative.

For **Track B**, check the decision in `STATE.md` before preparing B1. Once authorised, curate a single-commit snapshot with active code, tests, examples, design contracts and baseline evidence. Strip `git log`, `origin`, stale build dumps and prior agent roadmaps and handovers. Give the scientists the observed need without the adviser's recommendation.

For **Track C** (tabula-rasa research), start from a bare (or nearly bare) single-commit workspace containing only `INPUT.md` (the lead scientist's idea, North Star, motivation and constraints), minimal Track C isolation instructions, and optional hardlinked read-only primary data or reference PDFs under `resources/`—with zero prior code or AI ideation.

For **Track D** (open-source game dev), use either a curated single-commit rebase snapshot (stripping `git log`, `origin`, `HANDOVER.md`, stale roadmaps and build outputs) or a bare greenfield workspace, attaching shared read-only reference stories or art pools under `resources/` via `--resources-dir` so generative art tooling asymmetries never distort Stage 2 builds.

## 3. Separate adviser and scientist contexts (curated & tabula-rasa isolation)

The adviser runs from this repository. The three independent scientists (Codex, Claude, Gemini) run in their own isolated workspaces and receive only their assignment, common inputs and their own output destination. Never feed this adviser repository, its discussion archive, or another scientist's report into an independent round.

**Prefer single-commit, remote-free clones over raw worktrees across all four tracks:**

- A raw `git worktree` of an existing project exposes full `git log` history, prior AI review/rework memos (e.g. `manuscript/reviews/`, `HANDOVER.md`, stale roadmaps/check dumps), stale checklists, out-of-scope renderings, and the GitHub `origin` remote.
- Instead, build a clean single-commit baseline tailored to the track—allow-listed evidence + manuscript (or read-only scripts/outputs/notes in A-Fresh) for Track A; allow-listed active source, tests, examples and contracts for Track B; bare `INPUT.md` (plus optional small starter files) for Track C; curated rebase or bare greenfield workspace for Track D—together with minimal track-scoped `AGENTS.md`/`CLAUDE.md`/`GEMINI.md`.
- Clone that baseline into separate per-family paths (`~/codex/<slug>`, `~/claude/<slug>`, `~/gemini/<slug>`) and **remove `origin`** during independent rounds (`git remote remove origin`).
  - Removing `origin` eliminates accidental pushes to GitHub, prevents any scientist from fetching or listing peer branches on a shared remote, and avoids SSH/sandbox friction.
  - If off-laptop backup or multi-machine sync is wanted, the **adviser** (or user) can mirror frozen round snapshots to an optional private bare remote *after* each round closes—never shared live among scientists during independent work.
- `scripts/build-isolated-clones.sh` (`--workflow A|B|C|D`) implements this baseline-and-clone step (manifest-driven for Tracks A, B & D-Rebase; bare-workspace capable with optional `--resources-dir` for Tracks C & D-Greenfield).

**Shared read-only resources (reference PDFs, bulky frozen datasets or model outputs):**

- Keep small, project-owned inputs (figures, summary CSVs, bibliography, code) copied directly into the curated baseline commit.
- For **copyrighted third-party files** (full-text PDFs of cited papers) or **large frozen datasets/outputs** that should neither be committed to Git nor triplicated on disk, keep one master folder outside Git (e.g. `~/shared/<slug>/papers/` or `~/shared/<slug>/data/`), lock its *files* read-only (`find ~/shared/<slug> -type f -exec chmod a-w {} +`—keeping the master directory writable so you can add files later), and hardlink it into each clone's gitignored `resources/` folder:
  - Pass `--resources-dir ~/shared/<slug>` to `scripts/build-isolated-clones.sh`, or attach to existing clones with:
    `for f in codex claude gemini; do mkdir -p ~/$f/<slug>/resources && cp -al ~/shared/<slug>/. ~/$f/<slug>/resources/; done`
  - **Why hardlinks (`cp -al`) beat both symlinks and full copies:** (1) 1× disk usage on Linux/WSL ext4 (no triplication of GB-scale outputs or PDFs); (2) files sit inside each scientist's own workspace at `resources/`, avoiding desktop multi-root setup or `--add-dir` sandbox friction; (3) `cp -al` creates separate directory inodes per clone while sharing only read-only file inodes, so nothing written inside one clone's `resources/` can leak to peers or mutate shared files; (4) `/resources/` is gitignored, keeping third-party PDFs and large binaries out of Git. (On macOS APFS or across filesystems where GNU `cp -al` is unavailable, `cp -cR` or `build-isolated-clones.sh`'s copy fallback handles it automatically.)

**Dedicated primary-writer workspace (`~/writer/<slug>`):**

- When using a **fresh primary writer** to compose the final manuscript (in Track A after scientist drafts, or via Fast-track `A-Fresh` after Track B/C), stage a dedicated, remote-free clone at `~/writer/<slug>` using `scripts/stage-writer-workspace.sh` (pass `--grist-dir <dir>` if frozen drafts sit under `projects/<slug>/work/` or cycle-named folders, or `--no-grist` for Fast-track `A-Fresh`).
- Keeping the writer separate from `~/{codex,claude,gemini}/<slug>` leaves all three scientist clones clean and intact for the **final scientific-fidelity audit** on the finished manuscript.
- Place frozen scientist drafts and the adviser's verified audit synthesis inside a gitignored, read-only (`chmod a-w`) `grist/` directory inside `~/writer/<slug>`, alongside the curated primary evidence and `output/ASSIGNMENT-WRITE.md`. This gives the fresh writer full visual and textual context in one desktop window with zero cross-workspace friction.

**Context and memory hygiene:**

- **Forbid any shared discussion or correspondence board** in every independent scientist prompt, and disable MCP servers at the CLI layer where supported (Section 4).
- **Avoid destructive memory pruning.** Using fresh directory paths (`~/claude/<slug>`, `~/codex/<slug>`, `~/gemini/<slug>`) prevents per-project auto-memory tied to the original repository path from loading automatically without deleting useful memory from the original project. Still instruct scientists to ignore any cross-workspace memory or prior chats about the study.
- Never overwrite preserved candidate outputs; use versioned filenames inside gitignored `output/` (`output/A1-assessment.md`, `output/A2-main.md`, etc.).

## 4. Prepare and launch a substantial assignment

Render one local launch copy per scientist under gitignored `projects/<slug>/work/`, filling exact paths and scientist identity, **and copy each scientist's own prompt into its workspace at `output/ASSIGNMENT-<round>.md`** (which is gitignored inside the clone). Keep substantive wording and inputs identical across all three.

**Track B & C pre-flight and compute-routing hygiene:**

- **Host-runtime pre-flight:** Before staging Stage 2 execution (`B2`/`C2`), spend 5 seconds checking the host toolchain (R/Python version, installed vs. absent packages, and any `.Rprofile`/`renv` or `.venv` autoloaders that would stall fresh clones) and record the verified facts in `output/ASSIGNMENT-[B2|C2].md`.
- **Keep `CHARTER.md` inside gitignored `output/`:** Placing `output/CHARTER.md` beside `output/ASSIGNMENT-[B2|C2].md` keeps `git status` empty and prevents top-level non-standard-file NOTEs during package builds (`R CMD check`).
- **Remote compute & detachable `tmux` routing:** Never anchor multi-hour Stage 2 simulations exclusively to a local laptop when remote servers, resizable cloud VMs or HPC queues are available. In gitignored `output/ASSIGNMENT-[B2|C2].md` (never in tracked public repo files), remind scientists to offload heavy parallel runs inside detachable `tmux` sessions under **isolated per-family remote directories and session names** (e.g., `<remote-scratch>/<slug>/{codex,claude,gemini}`) so peer isolation holds off-laptop too.

**Primary launch surface — Desktop apps (recommended for interactive monitoring):**

- Open each scientist's isolated clone in its own desktop app (Codex Desktop → `~/codex/<slug>`, Claude Code Desktop → `~/claude/<slug>`, Antigravity Desktop in a separate window/session → `~/gemini/<slug>`).
- Select the assigned model (e.g. `gpt-6.2-astra`, `Fable`, `Gemini 4 Carbon (High)`) and send one line:
  `Read output/ASSIGNMENT-A1.md and follow it. Save your assessment to output/A1-assessment.md.`
- Desktop sessions let you monitor progress, resolve genuine blockers, and keep a thread alive across rounds when useful, without fighting CLI OAuth expiry or headless permission flags.
- *Isolation caveat:* Desktop apps keep global MCP servers attached unless toggled off, so keeping scientists away from any discussion/correspondence board relies on the explicit ban in `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `INPUT.md` and the assignment prompt.

**Optional CLI launch surface (setup and headless batch runs):**

On Linux/WSL where `claude` and `codex` are nvm-managed and `agy` lives under `~/.local/bin`, ensure both are on `PATH` (or invoke by path):

- **Codex (`gpt-6.2-astra`):**
  `codex exec -m gpt-6.2-astra --ignore-user-config -s read-only -C ~/codex/<slug> -o ~/codex/<slug>/output/A1-assessment.md - < <prompt_file>`
  (`--ignore-user-config` skips `$CODEX_HOME/config.toml` and MCP servers while retaining auth; switch to `-s workspace-write` for writing/coding rounds.)
- **Claude (`fable`):**
  Run from `~/claude/<slug>`:
  `claude -p --model fable --effort high --strict-mcp-config --mcp-config '{"mcpServers":{}}' --allowedTools "Read,Glob,Grep" < <prompt_file> > ~/claude/<slug>/output/A1-assessment.md`
  (Use the public alias `fable`, not a version-suffixed string; refresh expired CLI auth with `claude auth login` or use Claude Desktop.)
- **Gemini (`gemini-4-carbon-high`):**
  Run from `~/gemini/<slug>`:
  `agy --model gemini-4-carbon-high --new-project --settings '{"permissions":{"allow":["read_file('"$HOME"'/gemini/<slug>)"]}}' -p "Read output/ASSIGNMENT-A1.md and follow it. Return your full assessment directly." > ~/gemini/<slug>/output/A1-assessment.md`
  (Verify the exact model slug with `agy models`. Because `-p` consumes the next token as the prompt string, always place `--model` and other flags *before* `-p`. Keep the Gemini scientist completely separate from a Gemini adviser session.)

Always re-verify CLI flags and model slugs with `--help` or `agy models` after harness updates. Running three sessions of one underlying model is not a cross-family experiment; any substitution must be explicit.

## 5. Read results directly (no message bus)

Register each workspace and per-round output path in `projects/<slug>/local.json`. Every scientist report should carry a short header naming the baseline, its actual model/harness if known, and `Status: ready for review` or `Status: blocked` with a concrete reason.

Read completed outputs directly from disk and verify that they answer the assigned stage—do not infer completion from a branch name or file existence alone. If one scientist asks a factual input question, resolve it from the record and supply any material input correction equally to all three scientists without relaying the first scientist's interpretation.

## 6. Compare, audit and decide

Keep submissions frozen before comparison or review. Never rely on a scientist's self-reported checks alone—for manuscript rounds (A2), run a fast apples-to-apples adviser audit across all three drafts and the baseline:
- **Word counts** on one identical Pandoc `--citeproc` plain-text whitespace pipeline (bibliography suppressed), checking both Abstract and total (body + tables + declarations + captions).
- **Citation-key resolution and diff** against the project bibliography and baseline—specifically flagging any dropped co-author or core methodological citations and any unverified keys.
- **Freshness check** (e.g. 8-word n-gram overlap against baseline body text) to confirm genuine fresh composition rather than light patching, plus a sweep for stray build markup or anonymity leaks.
- **Primary-evidence spot-checks** against source CSVs/tables whenever two drafts disagree on a number, qualifier, or denominator (in the `rc-dates` pilot, this caught a double-counted simulation row total and verified a missing all-date comparator directly from CSV).

**Skip redundant intermediate cross-critique when a direct adviser audit suffices.** If the drafts are heading into a fresh primary writer session (`~/writer/<slug>`), asking the three scientists to cross-critique each other's intermediate drafts burns attention on prose you are about to replace. Reserve the three scientists' critical pass for a **final scientific-fidelity audit** of the primary writer's unified manuscript. In Tracks B and C (project rebase or tabula-rasa research), by contrast, **fresh-session, read-only Stage 3 cross-critique** over a self-contained frozen `output/[b3|c3]-packet/` (with adviser-verified build, test/oracle, and uniform parent+worker process-tree RSS benchmarks) has exceptionally high ROI: starting brand-new chat threads eliminates compacted Stage 2 logs and defensive attachment, and independent model families routinely catch unique release-blocking bugs or methodological flaws the others miss.

**Default finishing toolchain for Track A manuscripts (`sci-draft`, `sci-edit`, `scrivmark`, `makedoc`):**
- **Drafting and editorial review.** Keep `sci-draft` optional (Light mode) in A2 and skip `sci-edit` on intermediate drafts. At A3a the primary writer uses `sci-draft` (Full mode) and `sci-draft`'s `draft_check.py`, routing the Headline Crosswalk, Cut List and Term Map into `FINAL-coverage.md` outside the article and the adviser’s review. At A3b arrange a separate fresh-context `sci-edit` review pass. By default the writer applies genuine fixes and verifies zero silent drift with `sci-edit`'s `diff_invariants.py` (or, in a shorter 1-bounce run, freezes after A3a so the adviser incorporates supported fixes directly into the A3c starting text). The adviser then freezes the return, checks it against primary evidence, incorporates any remaining evidence or display-assembly fixes, and logs them in `adviser-review.md`. Pass `FINAL-coverage.md` (not the adviser’s review) into Stage A4 for fidelity checks, and avoid polishing a structurally broken draft with `sci-edit` before Track A.
- **Independent copy-edit.** Run [A3c](#track-a-copy-edit) on the checked reading copy. Ask the lead scientist to select the editor models before launch, even if the drafting team used the same apps.
- **Human line edit.** Prepare the [two Track A artefacts](../workflows/A-manuscript-rescue.md#lead-author-review) using the checklist below. The lead scientist edits the clean Scrivmark copy and can consult the separate adviser’s review at any time.
- **Build and `living-paper` trio (`makedoc` + `living-paper`):** When transitioning from Track B or C to a paper, accrete the structured evidence backbone (`estimands.md`, `claims.csv` `provisional → supported`, verified `refs.yaml`, deterministic figure scripts) during B/C rather than rolling manuscript prose, then bootstrap `living-paper` (`init_paper.py`) and enter Track A (`A-Fresh`, standard or fast-track). Once `main.md` is fidelity-audited and bound (`[value]{.Cxx}`), sequence the trio in Stage A5: `main.md` + `figures.md` (`make -C manuscript check` / `make -C manuscript`) → scientist-aligned `supplement.md` and `for-agents.md` → new or reconciled two-page `brief.md` (`sci-draft` Light mode / `brief-craft.md` + `draft_check.py --brief`, verified by scientists and `makedoc` for ≤ 2 A4 pages) → `CITATION.cff` and Zenodo DOI.

Do not average incompatible scientific claims or patchwork-stitch favourite paragraphs across drafts (which recreates accretive prose). Pick one coherent structural spine, compose fresh in one voice, apply evidence-backed fidelity fixes, and move to collaborator review or release.

### Track A copy-edit

**Assemble the review copy before starting Scrivmark.** Preserve the frozen writer return, including when the adviser applied the A3b fixes. Work on a tracked branch in a dedicated review workspace. Record the writer’s version and the adviser’s incorporated edits separately. Recheck material changes against the evidence, including numbers, units, qualifiers, citations and attribution.

- Use the first substantive discussion of each display to place its complete block inline. Keep caption text, identifiers, sizing and working links to the verified graphics. Check paths relative to the assembled file. Keep tables inline too.
- Scrivmark reads files in the configured order. Listing a captions file after the main text can leave all the figures under a trailing References heading. Project build placeholders such as `<div id="figures"></div>` do not place them for you. Omit spent placeholders and exclude any already incorporated caption file from the review file list.
- With a generated bibliography, let the renderer supply the final References heading. Remove any redundant empty heading from the review copy. With a manual list, retain its heading and entries together and disable duplicate generation. Preserve real reference text and notes.

For example, track the assembled Markdown, figures and reference data, run `scrivmark init text/article.md` in the new workspace and check `scrivmark.toml` before `scrivmark start`. This configuration uses one assembled article and a CSL YAML bibliography.

```toml
[manuscript]
files = ["text/article.md"]
bibliography = ["references/refs.yaml"]
```

**Pin the inputs before copying.** Compare the assembled article and captions with the frozen writer files and the agreed A3b changes. Check the actual displays and references. Record the source version, assembly commit, title, editable paths and SHA-256 of each assembled text in `STATE.md`. Compute these from the checked reading copy, never from an editor’s folder. A title, filename or recent timestamp cannot identify the paper.

1. Set `$assembly` to the dedicated review repository and `$work` to the project’s private work folder. List the assembled article, any current in-scope public brief, linked assets, bibliography, optional read-only agent paper and `scrivmark.toml` in `$work/a3c-files.txt`, one relative file path per line. Only the article and any editable brief, in that order, belong in `manuscript.files`. Exclude project briefs, evidence, prior versions, coverage notes and reviews.
2. In `$assembly`, generate `INPUT.sha256` with `shasum -a 256` over the listed files. Add `INPUT.sha256` to the manifest. In `$work/A3c-INPUT.md` name each role, audience, venue and limits. From the framework root use the [clone builder](../scripts/build-isolated-clones.sh) with a new project suffix.

```sh
scripts/build-isolated-clones.sh --workflow A --project "${slug}-a3c" \
  --source-repo "$assembly" --manifest "$work/a3c-files.txt" \
  --input-md "$work/A3c-INPUT.md" --baseline-dir "$work/a3c-base"
```

3. Check the baseline inventory against the manifest and record its full commit in `STATE.md` as the common base. Keep each `~/{codex,claude,gemini}/<slug>-a3c` path, model, reviewer and round under `participants.<family>.rounds.A3c` in ignored `local.json`, separate from the author’s `scrivmark` entry. In each selected clone run `SCRIVMARK_AS="$reviewer" scrivmark start --statement "Independent copy-edit" --json`, then `scrivmark open "$round" --as "$reviewer" --json` with the returned ID. Use distinct reviewer names and initials. Render the [assignment](../prompts/A3c-copy-editor.md) at `output/ASSIGNMENT-A3c.md`.
4. Before launch, check the clone against the recorded values from the adviser workspace. Repeat with `returned` in place of `open` before considering any proposal. Append the brief’s SHA-256 only if it is editable. The [check](../scripts/check-a3c.py) uses Python 3.11+ and Scrivmark with `exchange`.

```sh
uv run --offline python scripts/check-a3c.py open "$clone" "$base" "$round" "$article_sha256"
```

Give the lead scientist one launch line per selected app. Fill in the identity from the adviser’s records so the prompt works even if the wrong folder is open.

> Work only in `[absolute clone path]`. Verify Scrivmark round `[round ID]` and base `[full packet commit]` before following `output/ASSIGNMENT-A3c.md`. Stop and report any mismatch. Return this round locally.

On mismatch, preserve the work, stop that handover and restage from the checked text. Never substitute the source repository or transfer edits across versions by default.

**Compare the returns.** Freeze each returned record, diff, threads and receipt in private project work. Inspect `scrivmark exchange --json` and the text against the common base. Record the actual models and reasons for material decisions in `STATE.md`. Apply accepted wording to the dedicated author copy, resolving overlaps in context. Keep editor branches separate. Verify the resulting changes, including the brief if supplied.

### Track A author review

After [A3c](#track-a-copy-edit), commit the clean copy and start a separate Scrivmark round for the lead author. Keep the inline displays and single final reference list. Include the clean brief if in scope. Retain the editor returns for inspection without loading their comments or decisions into the author’s round.

**Prepare the assessment separately.** Write the [adviser’s review](../examples/track-a-manuscript-rescue/adviser-review.md) under the project’s ignored `work/` directory. Use local assets and link to evidence. Keep the assessment out of the Scrivmark file list, blind review packets and submission. From the framework root, render the standalone report with the [included stylesheet](adviser-review.css) or an equivalent local template.

```sh
review_dir="projects/<slug>/work/author-review"
pandoc "$review_dir/adviser-review.md" --standalone --math-method=mathml \
  --resource-path="$review_dir:." --css=docs/adviser-review.css --embed-resources \
  -o "$review_dir/adviser-review.html"
```

**Verify both links before handover.**

1. Inspect `scrivmark status --json` for the correct reviewer, open round and base commit. A fresh round starts with zero drafts, threads and changes. Run `scrivmark serve` in that workspace and check the actual viewer. Follow the figure links. Compare the order and count of displays, captions, equations and bibliography entries against the approved inputs. Check images load, citations resolve and the sole References heading follows the last manuscript section.
2. Open the standalone HTML offline. Check readability, links and the distinction between edits already made and decisions still needed. Record the versions and checks in `STATE.md`. Keep the workspace, round, base, local viewer address and assessment path in ignored `local.json`. Recheck the live address on resumption.
3. If the author has already begun, preserve the existing round. Inspect and back up the current edits and thread anchors before any repair. Preview the smallest change, then verify comment identities, text, placement and the author’s edits afterwards. Never clear a live review to meet the fresh-round checks. Identify any layout-only changes for the writer at handback.

## 7. Keep the process light (and archive-clean when done)

Update `projects/<slug>/STATE.md` at meaningful transitions only. Keep completed manuscripts and heavy research artifacts in their project workspaces, never in this adviser repository. After finishing a pilot, add a short retrospective noting what improved the science or prose, what consumed attention, and what should change in the reusable playbooks or prompts.

Use the [Track B cycle close](#closing-a-track-b-cycle) or [Track C shelving procedure](#shelving-a-track-c-project) where applicable. For work landed upstream, the shared pilot archiver is `scripts/archive-pilot-clones.sh`.

- **Pass `--base-repo <upstream-repo>` whenever the work has landed upstream** (standard for Tracks A, B, D and shipped Track C). The script fetches every workspace's `HEAD` (and any extra local branches) into one bare Git database, subtracts every Git object already present in the upstream repo's permanent refs (`origin/*` + tags, or local branches + tags if remote-free), packs only strictly unique pilot Git objects (zero working-tree copies, zero duplicated baseline/upstream assets, zero generated builds/caches), writes a one-command `RESTORE.sh`, and proves lossless restoration with `git fsck --full --strict` against an isolated base clone before writing the zip. For multi-hundred-MB or >1 GiB live pilot clones, this typically produces a ~1–5 MB lossless archive—and in subsequent cycles of an existing repo, non-regenerable baseline files are subtracted automatically because they already live upstream.
- **Omit `--base-repo` for a self-contained pilot history.** The script deduplicates the workspaces into `git/pilots.bundle` and checks the restored commits and trees. Its default report selection covers only small, top-level files of selected types. Inspect ignored and nested evidence separately before any deletion.
- **Keep scientist `output/` reports/scripts and adviser frozen records small and clean:** `--adviser-work` automatically skips unpacked candidate/export trees (`candidate-*`, `export/`, `baseline/`, `b3-packet/`, `c3-packet/`, `d3-packet/`) and large patches/zips while preserving Markdown reports, manifests, verification JSONs, reproducers and small logs.
- **Deletion is separate for Track B and shelved Track C.** The general `--delete-sources` option removes the supplied directories after the script's Git and ZIP checks. Those checks cannot detect omitted evidence or prove scientific replay. Do not use the option on either of these paths.

### Closing a Track B cycle

Close the **cycle**, including a B1 that ends without B2. Keep the upstream repository, published releases, DOIs, claims, regression fixtures and shared data available. Incubation and conclusion grant no authority to archive a GitHub repository, retire support or remove the maintained checkout.

1. **Record the baseline and decision.** In `STATE.md`, identify the actual release tag or last verified commit, protected contracts, evidence, limitations and [development decision](../workflows/B-project-rebase.md#is-another-cycle-warranted). If no pilot workspaces exist, retain the decision and any unique records without creating a pilot ZIP.
2. **Inventory temporary copies.** Confirm jobs have finished. Check ownership, paths, branches, stashes, worktrees, uncommitted changes, untracked and ignored files, including separate review, integration and audit workspaces. Compare commits, trees and output hashes with frozen submissions. Keep verified copies of any unique evidence the archive filters omit, such as nested reports, outside the cleanup set. Exclude regenerable staging, credentials and restricted material from the ZIP.
3. **Pack without deleting.** Review the histories, top-level outputs and configured remote URL before packaging. Use absolute paths, a new private destination outside the cleanup set and one `--workspace` per actual pilot. Include `--base-repo` only when those upstream objects will remain available. Without a durable base, omit that option for a self-contained pilot bundle.

   ```bash
   umask 077
   bash scripts/archive-pilot-clones.sh --project "$slug-$cycle" \
     --output "$archive" --base-repo "$upstream" \
     --workspace "codex=$codex_dir" --workspace "claude=$claude_dir" \
     --workspace "gemini=$gemini_dir"
   shasum -a 256 "$archive"
   ```

4. **Test the saved archive.** Extract it into fresh space. From the extracted root run `bash RESTORE.sh "$verified_base" "$new_bare_dir"` against an independent checkout of the durable upstream, or `bash RESTORE.sh "$new_bare_dir"` for a self-contained bundle. Compare restored commit and tree IDs, reports and retained evidence with the inventory. Replay decisive checks from recovered material and declared prerequisites. For B1 alone compare the question, assignments and reports by hash. A mismatch, missing dependency or failed replay blocks deletion.
5. **Clean up within authority.** Recheck the ZIP digest and live inventories. Remove only unchanged, verified, authorised temporary clones and regenerable staging. Leave anything shared, changed or unaccounted for in place. Record the archive location, SHA-256, required base, recovery result, removals and exceptions in `STATE.md`. Verify the maintained release remains accessible. Do not prepare the next workspaces as part of cleanup.

### Shelving a Track C project

This is the [stop exit](../workflows/C-tabula-rasa.md#stop-and-shelve). The adviser does the close-out. A recommendation, a pause or a null result alone does not authorise deletion. Carry forward the lead's actual decision and any authority already given for cleanup and remote changes. Leave unapproved actions pending.

1. **Freeze and inventory.** Confirm jobs have finished. Locate the adviser folder, dedicated science repository and every pilot, including separate review clones. Check ownership, `git status --short --ignored`, branches, stashes, worktrees, remotes and nested evidence. Compare files and IDs with frozen receipts. Resolve discrepancies without discarding unique work.

2. **Select a minimum viable record.** Under ignored `work/`, prepare a new private `selected/` directory.

   - Write `DECISION.md` with the question, stage, evidence for and against, decision authority, reason to stop and reopening condition. Put the inventory, prerequisites, omissions and restore and replay commands in `README.md`.
   - Add only this project's adviser records, charter if reached, ledger with its actual claim status, decisive proofs or outputs, checks and references. Include unique review packet edits, manifests and reconstruction instructions. For C1 the question, reports, closest evidence and judgement may suffice.
   - Account for ignored files, submodules and Git LFS payloads separately. Use stable identifiers and hashes for external inputs. Keep restricted data in approved storage. Exclude session transcripts, credentials, downloaded papers, caches and redundant working trees.

3. **Package privately.** Review every supplied history and `output/` first. [`shelve-track-c.py`](../scripts/shelve-track-c.py) takes the staged records, optional dedicated source history and explicitly named pilot histories and outputs. It includes nested output files, skipping the generated top-level `output/c3-packet/`. It omits other ignored files, `resources/` and the rest of `projects/`. Stage any missing evidence yourself. Never pass `--base-repo` or `--delete-sources` on this path.

   From the framework root, set `slug` to the project name. Omit absent repositories and add a separate `--workspace` for each additional checkout (e.g. `codex-c3`). Use Python 3.11+, Git, Bash, zip and unzip.

   ```bash
   uv run scripts/shelve-track-c.py --project "$slug" \
     --records "projects/$slug/work/selected" \
     --source-repo "$HOME/papers/$slug" \
     --workspace "codex=$HOME/codex/$slug" \
     --workspace "claude=$HOME/claude/$slug" \
     --workspace "gemini=$HOME/gemini/$slug"
   ```

   The helper writes `~/archive/shelved_ideas/<slug>-YYYY-MM-DD.zip` with owner-only permissions, refuses overwrite and prints its SHA-256. Use `--output` for another new private ZIP outside all working folders. It checks file contents, restores the available Git bundles and verifies commit and tree identities. It never deletes originals, changes remotes or executes supplied project code.

4. **Prove recovery from the saved ZIP.** Check the outer digest and extract to a fresh directory away from the originals. At the extracted root, run `shasum -a 256 -c SHA256SUMS`. Compare `ORIGINS.json` and the evidence with the frozen inventory.

   - Where present, restore the source with `git clone git/science.bundle ../science` (or `git clone --mirror git/science.bundle ../science.git` for all refs) and the pilots with `bash RESTORE.sh ../pilots.git`. Use new destinations. Pair each `refs/pilots/<label>` checkout with `reports/<label>/` under its `output/`.
   - Run the documented decisive checks offline using only recovered material and declared prerequisites. Compare results with frozen outputs. For a pre-execution stop, check the inputs, assignments, reports and decision by hash. **Missing evidence or a failed replay blocks removal.**

5. **Resolve the remote separately.** Check the science repo's remotes and confirm the owner, exact repository, live refs and archive status on the host. Distinguish local commits from pushed work. For local-only work create no remote and push nothing. If ownership or access is unclear, retain the checkout and record the uncertainty.

   On GitHub check `gh repo view OWNER/REPO --json nameWithOwner,url,isArchived`. Only for a confirmed, dedicated project repository with authority to archive, use `gh repo archive OWNER/REPO` and verify `isArchived`. Never archive a shared repository, another owner's fork, the framework or the project-state hub.

6. **Clean up only verified, authorised paths.** Recheck the ZIP digest and live file inventories immediately before removal. Retain anything changed, shared or unaccounted for. Remove the named pilot clones, disposable staging, caches and obsolete machine paths. Remove a dedicated science checkout only when explicitly in scope and independently recoverable. Leave shared resources, unrelated work and Git history intact.

   Keep a short `brief.md` and [`STATE.md`](../examples/track-c-tabula-rasa/shelved.md) with the decision, lesson, reopening condition, private archive locator, size, SHA-256, tested commands and outcomes, remote status, removals and exceptions. Check the final inventory. Report incomplete cleanup plainly.

## 8. Multi-cycle phased programmes (Tracks B, C & D)

Scientific tools, open-source games and larger research programmes can advance through **versioned, stamped cycles** (`v1.0 → v1.1 → v1.2`, or Phase 1 → Phase 2 → Phase 3). For Track C this applies only after a decision to extend a verified foundation. A shelved idea needs no stamp.

- **Cycle 1 (Foundation / Rebase or Greenfield) vs. Cycle N (`N ≥ 2`, Additive Tranche):**
  - *Cycle 1* keeps architecture open (backwards compatibility off by default) to establish the core spine, data/engine contracts, and verification oracles.
  - *Cycle N* builds **strictly additively** on top of the locked Cycle-1 foundation unless the lead scientist explicitly authorises a breaking major-version cycle. Public APIs, serialized formats, replay/save bundles, cartridge contracts, and prior-phase verified baseline claims are protected invariants — Stage 1 designs the new tranche *inside* those locked contracts rather than proposing another rewrite.
  - **Track C → Track B transition.** An approved extension of a stamped Track C foundation follows Track B. Use the [same investment decision](../workflows/B-project-rebase.md#is-another-cycle-warranted) before preparing B1. A genuinely independent bare-slate question can start a fresh Track C.
- **Programme layout & durable roadmap:** For multi-cycle work, keep top-level `projects/<slug>/STATE.md` as the programme index, add an optional `projects/<slug>/roadmap.md` capturing planned tranches and a *"permanently out of scope"* fence, nest cycle records cleanly (`projects/<slug>/v1.1/{STATE,brief,charter}.md` or `charter-cycleN.md`), and use cycle-qualified workspace slugs (`~/{codex,claude,gemini}/<slug>-<cycle>`).
- **Stamp and close.** Confirm the landed release, green CI, tag, optional DOI and applicable evidence ledger. Export compatibility and regression fixtures such as replay bundles, save files or locked result tables. Follow [§7](#7-keep-the-process-light-and-archive-clean-when-done) to retire temporary workspaces.
- **Track B decision.** Conclude successfully, maintain, incubate or commission a full cycle. [Incubation](../workflows/B-project-rebase.md#incubation-in-practice) records a missing observation, its likely source and what it would change. New evidence prompts reassessment. Neither time elapsed nor a roadmap entry starts work. Distillation and a commissioned Track A handoff are separate decisions. Use the [Track C](../workflows/C-tabula-rasa.md#cycle-1-exit) and [Track D](../workflows/D-game-dev.md) playbooks for their respective exits.
- **Reset only when proceeding.** For an authorised next cycle, verify the chosen tag and any intervening fixes, build fresh single-commit clones and stage the protected fixtures read-only. Reuse persistent `~/shared/<slug>` resources. Never carry old pilot workspaces forward.
- **Lightweight inter-cycle tier:** Not every version bump needs a full 3-scientist cycle. Maintenance patches, UX/presentation polish, or focused art drops between major cycles can run as a **1-builder + 1-auditor** (or in-house + single-critic challenge) pass while still logging provenance in `STATE.md`.
