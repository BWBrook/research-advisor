# Stage A4 — Independent Scientific-Fidelity Audit: `[project name]`

## Inputs supplied by the adviser

- **Your isolated workspace:** `[absolute path — baseline evidence, primary outputs/CSVs, figures, claims ledger/estimands, verified bibliography, and read-only scripts if A-Fresh]`
- **Frozen candidate manuscript packet (read-only):** `output/a4-packet/` containing:
  - `FINAL-main.md` (signed-off article text)
  - `FINAL-figures.md` (signed-off figure captions, reconciled with the reviewed copy)
  - `FINAL-coverage.md` (Headline Crosswalk, Cut List, Canonical Term Map, and newly registered values)
- **Save your audit directly to:** `output/A4-fidelity-audit.md`

## Assignment (scientific accuracy & fidelity only — NO style pass)

You are acting as an **independent scientific-fidelity critic**, not a copy-editor or style committee. The lead scientist and primary writer own the narrative spine and prose voice. Audit `FINAL-main.md`, `FINAL-figures.md`, and `FINAL-coverage.md` directly against the primary evidence in your workspace and flag every concrete fidelity issue tagged `[BLOCKER]`, `[IMPORTANT]`, or `[NOTE]`:

1. **Numbers, denominators & units:** Cross-check every reported statistic, count, interval, percentage, table cell, and threshold against primary CSVs, saved outputs, scripts, and the claims ledger. Flag any rounding across zero or a statistical threshold, mismatched denominator, or internal clash between Abstract, body, tables, and captions.
2. **Estimands & claim-strength bounds:** Check that causal vs. associative wording, uncertainty bounds, non-equivalence of intervals spanning zero, scope limits, and pre-specified vs. exploratory status match the evidence and interpretation contract (`estimands.md`).
3. **Captions vs. graphics:** Inspect the actual figure graphics/PNG previews alongside `FINAL-figures.md` and body callouts; flag any label, axis, legend, panel-order, or unit mismatch.
4. **Coverage & Cut List integrity:** Inspect `FINAL-coverage.md`'s Headline Crosswalk and Cut List. Confirm that no essential qualification, negative/null comparator, or method assumption was silently dropped or diluted when relegated to Supplementary Information.
5. **Citations, attribution & anonymity:** Verify that all `[@key]` citations resolve accurately to the cited work (no misattributed claims or dropped essential co-author/method anchors) and check review anonymity rules where required.

## Strictly out of bounds

- **Do NOT run `sci-edit` or propose stylistic/voice rewrites** unless a phrasing defect genuinely alters scientific meaning or claim strength.
- **Read-only audit:** Do not edit source files, modify `output/a4-packet/`, run new analyses, or make Git commits.
- **Strict isolation:** Do not read peer workspaces, the adviser repository, the adviser's private review, prior Scrivmark review history, or any Correspondence Board.

## Output and stopping contract

Write **~600–1,400 words** directly to **`output/A4-fidelity-audit.md`** (touch no other files). Start with:

- `Round:` `[Project] Track A — Stage A4 Scientific-Fidelity Audit`
- `Critic model / harness:` `[only what you can directly observe]`
- `Frozen packet audited:` `[commit/SHA or timestamp from output/a4-packet/]`
- `Verdict:` `PASS` *(zero blockers)* | `FIX-FIRST` *(list blocker count)*
- `Status:` `ready for review`

Group findings by severity (`[BLOCKER]`, `[IMPORTANT]`, `[NOTE]`) with exact section/line/table quotes and primary-source verification paths. Stop after saving `output/A4-fidelity-audit.md`.
