# State: `example-regime-shift` (Track C illustrative example)

Updated: YYYY-MM-DD. **Status:** C3 adjudicated and C4b distillation complete; ready for lead scientist decision on whether to commission a manuscript or release as a standalone benchmark repository.

- **Curated bare baseline:** `4e5f6a7` (`INPUT.md` + read-only `resources/`, zero prior code)
- **Active charter:** [charter.md](charter.md)

## Stage C1 — Independent Problem Framing

- **Proceed to C2.** In this fictional example, control A (methods and table 2) fixes the sampling interval. Its adjustment might already suffice. The adviser checked that the derivation uses equal intervals. One comparison under irregular gaps could change when a monitoring crew responds to an alarm. Even finding that neither rule gives useful warning would inform that decision. The lead chose this test over another sweep of regularly sampled cases. Priority outside the checked sources is open.
- Conceptual divergence: **Codex** proposed continuous-time Ornstein–Uhlenbeck simulation; **Claude** proposed discrete-time fold vs. effort-drift factorial + empirical holdout; **Gemini** proposed an analytical variance-inflation derivation paired with simulation. Charter combined the discrete/continuous synthetic oracles with the held-out empirical check.

## Stage C2–C3 — Independent Execution & Fresh-Session Cross-Critique

| Family | C2 commit | Synthetic null calibration | Effort-drift false-positive rate | Unique C3 audit catch |
|---|---|---|---|---|
| **Codex** | `a110011` | `0.051` (pass) | `0.62` (uncorrected) → `0.07` (corrected) | Caught window-overlap leakage in Gemini's CV split |
| **Claude** | `b220022` | `0.049` (pass) | `0.58` (uncorrected) → `0.06` (corrected) | Caught unscaled gap-interpolation bias in Codex's lag-1 estimator |
| **Gemini** | `c330033` | `0.050` (pass) | `0.64` (uncorrected) → `0.08` (corrected) | Derived closed-form analytical variance inflation bound matching simulations within `1.4%` |

**After checking C2.** Reduced false alarms alone could reflect a loss of useful warning. The lead authorised C3 to check power and leakage at the frozen horizon. No new parameter sweep.

**After C3.** The adviser discarded the leaking estimate. An independent replay of the held-out series with split windows and corrected gaps still cleared the agreed power and false-alarm criteria. The irregular-gap comparison changed which rule the field team could use. The lead authorised a bounded C4 repair and simplification pass. See the [alternative decision](shelved.md) if the extra mathematics had changed no choice.

## Stage C4 & Optional C4b Distillation

- **Adjudication (C4):** Selected Claude's clean benchmark pipeline, fixed the gap-lag edge case, and incorporated Gemini's analytical variance-inflation check as an exact oracle.
- **Post-validation distillation (C4b):** Against the locked C4 numerical oracle, one bounded distillation pass showed that a **2-parameter effort-normalised residual model** reproduced 98% of the multi-stage pipeline's explanatory power while cutting pipeline modules from 11 to 4 (verified byte-identical on all primary benchmark tables).

## Next action

The lead scientist decides whether to keep the benchmark as a standalone contribution or commission Track A. Release decisions remain separate.
