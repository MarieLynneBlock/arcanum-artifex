# Trade-off analysis: stay on RabbitMQ or move to the managed Kafka service?

**Status:** Proposed · **Date:** 2026-12-15 · **Owner:** [TODO] · **Classification:** Internal
**Depth:** Full, because changing brokers is costly to reverse · **Cost horizon:** [TODO] · **Standards applied:** none provided

## Re-examination

Original: the weights and ratings you quoted. I have not seen last year's report or ADR, so its evidence and any must-haves are unchecked. · **Verdict: Revise**

| What changed | Criteria affected |
| --- | --- |
| Message volume has tripled | Throughput: RabbitMQ re-checked; Kafka stays Strong |
| Platform team offers managed Kafka | Ops burden (Kafka) re-rated; team expertise (Kafka) checked, unchanged |

Weights kept as you set them: throughput High (3), ops burden High (3), team expertise Medium (2). Maximum = 2 × 8 = 16. New ratings are A/L (assumed, low confidence), because nothing measured supports them yet.

| Criterion | Weight | Kafka then | Kafka now | RabbitMQ then | RabbitMQ now |
| --- | --- | --- | --- | --- | --- |
| Throughput | 3 | Strong → 6 | Strong → 6 (more volume only plays to it) | Adequate → 3 | Adequate · A/L: assumed still coping at 3×; no load data → 3 |
| Ops burden | 3 | Weak → 0 | Adequate · A/L: no brokers to run, but topic and partition design, consumer-lag monitoring, client tuning and dependence on the platform team remain → 3 | Strong → 6 | Strong → 6 (nothing new) |
| Team expertise | 2 | Weak → 0 | Weak · A/L: a managed service does not teach partitioning, offsets or consumer groups → 0 | Strong → 4 | Strong → 4 |
| **Score** | | **6 / 16 (38%)** | 6 + 3 + 0 = **9 / 16 (56%)** | **13 / 16 (81%)** | 3 + 6 + 4 = **13 / 16 (81%)** |

Margin then: 7 · now: 4

## Options and must-haves

Keep current (RabbitMQ) and managed Kafka. No must-haves were supplied, so none are gated.

## Sensitivity

**Robust, but only just.** Margin 4. Single changes that narrow it:

- Kafka ops burden Adequate → Strong (fully hands-off service): margin 1
- RabbitMQ throughput Adequate → Weak (cannot keep up at 3×): margin 1
- Kafka expertise Weak → Adequate: margin 2
- Expertise weight Medium → Low: margin 2; ops burden weight High → Medium: margin 3

No single change ties or reverses it. But the three ratings that drive it are all assumptions, and **two changes together do flip it** (see below). Only single changes were tested.

## Recommendation

**Stay on RabbitMQ for now.** The decision still stands, but less firmly: update the record with the new scores and conditions.

- **Deciding factors:** RabbitMQ still wins on ops burden and team expertise. Managed Kafka narrows the ops gap but does nothing for the expertise gap.
- **Choose differently if** (each needs two changes together):
  - RabbitMQ throughput turns out Weak **and** the managed service makes Kafka's ops burden Strong: Kafka 6 + 6 + 0 = **12**, RabbitMQ 0 + 6 + 4 = **10** → Kafka.
  - RabbitMQ throughput turns out Weak **and** the team's Kafka expertise reaches Adequate (ops burden stays Adequate): Kafka 6 + 3 + 2 = **11**, RabbitMQ **10** → Kafka.
  - Kafka ops burden becomes Strong **and** expertise reaches Adequate, even if RabbitMQ copes: Kafka 6 + 6 + 2 = **14**, RabbitMQ **13** → Kafka.
- **Outside the scores:** migration cost. Last year's criteria had no cost criterion because nothing was built yet. Moving now means reworking producers and consumers, running both in parallel and a risky cut-over, all of which favours staying. Adding cost would be a change of priorities and needs a fresh analysis, not just re-rating. Against that, if volume keeps growing, RabbitMQ's throughput rating will keep coming under pressure over the horizon.
- **Risks:** RabbitMQ may hit its limits without much warning. Mitigation: load-test now at current and projected volume, and add alerts on queue depth and publish latency.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| Does RabbitMQ handle today's 3× volume with headroom? Measure queue depth, publish latency, CPU and memory, and any flow control. | [TODO] | Yes: the most decisive item |
| What does the managed Kafka service cover: upgrades, scaling, monitoring, on-call, schema registry? SLA and internal cost `[unverified]` | Platform team | Yes |
| Has anyone on the team gained Kafka experience since last year? Will the platform team help with onboarding? | [TODO] | Yes |
| Is there now a hard throughput or latency target? If so, it becomes a must-have, and RabbitMQ is Unknown until measured. | [TODO] | Yes |
| What volume growth is expected over the cost horizon? | [TODO] | Yes |
| Last year's must-haves and evidence (original report or ADR) | [TODO] | Possibly |

**Review by** [TODO: after the load test] · **Reopen if** the load test rates RabbitMQ Weak, the platform team commits to a fully managed Kafka service including on-call, or volume grows again · **Next step:** run the load test, then update the decision record with `create-architectural-decision-record`.
