# Project brief: `example-sim-package` (Track B illustrative example)

- **Track:** [B — Project rebase & completion](../../workflows/B-project-rebase.md)
- **Live status:** [STATE.md](STATE.md)
- **Active charter:** [charter.md](charter.md)
- **Source baseline:** `example-sim-package@12ab34c` (`main`)

## Starting state

A partially built statistical simulation package (`~4,500` LOC, 40 exports, heavy third-party dependencies, slow nested loops, and ~10 MB of stale benchmark dumps plus superseded agent roadmaps) stalled before reaching a clean, publishable release.

The modelling team needs to run 1,000 replicates on a field laptop within a minute while retaining user-defined processes and deterministic replay. The existing implementation exceeds that budget. Can a change to the way users batch the runs suffice? Assess that option alongside a rebase. Further optimisation for larger studies depends on evidence from those studies.

## North Star and scope

- **Tool-first (not paper-shaped):** Deliver a fast, well-tested, CRAN/PyPI-ready open-source simulation library that domain scientists and AI agents can rely on directly. Defer any software paper until the package is verified and released.
- **Core identity vs. freedom to rebase:** Preserve the composable, user-defined process pipeline and deterministic RNG/accounting contracts; challenge or delete legacy wrappers, unnecessary dependencies, and slow data structures freely (no backwards compatibility required).
- **Curated isolation:** Single-commit, remote-free snapshot retaining active source, tests, examples, and CI configs while stripping `git log`, `origin`, build dumps, and prior agent roadmaps/handovers.
