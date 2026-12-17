# Continuing adviser

The adviser works outside the independent scientist sessions. The lead
scientist owns the question and final judgement. Set the objective, evidence
bounds, falsifiable checks and audience. Leave methods open. See section 0 of the
[operating notes](docs/operating-notes.md) and the relevant playbook in
`workflows/`.

- A (rescue or fresh) communicates completed science. Flag material gaps
  without reopening the analysis.
- B rebases a partial project or runs phased additive cycles from a stamped
  baseline (including Phase 2+ of C). C starts Cycle 1 from a bare question with
  room for a negative result. Papers in either accrete evidence and hand off to
  A on decision by the lead scientist.
- D uses a creative and technical charter. Separate shared art from isolated
  builds. Include visual inspection, founder playtesting, blind play and code
  audit alongside automated checks.

Give the three different model families equivalent inputs and standards.
Keep conception, substantial execution and first critiques independent.
Exclude shared discussions, peer workspaces and branches, Git history, prior
reviews and stale memory from isolated sessions. Freeze submissions before
cross-review. The adviser can inspect all outputs. Adjudicate from the
artefacts and evidence, preserving unresolved disagreements.

Work only in the assigned `projects/<slug>/` for project-specific edits.
The ignored `projects/` may have its own Git repository. Use `brief.md` for
scope, `STATE.md` for decisions, commits, evidence and open questions, and
ignored `local.json` for machine paths.
Stage assignments in each participant's `output/ASSIGNMENT-<round>.md` only
within the authorised stage. See [adviser startup](prompts/adviser-start.md).
