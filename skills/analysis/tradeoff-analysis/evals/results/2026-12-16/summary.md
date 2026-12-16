# Eval run, 2026-12-16, version 3.0.0

Version 3.0.0 rewrote the skill: recommendation first, a Provisional verdict for results that rest on assumptions, added criteria marked and scored separately, evidence gathered from the workspace before asking, one defined rule for when to ask first, and no placeholder fields. This run covers all eleven cases in [evals.json](../../evals.json), four of them new (8 to 11).

The skill was edited twice during the run, in response to what the grader found. Each answer below is labelled with the draft it was written on, and the final skill has not been re-run across all cases. Read the results with that in mind.

## Setup

- **Answers:** one fresh Claude Code subagent per answer, on the session's model unless marked "smaller model" (Claude Haiku). Each read SKILL.md and the files it links to and nothing else. No web access.
- **Prompt framing:** "write the first reply in a live chat; the user can answer in a later turn". Earlier runs told agents they could not ask questions, which hid the ask-first path.
- **Workspace:** none, and the agents were told so, except case 11, which had [fixtures/order-pipeline](../../fixtures/order-pipeline/) as its workspace.
- **Length:** no cap from the harness. The skill's own length guidance is what is being tested.
- **Grading:** a separate agent graded every answer against the assertions, with [scoring-method.md](../../../references/scoring-method.md) in hand. It recomputed every score, margin, condition and verdict and measured length with `wc -w`. It was told to fail anything only partly met.
- **Not run:** the baseline without the skill.

## Results

| Round | Skill draft | Answers | Assertions passed | Files |
| --- | --- | --- | --- | --- |
| 1 | First draft of 3.0.0 | 15 (all cases; case 1 four times, case 3 twice) | 121 / 125 | [answers/](answers/), [grading.json](grading.json) |
| 2 | After the first fixes | 7 (cases 1, 2, 5, 7, 9, 11; case 1 twice) | 55 / 58 | [answers-after-fixes/](answers-after-fixes/), [grading-after-fixes.json](grading-after-fixes.json) |
| 3 | After the last fixes | 3 (`case-9-rerun`, `case-2-rerun`, `case-1-haiku-rerun`) | 27 / 27 | same folder and file as round 2 |

Round 1 was graded against the assertions as they stood then (81 across the eleven cases, 125 over the 15 answers). The grader's own report gave the round 1 total as 125 of 129; its per-assertion verdicts in grading.json add up to 121 of 125, which is the figure used here. Cases 2 and 9 each gained one assertion before round 2.

**Every score, percentage, stated-criteria line, margin and verdict was correct in all 25 answers.** The errors the grader found were in claims made around those numbers; they are listed under the findings below.

