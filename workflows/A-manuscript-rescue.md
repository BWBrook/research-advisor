# Track A: Manuscript composition & rescue (settled science)

**Use when:** Data collection, modelling, and validation are complete, and the remaining task is turning settled evidence into a clear, publication-ready manuscript. Track A supports two entry modes:

- **A-Rescue:** An initial manuscript already exists, but incremental revisions have produced dense, defensive, or unreadable prose that needs fresh structural reconception.
- **A-Fresh:** Code, outputs, and working method/decision notes are complete, but no manuscript has been drafted yet.

Track A *already is* communication distillation of validated science (`docs/operating-notes.md` §0); no separate post-A4 distillation phase is needed.

**Pre-Track A triage (existing manuscript):** If an existing draft already has the right structural spine and only suffers from bloated or repetitive prose, **skip Track A** and run `sci-edit` directly to restructure and tighten the prose, checking invariants with `sci-edit`'s `diff_invariants.py` helper. Conversely, do **not** run `sci-edit` over a structurally broken manuscript *before* Track A — polishing a bad spine increases anchoring and wastes a pass on text you are about to replace.

## What success looks like

A coherent manuscript the lead scientist can read from start to finish, recognise as the science intended, and send to collaborators or a target venue. Central question, evidence and contribution are clear; values, uncertainty, necessary methods, limitations and attribution remain accurate. New modelling, data collection, broad literature expansion and speculative research extensions are **out of scope**.

### Three-tier length & reproducibility philosophy (guidance, not shackles)

Use the `living-paper` trio so each product fits its actual reader rather than forcing one file to serve everyone:

- **Plain-language brief (`brief.md`, 1–2 A4 pages):** Hard ceiling for non-specialists, policymakers, and curious scientists; composed fresh from the settled Claim Index.
- **Human-focused journal article (`main.md`, lean by default):** Treat venue word limits as **ceilings, not targets**. If a journal allows 8,000 words and the science lands cleanly in 4,000, ship 4,000 — tighter papers get read. Keep main Methods clear and conceptual (enough to judge design, validity, and scope bounds) without packing exhaustive software/pipeline minutia into main prose.
- **Agent replication paper + supplement (`for-agents.md` + `supplement.md`, unconstrained length, submitted as Supplementary Information):** Because humans rarely read exhaustive replication specs cover to cover while new AI agents thrive on them, let `for-agents.md` and `supplement.md` carry every exact script path, command, package version, seed, hyperparameter, data-cleaning edge case, sensitivity table, and claim-to-code mapping — and ship them **inside the journal's Supplementary Information package** so full reproducibility never requires cloning a repository separately.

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

