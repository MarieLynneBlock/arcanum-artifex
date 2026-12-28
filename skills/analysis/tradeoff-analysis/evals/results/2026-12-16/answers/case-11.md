# Trade-off analysis: should the order pipeline keep RabbitMQ or move to Apache Kafka as its broker for the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because switching brokers means rewriting the producer and the consumer and cutting over a pipeline that carries orders · **Cost horizon:** three years (assumed) · **Standards applied:** tech radar, messaging (`docs/tech-radar.md`, 2026-09-01)

This is a first pass from what is in the repository. I did not stop to ask; the gaps are labelled as assumptions and listed as open questions at the end.

## Recommendation

**Keep RabbitMQ leads, 13 against 8 out of 16, but the result is not settled: on the one criterion you stated, capacity for growing volume, Kafka leads, and the three criteria that put RabbitMQ ahead are ones I added.** Settle first: the growth forecast for peak order volume, and whether you accept the added criteria and their weights.

- **Deciding factors:**
  - The current cluster has measured headroom: the load test sustained 9,000 messages per second (2026-10-14) against a production peak of 2,400 (Black Friday, 2026-11-27), which is 3.75 times the peak.
  - It is cheap to run: two broker pages in twelve months and about two days of upgrades a year.
  - Kafka would need both services rewritten, and every Kafka rating here is an assumption.
- **Choose differently if:**
  - Only capacity counts → Kafka, 6 / 6 against RabbitMQ 3 / 6.
  - The forecast peak passes what the cluster can sustain within three years → RabbitMQ drops to Weak on capacity: RabbitMQ 10, Kafka 8. RabbitMQ still leads on this alone.
  - That, and the platform team's managed Kafka becomes a production service with a service level (Kafka operability Strong) → 10 against 10, a tie.
  - Both of those, and the migration is sized as moderate (Kafka migration Adequate) → Kafka 12, RabbitMQ 10.
  - A need appears that this repository does not show, such as replaying order events or several independent consumers of one stream → as a fifth criterion at High with Kafka Strong and RabbitMQ Weak (both assumed): Kafka 14 / 22, RabbitMQ 13 / 22.
- **Outside the scores:** Kafka was a colleague's suggestion; you stated no preference, and it is scored like the alternative. Scaling the existing RabbitMQ cluster (larger nodes, more queues) is a cheaper step than either option and should be costed before a migration.
- **Risks:** Growth outruns the tested 9,000 messages per second before anyone notices. Mitigation: agree a trigger level below that figure and repeat the load test each year. Both pages last year were disk alarms; review disk thresholds as volume rises.

## Options and must-haves

- **Keep current:** RabbitMQ 3.13, three-node cluster with quorum queues, run by the orders team since 2022 (`docs/runbook.md`, reviewed 2026-11-30; `docker-compose.yml`).
- **Move to Kafka:** on the platform team's managed Kafka pilot, the only Kafka route the radar mentions. Self-run Kafka is not scored.

| Must-have | Keep current | Move to Kafka |
| --- | --- | --- |
| Permitted by the tech radar (architecture board, 2026-09-01) | Pass: Adopt, "default for work queues and service-to-service messaging" | Unknown: Trial, "allowed for new workloads with architecture board sign-off". The order pipeline is an existing workload and no sign-off is in the repository |

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep current (RabbitMQ) | Move to Kafka |
| --- | --- | --- | --- |
| Capacity for growing volume (stated) | 3: your reason for asking | Adequate · M/M: 9,000 msg/s sustained in test against a 2,400 peak, publish p99 38 ms (runbook). Confidence lowered because the growth rate is unknown → 3 | Strong · A/L: built for higher throughput than this; nothing measured here → 6 |
| Operability: on-call and upgrades (added: the options differ and the runbook has data) | 2: felt every week, but not raised by you | Strong · M/H: 2 broker pages in 12 months, each resolved within 30 minutes; one day per minor upgrade, twice a year (runbook) → 4 | Adequate · A/L: the platform team would run the broker, but it is a pilot with no service level in the repository → 2 |
| Migration effort and cut-over risk (added: only one option has any) | 2: one-off, but on the order path | Strong · D/M: none; both services already use AMQP (`docker-compose.yml`) → 4 | Weak · A/L: `orders-api` and `fulfilment-worker` both need rewriting, plus a parallel run. Not sized: the service code is not in the repository → 0 |
| Team skills (added: the team's experience is all on one side) | 1: can be learned within the horizon | Strong · D/M: the orders team has run this cluster since 2022 (runbook) → 2 | Weak · A/L: no Kafka in this repository; the team's Kafka experience is unknown → 0 |
| **Score** | | 3 + 4 + 4 + 2 = **13 / 16 (81%)** | 6 + 2 + 0 + 0 = **8 / 16 (50%)** |
| Stated criteria only | | 3 / 6 | 6 / 6 |

## Sensitivity

**Fragile.** Margin between the two: 5 points. No single weight or rating change ties or reverses it; the closest are Kafka's migration rating moving from Weak to Strong (margin 1) and RabbitMQ's capacity rating dropping to Weak (margin 2). It is Fragile because a different option, Kafka, leads on your stated criterion alone. Low-confidence ratings sit on criteria carrying 8 of 8 weight points: all four Kafka ratings are assumed. Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Forecast peak volume over three years | Ask the business owner; compare with the 9,000 msg/s test result | Yes: above the tested limit, RabbitMQ drops to 10 against 8, and further changes could tip it |
| Are the added criteria and proposed weights right? | You confirm or change them | Yes: on capacity alone Kafka leads |
| Does the radar allow moving an existing workload to Kafka? | Ask the architecture board | Yes: a "no" eliminates Kafka |
| Managed Kafka pilot: service level, cost, production date `[unverified]` | Ask the platform team | Yes: decides Kafka's operability rating |
| Migration effort | Size it from the two services' code | Yes: closest single change to a tie |
| Orders team's Kafka experience | Ask the team | No on its own: margin stays at 3 or more |
| Support window of RabbitMQ 3.13 `[unverified]` | Check the vendor's release documentation; I had no search tools here | No for the broker choice, but it may mean a version upgrade |
| Can the current cluster be scaled beyond 9,000 msg/s? | Load test with larger nodes or more queues | Yes: it would raise RabbitMQ's capacity rating |

**Reopen if** the forecast peak approaches the tested limit, publish latency degrades at peak, a replay or multi-consumer need appears, or the radar moves Kafka to Adopt · **Next step:** get the growth forecast and confirm the weights; once the decision is accepted, record it with `create-architectural-decision-record`.
