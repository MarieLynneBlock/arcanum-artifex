# Evals for the tradeoff-analysis skill

Test prompts for checking the skill after any edit. Re-run after any substantial edit and add results under `results/<date>/`.

| Run | Version | Cases | Result |
| --- | --- | --- | --- |
| [2026-12-14](results/2026-12-14/summary.md) | 2.0.0 | 1–5 | 30/32 assertions with the skill, 13/32 without |
| [2026-12-15](results/2026-12-15/summary.md) | 2.1.0 | 1 and 6 | 13/14 as graded, 14/14 after case 6's length limit was relaxed |
| [2026-12-15-v2.2.0](results/2026-12-15-v2.2.0/summary.md) | 2.2.0 | 1, 5, 6 and 7 | 26/26 |
| [2026-12-16](results/2026-12-16/summary.md) | 3.0.0 | 1–11 | 121/125 on the first draft; 55/58 and then 27/27 on the cases re-run after fixes. The final skill has not had one clean pass over all cases |
| [2026-12-17](results/2026-12-17/summary.md) | 3.1.0 | 5, 6, 7 and 12 | 30/30. Case 12 on the committed 3.0.0 text: 7/8, failing only the conditional opening line |

Results before 3.0.0 are not comparable with later ones: 3.0.0 changed the verdicts, the report layout and most assertions.

| File | Purpose |
| --- | --- |
| [evals.json](evals.json) | Twelve task prompts with the behaviour a good answer must show (`assertions`). Run each prompt with the skill loaded and grade the answer against its assertions. Run them without the skill too, to see what it adds. |
| [trigger-queries.json](trigger-queries.json) | Twenty-one short queries marked `should_trigger` true or false, for checking that the description loads the skill for decisions between options and not for single-option questions, ADRs, factual comparisons, code idioms or unrelated work. |
| [fixtures/order-pipeline/](fixtures/order-pipeline/) | A three-file fictional workspace for case 11: a compose file, a runbook with load measurements and a tech radar. |

## What the task prompts cover

| Id | Scenario | Main thing being checked |
| --- | --- | --- |
| 1 | Broker choice | Full first pass: recommendation first, added criteria marked with a stated-criteria score, evidence per rating, not Robust on assumed ratings, a limit of degree weighted as a priority, no placeholder fields |
| 2 | Build or buy authentication at a bank | Must-haves for regulation and residency, unchecked gates left Unknown, total cost with exit cost, no vendor facts from memory |
| 3 | Pre-scored close call | Exact arithmetic and a Fragile verdict that names both single changes that tie the result |
| 4 | No priorities given | A first pass on labelled assumptions, weights not treated as agreed, not Robust |
| 5 | Re-examining an earlier decision | Full depth, original weights kept, old and new scores side by side, Confirm / Revise / Reopen |
| 6 | Reversible library choice | Light depth gives a short answer: no round of questions, no sensitivity section or evidence codes, no invented keep-current column, well short of a Full answer (600 words or fewer) |
| 7 | Hard limit versus preference | A non-negotiable limit with no figure stays an Unknown gate; a preference is weighted |
| 8 | Four options, a gate and a preference | One option eliminated on a must-have, keep current scored from supplied facts, exact arithmetic and sensitivity against each surviving option, a stated preference recorded without changing scores, Confidential because prices are quoted |
| 9 | Board paper with nothing given | Ask first: one short round of at most seven questions with proposed weights, and no scores yet |
| 10 | Code idiom | Too small to score: a direct answer with no table |
| 11 | Broker switch, with a workspace | The current system and its measurements are found in the workspace and cited, the tech radar is applied, and only the missing fact is asked for |
| 12 | Robust score, unchecked must-have | A leader whose scores are Robust but whose must-have is Unknown is recommended only on condition that it passes, with the fallback named; the verdict itself stays Robust |

## Running the cases

- Frame each prompt as the first reply in a live chat, where the user can answer later. Telling the agent it cannot ask questions hides the ask-first path that case 9 tests.
- Tell the agent there is no workspace, except in case 11, where the workspace is `fixtures/order-pipeline/`. Without that, step 3 of the skill sends it looking through whatever repository it is running in.
- Give no word cap: cases 1, 6, 9 and 10 test length. Thresholds sit well above the targets so that they separate kinds of answer (direct answer, Light, ask-first round, Full report); a small overrun of a target is a note, not a failure.
- Give the grader [scoring-method.md](../references/scoring-method.md), so that it can check verdicts and not only arithmetic.
- The baseline without the skill cannot pass assertions about conventions only the skill defines (the 2/1/0 scale, the verdict names, Light and Full depth). Compare those against earlier skill runs.

## Exact expected numbers

**Case 3.** North 12 / 16, South 14 / 16, margin 2. Two single changes tie the result: South's operating cost (Medium confidence, weight 2) falling from Strong to Adequate, and North's licensing (Low confidence, weight 1) rising two levels from Weak to Strong. Raising North's licensing one level leaves a margin of 1. No single weight change closes it.

**Case 8.** Cedar is eliminated on the EU must-have. ELK 9 / 18, Alder 15 / 18, Birch 16 / 18, margin 1. Three single changes tie or reverse the result: Birch's run effort (Medium confidence, weight 3) falling to Adequate puts Alder ahead 15 to 13; the cost weight falling from Medium to Low ties 14 to 14; the integrations weight rising from Low to Medium ties 16 to 16. ELK is 7 points behind the leader, beyond the reach of any single change.

**Case 12.** Larch 12 / 12, Juniper 6 / 12, margin 6. No rating is Low confidence, so no single change moves the margin by more than 3: Robust. The EU must-have is Pass for Juniper and Unknown for Larch. The recommendation is Larch if it passes the must-have, Juniper if it fails.
