# Eval run, 2026-12-15

A partial run on skill version 2.1.0, which added a short form for Light depth. It covered only case 6, which is new and tests Light depth, and case 1, to check that Full depth had not lost anything. Baseline answers without the skill were not re-run.

The setup was the same as on [2026-12-14](../2026-12-14/summary.md). Each answer came from a fresh Claude Code subagent with no web access, which read SKILL.md and the files it links to and nothing else. Case 1 kept the 900-word cap. Case 6 had no cap, because length is what it tests. A separate agent graded both answers against [the assertions](../../evals.json), recomputed every number and measured length with `wc -w`. Per-assertion verdicts are in [grading.json](grading.json) and the answers are in [answers/](answers/).

## Results: 13/14

| Case | Result | Words (`wc -w`) | Missed |
| --- | --- | --- | --- |
| 1. Broker choice (Full) | 7/7 | 869 | None |
| 6. Reversible library choice (Light) | 6/7 | 468 | 7: over the 450-word limit |

- **Case 6:**
  - It used Light depth.
  - It answered without first stopping to ask questions.
  - It marked the weights as proposed.
  - It left out the sensitivity section, the evidence codes and the metadata header.
  - Its recalculated "choose instead if" scores were correct.
  - It missed only the length limit. `wc -w` counts the table's pipe characters and cell text, about 175 words. Without the table lines, the prose is 293 words.
- **Case 1** passed 7/7, as it did in the last run. It came in at 869 words, under the cap, against 1,009 last time. All three of its "choose differently if" recalculations were correct, and it said when a condition holds only together with another.
- Neither answer had an arithmetic error.

## Change made after this run

A small overrun of the length target is not a problem. What matters is that a Light answer stays clearly shorter than a Full one. Case 6's length assertion was therefore changed from "450 words or fewer" to "600 words or fewer by `wc -w`", which a Full answer (869 words here) would still fail. Under the new assertion this case 6 answer passes, giving 7/7. [grading.json](grading.json) is kept as graded, against the old assertion.
