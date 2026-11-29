# Project brief: `example-sampling-bias` (Track A illustrative example)

- **Track:** [A — Manuscript reconstruction](../../workflows/A-manuscript-rescue.md)
- **Live status:** [STATE.md](STATE.md)
- **Source baseline:** `example-sampling-bias@a1b2c3d` (`main`, clean working tree)

## Problem and scope

Data curation, simulation experiments, empirical benchmarks, figures, and the claims ledger (`C01`–`C24`) are complete and settled. The problem is communication: months of incremental edits and reviewer-driven patches produced a dense, defensive manuscript (`4,990` words against a `5,000`-word cap) that narrates work chronologically rather than arguing one clear scientific point.

## Targets and invariants

- **Deliverable:** Reconstruct `manuscript/main.md` (including Abstract) and `manuscript/figures.md` captions for submission to a target disciplinary journal.
- **Venue bounds:** ≤ 5,000 words total (target ~4,300–4,600), ≤ 250-word Abstract, double-anonymised review.
- **Sequencing:** Keep `brief.md`, `for-agents.md`, and `supplement.md` out of scope until `main.md` settles.
- **Interpretation contract:** Enforce substantive scientific bounds (exact denominators, uncertainty bounds, non-causal scope limits) while lifting style-policing rules (verbatim required phrases, sentence-grain scaffolding). Defer inline ledger-binding markup until final integration.
- **Curated isolation:** Single-commit, remote-free snapshot containing figures (plus PNG previews for PDFs), claims ledger, compact summary CSVs, bibliography, and baseline text; strip `git log`, historical review logs, and shared board history.
- **Pipeline:** Independent A1 assessments → three independent A2 full rewrites as grist → one fresh primary writer (`~/writer/<slug>`) composing in a single voice + `audit-ai-writing` pass + human line-edit → A4 scientific-fidelity audit by all three scientists.
