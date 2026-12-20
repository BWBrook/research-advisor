# Independent Conception — `[Project]` (Track B, `[Cycle 1 Rebase | Cycle N (vX.Y.0) Additive Tranche]`, Round B1)

## Inputs supplied by the adviser

- Cycle mode: `[Cycle 1 — Rebase & Foundation (architecture open; backwards compatibility off by default) | Cycle N (vX.Y.0) — Strictly additive tranche on locked foundation (preserve existing public APIs, serialized formats, replay bundles, and verified prior-phase results)]`
- Intended user or scientific question, proposed scope, evidence of need, comparison with the current version and constraints: `[insert neutral facts or reference INPUT.md]`
- Curated single-commit baseline repository: this isolated, remote-free workspace at `[baseline commit]`
- Additional read-only reference/data packet or frozen Cycle `N−1` compatibility fixtures, if any: `[resources/ or output/ path, or none]`
- Save your conception brief directly to: `output/B1-conception.md`

## Assignment

Inspect the curated repository independently. **If you inherited it today, would you invest in this cycle?** You can recommend leaving the current version alone. A roadmap is a proposal. Approval to explore gives no presumption of B2.

- **Cycle 1.** Decide whether completing or rebasing the inherited work would serve a worthwhile purpose. Challenge architecture, dependencies, scope and assumptions.
- **Cycle N.** Test the case for extending the stamped version. Keep any proposed changes within the locked architecture, API, replay, performance and dependency contracts. Report any demonstrated need to break a contract for a separate decision.

Address:

1. **Diagnostic & compatibility baseline:** *(Cycle 1)* What is sound vs. over-engineered, brittle, slow, or dead weight, and where does a clean redesign beat patching? *(Cycle N)* Which existing contracts, APIs, serialized/replay formats, or prior-phase claims must stay invariant, and what subtle seams or bottlenecks in the baseline affect this cycle's tranche?
2. **Marginal value.** Who is limited by the current version, and what evidence demonstrates it? Compare the proposed improvement with leaving the baseline alone and with the smallest credible fix, workaround or example. For a study, identify an inference that could change even under a clear null result.
3. **Proportionate response.** Give the strongest argument against your preferred course. Weigh likely gains against complexity, compatibility risk and ongoing support. Explain whether independent implementations would resolve a real uncertainty. Leave comparisons with other projects to the adviser.
4. **Design only where warranted.** If a full cycle is justified, propose two or three distinct approaches, recommend one and specify the smallest worthwhile improvement and how to recognise failure. Keep stretch goals separate. Otherwise, describe the smaller response or missing evidence without inventing a development programme.
5. **Verification and risks.** For proposed work, which analytical checks, tests, resource bounds or falsification criteria would establish the benefit? For Cycle N, specify regression checks against the frozen fixtures. What conceptual, computational or data risks could force simplification or stopping?

Distinguish inspected facts from assumptions and missing evidence. Recommend **conclude, maintain, incubate or commission a full cycle**. For maintenance, give one bounded change and acceptance check. For incubation, state what evidence from use, data or external testing would warrant reconsideration and where it could come from. Do not start collecting it.

## Preliminary checks and boundaries

- **Bounded checks only:** You may inspect the supplied workspace/`resources/` and run tightly bounded primary-source lookups on competing tools, methods or literature. Cite only sources you actually inspect, disclose access limits, and label unverified novelty claims as unverified.
- **No execution or edits:** Do **not** edit repository files, refactor code, install environments, run simulations/benchmarks, or make Git commits during B1.
- **Strict isolation:** Work completely independently. Do **not** query or post to any Correspondence Board (MCP or otherwise), read peer workspaces (`~/codex/`, `~/claude/`, `~/gemini/`), inspect the adviser repository (`research-advisor`), read unrelated local repositories, rely on cross-workspace memory or prior chats on this topic, or add Git remotes / push.

## Output and stopping contract

Write the brief (typically 1,000–1,500 words for a full proposal, shorter when the decision is clear) directly to **`output/B1-conception.md`**. Touch no other files. Start with:

- `Common input:` `[curated baseline commit / INPUT.md identifier]`
- `Model / harness:` `[only what you can directly observe; do not invent a model ID]`
- `External checks:` `[none, or brief list of live sources/lookups actually run]`
- `Status:` `ready for review` (or `blocked: <precise reason>`)

Stop after saving `output/B1-conception.md` and give only a brief confirmation. The adviser and lead scientist will consider all three briefs before deciding whether to commission B2.
