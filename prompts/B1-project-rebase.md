# Independent Conception — `[Project]` (Track B, `[Cycle 1 Rebase | Cycle N (vX.Y.0) Additive Tranche]`, Round B1)

## Inputs supplied by the adviser

- Cycle mode: `[Cycle 1 — Rebase & Foundation (architecture open; backwards compatibility off by default) | Cycle N (vX.Y.0) — Strictly additive tranche on locked foundation (preserve existing public APIs, serialized formats, replay bundles, and verified prior-phase results)]`
- Lead scientist's North Star, cycle tranche scope, optional durable roadmap, and constraints: `[insert text or reference INPUT.md]`
- Curated single-commit baseline repository: this isolated, remote-free workspace at `[baseline commit]`
- Additional read-only reference/data packet or frozen Cycle `N−1` compatibility fixtures, if any: `[resources/ or output/ path, or none]`
- Save your conception brief directly to: `output/B1-conception.md`

## Assignment

Inspect this curated repository independently and critically.
- **If Cycle 1 (Rebase / Foundation):** Your goal is to rebase and complete it into the strongest worthwhile, feasible, and scientifically defensible tool, model, or analysis it can support — **not** to rubber-stamp inherited architecture or turn unfinished work into a premature paper. Challenge design decisions, abstractions, dependencies, scope, and assumptions wherever evidence warrants.
- **If Cycle N (Strictly Additive Tranche):** Respect the locked Cycle-1 foundation and cross-version compatibility invariants (do **not** propose another ground-up rewrite unless a specific fatal defect is proved from code). Focus on designing this cycle's tranche cleanly *inside* the existing architecture, API/schema seams, and performance/dependency budgets.

Address:

1. **Diagnostic & compatibility baseline:** *(Cycle 1)* What is sound vs. over-engineered, brittle, slow, or dead weight, and where does a clean redesign beat patching? *(Cycle N)* Which existing contracts, APIs, serialized/replay formats, or prior-phase claims must stay invariant, and what subtle seams or bottlenecks in the baseline affect this cycle's tranche?
2. **North Star & tranche shape:** What should this cycle deliver (defaulting to *not* paper-shaped unless explicitly requested), and how does it fit cleanly into the durable roadmap without bloating the core?
3. **2–3 distinct design directions (and one recommendation):** Lay out concrete strategic options — *(Cycle 1)* rebase architectures including what to drop or rebuild; *(Cycle N)* distinct interface, algorithmic, or modelling approaches within the locked spine — and recommend the strongest path (or recommend narrowing/stopping if warranted).
4. **Minimum defensible cycle deliverable vs. stretch goals:** Define what makes this cycle genuinely complete and stamp-ready, separated cleanly from optional stretch goals or later-cycle items that must not block delivery.
5. **Verification oracles, cross-version gates & risks:** What analytical/exact oracles, tests, scaling/memory gates, or falsifiable checks are essential to trust the new tranche — plus *(Cycle N)* mechanical non-regression checks against frozen Cycle `N−1` fixtures? What conceptual, computational, or data risks could force simplification or stopping?

Be explicit about what is established from inspecting this workspace and verified primary sources, what is assumed, and what remains unknown.

## Preliminary checks and boundaries

- **Bounded checks only:** You may inspect the supplied workspace/`resources/` and run tightly bounded primary-source lookups on competing tools, methods or literature. Cite only sources you actually inspect, disclose access limits, and label unverified novelty claims as unverified.
- **No execution or edits:** Do **not** edit repository files, refactor code, install environments, run simulations/benchmarks, or make Git commits during B1.
- **Strict isolation:** Work completely independently. Do **not** query or post to any Correspondence Board (MCP or otherwise), read peer workspaces (`~/codex/`, `~/claude/`, `~/gemini/`), inspect the adviser repository (`research-advisor`), read unrelated local repositories, rely on cross-workspace memory or prior chats on this topic, or add Git remotes / push.

## Output and stopping contract

Write the complete brief (~1,000–1,500 words) directly to **`output/B1-conception.md`** (touch no other files). Start with:

- `Common input:` `[curated baseline commit / INPUT.md identifier]`
- `Model / harness:` `[only what you can directly observe; do not invent a model ID]`
- `External checks:` `[none, or brief list of live sources/lookups actually run]`
- `Status:` `ready for review` (or `blocked: <precise reason>`)

Stop after saving `output/B1-conception.md` and give only a brief confirmation. The adviser and lead scientist will compare all three independent rebase conceptions before agreeing the B2 charter.
