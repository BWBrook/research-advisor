# Creative & Technical Pillar Charter — `example-retro-engine` (Track D)

Adopted: YYYY-MM-DD (Founder + Producer after D1 synthesis and 1-minute gut-check).

## 1. Player Fantasy & Presentation Pillars

- **Retro vertical split:** Crisp `384×240` top viewport (pixel-sharp Canvas 2D, no caption overlays covering art), compact cartridge-defined status bar, incrementally appended scrolling DOM transcript, and always-reachable keyboard-first `>` prompt across desktop (`1280×800`) and mobile (`390×844`) viewports.
- **Fairness & responsiveness:** Deterministic turn reducer, multi-step `UNDO`, honest parser disclosures, and foreseeable failure endings (zero silent softlocks).

## 2. Hard Engineering & Contract Invariants

1. **Lightweight offline runtime:** Drop heavy game-engine wrapper dependency → plain Canvas 2D + DOM; production JS+CSS **≤ 120 KB gzipped** (excluding images), zero network/LLM calls, zero browser console errors.
2. **Pure declarative data cartridges:** Both proof cartridges plus a minimal portability fixture express 100% of rooms, rules, recipes, and actor agendas as validated data (zero runtime cartridge code). Enforce with an automated boundary test confirming `src/engine/` and `src/ui/` never reference cartridge IDs or story-specific flags.
3. **Multi-cartridge Bookshelf & hardened saves:** Keyboard-accessible cartridge picker (`Continue` / `New Game`), cartridge-keyed saves validated against schema and content revision, graceful recovery from corrupt saves.

## 3. Scope Fence (Out of Scope for Stage D2)

Exclude runtime AI calls, visual level editors, RPG combat stat sheets, desktop packaging wrappers, full-length book chapters beyond the ~5-room Proof 2 slice, and ad hoc generated PNG assets.

## 4. Verification & Playability Gates

1. `npm run typecheck` (0 errors) and `npm run build` (`≤ 120 KB` gzipped JS+CSS).
2. `npm test`: schema/boundary tests, Proof 1 corpus + golden paths, Proof 2 ≥50-case corpus + 2 winning paths + foreseeable failure/`UNDO` walkthrough, portability fixture, replay determinism, save/load round-trip.
3. `npm run test:e2e`: Playwright Chromium checks on desktop & narrow viewports (`reuseExistingServer: false`, zero console errors, un-stretched plates, live turns on both cartridges).
4. **Human & blind playtest readiness:** Launchable on dedicated local preview ports for 5–10 min Founder hands-on playtesting and Stage D3 fresh-session blind playtest + audit.
