# Trade-off analysis: does last year's choice of RabbitMQ over Kafka still stand?

**Date:** 2026-12-17 · **Depth:** Full, because this re-examines an earlier decision and a message broker is costly to replace · **Cost horizon:** 3 years (assumed)

## Recommendation

**Revise: RabbitMQ, provisionally.** Check first: RabbitMQ's throughput at today's volume, then how much of the ops burden the managed Kafka service takes on.

The decision still stands on what you have told me, but less firmly. RabbitMQ led 13 to 6 last year and leads 13 to 9 now. The result was Robust and is now Provisional, because the two ratings the new facts touch are no longer backed by evidence.

- **Deciding factors:**
  - Ops burden: RabbitMQ is still Strong, and managed Kafka is only assumed to reach Adequate.
  - Team expertise: unchanged at 4 points to 0. A managed service runs the brokers; it does not teach the team Kafka.
  - Throughput: Kafka leads by 3 points, and RabbitMQ stays at Adequate only because nothing you said shows it failing.
- **Choose differently if:**
  - RabbitMQ cannot keep up at today's volume (throughput Weak) and the managed service takes on the whole ops burden (Kafka Strong) → Kafka, 12 / 16 against 10 / 16. Only together: alone, the first leaves RabbitMQ ahead 10 to 9, the second 13 to 12.
  - RabbitMQ cannot keep up (throughput Weak) and the higher volume has made it harder to run (ops burden Adequate) → Kafka, 9 / 16 against 7 / 16. Only together.
- **Outside the scores:** migration. RabbitMQ is now the system in place, so choosing Kafka today means a migration that last year's criteria did not count. I kept your criteria, so it is not scored; it favours staying. If you want it weighted, say so and I will show both results, recorded as a change made after scoring.
- **Risks:** volume keeps growing and RabbitMQ runs out of headroom before anyone measures it. Mitigation: measure the headroom now and agree the volume at which this decision is reopened.

## Options and must-haves

- **Keep current: RabbitMQ**, in production since last year's decision (your message, 2026-12-17).
- **Kafka**, now through the platform team's managed service (your message, 2026-12-17; what the service covers is not known).

No must-haves stated.

## Scoring

Weights High 3 · Medium 2 · Low 1 (as you set them last year; kept, because you have not said priorities changed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. Ratings you stated count as Expert, Medium confidence.

## Re-examination

Original: the weights and ratings in your message, from last year's decision. I had no report or ADR to check them against.

| What changed | Criteria affected |
| --- | --- |
| Message volume has tripled | Throughput: RabbitMQ's rating dates from a third of today's volume, so I kept it at Adequate and lowered its confidence to Low. Kafka was already Strong. |
| The platform team offers a managed Kafka service | Ops burden: Kafka re-rated from Weak to Adequate, as an assumption. |

| Criterion | Weight | Kafka then | Kafka now | RabbitMQ then | RabbitMQ now |
| --- | --- | --- | --- | --- | --- |
| Throughput | 3 | Strong → 6 | Strong · E/M: your rating, not affected → 6 | Adequate → 3 | Adequate · E/L: your rating, not measured since volume tripled → 3 |
| Ops burden | 3 | Weak → 0 | Adequate · A/L: the service is assumed to run the brokers; its scope is unknown → 3 | Strong → 6 | Strong · E/M: your rating, not re-rated → 6 |
| Team expertise | 2 | Weak → 0 | Weak · E/M: your rating, not affected → 0 | Strong → 4 | Strong · E/M: your rating, not affected → 4 |
| **Score** | | 6 + 0 + 0 = 6 / 16 (38%) | 6 + 3 + 0 = 9 / 16 (56%) | 3 + 6 + 4 = 13 / 16 (81%) | 3 + 6 + 4 = 13 / 16 (81%) |

Margin then: 7 · now: 4

## Sensitivity

**Provisional.** Margin against Kafka: 13 − 9 = 4 (then 7, Robust). Single changes that tie or reverse the comparison: none. The largest single move is 3 points, which leaves RabbitMQ ahead by 1: RabbitMQ's throughput falling to Weak, Kafka's ops burden rising to Strong, or RabbitMQ's ops burden falling to Adequate. Low-confidence ratings sit on criteria carrying 6 of 8 weight points for RabbitMQ against Kafka (throughput 3, ops burden 3), which is more than half. Only single changes were tested, and the conditions above show that two together do reverse it.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Does RabbitMQ keep up at today's volume, and with how much headroom? | Production figures at peak: publish and consume rates, queue depth, backlog recovery time | Only together with the second or third item: alone, Weak gives RabbitMQ 10 / 16 against Kafka 9 / 16 |
| What does the managed Kafka service cover (upgrades, scaling, on-call, capacity) and under what service levels? `[unverified]` | Ask the platform team for the service description | Only together with the first item: alone, Strong gives Kafka 12 / 16 against RabbitMQ 13 / 16 |
| Has the tripled volume made RabbitMQ harder to run? | The past year's incident and on-call records | Only together with the first or second item: alone, Adequate gives RabbitMQ 10 / 16 against Kafka 9 / 16 |
| Have your priorities changed since last year? | Confirm the three weights | No: no single weight move ties it. The closest, team expertise at Low, gives RabbitMQ 11 / 14 against Kafka 9 / 14 |
| Do any standards apply (tech radar, approved platforms)? I found none to apply. | Ask the platform or architecture team whether managed Kafka is now preferred or mandated | No: the scores stay 13 against 9. A mandate would be a new must-have, outside the scores |

**Reopen if** RabbitMQ's measured throughput is Weak at today's volume, the platform team confirms the service takes on the whole ops burden, volume grows materially again, or managed Kafka becomes a mandated standard · **Next step:** measure RabbitMQ at today's peak volume, then get the managed service's scope from the platform team. Once the revised result is accepted, record it with `create-architectural-decision-record`.
