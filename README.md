# research-advisor

> **Status:** developed in the open as a working record. This is work in progress: contents may change, and nothing here is peer-reviewed unless stated.

A lightweight harness for completing scientific research and manuscript reconstruction using **three independent frontier AI model families** (OpenAI Codex, Anthropic Claude, Google Gemini) coordinated by a **separate continuing adviser**—designed to preserve the human scientist's intellectual ownership while avoiding incremental agent ping-pong and process bureaucracy.

## Core model

```text
   Lead scientist  ◄──►  Continuing adviser (this repo)
                                │
             ┌──────────────────┼──────────────────┐
             ▼                  ▼                  ▼
      Codex scientist    Claude scientist   Gemini scientist
      (isolated clone)   (isolated clone)   (isolated clone)
```

- **Specify outcomes and epistemic invariants, not internal process** ([docs/operating-notes.md](docs/operating-notes.md) §0): apply the Bitter Lesson to delegation while respecting where empirical science diverges from software engineering (no scalar automated verifier → Goodhart risk; mechanisms cannot stay in a black box).
- **Independent conceptions → independent substantial execution → independent written critiques → evidence-led adjudication → optional post-validation distillation → fresh communication.**
- **Strict context isolation:** each scientist works in a curated, single-commit, remote-free clone with no shared discussion board, no peer visibility, and no stale review/commit history.
- **Keep it small:** plain Markdown, Git and existing desktop/CLI agent harnesses—no orchestration daemon, message bus or framework bloat.

## Four reusable tracks

