# Trade-off analysis: Which message broker should the order pipeline use for the next three years?

**Status:** Proposed · **Date:** 2026-12-15 · **Owner:** not provided · **Classification:** Internal
**Depth:** Full, because the broker under an order pipeline is costly to reverse · **Cost horizon:** 3 years (assumed) · **Standards applied:** none provided
**Consulted:** none yet · **Approver:** not provided

**Short answer:** RabbitMQ, provided a load test shows it sustains your peak order rate. I couldn't ask questions first, so gaps are labelled as assumptions and my questions are at the end.

## Options and must-haves

Options: **keep current** (not scored: I don't know what the pipeline uses today), **Kafka**, **RabbitMQ**. Both assumed self-managed.

You stated no fixed limits, so there are no must-have gates yet. How I classified your constraints:

- **"High throughput"**: a matter of degree with no number, so a High-weight criterion. If there is a peak rate the broker *must* sustain, it becomes a must-have.
- **"Can't afford a large ops burden"**: a priority, not a hard limit, so a High-weight criterion. A fixed on-call or headcount ceiling would make it a must-have.

## Scoring

Weights High 3 · Medium 2 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence E expert, A assumed; confidence M/L. Nothing has been measured against your load yet.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput headroom (your stated need) | 3 | Strong · A/L: partitioned log built for high sustained volume → 6 | Adequate · A/L: ample for typical order volumes; headroom at your peak unknown → 3 |
| Ops burden: run effort, upgrades, on-call (your stated priority) | 3 | Weak · A/L: new cluster, partition and retention management, new tooling → 0 | Strong · A/L: familiar runbooks, assuming the team has run it → 6 |
| Team skills and time to value (Medium: training is a one-off cost) | 2 | Weak · A/L: inferred that the team doesn't know it → 0 | Strong · E/M: team knows it (your statement) → 4 |
| Replay and per-order ordering (recovery after a bad consumer release, audit) | 2 | Strong · A/L: retained log, consumers can rewind → 4 | Adequate · A/L: messages leave the queue on ack; replay needs extra design → 2 |
| Infrastructure and exit cost (staff time sits under ops burden) | 2 | Adequate · A/L: new platform to build and later unwind → 2 | Strong · A/L: smaller footprint, known estate → 4 |
| **Score** | | 6+0+0+4+2 = **12 / 24 (50%)** | 3+6+4+2+4 = **19 / 24 (79%)** |

## Sensitivity

**Robust.** Margin D = 19 − 12 = 7.

- Weight changes: rating differences (RabbitMQ − Kafka) are −1, +2, +2, −1, +1, so one weight move shifts D by at most 2.
- Rating changes: every rating is Low or Medium confidence; the largest weight is 3, so one rating move shifts D by at most 3.
- The smallest D after any single change is 4. Only single changes were tested.

## Recommendation

**RabbitMQ.**

- **Deciding factors:** lower ops burden; existing team skills; throughput assumed adequate for order volumes.
- **Choose differently if:**
  - your peak rate is a hard requirement and RabbitMQ fails it in a load test → it fails the must-have, and Kafka wins by elimination;
  - you adopt a **managed** Kafka service (Ops Strong) **and** train the team (Team Adequate): Kafka 6+6+2+4+2 = **20** vs RabbitMQ **19** → Kafka, narrowly and Fragile. This holds only with both changes: managed Kafka alone gives 18 vs 19;
  - managed Kafka **and** replay is weighted High: Kafka 6+6+0+6+2 = **20** vs RabbitMQ 3+6+4+3+4 = **20** → no clear winner.
- **Outside the scores:** if order events will also feed analytics or other services as a long-lived event stream, Kafka's log model fits that better; that is a different decision from "order pipeline" and should be stated before weights are confirmed. No preference was stated beyond team familiarity, which is scored.
- **Risks:** RabbitMQ's ceiling at seasonal peaks → load-test at two to three times projected peak before committing. No built-in replay → keep an outbox or order-event store so orders can be reprocessed.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| What does the pipeline use today (the keep-current baseline)? | You | Yes |
| Peak and average messages per second, and growth over three years; hard limit or aim? | You | Yes |
| Self-managed or managed service? Managed Kafka/RabbitMQ pricing and SLAs `[unverified]` | Platform team | Yes |
| Must orders be replayable, or consumed by other systems? | Product/architecture | Yes |
| Are the proposed weights right? | Decision owner | Yes |
| Organisation standards: tech radar, approved vendors, data residency | Architecture | Yes |
| Decision owner and approver | You | No |

**Review by** 2027-03-15 · **Reopen if** the load test fails, a managed Kafka option becomes available or mandated, or replay becomes a requirement · **Next step:** confirm the weights, run the RabbitMQ load test, then record the decision with `create-architectural-decision-record`.
