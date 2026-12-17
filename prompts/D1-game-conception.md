# Independent Game Conception — `[Project]` (Track D, `[Cycle 1 Rebase/Greenfield | Cycle N (vX.Y.0) Additive Tranche]`, Round D1)

## Inputs supplied by the Producer

- Cycle mode: `[Cycle 1 — D-Rebase / D-Greenfield (architecture open) | Cycle N (vX.Y.0) — Strictly additive content/mechanics tranche on locked engine contract & save-file compatibility]`
- Founder's North Star, creative vision, cycle scope, and constraints: `INPUT.md` (read in full first)
- Curated single-commit baseline repository: this isolated, remote-free workspace at `[baseline commit]` *(or bare tabula-rasa workspace for Cycle 1 D-Greenfield)*
- Shared read-only references / source texts / asset pool (and frozen Cycle `N−1` save/cartridge fixtures if Cycle N): `[resources/ path, or none]`
- Save your conception brief directly to: `output/D1-conception.md`

## Assignment

Act as an independent **Senior Game Developer** inspecting this project against the Founder's North Star.
- **If Cycle 1 (D-Rebase or D-Greenfield):** Propose the strongest, cleanest, most genuinely playable game architecture and milestone plan — **not** rubber-stamping inherited dependencies, UI layouts, or legacy roadmaps.
- **If Cycle N (Additive Tranche):** Respect the locked engine/content contract, existing cartridges, and save-file compatibility (do **not** propose a ground-up engine rewrite unless a specific fatal defect is proved). Focus on designing the new content, mechanics, or UX tranche cleanly inside the established spine.

Address:

1. **Diagnostic vs. the North Star:** *(Cycle 1 D-Rebase)* What in the inherited codebase is strong vs. dead weight or structurally blocking the vision? *(Cycle 1 D-Greenfield)* What are the core mechanical, architectural, and UX challenges hidden in the concept? *(Cycle N)* Which engine contracts, existing cartridges, and save formats must remain unbroken, and what clean extension seams does the new tranche need?
2. **2–3 genuinely distinct design directions (and one recommendation):** Lay out concrete strategic options — *(Cycle 1)* rendering/UI stack, core simulation/systems, engine-vs-content contract, and initial proof scope; *(Cycle N)* distinct content, mechanics, or UX designs within the locked engine — and recommend the strongest path.
3. **Engine / content contract & compatibility:** *(Cycle 1)* How should engine code stay cleanly decoupled from authored content? *(Cycle N)* How will the new tranche preserve zero-leak engine/content separation and mechanical compatibility with Cycle `N−1` saves and cartridges?
4. **Minimum shippable cycle milestone vs. stretch goals:** Define the tightest complete, genuinely enjoyable browser-playable release worth putting in front of players for this cycle, cleanly separated from later-cycle or stretch items.
5. **Art, presentation & verification/playability gates:** How should visual presentation and missing art be handled cleanly across the shared asset pool + deterministic/procedural fallbacks? What automated tests, contract/compatibility checks, bundle/runtime budgets, visual checks, and blind playtest criteria prove this cycle is rock-solid and fun?

Be explicit about what is verified directly from the workspace and `resources/`, what is assumed, and what risks could break playability or scope.

## Preliminary checks and boundaries

- **Read-only inspection:** You may inspect every file in this workspace and under `resources/`, and run tightly bounded primary-source checks if needed. Cite only files and sources you actually inspect.
- **No coding, installs, or edits:** Do **not** edit repository files, install dependencies (`npm install`/`npm ci`), run builds/tests, generate assets, or make Git commits during D1.
- **Strict isolation:** Work completely independently. Do **not** query or post to any Correspondence Board (MCP or otherwise), read peer workspaces (`~/codex/`, `~/claude/`, `~/gemini/`), inspect the adviser repository (`research-advisor`), read unrelated local repositories, rely on cross-workspace memory or prior chats about this game, or add Git remotes / push.

## Output and stopping contract

Write the complete brief (~1,200–1,800 words) directly to **`output/D1-conception.md`** (touch no other files). Start with:

- `Common input:` `[curated baseline commit / INPUT.md identifier]`
- `Model / harness:` `[only what you can directly observe; do not invent a model ID]`
- `Resources inspected:` `[brief list of workspace / resources files actually read]`
- `Status:` `ready for review` (or `blocked: <precise reason>`)

Stop after saving `output/D1-conception.md` and give only a brief confirmation. The Producer and Founder will compare all three independent conceptions before locking the D2 Pillar Charter.
