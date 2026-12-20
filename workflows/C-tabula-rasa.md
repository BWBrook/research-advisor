# Track C: Tabula-rasa research

**Use when:** Starting from a bare (or nearly bare) repository where the lead scientist brings a fresh idea, North Star, motivation, and optional primary data (or a public-data, theoretical, or simulation remit)—with **no prior code, no prior AI-agent ideation, and no legacy scaffolding**.

**Track boundaries & multi-phase programmes:** Track C governs **Cycle 1 (tabula rasa)** — zero prior code or AI ideation. Once Cycle 1 lands and is stamped with verified code, outputs, and `claims.csv`, any subsequent empirical, modelling, or extension phases are *no longer tabula rasa* and transition cleanly into **[Track B: Additive Cycles](B-project-rebase.md)** on the stamped Cycle-1 baseline (protecting Phase-1 regression outputs and claims; see [`docs/operating-notes.md` §8](../docs/operating-notes.md#8-multi-cycle-phased-programmes-tracks-b-c--d)). Start a fresh Track C only for a genuinely independent, bare-slate question. If substantial prior code already exists, start in [Track B](B-project-rebase.md); if the science is already complete and only the manuscript remains, use [Track A](A-manuscript-rescue.md).

**Spend the next round only on a question worth answering.** A good outcome may be a finding, a useful null, a model or tool, or an early, well-founded decision to stop. The lead scientist owns the decision and can delegate it explicitly. A paper is a separate decision.

## Is the next round worth it?

**Suppose our strongest result were correct and we were first. Who would care, and what would they now understand or do differently?** Ask this before C2, after checking C2 and again after adjudicating C3. Revisit it if later evidence changes the case. Use the work already in hand. This is a short adviser judgement in `STATE.md`, with no extra panel or numerical score.

| Test | Evidence for the decision |
|---|---|
| What is new? | Name the closest result, method or tool that could make the work redundant. Check the primary source at the relevant theorem, figure, comparison or version. Match assumptions and baselines. State the exact difference, how confident we are and what we could not check. An unsuccessful search cannot establish priority. |
| What changes? | Identify an audience and a specific open puzzle, prediction, inference, measurement or capability. Explain how the best result would change it and what a well-resolved null would teach. For theory, a new explanation or a limit on what can be inferred can suffice. Test the original motivation and any promising spin-off separately. |
| Why spend more here? | Give the strongest case against your own recommendation. Compare the likely gain from the next step with using those tokens, compute and human attention on the best alternative. Ignore sunk effort, elegance alone and the prospect of another paper. |

Give the lead a one-minute recommendation in plain English. State the best case, strongest objection, remaining uncertainty, next cost and what would change the call. Record the date, stage, evidence, material dissent and decision in `STATE.md`. Name who decided, including any delegation. If the decision is pending, hold the next assignment. Keep the recommendation out of independent review packets.

- **Proceed** when the evidence gives confidence in both a genuine advance and its scientific interest, and the next stage can test it at a defensible cost. Name the next question and limit the commitment to that stage.
- **Resolve one uncertainty** only if a cheap comparison could change the call. Specify the check, cost ceiling and proceed/stop outcomes in advance. Decide when the allowance runs out. A promising reframe must pass the same test on its own merits. A materially different question needs a fresh decision and charter.
- **Stop and shelve** when the best plausible contribution is already covered, too marginal, untestable here or a poor use of the next round. Unresolved priority can stay open if even clear priority would not change the call. [Close the project](#stop-and-shelve) at the current stage.

A sound question can yield a valuable negative answer. Preserve it on its merits. An underpowered or failed test is inconclusive. A mathematically correct positive result can still fall below the threshold for further investment.

## Stage 1 — Tabula-rasa workspaces & independent problem framing (C1)

1. The lead scientist writes a concise opening brief (`INPUT.md`): the core idea or curiosity, North Star, why it might matter, any primary data or candidate public sources, resource/time constraints, and known non-negotiables.
2. Build bare, single-commit, remote-free workspaces using `scripts/build-isolated-clones.sh --workflow C --input-md <INPUT.md> --baseline-dir <dir> --project <slug>` (optionally passing `--resources-dir ~/shared/<slug>` to hardlink read-only primary data or key reference PDFs into gitignored `resources/`, or `--source-repo`/`--manifest` if a minimal starter repo already holds small project-owned data files).
3. Issue [C1-tabula-rasa-conception.md](../prompts/C1-tabula-rasa-conception.md) independently to all three scientists (`~/codex/<slug>`, `~/claude/<slug>`, `~/gemini/<slug>`).
4. Because there is no inherited codebase to anchor on, C1 divergence is **conceptual and epistemic**: ask each scientist for 2–3 distinct research formulations (recommending one—or recommending to stop/reframe if the premise fails basic novelty or feasibility checks), exact falsifiable hypotheses or design aims, bounded primary-source novelty/prior-art checks, data and compute feasibility, analytical/synthetic validation oracles, and what a null or negative result would look like. No coding, environment builds or production runs in C1.

## After C1 — Compact scientific charter & pre-registration lock

Freeze and compare all three conceptions before shared deliberation. Look for genuinely different hypotheses, estimands, models or data strategies. Check the most serious prior-art and feasibility objections yourself. Apply the [investment decision](#is-the-next-round-worth-it) to the best formulation. All three can fail. Only a decision to proceed leads to a compact charter following `docs/operating-notes.md` §0.

- The chosen question, estimand or build objective, closest comparator, intended beneficiary and minimum advance that would matter. Record what evidence would make the advance redundant or immaterial before seeing the results.
- Primary product shape (e.g., reproducible analysis, simulation/theoretical study, benchmark, or reusable tool—not a manuscript unless explicitly commissioned).
- **Independent oracles and falsification checks built from scratch:** because Track C has no legacy baseline or existing test suite, explicitly specify synthetic/analytical verification oracles, held-out validation splits or sensitivity tests, and failure modes that would overturn the working hypothesis.
- Minimum defensible completed contribution vs. optional stretch goals.
- Resource, data-governance and licensing bounds (never fabricating data or misclaiming shareability).
- **Explicit null / negative / stop criteria:** define upfront what evidence justifies concluding a null result or halting rather than p-hacking or scope-creeping.

In the C1 recommendation, explain what we would test, against which ground truth, why the difference matters, what a null would mean and what would make us stop. Agree the charter before staging C2. Prepare manual launch instructions unless the lead has asked the adviser to launch.

## Stage 2 — Independent autonomous execution (C2)

- Run a quick **host-runtime pre-flight** and place the frozen charter at gitignored `output/CHARTER.md` alongside `output/ASSIGNMENT-C2.md` (adapted from [BC2-execution.md](../prompts/BC2-execution.md)).
- Require each scientist to **commit its pre-registered design, oracle checks, and stopping criteria** on local `main` *before* running production analyses or heavy simulations.
- Use hardlinked read-only `resources/` (`--resources-dir`) for shared primary data or reference PDFs so nothing is triplicated, committed to Git, or leaked between peers.
- **Remote compute & detachable `tmux` routing:** Authorise offloading heavy parallel simulations or model fits to available remote servers, resized cloud VMs or HPC queues in detachable `tmux` sessions under **isolated per-family remote directories and session names** (hostnames strictly in gitignored local files, never in tracked public files).
- Each scientist builds its own clean implementation from scratch, runs its verification oracles and analyses, commits cleanly on local `main`, saves compact reproducible outputs under `output/`, and writes `output/C2-report.md` linking every numerical claim to code and saved artifacts.

## After C2 and at C3

- **Adviser verification first:** Independently verify all three frozen `git archive HEAD` snapshots on disk (tests, analytical/synthetic oracle pass, uniform process-tree resource metrics, and independent recomputation of headline numbers/tables directly from saved outputs)—never trust self-reported claims alone.
- **Before commissioning C3**, compare the verified evidence with the charter and [reassess the investment](#is-the-next-round-worth-it). Name a live uncertainty independent critique can resolve. Stop here if the best possible defence already fails the test. An early stop confers no independent validation.
- **Fresh-session read-only C3 cross-critique.** Stage identical `output/c3-packet/` copies with all three frozen candidates, verified metrics, charter, closest prior evidence and any adviser contribution under test. Give three fresh sessions [BC3-cross-critique.md](../prompts/BC3-cross-critique.md). Have each challenge both correctness and consequence within the supplied evidence.
- **Adjudicate on evidence, not consensus:** Independently reproduce every claimed bug, assumption failure, or cross-family numerical discrepancy. Disagreement across three independent from-scratch builds is high-value scientific signal—reconcile *why* estimates or models differ before choosing what survives.
- **After C3**, separate what survived scrutiny from what merits more work. Check the strongest novelty objection against the source and make the [decision](#is-the-next-round-worth-it) afresh. Address disagreements explicitly. A favourable review or a valid theorem creates no presumption of C4, distillation or publication.

## Convergence after a decision to proceed

- **Proportionate convergence (C4–C5).** Depending on the product:
  - *Tool / reusable pipeline:* select one clean backbone and follow [BCD45-hardening-and-audit.md](../prompts/BCD45-hardening-and-audit.md) — a focused hardening sprint (C4) harvesting verified peer fixes/checks, then a short read-only `GO / FIX-FIRST` diff audit (C5) before publishing.
  - *Empirical / simulation / theoretical investigation:* freeze the adjudicated primary codebase and evidence ledger (verifying any cross-family robustness checks that materially inform the conclusion) without merging redundant pipelines.
- **Optional C4b.** If simplifying the validated model would clarify a mechanism or materially improve usability, consider one bounded [distillation pass](../prompts/distillation.md) against the locked oracle. Accept “already near minimal”. See [operating notes §0](../docs/operating-notes.md).

## Evidence accretion & optional `living-paper` handoff (Track C → Track A)

- **Accrete evidence, not manuscript prose during C1–C5:** Do not maintain a rolling draft manuscript while hypotheses, models, or distillation are still in flux. Instead, accrete the structured `living-paper` evidence backbone as results lock down:
  - Derive `estimands.md` directly from the pre-registered Charter and update only on explicit scope decisions.
  - Record findings in `claims.csv` (`provisional` in Stage C2/C4 → upgraded to `supported` after independent Stage C3 cross-critique and C5/adviser verification, recording exact reproducing commands and failure bounds).
  - Accumulate compact summary CSVs, deterministic figure scripts, and verified DOIs in a starter `refs.yaml` as primary sources are cited.
- **When the lead scientist triggers a `living-paper` trio (after C4/C4b/C5):** Complete any optional **C4b distillation** *first* so the paper explains the distilled governing mechanism rather than exploratory scaffolding. Then:
  1. Bootstrap the `living-paper` scaffold (`init_paper.py`), stamp verified `claims.csv` entries against the locked Track C commit (`uv run tools/claims.py stamp ...`), and confirm `estimands.md` and `refs.yaml`.
  2. Hand off to **[Track A (`A-Fresh`)](A-manuscript-rescue.md)** using **Standard `A-Fresh`** (`A1 → A1.5 → A2 → A3a → A3b → A3c → author review → A4 → A5`) for empirical, simulation, or theoretical articles, or **Fast-track `A-Fresh`** (`A1.5 → A3a → A3b → A3c → author review → A4 → A5`) only when a short note's spine and displays are already settled.
  3. Complete the full `living-paper` trio in [Track A Stage A5](A-manuscript-rescue.md#stage-a5--integration-makedoc-build-and-living-paper-trio): `main.md` + `figures.md` → `supplement.md` + `for-agents.md` → fresh two-page `brief.md` → `makedoc` checks, `CITATION.cff`, and Zenodo DOI.

## Cycle 1 exit

Decide the destination before dismantling workspaces. A completed contribution, including an informative null, can stand alone. A commissioned paper goes to Track A. Only an approved extension goes to Track B on a stamped baseline with regression fixtures. For work landed upstream, follow [operating notes §§7–8](../docs/operating-notes.md#7-keep-the-process-light-and-archive-clean-when-done). A pause keeps the project available.

## Stop and shelve

Once a stop is decided, end scientific work. Skip all remaining rounds, release steps and phase transitions. Preserve the strongest insight, its limits, the reason to stop and a concrete reason to reopen. Leave provisional evidence provisional.

Follow the [shelving checklist](../docs/operating-notes.md#shelving-a-track-c-project) even for a C1 stop. Build one private, self-contained ZIP. Test a fresh restore and the applicable replay before authorised cleanup. Keep a short `brief.md` and [closure record in `STATE.md`](../examples/track-c-tabula-rasa/shelved.md) with the archive locator, checksum, verification, remote disposition and any pending work. An incomplete restore blocks cleanup. It does not reopen the science.
