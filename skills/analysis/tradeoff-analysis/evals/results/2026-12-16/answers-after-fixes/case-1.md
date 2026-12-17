# Trade-off analysis: which message broker should the order pipeline use for the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because every producer and consumer of orders will depend on the broker, so replacing it later is costly · **Cost horizon:** 3 years (assumed)

This is a first pass. I had no repository, load figures or documentation to check, so every product rating below is a working assumption, and the questions that matter are in the last table.

## Recommendation

**RabbitMQ leads (14 v 8 of 18), but one change to the ops-burden rating of either broker would tie it.** Settle first: whether RabbitMQ carries your peak load without heavy tuning, and whether a managed Kafka service is open to you.

On what you have told me, RabbitMQ is the better fit. Do not treat that as settled until those two points are checked.

- **Deciding factors:** ops burden (RabbitMQ 6, Kafka 0) and team expertise (RabbitMQ 4, Kafka 0) outweigh Kafka's lead on throughput (6 v 3).
- **Choose differently if:**
  - A managed Kafka service takes the run effort off the team (Kafka ops burden Weak → Strong) → a tie, 14 v 14. Kafka wins only if, in addition, your peak load is more than RabbitMQ handles (RabbitMQ throughput Adequate → Weak) → Kafka 14 v RabbitMQ 11.
  - RabbitMQ reaches your peak only with heavy sharding and tuning (RabbitMQ ops burden Strong → Weak) → a tie, 8 v 8. Together with RabbitMQ throughput falling to Weak → Kafka 8 v RabbitMQ 5.
- **Outside the scores:** orders must not be lost and must stay in sequence per order. I assume both brokers can be configured for that, so it is not scored; confirm it in the load test. You stated no preference; I read "the team knows RabbitMQ" as a fact, not a wish.
- **Risks:** outgrowing RabbitMQ. Mitigate by load-testing at twice the expected peak before committing, and by keeping producers and consumers behind a thin messaging interface so the exit cost stays low.

## Options and must-haves

- **Kafka:** self-run cluster (assumed; a managed service is an open question).
- **RabbitMQ:** self-run cluster (assumed).
- **Keep current:** not scored. I do not know what the pipeline runs on today, and I will not guess its ratings.

No must-haves stated. I treated "high throughput" and "can't afford a large ops burden" as priorities, not hard limits. If either has a fixed threshold, give me the number and it becomes a pass/fail gate.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput | 3 | Strong · A/L: partitioned log built for high-volume streams → 6 | Adequate · A/L: enough for many order workloads, lower ceiling per queue → 3 |
| Ops burden | 3 | Weak · A/L: partition, retention and disk planning, all new to the team → 0 | Strong · A/L: small cluster, few tuning decisions at moderate volume → 6 |
| Team expertise | 2 | Weak · A/L: you named no Kafka experience → 0 | Strong · E/M: you say the team knows it → 4 |
| Replay and several independent consumers (added: the main design difference between a log and a queue; order events are often re-read later for reconciliation or analytics) | 1 | Strong · A/L: keeps events so new consumers can re-read them → 2 | Adequate · A/L: possible with streams, not the default queue behaviour → 1 |
| **Score** | | 6 + 0 + 0 + 2 = **8 / 18 (44%)** | 3 + 6 + 4 + 1 = **14 / 18 (78%)** |
| Stated criteria only | | 6 / 16 | 13 / 16 |

RabbitMQ leads on your stated criteria alone as well.

## Sensitivity

**Fragile.** Margin between the top two: 6 points. Single changes that tie it: Kafka ops burden Weak → Strong (14 v 14); RabbitMQ ops burden Strong → Weak (8 v 8). No single change reverses it. Low-confidence ratings sit on criteria carrying 9 of 9 weight points. Only single changes were tested. Without the criterion I added, the margin is 7 and the result would be Provisional, not Fragile.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| RabbitMQ run effort at your peak load (assumed Strong) | Load-test at twice the expected peak; note the tuning and sharding it takes | Yes: Weak gives 8 v 8, a tie |
| Is a managed Kafka service available to you, and at what price? `[unverified]` | Platform team and procurement; get a quote for your volume | Yes: Kafka ops burden Strong gives 14 v 14, a tie |
| Throughput target: peak messages per second, message size, growth over three years | Order-volume data from the business | Only together with the first row: Kafka 8 v RabbitMQ 5 (alone 8 v 11). A hard floor that RabbitMQ fails would eliminate it |
| What the pipeline runs on today | Tell me, with its current load | Unknown until scored: it adds a third option |
| Kafka experience in the team (assumed none) | Ask the team | No: Strong gives 12 v 14 |
| Weights, and the replay criterion I added | Confirm or correct them | No: the largest single shift (ops burden to Medium) gives 8 v 12 of 16 |

**Reopen if** order volume passes the tested peak, a new consumer needs to replay order history, or a managed Kafka service becomes available · **Next step:** send me the throughput target and run the RabbitMQ load test; once the decision is accepted, record it with `create-architectural-decision-record`.
