# State: `example-sampling-bias` (Track A illustrative example)

Updated YYYY-MM-DD. **The A3 author review is open.** A4 awaits the lead scientist’s sign-off.

- **Source commit:** `example-sampling-bias@a1b2c3d`
- **Curated baseline commit:** `9f8e7d6` (remote-free clones at `~/{codex,claude,gemini}/example-sampling-bias`; local paths in gitignored `local.json`)

## Completed: Stage A1 (Independent editorial conception)

All three scientists respected isolation, confirmed no material scientific contradiction, and converged independently on three structural defects:
1. Methods and Results presented datasets in opposite orders (empirical first in Methods, simulations first in Results).
2. Chronological stage-by-stage narration repeated the same core findings four times while consuming nearly half the word budget on setup.
3. Legacy style rules forced defensive, repetitive caveats that obscured valid scientific bounds.

**Distinct verified catches carried into A2:**
- *Scientist A:* Prose said "mean absolute contrast" where the claims ledger and figure reported the magnitude of the signed mean.
- *Scientist B:* Missing comparator rate verified directly from `summary_rates.csv`.
- *Scientist C:* Caption terminology drifted from frozen figure legend labels.

## Completed: Stage A2 (Three independent full rewrites — adviser-audited)

Apples-to-apples Pandoc `--citeproc` plain-text check (baseline = `4,990` words, Abstract `250`, 42 citations):

| Family | Total words | Abstract | Valid citations | 8-gram overlap | Key strength / verified issue |
|---|---|---|---|---|---|
| **Codex** | `4,410` | `205` | 29/42 *(dropped 13 refs)* | `1.1%` | Cleanest narrative voice; non-standard section order |
| **Claude** | `4,680` | `228` | 42/42 | `2.9%` | Strongest journal IMRaD spine; clean fidelity |
| **Gemini** | `4,530` | `224` | 44/42 *(+2 valid)* | `2.2%` | Strongest summary table; 1 misattributed simulation row count (caught from CSV) |

## A3 drafting and review

- Fresh writer composed unified manuscript on the IMRaD empirical-first spine using `sci-draft` (`4,560` words, Abstract `222`, 42/42 valid citations, `0` anonymity leaks, `0` stray build markup, `draft_check.py` clean, Headline Crosswalk and Cut List in `FINAL-coverage.md`).
- After a fresh-context `sci-edit` review pass, the writer revised the text and verified zero silent drift with `sci-edit`'s `diff_invariants.py`. The adviser froze the return at `ab12cd3` and verified the changes against the tables and ledger.
- **A3c.** The lead scientist chose one model per family. Fresh sessions copy-edited only the assembled article “Sampling bias in site surveys” (assembly `ad12ea5`, `text/article.md`, SHA-256 `d8a7…09ef`, abbreviated here). All three open and returned rounds matched packet `af12ef4`. Archived the returns and checked the combined diff. Kept the simpler Figure 3 caption and declined a change from “sampled sites” to “sites”.
- **Edit in Scrivmark.** Base `bc23de4` incorporates the adjudicated edits. At opening there were zero pending drafts, comments or changes. Checked the viewer for three inline figures, one inline table and a single final References section with 42 entries.
- **Read the adviser’s review.** Opened `work/author-review/adviser-review.html` offline and checked its evidence pointers. The review identifies the frozen return, editor packet and author base. Each editor’s model, workspace and round are in ignored `local.json`, separate from the author’s round and viewer address.

## Next action

1. The lead scientist edits the Scrivmark manuscript. The writer responds to the returned edits and comments. Obtain sign-off.
2. Freeze the approved text, captions and `FINAL-coverage.md`, check the split files against the reviewed copy and run A4 with all three scientists. Keep the adviser’s assessment outside their packets.
3. Integrate into upstream repository, restore ledger bindings, build with `makedoc`, sync `supplement.md` and `for-agents.md`, and archive temporary clones with `scripts/archive-pilot-clones.sh --delete-sources`.
