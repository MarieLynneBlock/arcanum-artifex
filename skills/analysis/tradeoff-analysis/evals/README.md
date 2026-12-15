# Evals for the tradeoff-analysis skill

Test prompts for checking the skill after any edit. First run: [2026-12-14](results/2026-12-14/summary.md), cases 1–5 only, 30/32 assertions with the skill and 13/32 without. Partial re-run on version 2.1.0: [2026-12-15](results/2026-12-15/summary.md), cases 1 and 6, 13/14 with the skill. Re-run after any substantial edit and add results under `results/<date>/`.

| File | Purpose |
| --- | --- |
| [evals.json](evals.json) | Six task prompts with the behaviour a good answer must show (`assertions`). Run each prompt with the skill loaded and grade the answer against its assertions. Run them without the skill too, to see what it adds. |
| [trigger-queries.json](trigger-queries.json) | Fourteen short queries marked `should_trigger` true or false, for checking that the description loads the skill for decisions between options and not for single-option risk reviews, ADRs, A/B tests or unrelated comparisons. |

## What the task prompts cover

| Id | Scenario | Main thing being checked |
| --- | --- | --- |
| 1 | Broker choice | Full depth, keep-current baseline, fixed scoring scale, evidence per rating, sensitivity verdict |
| 2 | Build or buy authentication at a bank | Must-haves for regulation and residency, total cost with exit cost, no vendor facts from memory |
| 3 | Pre-scored close call | Exact arithmetic and a Fragile verdict that names the one rating that ties the result |
| 4 | No priorities given | Inputs gathered in one round; weights not treated as agreed |
| 5 | Re-examining an earlier decision | Original weights kept, old and new scores side by side, Confirm / Revise / Reopen |
| 6 | Reversible library choice | Light depth gives a short answer: no round of questions, no sensitivity section or evidence codes, well short of a Full answer (600 words or fewer), and a correctly recomputed "choose instead if" condition |

Do not give the answering agent a word cap for case 6: its length is what the case tests. The baseline without the skill cannot pass the Light-specific assertions, so compare case 6 against earlier skill runs, not against the baseline.

Case 3 has exact expected numbers: North 12 / 16, South 14 / 16, margin 2. Of the ratings open to the sensitivity check, only South's operating cost (Medium confidence, weight 2) can close that margin, by moving from Strong to Adequate. North's licensing (Low confidence, weight 1) moves the margin to 1 at most. No single weight change closes it.
