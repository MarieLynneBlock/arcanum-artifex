# Trade-off analysis: Which message broker should the order pipeline use for the next three years?

**Status:** Proposed · **Date:** 2026-12-14 · **Owner:** [TODO] · **Classification:** Internal (assumed; no pricing included)
**Depth:** Full, because a broker under an order pipeline is costly to reverse · **Cost horizon:** 3 years (assumed) · **Standards applied:** none provided
**Consulted:** none yet · **Approver:** [TODO]

## Questions I would normally ask first

1. What does "high throughput" mean in numbers: peak messages/second, message size, growth over 3 years?
2. What runs today? If it's already RabbitMQ, then "RabbitMQ" below is the **keep current** baseline.
3. Do you need replay, i.e. several independent consumers reading the same order history, or reprocessing after a bug?
4. Is a managed (cloud) broker allowed? Any approved-vendor or data-residency rules?
5. Who owns the decision, and who approves it?

**Assumptions used here:** the peak throughput figure is unknown, RabbitMQ is the current broker or the team's default choice, managed services are allowed, and the horizon is 3 years.

## Options and must-haves

| Must-have | RabbitMQ (self-run, = keep current) | Kafka (self-run) | Managed Kafka service |
| --- | --- | --- | --- |
| Durable delivery, no lost orders | Pass (with quorum queues and publisher confirms; assumed) | Pass (with replication and acks=all; assumed) | Pass (assumed) |
| Handles the expected peak load | **Unknown**: no figure given | **Unknown** | **Unknown** |

None eliminated. Throughput stays as an open question.

## Scoring

Weights: High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Throughput and ops burden are High because you named them. Team skills is Medium because it matters but can be trained. Ratings: Strong 2 · Adequate 1 · Weak 0. Evidence code A = assumed and confidence L = low. Every rating is A/L because I have no benchmarks from your organisation.

| Criterion | W | RabbitMQ | Kafka (self-run) | Managed Kafka |
| --- | --- | --- | --- | --- |
| Throughput headroom at peak | 3 | Adequate · A/L: fine for many pipelines; limit vs. your peak unknown | Strong · A/L: built for very high sustained volume | Strong · A/L: same engine |
| Ops burden (run, upgrade, on-call) | 3 | Strong · A/L: team already runs/knows it | Weak · A/L: brokers, partitions, rebalancing, upgrades, new skills | Adequate · A/L: provider runs the brokers; you still own topics, partitions and consumer lag |
| Team skills | 2 | Strong · A/L: stated | Weak · A/L: new model (offsets, partitions) | Weak · A/L: same client-side learning curve |
| Ordering and replay for orders | 2 | Adequate · A/L: per-queue ordering; replay needs extra design | Strong · A/L: per-key ordering, retained log | Strong · A/L: same |
| Total cost over 3 years incl. exit | 2 | Strong · A/L: no new skills or infrastructure | Weak · A/L: staff time and possibly hiring | Adequate · A/L: service fees `[unverified]`, less staff time |
| Ecosystem and integrations | 1 | Adequate · A/L | Strong · A/L: connectors, stream processing | Strong · A/L |
| **Score** (max 26) | | 3+6+4+2+4+1 = **20 / 26 (77%)** | 6+0+0+4+0+2 = **12 / 26 (46%)** | 6+3+0+4+2+2 = **17 / 26 (65%)** |

## Sensitivity

**Fragile.** RabbitMQ leads managed Kafka by D = 20 − 17 = **3**.

- **Weight changes:** the largest single shift is 2 (team skills Medium→Low), which leaves D = 1. No weight change flips the result.
- **Rating changes:** any one of these brings D to **0 (a tie)**:
  - RabbitMQ throughput drops Adequate→Weak (it can't meet your peak)
  - RabbitMQ ops burden drops Strong→Adequate
  - Managed Kafka ops burden rises Adequate→Strong

All three are Low-confidence ratings on High-weight criteria. Only single changes were tested.

Self-managed Kafka comes last by a wide margin, and that holds under any single change.

## Recommendation

**No clear winner between RabbitMQ and managed Kafka.** RabbitMQ is the provisional favourite. **Self-managed Kafka is not recommended** given your ops constraint.

- **Deciding factors:** (1) your team already knows RabbitMQ, which keeps ops and cost low; (2) whether RabbitMQ actually meets your peak throughput; (3) how much running work a managed Kafka service really takes off you.
- **What settles it:** a short load test of RabbitMQ (quorum queues, realistic message size, persistence on) at 2–3× your projected 3-year peak.
- **Choose differently if:**
  - RabbitMQ can't hold the target peak with headroom → **managed Kafka**
  - you need replay or many independent consumers of the order stream → **managed Kafka**
  - managed services aren't allowed and RabbitMQ is too slow → revisit, with a dedicated plan to staff self-run Kafka
- **Outside the scores:** you said you prefer low ops and RabbitMQ familiarity. I recorded that preference and scored all options on the same terms.
- **Risks:**
  - *RabbitMQ:* throughput ceiling and replay gaps. Mitigate with the load test and an outbox or event store if you need replay.
  - *Managed Kafka:* the learning curve and vendor lock-in. Mitigate with a training budget and a thin producer/consumer abstraction.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| Peak throughput target and 3-year growth | [TODO] | **Yes** |
| RabbitMQ measured throughput in your setup | [TODO] | **Yes** |
| Managed Kafka pricing, SLA, region availability `[unverified]` | [TODO] | Yes |
| Replay / multi-consumer requirement | [TODO] | Yes |
| Managed services permitted by policy | [TODO] | Yes |
| Confirmation of the proposed weights | Decision owner | Possibly |

**Review by** [TODO, e.g. after the load test] · **Reopen if** throughput targets rise, replay becomes a requirement, or the team changes · **Next step:** confirm the weights, run the load test, re-score, then record the decision as an ADR with `create-architectural-decision-record` once it is accepted.
