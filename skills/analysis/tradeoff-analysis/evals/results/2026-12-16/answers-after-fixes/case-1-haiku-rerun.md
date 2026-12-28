# Trade-off analysis: Kafka or RabbitMQ for the order pipeline

**Date:** 2026-12-16 · **Depth:** Full, because the message broker underpins the order pipeline and is costly to reverse · **Cost horizon:** 3 years (assumed)

## Recommendation

**RabbitMQ leads, but a single change would tie or reverse it.** Settle first: the realistic operating effort of Kafka, self-run against a managed service your team would not operate.

- **Deciding factors:**
  1. RabbitMQ is the only option your team can run today, which you stated, and it rates Strong on expertise and on ops burden.
  2. Kafka's clear lead is throughput, and it also gives replay, which I added as a criterion. The added criterion does not change the leader: on your stated criteria alone, RabbitMQ scores 13 / 16 and Kafka 6 / 16.
  3. No rating is measured. Every product rating is an assumption, so the margin is only as firm as those assumptions.
- **Choose differently if:**
  - Kafka's ops burden is judged Strong, for example a fully managed service the team does not operate → Kafka 16 / 20 (80%), RabbitMQ 15 / 20 (75%).
  - Throughput becomes a hard must-have (a fixed messages-per-second figure) and a load test shows RabbitMQ cannot reach it → RabbitMQ is eliminated. A weaker throughput rating alone does not flip the weighted result: RabbitMQ rated Weak on throughput scores 12 / 20 against Kafka's 10 / 20.
  - Replay of order history becomes a must-have and RabbitMQ fails it → Kafka.
- **Outside the scores:** Your team's existing RabbitMQ skills carry migration and run risk the table only partly captures. If audit or reprocessing of orders is a regulatory need, that overrides the numbers in Kafka's favour.
- **Risks:** RabbitMQ's throughput ceiling at peak load. Mitigation: load test with production message sizes before committing. Kafka skills gap if chosen. Mitigation: a managed service or a training plan.

## Options and must-haves

- **Options:** Kafka and RabbitMQ.
- **Keep current:** not scored. No existing broker, load or current pain point was described.
- **Standards applied:** none. No workspace was available and the organisation settings are unfilled, so the ratings below come from general knowledge and are marked Assumed.

No must-haves stated.

## Scoring

Weights High 3 · Medium 2 · Low 1 (Proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput (stated: high throughput) | 3 | Strong · A/L: designed for high-volume streams → 6 | Adequate · A/L: good at high volumes, but the ceiling depends on your load → 3 |
| Ops burden (stated: no large ops burden) | 3 | Weak · A/L: brokers and partitions to run unless managed → 0 | Strong · A/L: simpler to run at this scale → 6 |
| Team expertise (stated: team knows RabbitMQ) | 2 | Weak · A/L: no Kafka experience mentioned → 0 | Strong · E/M: your statement → 4 |
| Replay and reprocessing (added: order events may need replaying for audit or recovery; not mentioned) | 2 | Strong · A/L: retained log, replay by design → 4 | Adequate · A/L: streams add replay but are not the native model → 2 |
| **Score** | | **10 / 20 (50%)** | **15 / 20 (75%)** |
| Stated criteria only | | 6 / 16 (38%) | 13 / 16 (81%) |

## Sensitivity

**Fragile.** Margin between the top two: 5 points. Single change that reverses it: Kafka's ops burden moving from Weak to Strong (a two-level move, allowed because the rating is Low confidence, worth +6) takes Kafka to 16 and leads by 1. Low-confidence ratings sit on criteria carrying 10 of 10 weight points. Only single changes were tested.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Kafka ops burden (Assumed, Low) | Estimate run effort for self-managed and managed Kafka with the team | Yes: Kafka 16 / RabbitMQ 15 |
| Kafka team expertise (Assumed, Low) | Ask the team about any Kafka experience | No: Kafka 14 / RabbitMQ 15 if Strong |
| Replay weight Medium to High (Proposed) | Agree whether replay is a real need | No: margin 4 |
| RabbitMQ throughput Adequate to Weak (Assumed, Low) | Load test at target peak | No: RabbitMQ 12 / Kafka 10 |
| Team expertise weight Medium to Low (Proposed) | Confirm weights | No: margin 3 |

**Reopen if** the peak message rate or replay requirement changes, or the team's capacity to run brokers changes. **Next step:** get the peak and sustained message rates and estimate Kafka's ops effort; then record the decision as an ADR once accepted.

## Open questions

1. What are the peak and sustained message rates, message size and retention period? This is the main gap in the throughput rating.
2. Must order events be replayed or reprocessed, and for how long?
3. Is a managed Kafka service acceptable for hosting and data residency?
4. Does any of the team have Kafka experience?
5. What does the order pipeline run on today, and is there a cost limit? Cost is not scored because no figures were given.
