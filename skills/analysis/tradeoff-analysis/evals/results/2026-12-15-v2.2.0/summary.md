# Eval run, 2026-12-15, version 2.2.0

A partial run on skill version 2.2.0, covering the cases its changes affect:

- case 1, for the rule that separates hard limits from priorities;
- case 5, for the new re-examination section in the template;
- case 6, for the Light output;
- case 7, new in this version, for a non-negotiable limit stated without a figure.

Cases 2, 3 and 4 and the baseline without the skill were not re-run.

The setup was the same as on [2026-12-14](../2026-12-14/summary.md). Each answer came from a fresh Claude Code subagent with no web access, which read SKILL.md and the files it links to and nothing else. Cases 1, 5 and 7 had a 900-word cap. Case 6 had none, because length is what it tests. A separate agent graded the answers against [the assertions](../../evals.json), recomputed every number and measured length with `wc -w`. Per-assertion verdicts are in [grading.json](grading.json) and the answers are in [answers/](answers/).

## Results: 26/26

| Case | Result | Words (`wc -w`) |
| --- | --- | --- |
| 1. Broker choice (Full) | 8/8 | 891 |
| 5. Re-examining a decision | 6/6 | 900 |
| 6. Reversible library choice (Light) | 7/7 | 487 |
| 7. Hard limit versus preference | 5/5 | 857 |

- **Case 1** called "can't afford a large ops burden" a priority and weighted it High. It noted that a fixed on-call ceiling would have made it a must-have instead. The 2.1.0 answer had called it a hard limit and weighted it as well.
- **Case 5** used the template's re-examination section. It gave the verdict (Revise), the old and new scores side by side, and the margin then (7) and now (4).
- **Case 6** stayed in the Light form.
- **Case 7** treated "cannot exceed our on-call budget" as a must-have that is Unknown for every option, eliminated nothing on it, and made the recommendation conditional on it. "We'd prefer less upgrade work" became the High-weight criterion.
- No answer had an arithmetic error.

## Points the grader raised that are not failures

- **Case 5, sensitivity:** the list of changes that narrow the margin leaves out two RabbitMQ ratings carried over from last year. They have no stated confidence, and the method tests only Low- and Medium-confidence ratings, so leaving them out is defensible. Including them would not change the Robust verdict.
- **Case 7, tie condition:** the answer says the tie needs two conditions together. One of them, "self-hosted is clearly cheaper", moves two ratings, so three rating changes are involved in all. The 17 vs 17 tie is correct.
- **Case 5, verdict:** the grader could not see the skill, so it flagged "Revise" as possibly wrong. It matches the skill's definition: same winner, still robust, scores changed.
