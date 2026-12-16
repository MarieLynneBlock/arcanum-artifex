# Trade-off analysis: Kafka or RabbitMQ for the order pipeline

**Date:** 2026-12-16 · **Depth:** Full, because the broker will carry the order pipeline and is costly to replace · **Cost horizon:** 3 years (assumed) · **Status:** Proposed

## Recommendation

**RabbitMQ, provisionally.** Check first: the throughput ratings for both options and Kafka's ops-burden rating. Both rest on assumptions, not measurements. I could not check vendor documentation in this session, so every product rating below is Assumed.

Then the detail:

- **Deciding factors:** RabbitMQ scores higher on ops burden (weight 3) and team expertise (weight 2). Together these outweigh Kafka's throughput lead (weight 3).
- **Choose differently if:**
  1. You set a throughput floor, measure it, and RabbitMQ fails it. Make the floor a must-have and RabbitMQ is eliminated. Kafka is then the only option left, and the scores no longer decide it.
  2. Kafka overtakes only if two changes both hold: a managed Kafka service is confirmed as Strong on ops burden, and the team already runs Kafka so its expertise is Adequate. Kafka = 6 + 6 + 2 = 14, against RabbitMQ 13. Neither change alone flips the result (managed Kafka alone gives 12 / 13).
- **Outside the scores:** Kafka keeps an ordered, replayable log, which suits replaying orders and several independent consumers. RabbitMQ routes and acknowledges messages per queue. If replay is a requirement, add it as a must-have; it could change the answer. Not scored here.
- **Risks:** RabbitMQ may reach a throughput ceiling at peak load. Mitigation: a load test at the expected peak. Kafka may carry heavy run effort if self-hosted. Mitigation: evaluate managed offerings.

## Options and must-haves

Options: Kafka, RabbitMQ. No existing setup was described, so there is no keep-current baseline and it is left out. No must-haves were stated: "high throughput" and "not a large ops burden" are matters of degree, so they are weighted below.

## Scoring

Weights High 3 · Medium 2 (**Proposed, not confirmed**: you gave the priorities, I chose the levels). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence A assumed, E expert; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput (stated: high) | 3 | Strong · A/L: generally designed for high throughput, not measured here → 6 | Adequate · A/L: assumed lower at peak, not measured → 3 |
| Ops burden (stated: not a large burden) | 3 | Weak · A/L: self-hosted cluster assumed heavy to run → 0 | Strong · A/L: assumed lighter to run → 6 |
| Team expertise (stated: team knows RabbitMQ) | 2 | Weak · E/M: no Kafka experience stated → 0 | Strong · E/M: stated by you → 4 |
| **Score** | | **6 / 16 (38%)** | **13 / 16 (81%)** |

Maximum = 2 × 8 = 16. The margin is 13 − 6 = 7.

**Verdict: Provisional.** No single change can tie or reverse the result: the largest possible move on a Low-confidence rating of weight 3 is 6 points, which leaves a margin of at least 1. But the Low-confidence ratings sit on throughput and ops burden, which carry 6 of the 8 weight points (more than half), so the result is Provisional, not Robust.

No criteria were added, so there is no stated-only score.

## Sensitivity

**Provisional.** Margin 7 points. Single changes that tie or reverse it: none. Low-confidence ratings sit on criteria carrying 6 of 8 weight points. Only single changes were tested.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| RabbitMQ throughput at your peak order rate | Load test at the expected peak | No: Weak → 10 vs Kafka 6 |
| Kafka ops burden (self-hosted or managed) | Documentation for managed options, dated when checked; team estimate of run effort | No: Strong → 12 vs RabbitMQ 13 |
| Kafka expertise in the team | Ask whether anyone runs Kafka in production | Only together with a Strong ops rating for Kafka: 14 vs 13 |
| Throughput floor set as a must-have | Proof of concept against the floor | Yes: eliminates RabbitMQ if it fails |
| Need to replay orders | Confirm with the product owner | No score change; could add a must-have |

**Reopen if:** the load test shows RabbitMQ below the throughput floor, the team adopts a managed Kafka service, or the team gains Kafka experience. **Next step:** load-test RabbitMQ at the expected peak order volume. Once the decision is accepted, record it as an ADR.

## Open questions

- What is the expected peak order rate? Without it, "high throughput" cannot be checked.
- Does the order pipeline need to replay or reprocess orders?
- Will the broker be self-hosted or managed? Licence and run costs are not counted here, and any vendor facts are `[unverified]`.
- Is there an existing setup to keep as a baseline?
