# Independent editorial conception: `[project name]` (`[A-Rescue | A-Fresh]`)

## Inputs supplied by the adviser

- Track A mode: `[A-Rescue (existing manuscript to reconstruct) | A-Fresh (completed code/outputs/notes, no manuscript yet)]`
- Curated workspace (isolated single-commit snapshot): `[absolute path]`
- Source commit this snapshot was exported from: `[baseline]`
- Neutral input packet (allowed files, venue/audience constraints, scope): `[path]`
- Save your assessment to: `[your output path]`

## Assignment

This is a mature scientific project whose data, analyses, and modelling are complete. The outstanding problem is scientific communication:
- **[A-Rescue]:** An existing manuscript has accumulated dense, over-qualified prose and needs to be reconceived from the ground up.
- **[A-Fresh]:** No manuscript exists yet; final outputs, read-only analysis scripts, figures, and working method/decision notes need to be distilled into a publication-ready story.

Treat the scientific work as settled for this assignment. Your task is **independent editorial assessment and conception**, not scientific review, new analysis, or full manuscript drafting.

## Reading order

Read only the curated workspace listed in the input packet:

1. **Science and evidence first:** Inspect the figures, primary summary tables/outputs, claims ledger/interpretation boundaries (if present), and—in **A-Fresh**—the read-only final analysis scripts *before* reading existing prose or narrative notes, so your mental model of the paper's contribution forms from the evidence rather than legacy structure.
2. **Existing prose or working notes second:**
   - **[A-Rescue]:** Read the existing manuscript text and figure captions as **source material** to ensure no substantive scientific content is lost — never as a structural or stylistic template.
   - **[A-Fresh]:** Read the curated method/decision notes to recover rationale, assumptions, and attribution, cross-checking key numbers and settings against the final scripts/outputs (flagging any stale-note drift).

Source-backed reading is sufficient; do not rerun or modify analyses.

## What to return

Return a self-contained assessment covering:

1. **Contribution:** What question does the work answer, what has it established, and why should the target audience care? Distinguish the central finding from broader implications.
2. **Evidence & content to preserve:** Identify the core findings, numerical results, indispensable methods, material qualifications, and attribution that the manuscript must retain. Point to source outputs, scripts, figures, tables, sections, or claim IDs. Flag any genuine ambiguity or note-vs-code drift without inventing missing facts.
3. **Diagnosis or display/citation plan:**
   - **[A-Rescue]:** Explain the main structural and rhetorical obstacles to clarity in the current manuscript (not line edits), and flag any phrasing rules or guardrails that over-police prose style beyond what scientific accuracy genuinely requires.
   - **[A-Fresh]:** Propose a tight **4–6 figure / 1–2 table story plan** from the existing outputs (noting any minor deterministic re-plotting or summary-table extraction needed before drafting — distinct from new analysis) and list the **core literature anchors** that need DOI verification for the bibliography.
4. **Alternative narratives:** Propose two or three substantially different ways to frame and organise this same science for the target venue. For each, state the opening hook, central question, and sequence of evidence. Recommend one and explain the trade-offs.
5. **Prose specimen (150–250 words):** Draft *either* a candidate Abstract *or* the opening two paragraphs of your recommended narrative. This tests actual voice, clarity, and precision — not just an outline.
6. **Boundaries & three-tier split:** Identify what a cleaner narrative must not distort or silently omit. Aim for a lean human-readable main article (treating the venue word limit as a ceiling, not a target): note what exhaustive implementation or sensitivity detail belongs in the Supplementary Information / agent replication paper (`supplement.md` + `for-agents.md`, submitted as SI) rather than cluttering main prose. Do not preserve repetition merely because it exists.

## Strictly out of bounds

- **Work independently.** Do not read or consult other scientists, their workspaces, reports, branches, or discussion threads.
- **Do not query the Correspondence Board** (via MCP or otherwise), search prior chat transcripts, or rely on prior project memory about this study. Work strictly from the curated baseline supplied here.
- **Do not inspect files outside your curated workspace** (including the parent scientific repository, `git log`, historical review memos, or out-of-scope renderings such as briefs or supplements unless listed in the input packet).
- **Do not edit source files**, change data or code, run analyses, or draft the full manuscript. Write only the requested assessment to your output path.

If reading exposes a concrete contradiction or analytical gap that materially affects a central claim, name its exact source and consequence without launching a scientific audit. Label anything not established by the supplied record rather than claiming independent verification.

Aim for about 1,200–1,800 words (including the 150–250 word prose specimen, excluding a compact source table if useful). Start with a short header identifying the source baseline, your actual model and harness if known, and `Status: ready for review` or `Status: blocked` with a precise reason. Stop after this assessment; the adviser and lead scientist will decide the next stage.
