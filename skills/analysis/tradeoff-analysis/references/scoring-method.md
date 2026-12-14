# Scoring method

One fixed method, so two analysts (or two runs) given the same inputs get the same numbers.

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
| Measured | Proof of concept, benchmark or production data from this organisation | High |
| Documented | Official documentation, contract or vendor statement, cited with source and date | Medium |
| Expert | Judgement of a named person or team | Medium |
| Assumed | No evidence yet; a working assumption | Low |

Lower the confidence when the evidence is old, comes from a different context, or comes from a party with an interest in the outcome (for example vendor marketing). Never raise an Assumed rating above Low.

## Formula

For each option:

```text
score   = Σ (weight × rating)          over all optimisation criteria
maximum = Σ (weight × 2)               the same for every option
percent = score ÷ maximum × 100        rounded to a whole number
```

Report the raw score, the maximum and the percentage, for example `13 / 16 (81%)`. Rank options by raw score.

## Sensitivity check

Compare the top two options, A (leader) and B (runner-up). Let the margin be `D = score(A) − score(B)`.

1. **Weight changes.** For each criterion `c`, moving its weight one level (High ↔ Medium, Medium ↔ Low) changes D by `± (rating_A(c) − rating_B(c))`. Only moves that stay inside the scale count: Low cannot go lower and High cannot go higher.
2. **Rating changes.** For each Low or Medium confidence rating of A or B, moving it one level (Strong ↔ Adequate, Adequate ↔ Weak) changes D by `± weight(c)`. Lowering A's rating or raising B's reduces D. Strong cannot go higher and Weak cannot go lower.
3. **Verdict.** If any single change in steps 1 or 2 makes D zero or negative, the result is **Fragile**. List each such change. Otherwise it is **Robust**.

Only single changes are tested. Say so in the report; two simultaneous changes can still flip a Robust result.

## Worked example

Order pipeline broker. Throughput High (3), ops burden High (3), team expertise Medium (2). Maximum = 2 × (3 + 3 + 2) = 16.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput | 3 | Strong (2) → 6 | Adequate (1) → 3 |
| Ops burden | 3 | Weak (0) → 0 | Strong (2) → 6 |
| Team expertise | 2 | Weak (0) → 0 | Strong (2) → 4 |
| **Score** | | **6 / 16 (38%)** | **13 / 16 (81%)** |

RabbitMQ leads, D = 13 − 6 = 7.

- Weight changes: the rating differences (RabbitMQ − Kafka) are −1, +2 and +2, so the largest single change to D is 2.
- Rating changes: the largest weight is 3, so the largest single change to D is 3.
- No single change brings D to zero or below: **Robust**.

A close case looks different. With scores of 14 and 12 (D = 2), moving one Medium-confidence rating on a criterion weighted Medium (2) by one level is enough to tie them: **Fragile**, and the report should name that rating as the information that settles the decision.
