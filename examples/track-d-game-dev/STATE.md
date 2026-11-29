# State: `example-retro-engine` (Track D illustrative example)

Updated: YYYY-MM-DD. **Status:** Stage D2 verified across all three frozen builds; ready for Founder hands-on playtest (ports `4174`/`4175`/`4176`) and Stage D3 blind playtest + code audit.

- **Source baseline:** `example-retro-engine@55cc66d` → curated single-commit baseline `99dd88e`
- **Active charter:** [charter.md](charter.md)
- **Shared read-only resources:** `resources/source-story/` (public-domain text + period illustrations)

## Verified D1–D2 Summary

| Family | D2 commit | Cartridge format | `src/` LOC | Verified checks & E2E | Prod JS+CSS gzip |
|---|---|---|---|---|---|
| **Codex** | `d111aaa` | Pure `cartridge.json` + glob | `6,300` | `tsc` OK · 210/210 unit · 7/7 E2E | `50.1 KiB` |
| **Claude** | `e222bbb` | Pure `cartridge.json` + glob | `8,000` | `tsc` OK · 240/240 unit · 9/9 E2E | `78.6 KiB` |
| **Gemini** | `f333ccc` | JSON-serializable TS data | `10,100` | `tsc` OK · 185/185 unit · 7/7 E2E | `64.4 KiB` |

All three builds passed clean `git archive HEAD` verification (`0` runtime dependencies, `0` engine/content boundary leaks, `0` console errors across 24 desktop `1280×800` + mobile `390×844` Playwright screenshots).

## Key D1 Convergence & Charter Decisions

- All three independently recommended replacing the heavy rendering dependency with Canvas 2D + DOM, replacing prose-sniffed failure checks with typed turn outcomes, upgrading the parser middle layer to multi-role frames, and fixing inherited visibility/clarification bugs.
- Founder locked: ~5-room Proof 2 slice, pure declarative data cartridges, `UNDO` + foreseeable survival failures, and faithful un-stretched display of public-domain period plates.

## Next action

1. Founder hands-on playtest (5–10 min per candidate on local preview ports `4174`/`4175`/`4176`).
2. Stage fresh-session, read-only **D3 blind playtest + adversarial code/contract audit** (`output/d3-packet/` + `VERIFIED-METRICS.md` + Founder impressions) across all three families.
3. Adjudicate backbone, run D4 hardening + dedicated art pass, run D5 `GO / FIX-FIRST` diff audit, merge upstream, and archive temporary clones.
