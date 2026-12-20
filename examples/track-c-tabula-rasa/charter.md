# Scientific Charter — `example-regime-shift` (Track C)

Adopted: YYYY-MM-DD (after C1 synthesis and 1-minute plain-English gut-check). Specifies question, oracles, and stopping rules (`docs/operating-notes.md` §0); model and code design stay unconstrained.

## 1. Research Question & Primary Product

- **Question:** Under realistic observation-effort drift and irregular gaps, what false-positive rate and lead-time power do standard autocorrelation/variance early-warning metrics exhibit compared with effort-corrected baselines?
- **Product shape:** Reproducible simulation + empirical benchmark repository with pre-registered protocol, synthetic ground-truth oracles, and machine-readable result tables (no journal prose until after C3/C4).
- **What would change?** In this fictional example the closest benchmark (control A, table 2) holds observation intervals constant. The monitoring team faces both uneven intervals and changing effort. Test whether adjusting for effort changes the decision to send a field crew, compared with the existing rule at the same warning horizon. A smaller error with no change in the decision has little value here.

## 2. Pre-Registration & Independent Oracles

1. **Commit pre-registration first:** Commit `study/preregistration.md` (generative regimes, effort-drift parameter grid, ROC/lead-time endpoints, Monte Carlo sizing, and decision thresholds) on local `main` *before* running production sweeps.
2. **Ground-truth synthetic oracles (built from scratch):**
   - Known stationary null series with zero drift → calibrated false-positive rate within `± 1%` of nominal $\alpha$.
   - Known fold-bifurcation series with noiseless constant effort → confirmed positive detection benchmark.
   - Known stationary series with monotonic effort drift → direct false-alarm stress test.
3. **Held-out empirical check:** Evaluate on frozen read-only `resources/empirical/` series without tuning window lengths on the test series.
4. **Data & compute bounds:** Never fabricate missing empirical observations; offload heavy Monte Carlo sweeps to remote `tmux` sessions under isolated per-family scratch paths.

## 3. Honest Null, Negative & Stop Criteria

- If simple effort-standardised differencing eliminates false alarms across all tested drift regimes, conclude and document the minimal correction cleanly rather than inventing complex machinery.
- If no tested indicator achieves useful power at realistic ecological sample sizes (`n < 60`), report that negative bound explicitly as the primary result.
- Define useful power, acceptable false alarms and uncertainty bounds with the monitoring team before running the benchmark. If the bounds cannot discriminate the options, report the comparison as inconclusive.
- Stop further development if an existing result covers the same regimes or the difference cannot affect the survey rule and provides no independent theoretical insight.
