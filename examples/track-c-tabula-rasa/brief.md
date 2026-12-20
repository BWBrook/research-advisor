# Project brief: `example-regime-shift` (Track C illustrative example)

- **Track:** [C — Tabula-rasa research](../../workflows/C-tabula-rasa.md)
- **Live status:** [STATE.md](STATE.md)
- **Active charter:** [charter.md](charter.md)
- **Starting state:** Bare single-commit workspace (`INPUT.md` only; zero prior code or AI ideation) + read-only primary dataset and key reference PDFs hardlinked under gitignored `resources/`.

## Opening idea and North Star

Test whether commonly used rolling-window early-warning indicators reliably separate genuine critical slowing down from gradual observation-effort drift in noisy ecological time series—or whether apparent warning signals collapse once sampling-effort heterogeneity is controlled.

## Scope and constraints

- **Not paper-shaped yet:** Produce a falsifiable, reproducible simulation-and-benchmark investigation first; commission a manuscript only if adjudicated evidence warrants one.
- **Why spend time here?** A field team has to choose whether a warning should trigger an expensive survey. If correcting for effort removes both the false alarms and the useful warning, that negative result could save a wasted visit. If existing work already resolves that choice under the same sampling conditions, stop.
- **Tabula-rasa isolation:** All three scientists start from an identical bare workspace built with `scripts/build-isolated-clones.sh --workflow C --resources-dir ~/shared/example-regime-shift`.
