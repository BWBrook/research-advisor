# Stages 4 & 5 — Hardening Sprint & Final Diff Audit (`[Project]`, Track `[B|C|D]`)

Use **Part 1** for the single-builder hardening & targeted-harvest sprint (`B4`/`C4`/`D4`), and **Part 2** for the fresh-session, read-only `GO / FIX-FIRST` diff audit (`B5`/`C5`/`D5`) conducted by the winning-backbone family (or another independent family).

---

## Part 1 — Stage 4 Hardening & Targeted Harvest Sprint (`output/ASSIGNMENT-[B4|C4|D4].md`)

### Inputs supplied by the adviser
- **Integration workspace:** Isolated, remote-free clone at `[backbone commit]` (exported from the winning Stage 2 backbone)
- **Frozen peer reference snapshots (read-only, if harvesting specific verified items):** `[output/harvest-refs/ or none]`
- **Save your completion report to:** `output/[B4|C4|D4]-hardening-report.md`

### Assignment
Execute **strictly** the adviser-adjudicated checklist below on local `main`. Preserve the backbone's clean architecture and core invariants — do **not** merge wholesale peer architectures, introduce unrequested abstractions, or silently expand scope.

1. **Verified release blockers (must fix & add regression tests):**
   - `[List each live-reproduced Stage 3 blocker with exact reproducer/oracle]`
2. **Targeted peer harvests (implement cleanly in the backbone's idioms):**
   - `[List only adjudicated low-bloat fixes, tests, algorithms, or UI/content wins]`
3. **Explicitly excluded (do NOT import):**
   - `[List rejected peer sidecars, compatibility shims, or scope creep]`
4. **Hard verification gates:**
   - Re-run every Stage 3 blocker reproducer and prove all are fixed.
   - Pass all unit/oracle/contract/E2E/build checks, runtime-floor checks, and uniform process-tree resource gates cleanly on a clean `git archive HEAD` / clean-tree check (`git status` clean, zero remotes, zero secret leaks).
   - For Cycle N: prove all frozen Cycle `N−1` compatibility/regression fixtures remain green.

### Output header (`output/[B4|C4|D4]-hardening-report.md`)
Include: `Backbone base commit`, `Final local commit`, `Model / harness`, `Checklist status` (`X/X` blockers + `Y/Y` harvests), `Verified gates` (tests, build/check, scaling/RSS, compatibility fixtures), and `Status: ready for audit`. Stop after committing on local `main` and saving the report.

---

## Part 2 — Stage 5 Fresh-Session Read-Only Diff Audit (`output/ASSIGNMENT-[B5|C5|D5]-AUDIT.md`)

### Inputs supplied by the adviser
- **Clean remote-free audit clone at Stage 4 candidate commit:** `[Stage 4 SHA]`
- **Frozen diff & hardening report (read-only):** `output/[B4|C4|D4]-diff.patch` and `output/[B4|C4|D4]-hardening-report.md`
- **Save your audit directly to:** `output/[B5|C5|D5]-audit.md`

### Assignment (fresh session, read-only, fast `GO / FIX-FIRST` check)
Inspect the Stage 4 diff (`output/[B4|C4|D4]-diff.patch`) and the surrounding code in this clone independently. Your job is a sharp **release-readiness gate**, not a redesign:

1. **Blocker-fix verification:** Confirm each adjudicated Stage 3 blocker is genuinely fixed (not masked or weakened) — run targeted `< 5 s` read-only live reproducers wherever a subtle numerical, concurrency, save/load, or edge-case bug could hide.
2. **Regression & drift hunt:** Check the diff for introduced bugs, silent API/contract drift, broken Cycle `N−1` compatibility, weakened tests/oracles, portability hazards, or dead scaffolding.
3. **Clear binary verdict:** Return **`Verdict: GO`** (zero blockers; optional non-blocking follow-ups listed cleanly) OR **`Verdict: FIX-FIRST`** (enumerating only concrete, reproducible release blockers with exact `file:line` citations and minimal fixes).

**Track B only.** The verdict covers the current candidate. Keep possible extensions outside the release criteria. The lead and adviser decide separately whether any further development is warranted.

### Strict boundaries & output contract
- **Read-only:** Do not edit tracked files, install packages, run heavy sweeps, or make commits. Stay strictly inside this workspace (no peer workspaces, no `research-advisor`, no Correspondence Board).
- Write **~500–1,200 words** directly to **`output/[B5|C5|D5]-audit.md`** starting with `Stage 4 commit audited`, `Auditor model / harness`, `Live reproducers run`, **`Verdict: GO | FIX-FIRST`**, and `Status: ready for review`. Stop after saving the file.
