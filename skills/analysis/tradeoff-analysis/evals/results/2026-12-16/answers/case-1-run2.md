# Trade-off analysis: which message broker should the order pipeline use?

**Date:** 2026-12-16 · **Depth:** Full, because a broker sits under every producer and consumer and is costly to replace once orders flow through it · **Cost horizon:** 3 years (assumed)

This is a first pass. I had no repository, documents or measurements to check, so everything I know about the two products is marked as an assumption, and the questions that would settle it are at the end.

## Recommendation

**RabbitMQ leads, but a single change would tie or reverse it.** Settle first: your peak throughput figure, tested against RabbitMQ, and whether a managed service is allowed.

- **Deciding factors:** the team already knows RabbitMQ; self-run Kafka is the heavier system to operate; Kafka's only clear advantage here is throughput headroom.
- **Choose differently if:**
  - a load test shows RabbitMQ cannot carry your peak (throughput Weak) → tie, RabbitMQ 8 / 18, Kafka 8 / 18. If the figure is a hard floor rather than a preference, it becomes a must-have and RabbitMQ is eliminated.
  - you can buy Kafka as a managed service and that takes its ops burden to Strong while RabbitMQ stays self-run → Kafka 14 / 18, RabbitMQ 11 / 18. This holds only if RabbitMQ is not also managed: with both at Strong it is 14 / 18 each, a tie.
- **Outside the scores:** the two differ in kind. Kafka is a retained log that many consumers can re-read; RabbitMQ is a queue with flexible routing and per-message acknowledgement. If the order pipeline is expected to feed analytics or event sourcing later, that pulls towards Kafka more than the Low weight below shows.
- **Risks:** RabbitMQ runs out of headroom as order volume grows. Mitigation: load-test at a multiple of today's peak before committing, and keep producers and consumers behind a thin messaging interface so a later move is cheaper.

## Options and must-haves

- **Keep current:** not scored. I do not know what the order pipeline runs on today.
- **Kafka** and **RabbitMQ**, both assumed self-hosted.

No must-haves were stated. I have treated "can't afford a large ops burden" as a High priority, not a hard limit, and "need high throughput" as a High priority because no figure was given.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput | 3 | Strong · A/L: partitioned log built for high-volume streams → 6 | Adequate · A/L: handles substantial volume, unproven against your peak → 3 |
| Ops burden | 3 | Weak · A/L: more to size, tune and keep on call for → 0 | Adequate · A/L: simpler to run, but clustering at high volume needs care → 3 |
| Team expertise | 2 | Weak · A/L: no Kafka experience mentioned → 0 | Strong · E/M: you say the team knows it → 4 |
| Replay and multiple consumers (added: a log versus a queue is a real difference and hard to retrofit) | 1 | Strong · A/L: events are retained and can be re-read → 2 | Adequate · A/L: possible with streams, not the default model → 1 |
| **Score** | | 6 + 0 + 0 + 2 = **8 / 18 (44%)** | 3 + 3 + 4 + 1 = **11 / 18 (61%)** |
| Stated criteria only | | 6 / 16 | 10 / 16 |

Team expertise is weighted Medium because skills can be built over three years; the added criterion is Low because you did not ask for it. RabbitMQ leads with or without it.

## Sensitivity

**Fragile.** Margin between the top two: 3 points. Single changes that tie or reverse it:

1. RabbitMQ throughput Adequate → Weak: 8 – 8, tie.
2. RabbitMQ ops burden Adequate → Weak: 8 – 8, tie.
3. Kafka ops burden Weak → Adequate: 11 – 11, tie; → Strong: Kafka 14 – 11.
4. Kafka team expertise Weak → Strong: Kafka 12 – 11.

No single weight change does it; the closest is team expertise Medium → Low, which leaves RabbitMQ ahead 9 – 8. Low-confidence ratings sit on criteria carrying 9 of 9 weight points. Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Peak throughput: messages per second, message size, expected growth, and whether it is a hard floor | Take it from current order volumes; load-test RabbitMQ against it | Yes: a failed test ties the scores or eliminates RabbitMQ |
| Self-hosted or managed service? | Ask whoever owns hosting and budget; get quotes. Pricing is `[unverified]` and cost was not scored | Yes: managed Kafka alone reverses it, both managed ties |
| What does the pipeline run on today? | Tell me, or point me at the repository | Yes: adds a baseline and a migration cost |
| Does anyone on the team have production Kafka experience? | Ask the team | Yes, if strong: Kafka 12 – 11 |
| Do you need to replay order events or add independent consumers later? | Ask the product and data owners | Not on its own: at Medium the margin is 2 |
| Are the proposed weights right? | Confirm or correct them | Not through any single one-level change |

**Reopen if** peak volume grows well beyond the tested figure, a managed offering becomes available, or replay becomes a requirement · **Next step:** get the peak throughput figure and load-test RabbitMQ against it; once the decision is accepted, record it with `create-architectural-decision-record`.
