# State: `example-regime-shift` (Track C illustrative example)

Updated: YYYY-MM-DD. **Status:** C3 adjudicated and C4b distillation complete; ready for lead scientist decision on whether to commission a manuscript or release as a standalone benchmark repository.

- **Curated bare baseline:** `4e5f6a7` (`INPUT.md` + read-only `resources/`, zero prior code)
- **Active charter:** [charter.md](charter.md)

## Stage C1 — Independent Problem Framing

- All three scientists ran bounded prior-art checks and confirmed the effort-drift confounder lacked a clean controlled comparison under irregular gaps.
- Conceptual divergence: **Codex** proposed continuous-time Ornstein–Uhlenbeck simulation; **Claude** proposed discrete-time fold vs. effort-drift factorial + empirical holdout; **Gemini** proposed an analytical variance-inflation derivation paired with simulation. Charter combined the discrete/continuous synthetic oracles with the held-out empirical check.

## Stage C2–C3 — Independent Execution & Fresh-Session Cross-Critique

| Family | C2 commit | Synthetic null calibration | Effort-drift false-positive rate | Unique C3 audit catch |
|---|---|---|---|---|
| **Codex** | `a110011` | `0.051` (pass) | `0.62` (uncorrected) → `0.07` (corrected) | Caught window-overlap leakage in Gemini's CV split |
| **Claude** | `b220022` | `0.049` (pass) | `0.58` (uncorrected) → `0.06` (corrected) | Caught unscaled gap-interpolation bias in Codex's lag-1 estimator |
| **Gemini** | `c330033` | `0.050` (pass) | `0.64` (uncorrected) → `0.08` (corrected) | Derived closed-form analytical variance inflation bound matching simulations within `1.4%` |

## Stage C4 & Optional C4b Distillation

- **Adjudication (C4):** Selected Claude's clean benchmark pipeline, fixed the gap-lag edge case, and incorporated Gemini's analytical variance-inflation check as an exact oracle.
- **Post-validation distillation (C4b):** Against the locked C4 numerical oracle, one bounded distillation pass showed that a **2-parameter effort-normalised residual model** reproduced 98% of the multi-stage pipeline's explanatory power while cutting pipeline modules from 11 to 4 (verified byte-identical on all primary benchmark tables).

## Next action

Lead scientist decides: publish as an open benchmark + Zenodo archive directly, or trigger a fresh primary-writer manuscript (Track A Stage 3–4 workflow).
