# Track C: Tabula-rasa research

**Use when:** Starting from a bare (or nearly bare) repository where the lead scientist brings a fresh idea, North Star, motivation, and optional primary data (or a public-data, theoretical, or simulation remit)—with **no prior code, no prior AI-agent ideation, and no legacy scaffolding**.

**Track boundaries & multi-phase programmes:** Track C governs **Cycle 1 (tabula rasa)** — zero prior code or AI ideation. Once Cycle 1 lands and is stamped with verified code, outputs, and `claims.csv`, any subsequent empirical, modelling, or extension phases are *no longer tabula rasa* and transition cleanly into **[Track B: Additive Cycles](B-project-rebase.md)** on the stamped Cycle-1 baseline (protecting Phase-1 regression outputs and claims; see [`docs/operating-notes.md` §8](../docs/operating-notes.md#8-multi-cycle-phased-programmes-tracks-b-c--d)). Start a fresh Track C only for a genuinely independent, bare-slate question. If substantial prior code already exists, start in [Track B](B-project-rebase.md); if the science is already complete and only the manuscript remains, use [Track A](A-manuscript-rescue.md).

**Default: not paper-shaped until the lead scientist pulls the trigger.** Start by earning a genuine scientific finding, model, benchmark, or tool—not by writing paper prose around an untested idea. Keep technical documentation and reproducible outputs thorough; commission a manuscript only after adjudicated evidence warrants one.

## Stage 1 — Tabula-rasa workspaces & independent problem framing (C1)

1. The lead scientist writes a concise opening brief (`INPUT.md`): the core idea or curiosity, North Star, why it might matter, any primary data or candidate public sources, resource/time constraints, and known non-negotiables.
2. Build bare, single-commit, remote-free workspaces using `scripts/build-isolated-clones.sh --workflow C --input-md <INPUT.md> --baseline-dir <dir> --project <slug>` (optionally passing `--resources-dir ~/shared/<slug>` to hardlink read-only primary data or key reference PDFs into gitignored `resources/`, or `--source-repo`/`--manifest` if a minimal starter repo already holds small project-owned data files).
3. Issue [C1-tabula-rasa-conception.md](../prompts/C1-tabula-rasa-conception.md) independently to all three scientists (`~/codex/<slug>`, `~/claude/<slug>`, `~/gemini/<slug>`).
4. Because there is no inherited codebase to anchor on, C1 divergence is **conceptual and epistemic**: ask each scientist for 2–3 distinct research formulations (recommending one—or recommending to stop/reframe if the premise fails basic novelty or feasibility checks), exact falsifiable hypotheses or design aims, bounded primary-source novelty/prior-art checks, data and compute feasibility, analytical/synthetic validation oracles, and what a null or negative result would look like. No coding, environment builds or production runs in C1.

## After C1 — Compact scientific charter & pre-registration lock

Compare the three independent conceptions before shared deliberation. Look specifically for where the three families proposed genuinely different hypotheses, estimands, models or data strategies—and for early red flags (duplicate prior work, identifiability traps, unavailable data). Then write a compact charter following `docs/operating-notes.md` §0:

- The chosen research question, estimand or build objective, and why it matters relative to prior work.
- Primary product shape (e.g., reproducible analysis, simulation/theoretical study, benchmark, or reusable tool—not a manuscript unless explicitly commissioned).
- **Independent oracles and falsification checks built from scratch:** because Track C has no legacy baseline or existing test suite, explicitly specify synthetic/analytical verification oracles, held-out validation splits or sensitivity tests, and failure modes that would overturn the working hypothesis.
- Minimum defensible completed contribution vs. optional stretch goals.
- Resource, data-governance and licensing bounds (never fabricating data or misclaiming shareability).
- **Explicit null / negative / stop criteria:** define upfront what evidence justifies concluding a null result or halting rather than p-hacking or scope-creeping.

**Plain-English gut-check before launching C2:** Give the lead scientist a concise, jargon-free 1-minute summary of *"what question the scientists are testing, against what ground truth, and what counts as a negative or stop result"* before commissioning C2 execution.

## Stage 2 — Independent autonomous execution (C2)

- Run a quick **host-runtime pre-flight** and place the frozen charter at gitignored `output/CHARTER.md` alongside `output/ASSIGNMENT-C2.md` (adapted from [BC2-execution.md](../prompts/BC2-execution.md)).
- Require each scientist to **commit its pre-registered design, oracle checks, and stopping criteria** on local `main` *before* running production analyses or heavy simulations.
- Use hardlinked read-only `resources/` (`--resources-dir`) for shared primary data or reference PDFs so nothing is triplicated, committed to Git, or leaked between peers.
- **Remote compute & detachable `tmux` routing:** Authorise offloading heavy parallel simulations or model fits to available remote servers, resized cloud VMs or HPC queues in detachable `tmux` sessions under **isolated per-family remote directories and session names** (hostnames strictly in gitignored local files, never in tracked public files).
- Each scientist builds its own clean implementation from scratch, runs its verification oracles and analyses, commits cleanly on local `main`, saves compact reproducible outputs under `output/`, and writes `output/C2-report.md` linking every numerical claim to code and saved artifacts.

## Stage 3 — Independent verification, fresh-session cross-critique (C3) and convergence (C4–C5)

- **Adviser verification first:** Independently verify all three frozen `git archive HEAD` snapshots on disk (tests, analytical/synthetic oracle pass, uniform process-tree resource metrics, and independent recomputation of headline numbers/tables directly from saved outputs)—never trust self-reported claims alone.
- **Fresh-session read-only C3 cross-critique:** Stage a frozen, self-contained `output/c3-packet/` (all three candidate repos + adviser-verified metrics table) and launch **brand-new chat threads** with [BC3-cross-critique.md](../prompts/BC3-cross-critique.md). Fresh cross-family red-teaming is especially valuable on tabula-rasa work, where hidden methodological bugs, leakage, weak baselines, or silent estimand drift are easiest to miss by the author who built the pipeline.
- **Adjudicate on evidence, not consensus:** Independently reproduce every claimed bug, assumption failure, or cross-family numerical discrepancy. Disagreement across three independent from-scratch builds is high-value scientific signal—reconcile *why* estimates or models differ before choosing what survives.
- **Proportionate convergence (C4–C5):** Depending on the product:
  - *Tool / reusable pipeline:* select one clean backbone and follow [BCD45-hardening-and-audit.md](../prompts/BCD45-hardening-and-audit.md) — a focused hardening sprint (C4) harvesting verified peer fixes/checks, then a short read-only `GO / FIX-FIRST` diff audit (C5) before publishing.
  - *Empirical / simulation / theoretical investigation:* freeze the adjudicated primary codebase and evidence ledger (verifying any cross-family robustness checks that materially inform the conclusion) without merging redundant pipelines.
- **Optional Stage C4b — Model & pipeline distillation (highest-ROI Track C dividend):** Once C3/C4 locks down a validated discovery, model or codebase as a hard behavioural oracle, consider a bounded [distillation pass](../prompts/distillation.md) before deciding whether to publish or draft a paper (`docs/operating-notes.md` §0). Challenge the agent on *both* scientific formulation (can fewer governing mechanisms reproduce the validated findings?) and code clarity (separating routine plumbing from the novel core)—authorising *"already near minimal"* as a valid exit and keeping one builder + one short legibility check as the default (using parallel families only when multiple competing simplified mechanisms are scientifically interesting).
## Evidence accretion & optional `living-paper` handoff (Track C → Track A)

- **Accrete evidence, not manuscript prose during C1–C5:** Do not maintain a rolling draft manuscript while hypotheses, models, or distillation are still in flux. Instead, accrete the structured `living-paper` evidence backbone as results lock down:
  - Derive `estimands.md` directly from the pre-registered Charter and update only on explicit scope decisions.
  - Record findings in `claims.csv` (`provisional` in Stage C2/C4 → upgraded to `supported` after independent Stage C3 cross-critique and C5/adviser verification, recording exact reproducing commands and failure bounds).
  - Accumulate compact summary CSVs, deterministic figure scripts, and verified DOIs in a starter `refs.yaml` as primary sources are cited.
- **When the lead scientist triggers a `living-paper` trio (after C4/C4b/C5):** Complete any optional **C4b distillation** *first* so the paper explains the distilled governing mechanism rather than exploratory scaffolding. Then:
  1. Bootstrap the `living-paper` scaffold (`init_paper.py`), stamp verified `claims.csv` entries against the locked Track C commit (`uv run tools/claims.py stamp ...`), and confirm `estimands.md` and `refs.yaml`.
  2. Hand off to **[Track A (`A-Fresh`)](A-manuscript-rescue.md)** using **Standard `A-Fresh`** (`A1 → A1.5 → A2 → A3a → A3b → A3c → author review → A4 → A5`) for empirical, simulation, or theoretical articles, or **Fast-track `A-Fresh`** (`A1.5 → A3a → A3b → A3c → author review → A4 → A5`) only when a short note's spine and displays are already settled.
  3. Complete the full `living-paper` trio in [Track A Stage A5](A-manuscript-rescue.md#stage-a5--integration-makedoc-build-and-living-paper-trio): `main.md` + `figures.md` → `supplement.md` + `for-agents.md` → fresh two-page `brief.md` → `makedoc` checks, `CITATION.cff`, and Zenodo DOI.

## Cycle 1 stamp, decision gate & workspace cleanup

After Cycle 1 converges (or concludes on a documented null/stop decision), record a short retrospective in `projects/<slug>/STATE.md`, package temporary pilot clones into one minimal lossless `.zip` via `scripts/archive-pilot-clones.sh --delete-sources` (passing `--base-repo <upstream-repo>` whenever results landed upstream, or letting it emit `git/pilots.bundle` for a null/stop closure), and prune regenerable staging folders (`docs/operating-notes.md` §7–§8).

Then apply the **cycle-boundary decision gate**: **(a) conclude/archive here** (including an honest null/stop result), **(b) run optional C4b distillation**, **(c) trigger Track A (`A-Fresh`)** to compose the `living-paper` trio, or **(d) export frozen Phase-1 regression outputs/claims and continue Phase 2+ as a [Track B Additive Cycle](B-project-rebase.md)** on the stamped Cycle-1 baseline.
