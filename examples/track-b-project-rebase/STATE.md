# State: `example-sim-package` (Track B illustrative example)

Updated: YYYY-MM-DD. **Status:** Closed — `v2.0.0` merged via PR, CI green, Zenodo DOI minted, temporary workspaces archived & cleaned.

- **Source baseline:** `example-sim-package@12ab34c` → curated single-commit baseline `77aa88b`
- **Active charter:** [charter.md](charter.md)

## Verified B1–B3 Summary

| Family | B2 commit | Architecture choice | Verified check & stress gate | B3 critique |
|---|---|---|---|---|
| **Codex** | `c101a2b` | Compiled sidecar + wrappers | 0E/0W/2N · `4.5 s / 160 MiB` *(violated unified engine)* | Complete — caught 3 live blockers |
| **Claude** | `f202c3d` | Unified lean base-only rewrite (`2,800` LOC) | 0E/0W/1N · `15.4 s / 960 MiB` | Complete — caught 4 live blockers |
| **Gemini** | `d303e4f` | Dual-path compatibility + C extension | 0E/0W/2N · `22.1 s / 1,240 MiB` | Complete — caught 2 live blockers + sparse algorithm |

## B3 Adjudication (independently reproduced on disk)

- **Backbone verdict (unanimous 3-for-3):** Adopt **Claude's unified base-only backbone** (`f202c3d`); do not port Codex's sidecar or Gemini's compatibility layer.
- **Verified release blockers fixed in B4 (all reproduced live by adviser):**
  1. Unseeded runs repeated identical root seeds inside the RNG-restore wrapper.
  2. Parallel socket workers failed to export user callback globals (harvested Codex's auto-export fix).
  3. Default summary helper crashed when initial state was omitted.
  4. Large-state tracking scaled quadratically in memory (harvested Gemini's compressed ancestor structure rewritten cleanly in pure native code).

## Convergence & Release (B4–B5)

- **B4 Hardening (`~/codex/example-sim-package-rc`):** Single-builder sprint fixed all verified blockers, verified minimum runtime floor, and cleared all oracles (`0E/0W/1N`, `900 PASS`). Distillation skipped because net code size stayed lean.
- **B5 Diff Audit (`~/claude/example-sim-package-audit`):** Read-only diff audit returned **`GO`** with zero blockers.
- **Release & cleanup:** Landed via history-preserving PR (4/4 cross-OS CI green), tagged `v2.0.0` with Zenodo DOI, and packed temporary clones via `scripts/archive-pilot-clones.sh --delete-sources`.

## Post-pilot retrospective

- Fresh-session B3 red-teaming had the highest ROI: every model family caught live-reproducible blockers the other two missed.
- Choosing one clean backbone and harvesting targeted peer fixes beat attempting to merge three codebases.
