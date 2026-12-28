# Scoring method

One fixed method, so that two analysts (or two runs) given the same criteria, weights and ratings get the same numbers and the same verdict. Choosing the criteria, weights and ratings is judgement and will differ between analysts, which is why each one is labelled with where it came from.

## Scales

| Weights | Value | | Ratings | Value |
| --- | --- | --- | --- | --- |
| High | 3 | | Strong | 2 |
| Medium | 2 | | Adequate | 1 |
| Low | 1 | | Weak | 0 |

A criterion that does not matter is dropped, not given a weight of zero.

## Evidence and confidence

Every rating records where it came from.

| Evidence type | Meaning | Default confidence |
| --- | --- | --- |
| Measured | Proof of concept, benchmark or production data from the team's own systems | High |
| Documented | Official documentation, contract, vendor statement or a file in the workspace, cited with source and date | Medium |
| Expert | Judgement of a named person or team | Medium |
| Assumed | No evidence in this session; a working assumption | Low |

- A rating the user states without a source is Expert (the user), Medium confidence.
- What the analyst knows about a product without a source checked in this session is Assumed.
- Lower the confidence when the evidence is old, comes from a different context, or comes from a party with an interest in the outcome (for example vendor marketing).
- Never raise an Assumed rating above Low.

## Formula

For each option:

```text
score   = Σ (weight × rating)          over all weighted criteria
maximum = Σ (weight × 2)               the same for every option
percent = score ÷ maximum × 100        rounded to a whole number
```

Report the raw score, the maximum and the percentage, for example `13 / 16 (81%)`. Rank options by raw score. If the top scores are equal, there is no leader: report a tie.

**No weighted criteria.** When the must-haves decide everything and no weighted criterion is left, there is nothing to score: the maximum would be zero. Report the must-have outcomes without scores or percentages.

**Stated criteria only.** When the analyst added criteria to the ones the user stated, also report each option's score on the user's stated criteria alone, for example `stated only: 9 / 12`. If a different option leads there, the added criteria decide the result: the report says so and asks the user to confirm them. This does not change the verdict.

## Sensitivity check

Compare the leader A with every other surviving option B, one at a time. For each comparison, let the margin be `D = score(A) − score(B)`.

A **single change** is one of:

1. **A weight change.** One criterion `c` moves one level (High ↔ Medium, Medium ↔ Low). This changes D by `± (rating_A(c) − rating_B(c))`. Only moves that stay inside the scale count: Low cannot go lower and High cannot go higher.
2. **A rating change.** One rating of A or B moves, by an amount that depends on its confidence:
   - High confidence: not tested.
   - Medium confidence: one level (Strong ↔ Adequate, Adequate ↔ Weak), which changes D by `weight(c)`.
   - Low confidence: one or two levels (Weak ↔ Strong included), which changes D by up to `2 × weight(c)`.

   Lowering A's rating or raising B's reduces D. Strong cannot go higher and Weak cannot go lower.

**Shortcut.** For each comparison, no single change can move D by more than 6 (a Low-confidence rating on a High-weight criterion moving two levels). With `D ≥ 7`, say that no single change can tie or reverse that comparison and skip its list. If neither option in that comparison has a Low-confidence rating, the limit is 3, so `D ≥ 4` is enough.

## Verdict

Take the first that applies.

1. **Tied:** the top scores are equal, so there is no leader. Name what would separate the options.
2. **Fragile:** a single change makes D zero or negative for any comparison between the leader and another surviving option. List each such change and name the affected pair.
3. **Provisional:** not Fragile, but, for at least one such pair, Low-confidence ratings of either option sit on criteria that carry more than half of the total weight. Name the ratings and affected pair; those are what to verify.
4. **Robust:** none of the above for any surviving alternative.

Only single changes are tested; two together can still flip a Robust result.

**No verdict.** The verdict compares scores, so it needs weighted criteria and at least two surviving options. With no weighted criteria, or with one option or none left after the must-haves, report no verdict and say which of these applies. A single surviving option is the only one left, not a Robust winner.

**Scores, not must-haves.** The verdict says how firm the scores are and nothing about eligibility. An option survives when it fails no must-have; it is eligible only when it passes all of them. An option with an Unknown must-have can lead with any verdict, Robust included, and is still not eligible until that must-have passes. Keep the verdict as the scores give it; the report makes the recommendation conditional on the must-have.

## Worked example

Order pipeline broker. The user stated all three criteria: throughput High (3), ops burden High (3), team expertise Medium (2). Total weight 8, maximum = 2 × 8 = 16.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput | 3 | Strong · D/M → 6 | Adequate · M/H → 3 |
| Ops burden | 3 | Weak · E/M → 0 | Strong · M/H → 6 |
| Team expertise | 2 | Weak · E/H → 0 | Strong · E/H → 4 |
| **Score** | | **6 / 16 (38%)** | **13 / 16 (81%)** |

RabbitMQ leads, D = 13 − 6 = 7.

- D ≥ 7, so no single change can tie or reverse it: not Fragile.
- No rating is Low confidence: not Provisional.
- **Robust.**

**The same scores on assumptions.** Suppose nothing had been measured and the four throughput and ops-burden ratings were all Assumed (A/L). The margin is still 7, so the result is not Fragile. But Low-confidence ratings now sit on criteria carrying 3 + 3 = 6 of the 8 weight points, more than half: **Provisional**. The report recommends RabbitMQ provisionally and names the ops-burden and throughput ratings as the ones to verify.

**A close case.** With scores of 14 and 12 (D = 2), these single changes, among others, tie the result:

- a Medium-confidence rating of the leader on a criterion weighted Medium (2) dropping one level;
- a Low-confidence rating of the runner-up on a criterion weighted Low (1) rising two levels, from Weak to Strong;
- a weight moving one level against the leader, on a criterion where the two options are two rating levels apart.

Any of them makes it **Fragile**, and the report names those ratings and weights as the information that settles the decision.
