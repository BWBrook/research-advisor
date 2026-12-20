# Scientific & Engineering Charter — `example-sim-package` (Track B)

Adopted: YYYY-MM-DD. Specifies outcomes, hard invariants, and falsifiable gates (`docs/operating-notes.md` §0); internal architecture is unconstrained.

## 1. Objective & Unified-Engine Invariant

- **Goal:** Rebase `example-sim-package` into a clean, portable, fast simulation package passing strict numerical oracles and cross-platform package checks.
- **Minimum worthwhile gain.** Make the field team's 1,000-replicate run feasible within the time and memory limits below. Compare the original engine, its documented batching option and the revised engine on the same model, seeds, precision and host. If batching already meets the need with all guarantees intact, reconsider the rebase.
- **Single-unified-engine invariant:** Optimise the composable general engine itself; do **not** hit benchmark gates by bolting on a separate fixed-schema compiled sidecar that bypasses user-defined processes.

## 2. Hard Verification Oracles & Resource Gates

1. **Profile unmodified baseline first:** Record baseline wall time and parent+worker process-tree RSS before refactoring.
2. **Performance gate:** Standard 1,000-replicate stress benchmark completes in **`< 60 s` wall time and `< 2 GB` peak process-tree RSS** on the reference host.
3. **Analytical & exact-enumeration oracles:**
   - Multi-step expected trajectories match an independent closed-form/matrix oracle within `≤ 3 × MCSE`.
   - Small-cohort boundary probabilities match exact Markov enumeration.
   - Deliberate fault-injection test proves accounting reconciliation catches omitted or double-charged events.
4. **RNG & parallel parity:** Bit-identical outputs across serial, fork, and socket-cluster execution at fixed seed, with caller RNG state restored cleanly.
5. **Packaging hygiene:** Zero errors and zero warnings on strict package check (including vignette/docs build and minimum supported runtime floor).

## 3. Minimum Defensible Outcome vs. Stretch Goals

- **Required (Stage B2):** Clean local commit on `main`, passing all oracles, benchmarks, and package checks, plus `output/B2-report.md` linking every claim to scripts and saved outputs.
- **Stretch (non-blocking):** Additional empirical example dataset or external-package cross-comparison.
- **Stop / honesty rule:** Never downgrade precision or disable checks to clear runtime targets; document any true algorithmic scaling limit transparently.
