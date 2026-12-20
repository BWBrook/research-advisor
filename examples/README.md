# Illustrative Track Examples

Each folder below is a trimmed, generic example of a project folder for one of the four tracks (`brief.md`, `STATE.md`, and `charter.md` for Tracks B–D). Use them as concrete structural templates when starting a new project under gitignored `projects/<slug>/`.

| Example | Track | Demonstrates |
|---|---|---|
| [track-a-manuscript-rescue/](track-a-manuscript-rescue/) | [Track A](../workflows/A-manuscript-rescue.md) | Curated rescue, independent drafts, primary writer, A3c copy-edit, clean Scrivmark handover, [standalone adviser’s review](track-a-manuscript-rescue/adviser-review.md) and sign-off before A4 |
| [track-b-project-rebase/](track-b-project-rebase/) | [Track B](../workflows/B-project-rebase.md) | Rebase of a stalled scientific software repo, tool-first charter with analytical oracles and uniform resource gates, B3 red-team adjudication, B4 hardening, B5 `GO` audit |
| [track-c-tabula-rasa/](track-c-tabula-rasa/) | [Track C](../workflows/C-tabula-rasa.md) | [Decisions to proceed](track-c-tabula-rasa/STATE.md) from C1 through C3 and an [alternative stop record](track-c-tabula-rasa/shelved.md) when a valid result has little consequence |
| [track-d-game-dev/](track-d-game-dev/) | [Track D](../workflows/D-game-dev.md) | Open-source game rebase with a Creative & Technical Pillar Charter, decoupled shared art pool, automated + visual verification, Founder playtest, and D3 blind playtest + audit |

## Starting a real project from an example

1. Copy the matching brief, state and any charter into `projects/<slug>/` (gitignored here or backed by your own standalone project-state repository). The sample adviser’s review illustrates a later handover. Keep real assessments under ignored `work/`.
2. Copy [local.example.json](../local.example.json) to `projects/<slug>/local.json` and fill in your machine-specific paths.
3. Replace the illustrative placeholders in `brief.md` and `STATE.md` with your actual repository commit, scope, and invariants, then launch your continuing adviser session with [prompts/adviser-start.md](../prompts/adviser-start.md).