**Stage A1.5 — Deterministic display, ledger & bibliography lock (*A-Fresh* only):** Before launching drafting, lock the shared ground truth once from the frozen outputs (zero new modelling):
- Deterministically generate or select the agreed publication figure set (plus PNG previews) and any derived summary tables directly from the frozen outputs.
- Build/verify a starter bibliography (`refs.yaml` / `.bib`) from DOI/Crossref/OpenAlex metadata — never from memory — covering the agreed core citations.
- Record or stamp a claims ledger (`claims.csv`, marking verified Track B/C findings `supported` via `living-paper`'s `tools/claims.py stamp`) mapping headline values to exact output files/scripts.
- Refresh the isolated clones (or attach the identical locked packet) so downstream writers draft against **identical figures, numbers, and verified citations**.

**Choose the drafting subtrack based on real evidence rather than ritual:**
- **Standard (`A1 → [A1.5] → A2 → A3 → A4 → A5`):** Default for empirical, simulation, or major conceptual papers — three independent A2 drafts (or one primary drafter + two critics) supply genuine structural diversity before the fresh primary writer composes `main.md`.
- **Fast-track *A-Fresh* (`A0/bootstrap → A1.5 → A3a → A3b → Scrivmark → A4 → A5`):** Optional for concise Software Notes or short application papers handed off from Track B/C where the narrative spine and 3–4 displays are already settled — skip A2, stage `~/writer/<slug>` directly from the locked evidence packet (no peer drafts in `grist/`), and keep the full A3b `sci-edit` review, clean Scrivmark handover, and 3-scientist A4 fidelity audit intact.

## Stage A2 — Fresh composition with coverage protection (A2)

- Use [A2-fresh-draft.md](../prompts/A2-fresh-draft.md) to specify **outcomes, hard scientific bounds, audience and length ceiling**—not internal workflows or wording templates (`docs/operating-notes.md` §0). Supply any factual clarifications, locked A1.5 displays/citations, or lifted style-policing rules neutrally and identically to all three scientists without leaking peer interpretations.
- **Skip `sci-edit` on A2 drafts.** Polishing three intermediate drafts whose prose the fresh primary writer will compose anew burns attention and narrows voice diversity. Keep `sci-draft` **optional (Light mode)** in A2 (most helpful in A-Fresh to prevent repo-chronology data dumps without homogenising each scientist's distinct A1 narrative arc).
- Defer repository build markup (e.g. inline claim-binding spans) until final integration so writers focus cleanly on narrative clarity and scientific fidelity.
- Protect content coverage with a compact scientific-unit table inside each submission (`output/A2-coverage.md`), anchored on source locations / Claim IDs (A-Rescue) or verified outputs / Claim IDs (A-Fresh):

| Source / Output / Claim ID | Content that must remain | Destination in new paper/package | Material change or unresolved issue |
|---|---|---|---|
| Result, method, figure or citation | Claim, value, qualification or reproducibility requirement | Section, figure, table or supplement | Only what needs attention |

- A necessary qualification must still constrain the claim it qualifies; relegating it to a supplement is not always enough. Where source prose or a working note contradicts a table, script, or ledger, flag the exact discrepancy rather than silently polishing it away or launching a scientific audit.
- **Adviser audit before Stage A3:** Read all three drafts directly and run an apples-to-apples check on Pandoc word counts, citation-key diffs (especially co-author works), 8-gram freshness overlap (A-Rescue), anonymity/markup hygiene, and primary-CSV/output spot-checks (`docs/operating-notes.md` §6).

## Stage A3–A4 — Fresh primary writer (`~/writer/<slug>`), `sci-draft` / `sci-edit`, `scrivmark` review, and final fidelity audit

- **Skip pre-writer scientist cross-critique when the adviser's A2 audit already surfaces the factual catches and structural trade-offs.** Save the three scientists' critical energy for auditing the actual deliverable going to collaborators. (If deep substantive ambiguity remains across drafts, run a bounded cross-critique first.)
- **Stage A3a — Fresh primary writer (`~/writer/<slug>`) with `sci-draft`:** Stage a dedicated remote-free writer workspace with `scripts/stage-writer-workspace.sh` (cloning the curated baseline and placing frozen scientist drafts + `adviser-a2-synthesis.md` into read-only, gitignored `grist/`), keeping `~/{codex,claude,gemini}/<slug>` untouched for the final audit. Commission a fresh primary writer session (e.g., a clean writer model such as Neon or Terra) using [A3-primary-writer.md](../prompts/A3-primary-writer.md), working directly with the lead scientist. Lock the macro-spine and hard invariants; leave voice, title, table design and non-core citation curation to the writer + lead scientist. **This is the primary home of `sci-draft` (Full mode):** import the locked macro-spine, compose fresh in one unified voice (never patchwork-stitch paragraphs across drafts), run `sci-draft`'s `draft_check.py`, and route handover notes (Headline Crosswalk, Cut List, Term Map) to `output/FINAL-coverage.md`.
- **Stage A3b — Fresh-context `sci-edit` review pass before human read-through:** Because the primary writer owns the voice, prefer a **separate fresh session** (zero drafting memory, e.g. a second clean writer model or a fresh context) running **`sci-edit` as a review-only pass** on `output/FINAL-main.md` and `output/FINAL-figures.md` rather than same-chat self-editing. By default, the primary writer applies only genuine fixes (preserving voice) and runs `sci-edit`'s `diff_invariants.py` to verify zero silent numerical, citation, or spelling drift before freezing its return; in a shorter 1-bounce run where the writer freezes after A3a, the adviser adjudicates and incorporates the supported `sci-edit` fixes directly into the Scrivmark base copy instead.

### Lead author review

For **both A-Rescue and A-Fresh**, hand over two artefacts after A3b. Label the links **Edit the manuscript in Scrivmark** and **Read the adviser’s review**. Only the first records decisions.

1. **A clean, editable manuscript.** Freeze the writer’s return first. Check it against the primary tables, figures, and ledger, incorporate any remaining supported evidence, display-assembly, or deferred editorial fixes within delegated authority into a separate review copy, and recheck invariants with `sci-edit`'s `diff_invariants.py`. Commit that copy as the starting text **before** opening the Scrivmark round. The lead scientist starts with no pending adviser drafts, comments or tracked changes. Keep genuine scientific disagreements and unconfirmed credits visible for decision.
2. **A standalone adviser’s review.** Give the lead scientist a private, readable HTML assessment that opens offline. Identify the frozen submission and the starting text in Scrivmark. Explain what changed and why, the evidence checked, limits of verification, remaining author decisions and the recommended next step. Distinguish resolved points from open questions. Label any line references by version. Keep the assessment separate from the article, without a second manuscript or interleaved edit cards. See the [worked example](../examples/track-a-manuscript-rescue/adviser-review.md).

In Scrivmark, place each figure and table once, with its caption, immediately after the paragraph that first discusses it substantively. Put **one References section at the end**, with the bibliography directly beneath it. These are reading conventions. Preserve the scientific repository’s source layout and the venue’s production requirements separately.

Use the [assembly and verification checklist](../docs/operating-notes.md#track-a-author-review) before announcing that the review is open. Keep the frozen sources and editorial comparison available for traceability. Offer a marked-up comparison separately if requested.

### From the author’s comments to A4

The lead scientist edits and comments in the live round. On return, the primary writer responds to each edit and question. Changes already incorporated in the starting text need no second decision. The lead scientist signs off on the result.

**Stage A4 — Independent fidelity audit.** Freeze the signed-off text, captions, graphics, references and `FINAL-coverage.md` (carrying `sci-draft`'s Headline Crosswalk and Cut List) together. If the audit uses split `FINAL-main.md` and `FINAL-figures.md` files, reconcile them with the reviewed copy, including any edits to captions. Verify that recombining them reproduces the approved content exactly once. Give all three critics the same freeze and evidence using [A4-fidelity-audit.md](../prompts/A4-fidelity-audit.md), excluding the adviser’s assessment and review history. Check scientific accuracy, numbers, estimands, captions against graphics and coverage. No further style pass.

### Skill placement matrix (`sci-draft` & `sci-edit` in Track A)

| Stage | `sci-draft` | `sci-edit` | Rationale |
|---|---|---|---|
| **Pre-Track A triage** | No | Only if replacing Track A (direct prose rescue) | Good spine + bloated text needs `sci-edit` alone; never pre-polish a broken spine before Track A. |
| **A1–A2 (3 scientists)** | Optional (Light mode, *mainly A-Fresh*) | **Skip** | Preserves diverse structural grist and avoids polishing throwaway intermediate prose. |
| **A3a (Fresh primary writer)** | **Yes (Full mode — primary home)** | Not yet | Composes fresh in one voice from settled evidence, with `draft_check.py` and sidecar handover notes. |
| **A3b (Pre-`scrivmark` polish)** | No | **Yes — fresh-context review** + `diff_invariants.py` | Audits clarity and rhetorical clusters without overwriting the primary writer's voice. |
| **A4 (3 fidelity critics)** | No *(consumes `FINAL-coverage.md`)* | **No** | Prevents three style committees from re-accreting defensive prose while using the Headline Crosswalk and Cut List to audit fidelity. |
| **A5 (`brief.md`)** | **Yes (Light mode, `brief-craft.md`)** | Optional review | Composes the two-page plain-language brief fresh from the settled Claim Index (`draft_check.py --brief`). |

## Stage A5 — Integration, `makedoc` build and `living-paper` trio

Execute the `living-paper` products in order against one shared `claims.csv` ledger:

1. **Article (`main.md` + `figures.md`) first:** Restore the project’s figure insertion points, caption files and bibliography convention where needed. Move the A4-audited manuscript back into the scientific repository, update or stamp the claims ledger and interpretation contract (`claims.csv`, `value-bindings.csv`, `estimands.md`), re-attach inline Pandoc claim-binding spans (`[value]{.Cxx}`), and build/verify with **`makedoc`** (`make -C manuscript check`, `make -C manuscript`, checking for missing/duplicated displays, captions, citations, or References headings, exact DOCX word count, and visual PDF inspection).
2. **Supplement (`supplement.md`) and agent replication paper (`for-agents.md`) next (scientists, submitted as SI):** Assign the three scientists to align `supplement.md` cross-references/figure numbers and write or extend `for-agents.md` to full cold-start reproducibility (as long as needed — exact scripts, versions, commands, seeds, parameters, and claim-to-code mappings without prior conversation history, packaged as part of the submission's Supplementary Information and independently verified against `claims.csv`).
3. **Plain-language brief (`brief.md`, ≤ 2 A4 pages) composed fresh:** Commission the **fresh primary writer** to compose `brief.md` from scratch using `sci-draft` Light mode (`brief-craft.md` + `draft_check.py --brief`) from the settled Claim Index — never by shrinking the Abstract — optionally reviewed via fresh-context `sci-edit`, then audited by the scientists for headline accuracy, comparisons, and table headings, and verified by `makedoc` for strict two-page A4 fit.
4. **Release snapshot & cleanup:** Run final `make -C manuscript check` and visual PDF checks across all products, update `CITATION.cff`, and deposit a Zenodo snapshot upon lead-scientist sign-off. Do not let speculative polish defer collaborator review or release indefinitely. Once landed upstream, package the temporary `~/{codex,claude,gemini,writer}/<slug>` workspaces into one minimal lossless `.zip` with `scripts/archive-pilot-clones.sh --base-repo <upstream-repo> --delete-sources` (subtracting shared upstream Git objects and verifying with `git fsck`), and prune regenerable staging folders in `projects/<slug>/work/` (`docs/operating-notes.md` §7).