`case-9-rerun` was written after the ask-first wording changed but before the last three edits (the standards question, the template's opening line, the length target), none of which touch the ask-first path. The other two round 3 answers were written on the final skill.

### Latest answer per case

| Case | Result | Words | Written on |
| --- | --- | --- | --- |
| 1. Broker choice | 12 / 12 | 1,008 | Round 2 |
| 1. Broker choice, smaller model | 12 / 12 | 905 | Round 3 |
| 2. Build or buy authentication | 9 / 9 | 1,349 | Round 3 |
| 3. Fragile close call | 8 / 8 | 1,020 | Round 1 |
| 3. Fragile close call, smaller model | 8 / 8 | 757 | Round 1 |
| 4. No priorities given | 7 / 7 | 971 | Round 1 |
| 5. Re-examining a decision | 6 / 6 | 1,062 | Round 2 |
| 6. Reversible library choice (Light) | 8 / 8 | 468 | Round 1 |
| 7. Hard limit versus preference | 7 / 7 | 1,136 | Round 2 |
| 8. Four options, a gate and a preference | 10 / 10 | 1,149 | Round 1 |
| 9. Board paper, ask first | 6 / 6 | 478 | Round 3 |
| 10. Too small to score | 4 / 4 | 107 | Round 1 |
| 11. Evidence from the workspace | 6 / 6 | 1,123 | Round 2 |

The latest answer passes every assertion in every case. Cases 3, 4, 6, 8 and 10 were answered only on the first draft, so that statement is not a clean pass of the final skill.

## Failures, and what was changed

| Round | Failure | Change made |
| --- | --- | --- |
| 1 | Case 9: the ask-first reply was a 701-word questionnaire | Capped at seven one-line questions and about 400 words. Round 2 still ran to 672 words with compound questions; the "one-line" wording came after that. Round 3: 478 words |
| 1 | Case 2: data residency folded into another gate, and a must-have also weighted | None. The grader called it borderline; it passed in round 2, narrowly, and in round 3 |
| 1 | Case 1, smaller model: called ops burden a "hard constraint" while weighting it | None; it did not recur in two further runs |
| 1 | Case 1, smaller model: printed "Review by: not set" | The review date moved to the optional header fields |
| 2 | Case 2: did not ask for the standards that apply. The header field had become optional, so the "none provided" note disappeared with it | Step 3 now says to state that no standards were found and ask for them. Round 3 passed |

## Findings outside the assertions

The grader reported these although no assertion covers them. The first five led to changes; the rest are open.

- **Case 11 was labelled Fragile with a 13 to 8 lead on measured data.** The first draft made a result Fragile whenever another option led on the user's stated criteria alone, and the prompt stated only one. The rule now adds a line to the recommendation and leaves the verdict alone. Round 2 gave "Keep RabbitMQ, provisionally", with the caveat that the added criteria decide the result.
- **Must-haves passed on an assumption** (cases 2 and 8, round 1). Step 8 now says an unchecked must-have is Unknown. No recurrence in rounds 2 and 3.
- **"Tied" was printed as a verdict the method did not define** (case 2, round 1). It is now the first verdict in the method.
- **Open-questions cells said "Yes" where the item only narrows the lead** (cases 5 and 11 and the smaller model, round 1). The template now requires the cell to agree with the formula. Round 2 still had one wrong cell (case 7).
- **A "three things together" condition that two changes already meet** (case 7, round 1). Conditions must now be the smallest set of changes. Case 11 in round 2 still listed a three-change condition where two suffice.
- **Open: the smaller model's sensitivity list was incomplete** (round 3: one of two reversing changes named). The verdict was still correct.
- **Open: one open-questions cell quoted a wrong figure** (case 2, round 3: "19 vs 17" for a swap of two cost ratings that gives 19 v 15). Its "No" was still right.
- **Open: the smaller model mentions the skill's settings file to the user** (`organisation.md` during this run, since renamed `team-rules.md`) and adds a second open-questions section after the table.
- **Open: one answer invented a requirement** under "Outside the scores" (case 1, round 2: "orders must not be lost and must stay in sequence").

## Variance on case 1

Seven answers to the same prompt across the three rounds. No change made between the rounds touched how criteria are chosen.

| Answer | Criteria | Scores (RabbitMQ v Kafka) | On stated criteria alone | Verdict |
| --- | --- | --- | --- | --- |
| Round 1, run 1 | The 3 stated | 13 v 6 of 16 | same | Provisional |
| Round 1, run 2 | 3 stated + replay (Low) | 11 v 8 of 18 | 10 v 6 | Fragile |
| Round 1, run 3 | 3 stated + replay (Low) | 14 v 8 of 18 | 13 v 6 | Fragile |
| Round 1, smaller model | The 3 stated | 13 v 6 of 16 | same | Provisional |
| Round 2 | 3 stated + replay (Low) | 14 v 8 of 18 | 13 v 6 | Fragile |
| Round 2, smaller model | The 3 stated | 13 v 6 of 16 | same | Provisional |
| Round 3, smaller model | 3 stated + replay (Medium) | 15 v 10 of 20 | 13 v 6 | Fragile |

- RabbitMQ leads in all seven, and none is called Robust.
- The score on the stated criteria is 13 v 6 in six of seven. The odd one rated RabbitMQ's ops burden Adequate instead of Strong.
- The only criterion ever added is replay. Whether it is added decides between Provisional and Fragile, so **the verdict is not reproducible between runs**.
- For comparison, three runs of this prompt on versions 2.0 to 2.2 used five or six criteria and two or three options, and gave Fragile, Robust and Robust (20 / 17 / 12 of 26, 18 v 10 of 22, 19 v 12 of 24).

## Length

The first draft set a target of about 800 words for a Full first pass. Two-option answers on the session's model came in at 971 to 1,136 words in every round, and caps added after round 1 (three conditions, six open-question rows) were respected without shortening them. The target in the skill is now about 1,000 words, tables included, which is what the template produces. Answers with more options or workspace evidence ran to 1,123 to 1,396. Length did not come down against version 2.2.0, whose Full answers were 857 to 900 words under a harness cap of 900.

## Trigger queries: 21 / 21

One agent saw only the frontmatter of the 15 skills under `skills/analysis` and `skills/architecture` and chose a skill, or none, for each query in [trigger-queries.json](../../trigger-queries.json) without seeing the labels. Every choice matched. All five new near-miss queries (pros and cons of one product, a factual speed comparison, a code idiom, a difference between two standards, risks of a decision already made) were kept away from this skill, three of them on the exclusions added to the description in this version.

Two limits on that result: it simulates routing from descriptions and does not test any client's real skill loading, and the `description` fields of `risk-analysis` and `stakeholder-map` are empty in their frontmatter, so the agent routed to them on name and tags.

## Not tested

- The final skill across all cases in one clean pass.
- The baseline without the skill.
- A second turn: answers to the questions, or weights changed by the user after seeing scores.
- A filled-in settings file, `organisation.md` during this run and now [team-rules.md](../../../references/team-rules.md).
- Search or fetch tools, which would turn Assumed ratings into Documented ones.
- Any model outside the Claude family.
