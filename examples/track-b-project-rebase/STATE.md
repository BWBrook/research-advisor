# State: `example-sim-package` (Track B illustrative example)

Updated YYYY-MM-DD. **Cycle 1 complete. Incubating the proposed extension.** This fictional example illustrates the record after a successful release.

- **Source baseline:** `example-sim-package@12ab34c` → curated single-commit baseline `77aa88b`
- **Completed charter** [Cycle 1](charter.md)

## Decisions before development

The lead authorised B1 to compare a rebase with the existing batching option. The three independent briefs agreed that batching might reduce memory. The adviser checked the supplied profile and found that sequential batches still exceeded the field team's time budget. The lead approved B2 to test competing designs against that smaller alternative, with the same model and replay requirements.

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
- **Release.** The merged build met both field limits and passed the replay checks. The original and batched baselines missed the time limit. All four CI platforms passed. The `v2.0.0` release and its DOI remain available.

## Cycle boundary decision

**YYYY-MM-DD · Lead decision · Incubate.** Further memory optimisation might enable larger studies. The field team can now complete its analysis, and no larger workload has demonstrated a bottleneck. Redesigning storage would put deterministic replay at risk and displace validation of another study. Close Cycle 1. No Cycle 2 assignment or scheduled review.

**Reconsider when** a modelling group supplies a reproducible workload with a documented resource limit that the released package misses at the required precision. Check it on the current version. If batching solves the problem, a worked example may suffice. If batching fails and alternative designs could enable an otherwise infeasible analysis, reassess the case for B1. Fix any confirmed correctness defect promptly regardless of incubation.

**Recovery record.** Pilot ZIP `<private locator>`, SHA-256 `<digest>`, required base `<upstream refs and commit>`. Fresh `bash RESTORE.sh "$verified_base" "$new_bare_dir"` recovered the recorded commits and trees. Reports matched the inventory and the fixed-seed example replayed exactly. Only verified temporary workspaces and staging were removed. The maintained checkout, fixtures and shared data remain in place.

## Post-pilot retrospective

- Fresh-session B3 red-teaming had the highest ROI: every model family caught live-reproducible blockers the other two missed.
- Choosing one clean backbone and harvesting targeted peer fixes beat attempting to merge three codebases.
