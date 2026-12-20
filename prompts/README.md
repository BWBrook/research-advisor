# Prompts

Only the opening assignments are kept as templates. The workflow is adaptive: read real outputs with the lead scientist, then write the next substantial instruction from what was learned.

| Prompt | Recipient | When to use |
|---|---|---|
| [adviser-start.md](adviser-start.md) | Continuing local adviser | First launch or a fresh adviser session for `projects/<slug>/`. |
| [A1-editorial-reconnaissance.md](A1-editorial-reconnaissance.md) | Each of the three independent scientists | Track A Stage 1 (`A-Rescue` or `A-Fresh`), after building the curated baseline and `INPUT.md`. |
| [A2-fresh-draft.md](A2-fresh-draft.md) | Each of the three independent scientists | Track A Stage 2 (`A-Rescue` or `A-Fresh`), after comparing A1 conceptions (and locking A1.5 displays/bib for `A-Fresh`). |
| [A3-primary-writer.md](A3-primary-writer.md) | Fresh primary writer (`~/writer/<slug>`) | A3a drafting and A3b editorial revision before freezing the text for A3c. |
| [A3c-copy-editor.md](A3c-copy-editor.md) | Fresh readers chosen by the lead scientist | Independent tracked copy-edits of the [same checked article](../docs/operating-notes.md#track-a-copy-edit) and any in-scope brief before the [clean author handover](../workflows/A-manuscript-rescue.md#lead-author-review). |
| [A4-fidelity-audit.md](A4-fidelity-audit.md) | Three independent scientists | Track A Stage 4, read-only scientific accuracy, numerical, estimand, caption, and Cut List audit (no style pass). |
| [B1-project-rebase.md](B1-project-rebase.md) | Each of the three independent scientists | Only after the [Track B decision](../workflows/B-project-rebase.md#is-another-cycle-warranted) authorises B1. Challenge the proposed rebase or extension before committing to B2. |
| [C1-tabula-rasa-conception.md](C1-tabula-rasa-conception.md) | Each of the three independent scientists | Track C Stage 1. Compare formulations with the strongest prior work and recommend whether the gain merits C2. |
| [BC2-execution.md](BC2-execution.md) | Each of the three independent scientists | Track B or C Stage 2, after agreeing the compact charter (`output/CHARTER.md`) and plain-English gut-check. |
| [BC3-cross-critique.md](BC3-cross-critique.md) | Three **fresh** scientist sessions | Track B or C Stage 3, read-only adversarial audit over frozen `output/[b3|c3]-packet/` and adviser-verified metrics. |
| [D1-game-conception.md](D1-game-conception.md) | Each of the three senior game developers | Track D Stage 1 (Cycle 1 rebase/greenfield or Cycle N additive tranche), independent diagnosis, architecture and creative conception. |
| [D2-game-execution.md](D2-game-execution.md) | Each of the three senior game developers | Track D Stage 2, autonomous build against the frozen Pillar Charter (`output/CHARTER.md`). |
| [D3-playtest-and-audit.md](D3-playtest-and-audit.md) | Three **fresh** developer sessions | Track D Stage 3, read-only blind exploratory playtest + adversarial code/contract audit over frozen `output/d3-packet/`. |
| [BCD45-hardening-and-audit.md](BCD45-hardening-and-audit.md) | Stage 4 builder; then fresh Stage 5 auditor | Tracks B, C & D convergence: single-builder hardening/harvest sprint (Part 1) + read-only `GO / FIX-FIRST` diff audit (Part 2). |
| [distillation.md](distillation.md) | One builder + short legibility audit (or parallel trio for Track C theory/models) | Optional post-validation distillation pass on Tracks B, C or D against a locked verified oracle (`docs/operating-notes.md` §0). |

In Track B, record the development decision at cycle close and before B1. Reassess it after B1. Only a full cycle proceeds to a B2 charter. An [incubating project](../workflows/B-project-rebase.md#incubation-in-practice) awaits specified evidence without staging new assignments.

In Track C, the adviser records a [decision on further investment](../workflows/C-tabula-rasa.md#is-the-next-round-worth-it) after C1, verified C2 and C3. A stop goes directly to [shelving](../docs/operating-notes.md#shelving-a-track-c-project). Keep the adviser’s decision and any competing recommendations out of the next independent assignment.

Render one launch copy per scientist under gitignored `projects/<slug>/work/` and copy each scientist's own prompt into its isolated workspace at `output/ASSIGNMENT-<round>.md` for clean desktop-app or CLI launch. Keep substantive wording and inputs identical. Personalise paths, reviewer identity and round details only.

Never give scientists this entire adviser repository as their starting context—its archive and comparisons could anchor them or expose peer candidates.

The two original prompts from the initial design discussion are preserved verbatim in [the conversation appendix](../context/conversation.md#appendix-the-original-two-reconnaissance-prompts).
