# Project brief: `example-retro-engine` (Track D illustrative example)

- **Track:** [D — Open-source game development (D-Rebase)](../../workflows/D-game-dev.md)
- **Live status:** [STATE.md](STATE.md)
- **Active charter:** [charter.md](charter.md)
- **Source baseline:** `example-retro-engine@55cc66d` (`main`)

## North Star (Player Fantasy)

Build a lightweight, offline, deterministic browser engine for 1980s illustrated text-parser adventures—combining expressive multi-clause English input and a reactive world simulation with a clean **"data cartridge" boundary** so new stories plug in without touching engine code.

## Two proof cartridges & decoupled art policy

1. **Proof 1 — Inherited starter scenario (`adventures/starter_heist/`):** Existing 10-room puzzle adventure with 3 period pixel-art PNG stills; port to pure declarative data without regressing its parser test corpus or golden paths.
2. **Proof 2 — Orthogonal survival slice (`adventures/wilderness_slice/`):** Compact ~5-room scenario adapted from a public-domain short story (source text + public-domain illustrations staged read-only under `resources/source-story/`), exercising time-of-day, crafting, companion warnings, and wildlife agendas.
3. **Decoupled art:** No ad hoc AI image generation during isolated D2 rounds. Reuse existing stills and shared read-only `resources/` plates alongside deterministic Canvas 2D scenes; run any dedicated art-production pass on the winning backbone in D4.

## Curated isolation

Single-commit, remote-free snapshot retaining active code, tests, and existing assets while stripping `git log`, `origin`, `HANDOVER.md`, and legacy agent roadmaps, plus hardlinked read-only `resources/source-story/`.