| Track | Starting point | What we are trying to finish | Playbook |
|---|---|---|---|
| **A: Manuscript composition & rescue** | Completed science: either an existing manuscript that has grown dense or defensive (**A-Rescue**), or finished code, outputs and method notes with no paper yet (**A-Fresh**). | A freshly conceived, readable manuscript that preserves all substantive scientific content (plus optional `living-paper` products). | [workflows/A-manuscript-rescue.md](workflows/A-manuscript-rescue.md) |
| **B: Project rebase & phased development** | A partially developed project or a proposed extension to a verified baseline, including Phase 2+ of Track C. | A completed rebase or an additive improvement with protected contracts. Each cycle can stand alone. | [workflows/B-project-rebase.md](workflows/B-project-rebase.md) |
| **C: Tabula-rasa research** | A fresh Cycle 1 question, optional primary data and a bare baseline with no prior code or AI ideation. | A defensible finding, useful null, model or tool, or a [verified local archive](docs/operating-notes.md#shelving-a-track-c-project) when the work stops. Approved extensions move to Track B. | [workflows/C-tabula-rasa.md](workflows/C-tabula-rasa.md) |
| **D: Open-source game dev** | A half-finished prototype (`D-Rebase`), bare concept (`D-Greenfield`), or stamped game advancing through **phased content/mechanics cycles**, with optional shared reference texts/assets. | A genuinely playable, independently playtested open-source game — using cross-family blind playtesting, visual checks, and brief Founder play sessions as the oracle. | [workflows/D-game-dev.md](workflows/D-game-dev.md) |

In both Track A entry modes, the lead scientist chooses the models for an [independent copy-edit](workflows/A-manuscript-rescue.md#stage-a3c--fresh-copy-edit) before the first human read. Fresh Codex, Claude and Gemini sessions receive separate Scrivmark rounds on the same verified text, without the research repository.

The [lead author receives two artefacts](workflows/A-manuscript-rescue.md#lead-author-review). The clean Scrivmark manuscript incorporates agreed edits, places figures and tables inline and ends with one References section. A separate offline adviser’s review explains the evidence, editorial decisions and outstanding questions.

Track B asks [whether another cycle is warranted](workflows/B-project-rebase.md#is-another-cycle-warranted). The lead can conclude, maintain, incubate or commission another full cycle. [Incubation](examples/track-b-project-rebase/STATE.md#cycle-boundary-decision) leaves a useful release available while a specific question awaits evidence from real use, new data or an external test.

Track C asks [whether the next round is worth it](workflows/C-tabula-rasa.md#is-the-next-round-worth-it) before execution, after verification and after independent critique. If the strongest result were correct and new, who would care and why? A sound negative answer can change practice. Even a correct new theorem may leave the original question untouched. A decision to stop leads to [private archiving, tested recovery and scoped cleanup](docs/operating-notes.md#shelving-a-track-c-project).

## Repository layout

- [AGENTS.md](AGENTS.md) (`CLAUDE.md`, `GEMINI.md`): adviser role, delegation boundary and isolation rules.
- [docs/operating-notes.md](docs/operating-notes.md): practical mechanics—curated and tabula-rasa clone isolation, desktop-first launch workflow, CLI fallbacks, compute routing and evidence comparison.
- [workflows/](workflows/): project-agnostic playbooks (`A-manuscript-rescue.md`, `B-project-rebase.md`, `C-tabula-rasa.md`, `D-game-dev.md`).
- [prompts/](prompts/): reusable assignment templates (`adviser-start.md`, `A1–A4`, `B1-project-rebase.md`, `C1-tabula-rasa-conception.md`, `BC2–BC3`, `D1–D3`, `BCD45-hardening-and-audit.md`, `distillation.md`). Adapt each stage to actual outputs rather than running a rigid script.
- [scripts/](scripts/): isolated clone builder ([build-isolated-clones.sh](scripts/build-isolated-clones.sh), supporting `--workflow A|B|C|D` and optional hardlinked/cloned read-only `--resources-dir`), primary-writer workspace stager ([stage-writer-workspace.sh](scripts/stage-writer-workspace.sh) for `~/writer/<slug>` with read-only `grist/`), [A3c review check](scripts/check-a3c.py), and post-pilot lossless deduplicating archiver/cleaner ([archive-pilot-clones.sh](scripts/archive-pilot-clones.sh), with `--base-repo` unique-object subtraction, `RESTORE.sh`, and `git fsck` verification).
- [examples/](examples/): four trimmed, illustrative project-folder templates (Tracks A–D) showing `brief.md`, `charter.md`, and `STATE.md` without cluttering the framework with live logs.
- `projects/` *(gitignored)*: live per-project folders (`STATE.md`, `brief.md`, optional `charter.md`, plus local `local.json` and `work/`). Keep `projects/` local on a single machine, or clone your own separate project-state repository directly at `projects/` for multi-machine sync.
- [context/](context/): origin rationale ([briefing.md](context/briefing.md)) and discussion archive ([conversation.md](context/conversation.md)).

## Getting started on a new project

1. **Set up `projects/` (gitignored here so live state never pollutes the framework):**
   - *Single machine:* create `projects/<slug>/` modeled on the matching track under [examples/](examples/), with `brief.md`, `STATE.md`, and a local `local.json` copied from [local.example.json](local.example.json).
   - *Multi-machine sync (recommended for running advisers across multiple hosts):* keep your project logs in your own standalone Git repository (with `*/local.json` and `*/work/` in its `.gitignore`) and clone it directly at `projects/`:
     ```bash
     # Fresh checkout (no local projects/ directory yet):
     git clone git@github.com:<you>/<your-projects-repo>.git projects

     # Existing checkout with local projects/*/local.json or projects/*/work/:
     git -C projects init -b main
     git -C projects remote add origin git@github.com:<you>/<your-projects-repo>.git
     git -C projects fetch origin
     git -C projects checkout -B main --track origin/main
     ```
     Every adviser session keeps one workspace root (`research-advisor`), all `projects/<slug>/...` paths stay unchanged, framework commits run from `.` (`git`), and project-state commits run inside `projects/` (`git -C projects`).
2. **Start your continuing adviser session** in this directory and say:
   > Read `AGENTS.md`, `docs/operating-notes.md`, the relevant track playbook under `workflows/`, and `prompts/adviser-start.md`, then begin as my continuing adviser for `projects/<slug>`.
3. Multiple advisers (for example, one on a Track A manuscript rescue and another on a parallel Track B rebase or Track C tabula-rasa project) can work concurrently in separate `projects/<slug>/` folders without colliding.

> **Worked public pilots:** Barry W. Brook's live and archived project logs using this framework (`rc-dates`, `openpva`, `openpva-2.1`, `lantern`) are maintained separately in [`BWBrook/research-projects`](https://github.com/BWBrook/research-projects) (mount it at `projects/` using the commands above with `git@github.com:BWBrook/research-projects.git`).

## How this work is done

Initiated by Barry W. Brook after an exploratory design session with OpenAI ChatGPT Pro (preserved in [context/conversation.md](context/conversation.md)). The local harness architecture, curated-isolation tooling, delegation boundaries, three-track structure, and Track A/B pilot supervision were developed with Google Gemini 4 Neon (Antigravity). Pilot scientist sessions run independently across OpenAI Codex (`gpt-6.2-astra`), Anthropic Claude (`fable` / Fable 5.2) and Google Gemini (`gemini-4-carbon-high`).

## Citation

See [CITATION.cff](CITATION.cff).

## Licence

Code is released under the [MIT Licence](LICENSE). Text, figures and documentation created for this project are released under [CC BY-SA 4.0](LICENSE-CONTENT). Third-party material keeps its own terms where stated.
