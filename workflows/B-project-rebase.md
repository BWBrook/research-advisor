# Track B: Project rebase & phased development

**Use when:** Picking up a partially built, stalled, or sprawling repository (**Cycle 1 — Rebase & Foundation**), OR extending an already-stamped codebase, scientific tool, or research programme through **versioned, additive milestone tranches** (**Cycle N — Additive Extension**, including Phase 2+ of a project that started in [Track C](C-tabula-rasa.md)).

**Every completed cycle can be the last.** A successful release stands on its own. The next cycle must earn its investment, even if the roadmap already describes it. Cycle 1 permits a redesign. Later cycles protect the stamped foundation and compatibility contracts unless the lead scientist explicitly authorises a breaking major version.

**Track boundaries:** Do **not** import Track A's science-complete assumption here, and do not use Track B to reopen a Track A manuscript rescue. If you are starting from a bare (or nearly bare) repository with an idea and no prior code or ideation, start Cycle 1 in [Track C: Tabula-rasa research](C-tabula-rasa.md).

**Default: not paper-shaped until the lead scientist pulls the trigger.** Resist agents' reflex to turn every tool, model or analysis into a journal manuscript prematurely. Establish upfront whether the primary product is a **reusable scientific tool/package**, a **research analysis**, or a **benchmark/dataset**—keeping technical documentation thorough without forcing paper ceremony before the lead scientist chooses to write a paper.

## Is another cycle warranted?

**If we inherited the current version today, would we choose to spend another cycle on it?** Ask at cycle close, before staging a new B1 and again after B1 before committing to B2. Reuse a current decision when those moments coincide. Apply the same test to a proposed rescue or an extension arriving from Track C.

The adviser makes a short recommendation from existing evidence. The lead scientist decides unless they explicitly delegate. Answer two questions.

1. **What would change?** Name the affected scientist, user or decision. Show the limitation in the current version with a real use case, reproduced failure, comparison or unresolved scientific question. Compare the likely gain with leaving the release alone and with the cheapest credible remedy. For a study, explain which inference a well-resolved null could change. For a tool, a familiar method that makes an important analysis feasible can be enough.
2. **Why a full cycle now?** Identify the uncertainty that independent designs or tests could resolve. Weigh the gain against compute, human attention, added complexity, long-term support and what else that effort could finish. Give the strongest case against proceeding. Past effort, unused stretch goals and the ability to invent more features carry no weight on their own.

| Decision | When to choose it | Next action |
|---|---|---|
| **Conclude successfully** | The supported work meets its purpose and no further question merits investment. | Keep the release and evidence available. Close active development. |
| **Maintain** | A concrete problem has a bounded remedy. | Scope one fix, example or compatibility patch with an acceptance check. Use one builder and one auditor where warranted. |
| **Incubate** | A plausible extension depends on evidence that real use, new data or an external test could supply. | Record the missing evidence and the event that would justify reconsideration. Leave the current version available for use. |
| **Commission a full cycle** | A consequential gain over the baseline and cheaper alternatives warrants independent approaches now. | Start with B1 only. After B1, confirm the case and agree a bounded charter before B2. |

Make a short entry in `STATE.md` with the version, evidence, marginal gain, work displaced, decision, date and authority. Preserve material disagreement. Pending a decision, stage nothing. Honour existing support obligations and address correctness issues promptly under any outcome. A stalled or unsuccessful investigation can close with its limitations recorded.

### Incubation in practice

