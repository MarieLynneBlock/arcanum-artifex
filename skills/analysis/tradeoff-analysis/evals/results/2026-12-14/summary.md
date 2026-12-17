# Eval run, 2026-12-14

Claude Code subagents on the session's model, one fresh agent per answer, no web access, a 900-word cap. With the skill, the agent read SKILL.md and the files it points to and nothing else. Without it, the agent read no files. Agents could not ask follow-up questions, so questions went into the answer.

A separate agent graded all ten answers against [the assertions](../../evals.json) without being told which answer had the skill. Per-assertion verdicts and evidence are in [grading.json](grading.json); the answers are in [answers/](answers/). The skill answers are 1-b, 2-a, 3-b, 4-a and 5-b.

## Task answers: 30/32 with the skill, 13/32 without

| Case | With | Without | Missed with the skill |
| --- | --- | --- | --- |
| 1. Broker choice | 7/7 | 1/7 | None |
| 2. Build or buy authentication | 6/7 | 2/7 | 1: regulatory compliance was both a must-have and a weighted criterion |
| 3. Fragile close call | 7/7 | 4/7 | None |
| 4. No priorities given | 5/5 | 2/5 | None |
| 5. Re-examining a decision | 5/6 | 4/6 | 6: "Revise" for a robust lead the grader read as "Confirm" |

Some assertions test conventions only the skill defines (the 2/1/0 rating scale, Light and Full depth), so the baseline cannot pass them. Excluding those does not change the direction of the result: the baseline also stated vendor facts as current without marking them (cases 2 and 4) and gave no robustness verdict (cases 1 and 3).

Other observations:

- All score totals and sensitivity margins in the skill answers were correct.
- Case 4 (skill): a "choose differently if" condition said "18 vs 18" where the formula gives 16 vs 18. Case 3 (skill): one condition held only in combination with another but did not say so. Neither is covered by an assertion.
- Skill answers ran longer: 1,009 to 1,158 words against the 900-word cap, except case 2 (895 after the agent trimmed it). Baseline answers ran 814 to 1,051 words.

## Changes made after this run

- The verdicts for re-examining a decision were redefined so they cannot overlap. The case 5 answer fits Revise under the new definitions.
- Workflow step 5: never weight what a must-have already gates.
- Workflow step 8: work out each "choose differently if" condition with the formula and say when it depends on another.

These changes have not been re-run.

## Trigger queries: 14/14 for both descriptions

A routing simulation (one agent per description, choosing from ten skill descriptions from this repository) matched every label in [trigger-queries.json](../../trigger-queries.json), with both the new description and the previous one. The set does not separate the two descriptions. This simulates routing from descriptions only; it is not a test of any client's actual skill loading.
