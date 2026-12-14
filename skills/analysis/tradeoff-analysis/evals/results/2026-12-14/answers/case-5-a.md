# Does the RabbitMQ decision still stand?

**Short answer:** It no longer clearly stands. Both changes cut against the reasons RabbitMQ won. Whether the decision actually flips depends on two facts I don't have: how close RabbitMQ is to its limits at 3× volume, and how much of the ops work the managed Kafka service really takes on. There is also a factor last year's matrix didn't need: you are now running RabbitMQ, so moving away from it has a cost.

## Questions I'd normally ask first

1. What are your actual numbers: peak messages per second, message size, and how much headroom does the current cluster have (CPU, memory alarms, queue depth, publisher confirms latency)?
2. What does "managed Kafka" cover? Upgrades, broker scaling, monitoring and on-call, or only provisioning? Who owns topic design, partition counts and consumer lag?
3. How are you using messaging? Is it work queues with per-message acks and routing, or event streams that need replay, retention or many independent consumers?
4. Has the team's Kafka experience changed in the past year?
5. What would a migration involve: how many producers and consumers, and how tightly are they tied to AMQP features such as exchanges, DLX and priorities?

I've made assumptions below and labelled them.

## Re-scoring last year's matrix

Scale: Strong = 3, Adequate = 2, Weak = 1. Weights: High = 3, Medium = 2.

| Criterion (weight) | Kafka | RabbitMQ |
|---|---|---|
| Throughput (3) | 3 → 9 | 2 → 6 |
| Ops burden (3) | 1 → 3 | 3 → 9 |
| Team expertise (2) | 1 → 2 | 3 → 6 |
| **Total** | **14** | **21** |

Last year RabbitMQ won clearly, 21 to 14. Most of that lead came from ops burden (a 6-point swing). Expertise added 4 points. Kafka's throughput advantage was worth only 3 points.

## What the changes do to the scores

**The managed Kafka service mainly changes Kafka's ops burden rating.** That was RabbitMQ's biggest advantage.
- *Assumption:* if the service is genuinely managed (upgrades, scaling, on-call), Kafka moves from Weak to Strong. If it only provisions clusters and you still handle tuning and incidents, it moves to Adequate.

**Tripled volume affects RabbitMQ's throughput rating, and possibly the throughput weight.**
- *Assumption:* if the current cluster was already comfortable, Adequate may still be true. If you are seeing memory alarms, flow control or growing queues, it is now Weak.

**Team expertise in Kafka probably stays Weak.** A managed service removes the broker operations work. It doesn't teach partitioning, consumer groups, offset handling or rebalancing, and that is where teams new to Kafka get caught out.

### Scenarios

| Scenario | Kafka | RabbitMQ | Result |
|---|---|---|---|
| A. Fully managed Kafka (ops Strong), RabbitMQ still Adequate | 20 | 21 | Near tie, RabbitMQ just ahead |
| B. As A, but RabbitMQ throughput now Weak | 20 | 18 | **Flips to Kafka** |
| C. Partly managed Kafka (ops Adequate), RabbitMQ Weak | 17 | 18 | Near tie, RabbitMQ just ahead |
| D. Scenario B plus a new "migration cost" criterion (Medium weight; RabbitMQ Strong, Kafka Weak) | 22 | 24 | RabbitMQ just ahead again |

The decision is now **sensitive to individual ratings**. Last year no single rating change would have reversed it. Now one change does: RabbitMQ throughput going from Adequate to Weak is enough. A matrix this close is a weak basis for a decision. The answer depends on the facts behind the ratings, not on the arithmetic.

## Things the matrix doesn't capture

- **Workload fit matters more than raw throughput.** If you need replay, long retention, event sourcing or many independent consumers reading the same stream, Kafka fits structurally, whatever the scores say. If your workload is task distribution with routing, per-message acknowledgement, retries and dead-lettering, RabbitMQ is the better fit, and Kafka would mean rebuilding those patterns yourself.
- **RabbitMQ has options for growth.** Quorum queues, RabbitMQ Streams (an append-only log with replay) and sharding work across more queues may absorb 3× volume without a platform change. Rule these out before migrating.
- **Migration cost and risk:** dual-running, rewriting clients and changing delivery semantics (ordering per partition, at-least-once with offset commits). This cost didn't exist last year.
- **Dependence on the platform team:** a managed service is only as good as its SLA, capacity planning and support model.

## Recommendation

**Don't reverse the decision yet, and don't treat it as settled either.** Reopen it with a short, time-boxed check:

1. **Measure RabbitMQ headroom** at current peak and at a projected 2× on top of that. This settles the throughput rating.
2. **Get the managed Kafka service's responsibilities in writing:** what the platform team owns and what you own. This settles the ops burden rating.
3. **Classify your workloads** as queue-shaped or stream-shaped. A mixed answer can justify running both: keep RabbitMQ for commands and tasks, and put new high-volume event streams on managed Kafka. That often beats a full migration.
4. **Set explicit triggers** for revisiting, for example "RabbitMQ sustained above 70% of tested capacity" or "a replay or retention requirement appears".

If step 1 shows RabbitMQ under strain and step 2 confirms a properly managed service, the balance moves to Kafka (scenario B). In that case, start with new stream-shaped workloads rather than migrating everything at once.