Name a **specific observation** that would change the assessment and where it could come from. For a tool, a field team might supply a reproducible workload that exceeds available memory. For a study, a new independent series might distinguish two competing forecasts. State what would be sufficient for a small fix and what would justify revisiting the design. If there is no plausible trigger and the work is complete, conclude. See the [worked decision](../examples/track-b-project-rebase/STATE.md#cycle-boundary-decision).

Close the current workspaces. Leave no active assignment, polling schedule or automatic restart. On receipt of relevant evidence, compare it with the then-current release and repeat the decision. A trigger opens that discussion only. If the case is already compelling, there is no compulsory waiting period.

## Stage 1 — Curated baseline & independent conception (B1)

1. Once B1 is authorised, supply the repository (or stamped Cycle `N−1` tag), motivation, proposed scope, observed limitations and constraints. Give each scientist the same evidence in `INPUT.md`. Withhold previous verdicts and adviser preferences. Prepare manual launches unless asked to launch directly.
2. Build fresh curated single-commit, remote-free clones (`scripts/build-isolated-clones.sh --workflow B`) — never reuse dirty clones from a previous cycle. Strip `git log`, `origin`, stale check/build dumps, and prior agent handovers while keeping active code, tests, examples, data, and design contracts. For **Cycle N (`N ≥ 2`)**, also attach **frozen cross-version compatibility / regression fixtures** from Cycle `N−1` (e.g., replay bundles or locked Phase-1 baseline tables) and reuse persistent `~/shared/<slug>` read-only resources via `--resources-dir`.
3. Issue [B1-project-rebase.md](../prompts/B1-project-rebase.md) independently to all three scientists in cycle-scoped workspaces (`~/{codex,claude,gemini}/<slug>` or `<slug>-<cycle>`), declaring explicitly whether this cycle is **Cycle 1 (Rebase / Foundation)** or **Cycle N (Strictly Additive Tranche on locked foundation)**.
4. Ask each scientist to recommend one of the four outcomes. For a rebase, diagnose what to keep, replace or drop. For an extension, check the proposed scope against the locked contracts and fixtures. Ask for competing designs and falsifiable checks only where full development is warranted. B1 permits bounded inspection of the supplied evidence and primary sources. No coding or benchmarks.

## After B1 — Decide whether to commission B2

Freeze all three conceptions before comparison. Check the strongest objections against the baseline and [reconsider the decision](#is-another-cycle-warranted). B1 can end with conclusion, maintenance or incubation even if all three scientists proposed attractive designs. In those cases [close the B1 workspaces](../docs/operating-notes.md#closing-a-track-b-cycle). Only confirmed full development proceeds to the compact charter and B2.

Follow [operating notes §0](../docs/operating-notes.md) and leave methods open.

- The core North Star and why it matters (explicitly clarifying tool-first vs. study-first).
- What inherited contracts must hold vs. what legacy clutter may be dropped cleanly.
- Minimum worthwhile improvement over the recorded baseline and the smallest credible alternative, how to verify it and what would make us stop.
- Optional stretch goals that must not block completion.
- Hard epistemic and engineering guardrails, resource bounds and decisions that materially change the objective. When setting performance gates on software, state a **single-unified-engine invariant** explicitly so a fast-optimising scientist speeds up the composable tool rather than bolting on a fixed-schema compiled sidecar.
- Common evaluation standard: analytical/exact oracles, protected checks, uniform resource budgets (parent + worker process-tree memory), and independent reproduction.
- Honest stopping criteria for an infeasible, negative or null result.
- How the completed contribution will reach its intended audience (public package/PR/release, archive, docs/examples, or—only when explicitly triggered—a manuscript).

Before staging B2, give the lead scientist a one-minute account of what changes, for whom, why a patch would fall short, what stays protected and how the proposed tests could overturn the case. Agree the charter and resource bounds first.

## Stage 2 — Independent autonomous execution (B2)

- Run a quick **host-runtime pre-flight** before staging B2 (checking installed R/Python versions, available libraries, and any `.Rprofile`/`renv` or `.venv` autoloaders that would stall fresh clones). Place the frozen charter inside gitignored `output/CHARTER.md` alongside `output/ASSIGNMENT-B2.md` ([BC2-execution.md](../prompts/BC2-execution.md)) so `git status` and package checks stay clean.
- Require scientists to **profile and record the unmodified baseline first** before refactoring, and lock any comparative study design before production runs.
- Give each scientist the same frozen input packet and its own remote-free workspace. For third-party reference PDFs or bulky frozen datasets/outputs, keep one read-only master folder (`~/shared/<slug>/`, files `chmod a-w`) and hardlink it into each clone's gitignored `resources/` via `--resources-dir` (`docs/operating-notes.md` §3).
- **Remote compute & detachable `tmux` routing:** Never anchor multi-hour runs solely to a local laptop when remote servers, resizable cloud VMs or HPC queues are available. In gitignored `output/ASSIGNMENT-B2.md`, authorise offloading heavy parallel runs inside detachable `tmux` sessions under **isolated per-family remote directories and session names** (keeping hostnames strictly in gitignored local files, never in tracked public files).
- Each scientist determines its own architecture and internal decomposition, resolving ordinary choices autonomously while recording consequential assumptions, failed approaches and limitations. Bring back only true objective changes or unavailable essential inputs.

## Stage 3 — Independent verification, fresh-session cross-critique (B3) and convergence (B4–B5)

- **Adviser verification first:** Independently verify all three frozen `git archive HEAD` snapshots on disk (tests, build/package checks, uniform process-tree memory & runtime gates, and key numerical spot-checks)—never rely on completion claims or parent-only memory metrics alone.
- **Fresh-session read-only B3 cross-critique.** Stage identical `output/b3-packet/` copies with all three frozen candidates, the charter, baseline and smaller-alternative evidence, and the adviser's verified metrics. Identify any comparison that could not be made. Issue [BC3-cross-critique.md](../prompts/BC3-cross-critique.md) in new chat threads.
- **Adjudicate on evidence, not consensus:** Independently reproduce every claimed blocker on disk. Separate **scientific/design integration** from **code integration**: choosing one clean maintained backbone and harvesting specific verified fixes from peers beats merging three architectures.
- **Single-builder hardening + short diff audit (B4–B5):** Export the winning backbone to a fresh remote-free integration clone and use [BCD45-hardening-and-audit.md](../prompts/BCD45-hardening-and-audit.md): commission one builder (e.g., the larger-allocation family) to execute the verified blocker/harvest checklist with full tests (Part 1), then run a short fresh-session read-only `GO / FIX-FIRST` diff audit by the winning-design family (Part 2) before landing onto the upstream repository via a history-preserving PR (letting live CI verify all target platforms).
- **Optional post-validation distillation.** If accidental complexity warrants it, run one bounded [distillation pass](../prompts/distillation.md) against the locked B4 oracle before the B5 audit.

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

1. **Finish the current commitment.** B5 `GO` covers the audited change only. For a release, confirm the merged PR, green CI and annotated tag, plus DOI if applicable. Preserve the verified evidence, contracts and regression fixtures. Record the actual gain against the charter, residual limitations and a brief retrospective. For an early exit, identify the last sound baseline and mark unfinished work accurately.
2. **Decide what follows.** Apply the [four choices](#is-another-cycle-warranted). The lead may separately commission Track A for settled science. Neither a paper nor a successful release commits the project to more development.
3. **Retire temporary workspaces.** Follow the [Track B recovery checks](../docs/operating-notes.md#closing-a-track-b-cycle) for every exit. Preserve the maintained repository, public releases, DOI records and shared resources. Only an approved B1 gets fresh isolated clones from the verified baseline. Never reuse old workspaces.
