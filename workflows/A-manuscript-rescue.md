# Track A: Manuscript composition & rescue (settled science)

**Use when:** Data collection, modelling, and validation are complete, and the remaining task is turning settled evidence into a clear, publication-ready manuscript. Track A supports two entry modes:

- **A-Rescue:** An initial manuscript already exists, but incremental revisions have produced dense, defensive, or unreadable prose that needs fresh structural reconception.
- **A-Fresh:** Code, outputs, and working method/decision notes are complete, but no manuscript has been drafted yet.

Track A *already is* communication distillation of validated science (`docs/operating-notes.md` §0); no separate post-A4 distillation phase is needed.

**Pre-Track A triage (existing manuscript):** If an existing draft already has the right structural spine and only suffers from bloated or repetitive prose, **skip Track A** and run `sci-edit` (`rescue` mode) directly with `scripts/diff_invariants.py`. Conversely, do **not** run `sci-edit` over a structurally broken manuscript *before* Track A — polishing a bad spine increases anchoring and wastes a pass on text you are about to replace.

## What success looks like

A coherent manuscript the lead scientist can read from start to finish, recognise as the science intended, and send to collaborators or a target venue. Central question, evidence and contribution are clear; values, uncertainty, necessary methods, limitations and attribution remain accurate. New modelling, data collection, broad literature expansion and speculative research extensions are **out of scope**.

## Stage A0 — Evidence freeze & notes triage (*A-Fresh* only)

Before building isolated clones for a project with completed code/notes but no manuscript yet:

1. **Reconcile notes against final `HEAD` code and saved outputs.** Working method/decision notes routinely drift behind final scripts across a long git history. Identify the authoritative outputs, strip superseded scratch memos and `git log`, and **include the final analysis and plotting scripts read-only** alongside saved outputs and active decision notes so scientists verify equations, filters, and counts directly from code rather than stale prose notes.
2. **Sanity gate (is the science really settled?):** If A0 (or A1) exposes a genuine analytical gap, unresolved bug, or material contradiction (distinct from needing cleaner publication plots or a derived summary table from saved outputs), pause Track A and resolve it first (or run a bounded [Track B](B-project-rebase.md) pass) rather than papering over it in prose.

## Stage A1 — Curated baseline and independent editorial conception (A1)

1. **Freeze a curated, single-commit, remote-free baseline** from the source repository containing *only* what scientists need:
   - **A-Rescue:** figures (plus PNG previews for PDFs so every model family has equal visual access), claims ledger, interpretation contract, compact primary summary CSVs, target manuscript text + captions, attribution metadata, and verified bibliography. **Exclude** `git log`, historical review/rework memos, stale checklists, out-of-scope renderings (e.g. briefs or supplements if reconstructing the main article first), raw data blobs, and analysis scripts.
   - **A-Fresh:** saved primary outputs and summary tables, existing diagnostic/draft figures (plus PNG previews for PDFs), curated active method/decision notes, **final analysis/plotting scripts (read-only)**, and any existing bibliography or attribution metadata. **Exclude** `git log`, superseded scratch memos, raw bulk data blobs, and unverified chat logs.
   - Clone into isolated per-family workspaces (`~/codex/<slug>`, `~/claude/<slug>`, `~/gemini/<slug>`) with `origin` removed (`scripts/build-isolated-clones.sh --workflow A`; see `docs/operating-notes.md` §3). For third-party reference PDFs or large frozen outputs, keep one master folder (`~/shared/<slug>/`, files `chmod a-w`) and hardlink it into gitignored `resources/` via `--resources-dir`.
2. **Issue identical assignments** from [A1-editorial-reconnaissance.md](../prompts/A1-editorial-reconnaissance.md) with a neutral `INPUT.md`.
   - Encourage evidence-first reading (outputs, figures, ledger/scripts before any prose notes or old draft) so each scientist forms its own mental model of the contribution.
   - **A-Rescue asks for:** contribution, indispensable content, structural/rhetorical diagnosis of the old manuscript (distinguishing genuine scientific bounds from style over-policing), 2–3 substantially different narrative arcs, a **150–250 word prose specimen**, and editorial boundaries.
   - **A-Fresh asks for:** contribution, verified evidence inventory (reconciling active notes against final scripts/outputs and flagging any note-vs-code drift or minor display/tabulation gaps), 2–3 substantially different narrative arcs paired with a **4–6 figure / 1–2 table story plan**, core literature anchors requiring verification, a **150–250 word prose specimen**, and editorial boundaries.
   - Forbid querying any shared discussion board, peer workspaces, parent repository history, or prior project memory.

