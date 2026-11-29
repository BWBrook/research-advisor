# Project brief: `example-regime-shift` (Track C illustrative example)

- **Track:** [C — Tabula-rasa research](../../workflows/C-tabula-rasa.md)
- **Live status:** [STATE.md](STATE.md)
- **Active charter:** [charter.md](charter.md)
- **Starting state:** Bare single-commit workspace (`INPUT.md` only; zero prior code or AI ideation) + read-only primary dataset and key reference PDFs hardlinked under gitignored `resources/`.

## Opening idea and North Star

Test whether commonly used rolling-window early-warning indicators reliably separate genuine critical slowing down from gradual observation-effort drift in noisy ecological time series—or whether apparent warning signals collapse once sampling-effort heterogeneity is controlled.

## Scope and constraints

- **Not paper-shaped yet:** Produce a falsifiable, reproducible simulation-and-benchmark investigation first; commission a manuscript only if adjudicated evidence warrants one.
- **Honest null / stop outcome explicitly welcomed:** Showing that standard indicators cannot separate drift from tipping under realistic sampling noise—or that an existing published method already resolves the question—is a complete, valid result.
- **Tabula-rasa isolation:** All three scientists start from an identical bare workspace built with `scripts/build-isolated-clones.sh --workflow C --resources-dir ~/shared/example-regime-shift`.
