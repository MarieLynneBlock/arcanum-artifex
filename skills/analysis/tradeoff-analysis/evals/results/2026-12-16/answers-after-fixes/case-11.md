# Trade-off analysis: should the order pipeline move from RabbitMQ to Kafka to carry its growth over the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because replacing the broker means rewriting `orders-api` and `fulfilment-worker` and a production cut-over, which is costly to reverse · **Cost horizon:** 3 years (assumed)
**Status:** Proposed · **Standards applied:** Tech radar: messaging (architecture board, 2026-09-01)

## Recommendation

**Keep RabbitMQ, provisionally.** Nothing in this repository shows a volume problem yet, and every Kafka rating below is an assumption. Check first: Kafka's throughput for this workload, then its run effort and three-year cost, then team skills.

The criteria I added decide this result; confirm them. You stated only growing volume, and on that criterion alone Kafka leads (6 / 6 against 3 / 6).

- **Deciding factors:**
  - Measured headroom: production peak 2,400 messages per second (2026-11-27) against 9,000 sustained in a load test (2026-10-14), about 3.75 times the peak.
  - The current broker is quiet to run: two broker pages in 12 months, both resolved within 30 minutes.
  - A switch brings a migration cost that staying does not.
- **Choose differently if:**
  - The forecast peak passes 9,000 messages per second within three years (RabbitMQ throughput → Weak) **and** the managed Kafka service is shown to need little run effort from the orders team (Kafka ops burden → Strong) → tie, 10 : 10. The forecast alone is not enough: RabbitMQ 10, Kafka 8.
  - Those two **and** a cost estimate that lifts Kafka's cost to Adequate → Kafka, 12 : 10.
  - With no throughput problem, Kafka needs both cost and ops burden at Strong → Kafka, 14 : 13. Unlikely, since a migration is never free.
- **Outside the scores:** Kafka was suggested before this analysis; it is scored like the other option. If the suggestion rests on a need other than volume (replay, several independent consumers, event streaming), that is a new criterion and not yet scored. If the forecast does exceed the ceiling, add "scale the existing RabbitMQ cluster" as a third option before deciding.
- **Risks:** Growth outruns the 9,000 ceiling unnoticed; mitigate by repeating the load test yearly and alerting on flow control. Support window of RabbitMQ 3.13 `[unverified]`; check the vendor's support timeline, as this affects an upgrade, not the choice of broker.

## Options and must-haves

- **Keep RabbitMQ (current):** RabbitMQ 3.13, three-node cluster with quorum queues, run by the orders team since 2022 (`docs/runbook.md`, reviewed 2026-11-30; `docker-compose.yml`).
- **Switch to Kafka:** most plausibly on the platform team's managed Kafka pilot (`docs/tech-radar.md`, 2026-09-01).

| Must-have | Keep RabbitMQ | Switch to Kafka |
| --- | --- | --- |
| Complies with the tech radar | Pass: Adopt, "default for work queues and service-to-service messaging" | Unknown: Trial, "allowed for new workloads with architecture board sign-off"; this is an existing workload and no sign-off is on file |

## Scoring

Weights High 3 · Medium 2 · Low 1 (Proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep RabbitMQ | Switch to Kafka |
| --- | --- | --- | --- |
| Throughput headroom for growth (stated) | 3 | Adequate · M/M: 9,000 per second measured against a 2,400 peak; confidence lowered because the growth it must cover is not stated → 3 | Strong · A/L: built to scale out by partitioning; not measured for this workload → 6 |
| Ops burden (added: the run effort differs and is measured for one option only) | 2 | Strong · M/H: 2 pages in 12 months, upgrades one day twice a year (runbook, 2026-11-30) → 4 | Adequate · A/L: the pilot may take the run effort, but its on-call cover and service levels are unknown → 2 |
| Total cost over three years, including migration and exit (added: only one option carries a migration) | 2 | Strong · D/M: no migration, run effort known; infrastructure cost not in the repository → 4 | Weak · A/L: producer and consumer rewrite, parallel running, cut-over; pilot charges unknown → 0 |
| Team skills (added: the experience is one-sided) | 1 | Strong · D/M: run by the orders team since 2022 → 2 | Weak · A/L: no Kafka use by the orders team visible in the repository → 0 |
| **Score** | | 3 + 4 + 4 + 2 = **13 / 16 (81%)** | 6 + 2 + 0 + 0 = **8 / 16 (50%)** |
| Stated criteria only | | 3 / 6 | 6 / 6 |

## Sensitivity

**Provisional.** Margin between the two: 5 points. Single changes that tie or reverse it: none. The closest are Kafka's cost moving from Weak to Strong (13 : 12, margin 1) and RabbitMQ's throughput dropping to Weak (10 : 8, margin 2); any one weight moving a level leaves the margin between 3 and 7. Low-confidence ratings sit on criteria carrying 8 of 8 weight points, all of them Kafka's. Only single changes were tested.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Expected peak over three years | Growth forecast from the orders or product team, set against the 9,000 ceiling | Only together with the pilot's run effort: alone 10 : 8 |
| Run effort on the managed Kafka pilot | Ask the platform team who is on call, what service levels apply and whether production workloads are accepted | Only together with the forecast: alone 13 : 10 |
| Three-year cost of each option `[unverified]` | Migration estimate from the orders team; pilot charges from the platform team | Only together with the forecast: alone 13 : 10 at Adequate, 13 : 12 at Strong |
| Added criteria and proposed weights | Confirm or change them | No for any single weight (margin 3 to 7); removing all three added criteria gives Kafka 6 / 6 against 3 / 6 |
| Tech radar sign-off for an existing workload | Ask the architecture board | No: a refusal removes Kafka and the recommendation stands |
| The reason behind the Kafka suggestion | Ask whoever suggested it | Not scored yet: a need beyond volume adds a criterion |

**Reopen if** the forecast or a measured peak approaches 9,000 messages per second, flow control starts in production, the radar moves Kafka to Adopt, or a replay or streaming requirement appears · **Next step:** get the growth forecast; once the decision is accepted, record it with `create-architectural-decision-record`.