## Decision after A1 (and optional Stage A1.5 lock for *A-Fresh*)

The adviser reads all three assessments directly and compares them with the lead scientist:
- Where do all three converge independently on structure, missing display items, or (in A-Rescue) structural defects and style over-policing?
- What genuine narrative trade-offs exist (e.g. archive-first vs. mechanism-first)?
- Did any scientist catch a concrete factual ambiguity, wording error, or note-vs-code contradiction?

**Stage A1.5 — Deterministic display, ledger & bibliography lock (*A-Fresh* only):** Before launching A2, lock the shared ground truth once from the frozen outputs (zero new modelling):
- Deterministically generate or select the agreed publication figure set (plus PNG previews) and any derived summary tables directly from the frozen outputs.
- Build/verify a starter bibliography (`refs.yaml` / `.bib`) from DOI/Crossref/OpenAlex metadata — never from memory — covering the agreed core citations.
- Record a starter claims ledger (`claims.csv` or structured evidence table) mapping headline values to exact output files/scripts.
- Refresh the isolated clones (or attach the identical locked packet) so all three A2 writers draft against **identical figures, numbers, and verified citations**.

Choose the A2 arrangement based on real evidence rather than ritual: three independent full drafts (free or shared narrative), or one primary drafter with two independent critics.

## Stage A2 — Fresh composition with coverage protection (A2)

