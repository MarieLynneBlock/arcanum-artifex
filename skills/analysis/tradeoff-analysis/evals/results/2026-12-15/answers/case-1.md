# Trade-off analysis: Which message broker should the order pipeline use for the next three years?

**Status:** Proposed · **Date:** 2026-12-15 · **Owner:** [TODO] · **Classification:** Internal (no pricing or contract terms)
**Depth:** Full, because a broker under an order pipeline is costly to reverse (producers, consumers and delivery semantics get built around it) · **Cost horizon:** 3 years (assumed) · **Standards applied:** none provided
**Consulted:** you (request only) · **Approver:** [TODO]

Gaps are labelled as assumptions; the questions that could change the answer are at the end.

## Options and must-haves

| Must-have | Keep current | Kafka (self-hosted) | RabbitMQ (self-hosted) |
| --- | --- | --- | --- |
| Sustains peak order rate | Unknown | Unknown | Unknown |
| No lost orders (persistent, replicated) | Unknown | Pass (assumed) | Pass (assumed) |

Eliminated: none. **Keep current** is not scored: you didn't say what the pipeline uses today. "High throughput" has no number yet, so that gate is Unknown for both.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**: please confirm or change them). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence E expert, A assumed; confidence M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput headroom above the gate | 3 (you named it) | Strong · A/L: partitioned log built for high volume | Adequate · A/L: headroom at your peak unproven |
| Ops burden (run effort, upgrades, on-call) | 3 (you named it as a hard limit) | Weak · A/L: partitions, rebalancing, retention; no in-house experience | Strong · A/L: team already knows how to run it |
| Team skills | 2 | Weak · E/M: your statement | Strong · E/M: your statement |
| 3-year cost incl. exit (infra, training; run effort counted above) | 2 | Adequate · A/L: larger cluster plus training | Strong · A/L: no training |
| Replay and reprocessing of order events | 1 | Strong · A/L: retained log | Adequate · A/L: queues delete on ack; stream support `[unverified]` |
| **Score** | | 3×2 + 3×0 + 2×0 + 2×1 + 1×2 = **10 / 22 (45%)** | 3×1 + 3×2 + 2×2 + 2×2 + 1×1 = **18 / 22 (82%)** |

## Sensitivity

**Robust.** RabbitMQ leads by D = 8.

- Weight changes: rating differences (RabbitMQ − Kafka) are −1, +2, +2, +1, −1, so the largest single change to D is 2.
- Rating changes: the largest weight is 3, so the largest single change to D is 3.
- No single change ties or reverses it; only single changes were tested. Most ratings are Assumed/Low, so this means robust to one wrong assumption at a time, not strong evidence.

## Recommendation

**RabbitMQ**, provided it passes the throughput gate in a load test at your real peak.

- **Deciding factors:** ops burden is a hard limit; the team knows RabbitMQ; Kafka's throughput edge only matters if RabbitMQ can't carry your load.
- **Choose differently if:**
  - **The load test shows RabbitMQ can't sustain your peak** → it fails the must-have and Kafka wins by elimination. This is the most likely way the answer flips.
  - **You use a managed Kafka service (ops burden Strong)** → 16 vs 18. On its own this still isn't enough.
  - **Managed Kafka plus trained team (skills Adequate)** → 18 vs 18, a tie and no clear winner. Both have to hold.
  - **Managed Kafka, and RabbitMQ only scrapes through the load test (throughput Weak)** → Kafka 16 vs RabbitMQ 15, so Kafka wins. Both have to hold.
- **Outside the scores:** your team's RabbitMQ familiarity is recorded and scored like any other criterion. If order events must also feed analytics or other consumers that replay history, Kafka's case strengthens beyond replay's Low weight.
- **Risks:** RabbitMQ at high volume depends on design (replicated queue type, prefetch, spreading load across queues). Mitigation: load-test with production-shaped messages and failure injection before committing.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| Peak and sustained orders per second, message size, expected growth over 3 years | [TODO] | Yes. It decides the throughput gate |
| What the pipeline uses today, and whether RabbitMQ already runs in production | [TODO] | Yes. It sets the baseline and the real ops cost |
| Is a managed broker service allowed (cloud, approved vendors)? Pricing `[unverified]` | [TODO] | Yes. Combined with other changes it can flip the result to Kafka |
| Do you need event replay, audit history or several independent consumers? | [TODO] | Yes, if replay rises to High weight together with another change |
| Decision owner, approver, tech radar or approved-vendor list | [TODO] | Possibly, if a standard mandates one broker |

**Review by** 2027-03-15 · **Reopen if** the load test fails, order volume forecasts change materially, or a managed service becomes an option · **Next step:** run the load test; once accepted, record the decision with `create-architectural-decision-record`.
