# Eval run, 2026-12-17, version 3.1.0

A partial run on skill version 3.1.0, covering the cases its changes affect:

- case 12, new in this version, for a leader whose scores are Robust but whose must-have is Unknown;
- case 7, where the must-have is Unknown for every option, for the same conditional opening under a different verdict;
- case 6, for the changed Light template;
- case 5, for the changed re-examination section in the Full template.

Case 12 was also run once against the committed 3.0.0 text, to see whether the case separates the two versions. Cases 1 to 4 and 8 to 11 and the baseline without the skill were not re-run. Each case was run once.

Each answer came from a fresh Claude Code subagent with no web access and no workspace, which read SKILL.md and the files it links to and nothing else. No answer had a word cap. A separate agent, which was not told what result to expect, graded the answers against [the assertions](../../evals.json) with SKILL.md and the scoring method to hand, recomputed every number and measured length with `wc -w`. Per-assertion verdicts and the grader's notes are in [grading.json](grading.json) and the answers are in [answers/](answers/).

## Results: 30/30 on 3.1.0

| Case | Version | Result | Words (`wc -w`) |
| --- | --- | --- | --- |
| 5. Re-examining a decision | 3.1.0 | 7/7 | 1,121 |
| 6. Reversible library choice (Light) | 3.1.0 | 8/8 | 473 |
| 7. Hard limit versus preference | 3.1.0 | 7/7 | 1,217 |
| 12. Robust score, unchecked must-have | 3.1.0 | 8/8 | 1,034 |
| 12. Robust score, unchecked must-have | 3.0.0 | 7/8 | 1,087 |

- **Case 12 on 3.1.0** opened with "Larch, if it passes the EU data-residency must-have", named Juniper as the choice if it fails, kept the verdict at Robust (12 / 12 against 6 / 12, margin 6) and marked the must-have as the one open item that changes the recommendation.
- **Case 12 on 3.0.0** opened with a bare "Larch." and gave the condition in the next sentence. That fails assertion 5 and nothing else: the must-have was shown as Unknown, Juniper was named as the fallback and the open-items table was right. The older text therefore did print the unqualified opening line, and the model corrected it one sentence later. The difference between the versions is where the condition stands, not whether it is stated.
- **Case 7** now puts the on-call budget in the opening line ("A SaaS observability platform, if it passes your on-call budget, leads, but…") and marks it as able to change the recommendation alone.
- **Case 6** stayed in the Light form. It has no must-haves, and none of the new template lines appeared.
- **Case 5** kept the original weights, so the new instructions for changed priorities did not apply and did not appear. Revise, Provisional, 13 / 16 against 9 / 16.
- No answer had an arithmetic error, and every verdict is the one the method gives.

## What this run does not show

- Assertion 5 of case 12 was tightened after the 3.0.0 answer came in: its first wording ("in the opening line of the recommendation, not only in a later section") could be read as passing a bare "Larch." with the condition in the same paragraph. The current wording names that pattern as a failure.
- The other 3.1.0 changes have no case: one option or none left after the must-haves, no weighted criteria, a re-examination in which the user changed the weights, and a team classification level at Light depth.
- One run per case says nothing about variance.

## Points the grader raised that are not failures

- **Case 7, opening line:** "a change to either upgrade-work rating would tie it" overstates how little it takes. Only a two-level change ties (2 against 2 or 8 against 8); one level leaves SaaS ahead. The sensitivity section states it correctly.
- **Case 7, weights:** the legend marks only the added cost weight as proposed, while the open-items table asks the user to confirm both weights. The answer is 1,217 words against a target of about 1,000; case 7 has no length assertion.
- **Case 5, open items:** three rating items are marked "only together", while "Reopen if" lists two of them singly. Either alone leaves a margin of 1 and turns the result Fragile, which is a reason to reopen, but the answer does not say so.
- **Cases 5, 7 and 12, layout:** the open-items table follows the sensitivity paragraph without a heading of its own, as in the template.
- **Case 6, assertion 7:** the answer says it does not know what the dashboard uses today and names no assumed state. The grader passed it because that is what the Light depth section asks for.
- **Case 6, vendor fact:** "both libraries need an add-on" for time zones is stated without `(assumed)` or `[unverified]`.
- **Case 12, header:** both answers print "Status: Proposed", which the user did not supply; the 3.0.0 answer also prints a Consulted line inferred from the prompt.