- Use [A2-fresh-draft.md](../prompts/A2-fresh-draft.md) to specify **outcomes, hard scientific bounds, audience and length ceiling**—not internal workflows or wording templates (`docs/operating-notes.md` §0). Supply any factual clarifications, locked A1.5 displays/citations, or lifted style-policing rules neutrally and identically to all three scientists without leaking peer interpretations.
- **Skip `sci-edit` on A2 drafts.** Polishing three intermediate drafts whose prose the fresh primary writer will compose anew burns attention and narrows voice diversity. Keep `sci-draft` **optional / light-touch** in A2 (most helpful in A-Fresh for its Claim Index, Cut List, and 3-tier Number Budget to prevent repo-chronology data dumps, without homogenising each scientist's distinct A1 narrative arc).
- Defer repository build markup (e.g. inline claim-binding spans) until final integration so writers focus cleanly on narrative clarity and scientific fidelity.
- Protect content coverage with a compact scientific-unit table inside each submission (`output/A2-coverage.md`), anchored on source locations / Claim IDs (A-Rescue) or verified outputs / Claim IDs (A-Fresh):

| Source / Output / Claim ID | Content that must remain | Destination in new paper/package | Material change or unresolved issue |
|---|---|---|---|
| Result, method, figure or citation | Claim, value, qualification or reproducibility requirement | Section, figure, table or supplement | Only what needs attention |

- A necessary qualification must still constrain the claim it qualifies; relegating it to a supplement is not always enough. Where source prose or a working note contradicts a table, script, or ledger, flag the exact discrepancy rather than silently polishing it away or launching a scientific audit.
- **Adviser audit before Stage A3:** Read all three drafts directly and run an apples-to-apples check on Pandoc word counts, citation-key diffs (especially co-author works), 8-gram freshness overlap (A-Rescue), anonymity/markup hygiene, and primary-CSV/output spot-checks (`docs/operating-notes.md` §6).

## Stage A3–A4 — Fresh primary writer (`~/writer/<slug>`), `sci-draft` / `sci-edit`, `scrivmark` review, and final fidelity audit

- **Skip pre-writer scientist cross-critique when the adviser's A2 audit already surfaces the factual catches and structural trade-offs.** Save the three scientists' critical energy for auditing the actual deliverable going to collaborators. (If deep substantive ambiguity remains across drafts, run a bounded cross-critique first.)
- **Stage A3a — Fresh primary writer (`~/writer/<slug>`) with `sci-draft`:** Stage a dedicated remote-free writer workspace with `scripts/stage-writer-workspace.sh` (cloning the curated baseline and placing frozen scientist drafts + `adviser-a2-synthesis.md` into read-only, gitignored `grist/`), keeping `~/{codex,claude,gemini}/<slug>` untouched for the final audit. Commission a fresh primary writer session (e.g., a clean writer model such as Neon or Terra) using [A3-primary-writer.md](../prompts/A3-primary-writer.md), working directly with the lead scientist. Lock the macro-spine and hard invariants; leave voice, title, table design and non-core citation curation to the writer + lead scientist. **This is the primary home of `sci-draft`** (Decision Blueprint → Claim Index → proportional Argument Plan → fresh composition in one unified voice + `draft_check.py`, routing handover Cut List, Term Map, and Headline Crosswalk to `output/FINAL-coverage.md`) — never patchwork-stitch paragraphs across drafts.
- **Stage A3b — Fresh-context `sci-edit` (`review`) pass before human read-through:** Because the primary writer owns the voice, prefer a **separate fresh session** (zero drafting memory, e.g. a second clean writer model or a fresh context) running **`sci-edit` in `review` mode** on `output/FINAL-main.md` and `output/FINAL-figures.md` rather than same-chat self-editing. The primary writer applies only genuine fixes and runs `sci-edit`'s `scripts/diff_invariants.py` (optionally paired with `audit-ai-writing --genre scientific` as a fast mechanical cluster scan) to verify zero silent numerical, citation, or spelling drift.
- **Lead-scientist line edit via `scrivmark`:** Once the polished draft is ready for human review, place the draft on a tracked branch (inside `~/writer/<slug>` or the target repo) and run the lead scientist's review round in **`scrivmark`**, letting the primary writer respond cleanly to every inline edit and margin comment.
- **Stage A4 — Scientists as final fidelity critics (no style passes):** Freeze the signed-off manuscript (`FINAL-main.md` + `FINAL-figures.md`) and hand it back to the three scientists strictly for a **scientific accuracy, numerical fidelity, estimand-boundary, caption-to-graphic, and coverage audit** — explicitly *not* `sci-edit` or style rewrites.

### Skill placement matrix (`sci-draft` & `sci-edit` in Track A)

| Stage | `sci-draft` | `sci-edit` | Rationale |
|---|---|---|---|
| **Pre-Track A triage** | No | Only if replacing Track A (`rescue`) | Good spine + bloated text needs `sci-edit` alone; never pre-polish a broken spine before Track A. |
| **A1–A2 (3 scientists)** | Optional / light-touch *(mainly A-Fresh)* | **Skip** | Preserves diverse structural grist and avoids polishing throwaway intermediate prose. |
| **A3a (Fresh primary writer)** | **Yes (primary home)** | Not yet | Enforces selection before prose (`Blueprint`, `Claim Index`, `Argument Plan`, `draft_check.py`) in one voice. |
| **A3b (Pre-`scrivmark` polish)** | No | **Yes — fresh-context `review`** + `diff_invariants.py` | Audits clarity and rhetorical clusters without overwriting the primary writer's voice. |
| **A4 (3 fidelity critics)** | No | **No** | Prevents three style committees from re-accreting defensive prose. |
| **A5 (`brief.md`)** | **Yes** (`brief-craft.md`) | Optional `review` | Composes the two-page plain-language brief fresh from the settled blueprint. |

## Stage A5 — Integration, `makedoc` build and `living-paper` products

- **Integrate and build with `makedoc`:** Move the fidelity-checked manuscript back into the scientific repository, update or create the claims ledger and interpretation contract (`claims.csv`, `value-bindings.csv`, `estimands.md`) for any newly registered verified comparators or relaxed style rules, re-attach inline Pandoc claim-binding spans (`[value]{.Cxx}`), and build/verify with **`makedoc`** (`make manuscript-check`, `make manuscript-build`, exact DOCX word count and visual PDF inspection).
- **`living-paper` division of labour (after `main.md` settles):**
  - **Fresh primary writer + lead scientist** handle human-facing products: the journal article (`main.md` + `figures.md`) and, when needed, the two-page plain-language **brief** (`brief.md`, composed fresh with `sci-draft` `brief-craft.md` and checked by `makedoc` for two-page fit).
  - **The three scientists** handle machine-facing and audit products: updating and independently verifying the **agent-first guide (`for-agents.md`)**, aligning `supplement.md` cross-references/figure numbers, auditing the claims ledger across all products, and verifying the finished `brief.md`'s headline prose, comparisons, and table headings against the settled evidence before sign-off.
- Do not let speculative polish defer collaborator review or release indefinitely.
- **Post-pilot archive & cleanup:** Once the manuscript lands on its upstream repository, package the temporary `~/{codex,claude,gemini,writer}/<slug>` workspaces into one minimal lossless `.zip` with `scripts/archive-pilot-clones.sh --base-repo <upstream-repo> --delete-sources` (subtracting shared upstream Git objects and verifying with `git fsck`), and prune regenerable staging folders in `projects/<slug>/work/` (`docs/operating-notes.md` §7).
