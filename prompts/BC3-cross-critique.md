# Independent Cross-Critique — `[Project]` (Track `[B|C]`, Round `[B3|C3]`)

## Inputs supplied by the adviser

- **Frozen review packet:** `output/[b3|c3]-packet/` inside this workspace, containing:
  - `output/[b3|c3]-packet/VERIFIED-METRICS.md` (adviser-verified build/check, test/oracle, and uniform process-tree resource metrics across all three frozen Stage 2 commits)
  - `output/[b3|c3]-packet/candidate-codex/` (frozen source, tests, analyses and Stage 2 report)
  - `output/[b3|c3]-packet/candidate-claude/` (frozen source, tests, analyses and Stage 2 report)
  - `output/[b3|c3]-packet/candidate-gemini/` (frozen source, tests, analyses and Stage 2 report)
  - For B3, the charter and evidence for the unchanged baseline and smaller remedy, with missing comparisons marked explicitly
- **Save your written critique directly to:** `output/[B3|C3]-critique.md`

## North Star and adjudication goal

`[Insert the lead scientist's question and decision criteria. For B, a preliminary backbone choice may be challenged explicitly. For C, include the charter, actual comparator evidence and any adviser contribution under test in the frozen packet. Withhold adviser preferences and earlier verdicts.]`

## Assignment (fresh-session, read-only adversarial audit)

Inspect `VERIFIED-METRICS.md` and read the actual code, tests, analyses and reports across all three frozen candidates. Tie every finding to exact `file:line` citations and tag severity (`[BLOCKER]`, `[IMPORTANT]`, `[SUGGESTION]`):

1. **Adversarial audit of the leading candidate (or all three builds):** Hunt for real bugs, mathematical/statistical errors, data leakage, contract loopholes, portability/packaging traps, scaling/memory cliffs and usability friction for real domain users (and their AI agents). Challenge any preliminary backbone choice directly if concrete code or scientific evidence supports another candidate (or shows all three share a flaw).
2. **Targeted harvest (and explicit exclusions):** Identify the highest-value, low-bloat fixes, tests, algorithms or methodological checks from peer builds worth importing—and state explicitly what should **not** be imported to prevent complexity creep or dual-engine sprawl.
3. **Reconcile material discrepancies:** Trace concrete causes (citing exact code, equations or parameters) behind any substantive scientific or numerical disagreements across the three Stage 2 reports, plus any silent weakness affecting a reported claim.

**Track B only.** Check the claimed gain against the charter, baseline evidence and smallest credible alternative in the packet. Flag changes to workload, precision or scope that could explain the apparent improvement. Distinguish verified benefits, remaining costs and missing evidence. Separate current release blockers from ideas for future work.

**Track C only.** Apply the same scrutiny to adviser contributions. Give separate judgements on validity, novelty and scientific interest. Try to recover the strongest claim from the closest supplied prior result under matched assumptions. Cite the exact evidence or state what the packet cannot settle. Even granting correctness and priority, whose understanding, prediction or practice would change? Assess a well-supported null on the same terms. Recommend proceeding, making one bounded check or stopping. Give the strongest contrary case and what would change your call. Stay within the read-only packet and existing word limit.

## Strict boundaries (read-only, fast round)

- **Read-only critique:** Do **not** edit any repository files, modify the frozen packet, install packages, run heavy simulations, or make Git commits.
- **Tiny reproducers allowed:** You may run brief (`< 5 s`) read-only snippets sourcing code from the frozen packet strictly to confirm a suspected bug or edge case; list any checks run in your header.
- **Strict isolation:** Inspect only this workspace and its frozen packet. Do **not** read live peer workspaces (`~/codex/`, `~/claude/`, `~/gemini/`), inspect the adviser repository (`research-advisor`), read unrelated local repos, or query/post to any Correspondence Board.

## Output and stopping contract

Write **~1,200–1,800 words** directly to **`output/[B3|C3]-critique.md`** (touch no other files). Start with:

- `Round:` `[Project] Track [B|C] — Stage 3 Independent Cross-Critique`
- `Reviewer model / harness:` `[only what you can directly observe; do not invent a model ID]`
- `Packet inspected:` `output/[b3|c3]-packet/ ([candidate commit SHAs])`
- `Live reproducers run:` `[none, or brief list of < 5 s checks actually executed]`
- `Status:` `ready for review`

Stop after saving `output/[B3|C3]-critique.md` and give only a brief confirmation.
