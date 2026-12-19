# Track B: Project rebase & phased development

**Use when:** Picking up a partially built, stalled, or sprawling repository (**Cycle 1 — Rebase & Foundation**), OR extending an already-stamped codebase, scientific tool, or research programme through **versioned, additive milestone tranches** (**Cycle N — Additive Extension**, including Phase 2+ of a project that started in [Track C](C-tabula-rasa.md)).

**Multi-cycle default:** Expect Track B projects to progress across stamped cycles (`v1.0 → v1.1 → v1.2` or Phase 1 → Phase 2 → Phase 3) following [`docs/operating-notes.md` §8](../docs/operating-notes.md#8-multi-cycle-phased-programmes-tracks-b-c--d). Keep Cycle 1 open to architectural redesign, lock the core spine and compatibility invariants for Cycle N (unless an explicit breaking major cycle is authorised), and use lightweight **1-builder + 1-auditor** passes for maintenance patches or focused UX polish between heavy 3-scientist cycles.

**Track boundaries:** Do **not** import Track A's science-complete assumption here, and do not use Track B to reopen a Track A manuscript rescue. If you are starting from a bare (or nearly bare) repository with an idea and no prior code or ideation, start Cycle 1 in [Track C: Tabula-rasa research](C-tabula-rasa.md).

**Default: not paper-shaped until the lead scientist pulls the trigger.** Resist agents' reflex to turn every tool, model or analysis into a journal manuscript prematurely. Establish upfront whether the primary product is a **reusable scientific tool/package**, a **research analysis**, or a **benchmark/dataset**—keeping technical documentation thorough without forcing paper ceremony before the lead scientist chooses to write a paper.

## Stage 1 — Curated baseline & independent conception (B1)

1. The lead scientist supplies the repository (or stamped Cycle `N−1` tag), motivation, North Star, optional durable `roadmap.md`, and any known pain points or constraints.
2. Build fresh curated single-commit, remote-free clones (`scripts/build-isolated-clones.sh --workflow B`) — never reuse dirty clones from a previous cycle. Strip `git log`, `origin`, stale check/build dumps, and prior agent handovers while keeping active code, tests, examples, data, and design contracts. For **Cycle N (`N ≥ 2`)**, also attach **frozen cross-version compatibility / regression fixtures** from Cycle `N−1` (e.g., replay bundles or locked Phase-1 baseline tables) and reuse persistent `~/shared/<slug>` read-only resources via `--resources-dir`.
3. Issue [B1-project-rebase.md](../prompts/B1-project-rebase.md) independently to all three scientists in cycle-scoped workspaces (`~/{codex,claude,gemini}/<slug>` or `<slug>-<cycle>`), declaring explicitly whether this cycle is **Cycle 1 (Rebase / Foundation)** or **Cycle N (Strictly Additive Tranche on locked foundation)**.
4. Ask each scientist for:
   - **Cycle 1:** a frank diagnostic of the inherited repo (what is sound vs. dead weight, what to delete/rewrite with no backwards compatibility unless required), 2–3 distinct rebase directions with one recommendation, minimum defensible contribution vs. stretch goals, verification oracles/gates, and risks.
   - **Cycle N:** clean design of the new tranche *within* the locked architecture and compatibility contracts (API/schema seams, edge cases, new oracles/benchmarks, non-regression checks against frozen Cycle `N−1` fixtures, and explicit scope fence). Allow bounded checks of the workspace and primary sources — no coding or refactoring in B1.

## After B1 — Compact project charter (reward & invariant design)

Compare the three independent rebase conceptions before shared deliberation, then write a compact charter following `docs/operating-notes.md` §0 (specify outcomes, hard epistemic/engineering invariants and falsifiable checks; leave internal architecture unconstrained):

- The core North Star and why it matters (explicitly clarifying tool-first vs. study-first).
- What inherited contracts must hold vs. what legacy clutter may be dropped cleanly.
- Minimum defensible completed contribution and essential deliverables.
- Optional stretch goals that must not block completion.
- Hard epistemic and engineering guardrails, resource bounds and decisions that materially change the objective. When setting performance gates on software, state a **single-unified-engine invariant** explicitly so a fast-optimising scientist speeds up the composable tool rather than bolting on a fixed-schema compiled sidecar.
- Common evaluation standard: analytical/exact oracles, protected checks, uniform resource budgets (parent + worker process-tree memory), and independent reproduction.
- Honest stopping criteria for an infeasible, negative or null result.
- How the completed contribution will reach its intended audience (public package/PR/release, archive, docs/examples, or—only when explicitly triggered—a manuscript).

**Plain-English gut-check before launching B2:** Give the lead scientist a concise, jargon-free 1-minute summary of *"what the scientists are actually keeping, rewriting, testing, and proving"* before commissioning heavy B2 runs. This catches goal drift (such as paper framing creeping into a software rebase) while changes are still free.

## Stage 2 — Independent autonomous execution (B2)

- Run a quick **host-runtime pre-flight** before staging B2 (checking installed R/Python versions, available libraries, and any `.Rprofile`/`renv` or `.venv` autoloaders that would stall fresh clones). Place the frozen charter inside gitignored `output/CHARTER.md` alongside `output/ASSIGNMENT-B2.md` ([BC2-execution.md](../prompts/BC2-execution.md)) so `git status` and package checks stay clean.
- Require scientists to **profile and record the unmodified baseline first** before refactoring, and lock any comparative study design before production runs.
- Give each scientist the same frozen input packet and its own remote-free workspace. For third-party reference PDFs or bulky frozen datasets/outputs, keep one read-only master folder (`~/shared/<slug>/`, files `chmod a-w`) and hardlink it into each clone's gitignored `resources/` via `--resources-dir` (`docs/operating-notes.md` §3).
- **Remote compute & detachable `tmux` routing:** Never anchor multi-hour runs solely to a local laptop when remote servers, resizable cloud VMs or HPC queues are available. In gitignored `output/ASSIGNMENT-B2.md`, authorise offloading heavy parallel runs inside detachable `tmux` sessions under **isolated per-family remote directories and session names** (keeping hostnames strictly in gitignored local files, never in tracked public files).
- Each scientist determines its own architecture and internal decomposition, resolving ordinary choices autonomously while recording consequential assumptions, failed approaches and limitations. Bring back only true objective changes or unavailable essential inputs.

## Stage 3 — Independent verification, fresh-session cross-critique (B3) and convergence (B4–B5)

- **Adviser verification first:** Independently verify all three frozen `git archive HEAD` snapshots on disk (tests, build/package checks, uniform process-tree memory & runtime gates, and key numerical spot-checks)—never rely on completion claims or parent-only memory metrics alone.
- **Fresh-session read-only B3 cross-critique:** Stage a self-contained read-only review packet (`output/b3-packet/`) inside each workspace containing frozen snapshots of all three candidates plus the adviser's verified metrics table, and issue [BC3-cross-critique.md](../prompts/BC3-cross-critique.md) in **brand-new chat threads** (avoiding B2 log compaction and defensive attachment). Fresh cross-family red-teaming is fast and catches unique release blockers each family alone misses.
- **Adjudicate on evidence, not consensus:** Independently reproduce every claimed blocker on disk. Separate **scientific/design integration** from **code integration**: choosing one clean maintained backbone and harvesting specific verified fixes from peers beats merging three architectures.
- **Single-builder hardening + short diff audit (B4–B5):** Export the winning backbone to a fresh remote-free integration clone and use [BCD45-hardening-and-audit.md](../prompts/BCD45-hardening-and-audit.md): commission one builder (e.g., the larger-allocation family) to execute the verified blocker/harvest checklist with full tests (Part 1), then run a short fresh-session read-only `GO / FIX-FIRST` diff audit by the winning-design family (Part 2) before landing onto the upstream repository via a history-preserving PR (letting live CI verify all target platforms).
- **Optional post-validation distillation (between B4 and B5, only if warranted):** Because Track B already strips legacy baggage in B1–B2, skip distillation when the converged codebase is already lean. When a major milestone or multi-cycle build has accrued accidental complexity, run one bounded [distillation pass](../prompts/distillation.md) against the locked B4 test/output oracle before the B5 legibility and diff audit (`docs/operating-notes.md` §0).
## Evidence accretion & optional `living-paper` handoff (Track B → Track A)

- **Accrete evidence, not manuscript prose during B1–B5:** Do not maintain a rolling draft manuscript while code, APIs, or models are still changing — accretive prose goes stale and anchors later writing. Instead, let the structured `living-paper` evidence backbone accrete cleanly alongside converged milestones:
  - Keep `estimands.md` (or Charter scope bounds) explicit as definitions settle.
  - Record verified empirical/benchmark findings in `claims.csv` (`provisional` in Stage B2/B4 → upgraded to `supported` after independent Stage B3/B5 verification, with exact reproducing commands and limits).
  - Accumulate compact summary CSVs, deterministic figure scripts, and verified DOIs in a starter `refs.yaml` as primary sources are used.
  - For tool-first packages, maintain an operational `docs/for-agents.md` usage/replication guide (which later extends directly into the paper's `for-agents.md`). If the repository inherited an old half-written manuscript, leave it untouched during B2–B4 and treat it as **A-Rescue** if resurrected later.
- **When the lead scientist triggers a `living-paper` trio (after B4/B5):**
  1. Bootstrap the `living-paper` scaffold (`init_paper.py`), stamp verified `claims.csv` entries against the locked Track B commit (`uv run tools/claims.py stamp ...`), and confirm `estimands.md` and `refs.yaml` (making Track A Stage A0 near-trivial).
  2. Hand off to **[Track A (`A-Fresh`)](A-manuscript-rescue.md)** using **Standard `A-Fresh`** (`A1 → A1.5 → A2 → A3a → A3b → A3c → author review → A4 → A5`) for full research/methods articles, or **Fast-track `A-Fresh`** (`A1.5 → A3a → A3b → A3c → author review → A4 → A5`) for concise Software Notes whose spine and 3–4 displays are already settled.
  3. Complete the full `living-paper` trio in [Track A Stage A5](A-manuscript-rescue.md#stage-a5--integration-makedoc-build-and-living-paper-trio): `main.md` + `figures.md` → `supplement.md` + `for-agents.md` → fresh two-page `brief.md` → `makedoc` checks, `CITATION.cff`, and Zenodo DOI.

## Cycle stamp, decision gate & workspace cleanup

At the end of every cycle (`B5` `GO` → upstream PR merged, CI green, annotated release tag, optional Zenodo DOI):

1. **Stamp & clean Cycle `N`:** Export any cross-version compatibility/regression fixtures needed for the next cycle, record a short retrospective in `projects/<slug>/STATE.md` (or nested `projects/<slug>/<cycle>/STATE.md`), package temporary pilot clones into one minimal lossless `.zip` via `scripts/archive-pilot-clones.sh --base-repo <upstream-repo> --delete-sources`, and prune regenerable staging trees in `projects/<slug>/work/` (`docs/operating-notes.md` §7–§8).
2. **Cycle-boundary decision gate:** Decide explicitly before starting another cycle: **(a) stop/ship here**, **(b) run optional post-validation distillation**, **(c) trigger Track A (`A-Fresh`)** from the accreted `living-paper` evidence backbone, or **(d) lock the next Cycle Charter** (additive minor vs. intentional breaking major, or a lightweight 1-builder + 1-auditor patch/polish release) and repeat from a fresh curated baseline.
