# Kafka vs RabbitMQ for the order pipeline

## Short answer

**Start with RabbitMQ (quorum queues, and RabbitMQ Streams if you need replay), unless your real throughput target or replay needs clearly exceed what it handles well.** If they do, choose **managed** Kafka, not self-hosted Kafka.

Two of your three constraints point to RabbitMQ: the team already knows it, and you need a low ops burden. "High throughput" is the only one that might point to Kafka, and it is also the vaguest. So the decision depends on what "high" means in numbers.

## Questions I would normally ask first

1. **What is "high throughput" in numbers?** Peak and sustained messages per second, and average message size.
2. **Do you need replay?** For example, reprocessing past orders, adding new consumers that read history, or feeding analytics or event sourcing.
3. **How many independent consumers read the same order events?** Fulfilment, billing, notifications, analytics and so on.
4. **What are your ordering needs?** Ordering per order or per customer, or ordering across everything?
5. **Can you use a managed service?** For example Amazon MQ or CloudAMQP for RabbitMQ, or Confluent Cloud, Amazon MSK or Aiven for Kafka.
6. **What delivery guarantees do you need?** At-least-once with idempotent consumers, or something stronger?

## Assumptions (because I can't ask)

- **A1:** Peak load is in the low tens of thousands of orders per second or less. That is already a very large order volume for most businesses.
- **A2:** Order events mainly go to a few downstream services. Long-term replay is nice to have, not essential.
- **A3:** You can use a managed offering, or you have a small ops team at best.

## How the options compare

| Criterion | RabbitMQ | Kafka |
|---|---|---|
| **Throughput** | Tens of thousands of msgs/s per cluster with quorum queues. Higher with Streams and sharding across queues. | Hundreds of thousands to millions of msgs/s. Scales almost linearly with partitions. |
| **Team familiarity** | High, which is a strong advantage | Low. You need to learn partitions, consumer groups, offsets, rebalancing and retention tuning. |
| **Ops burden (self-hosted)** | Moderate. Watch queue depth, memory alarms and quorum queue sizing. | Higher. Partition planning, broker storage, rebalancing, upgrades. KRaft (no ZooKeeper since Kafka 4.0) makes this easier but it is still more work. |
| **Ops burden (managed)** | Low | Low to moderate, but managed Kafka usually costs more. |
| **Routing** | Rich: exchanges, topic and header routing, dead-letter exchanges, per-message TTL | Basic: topics and partitions. Routing logic lives in consumers or stream processors. |
| **Replay / retention** | Classic and quorum queues delete messages once consumed. **Streams** add a retained, replayable log. | Built in. This is its main strength. |
| **Ordering** | Per queue. Weaker with competing consumers. | Per partition, keyed by order ID. A good fit for orders. |
| **Per-message work (retries, DLQ)** | Natural fit: acks, nacks, dead-lettering | You build it yourself with retry topics and DLQ conventions. |

## Recommendation

**If A1 to A3 hold, use RabbitMQ.**

- Use **quorum queues** for durability and replication. Don't use classic mirrored queues, which are deprecated and removed in RabbitMQ 4.x.
- Use **publisher confirms** and **consumer acks**, and make consumers idempotent, keyed on order ID.
- Use **dead-letter exchanges** for failed orders.
- If you later need replay or many readers of the same event stream, add **RabbitMQ Streams** before switching platforms. It gives you a Kafka-like log on a system your team already runs.
- Run it **managed** if you can, to keep ops work low.

**Switch to Kafka (managed) if any of these are true:**

- Sustained throughput is well above what a modest RabbitMQ cluster handles, roughly 50k to 100k+ msgs/s, and growing.
- Order events are becoming a **company-wide event backbone**, with many teams reading the same data, change data capture (CDC), stream processing or analytics.
- Replay over days or weeks, and event sourcing, are core requirements, not nice-to-haves.

If you pick Kafka, **don't self-host it** given your ops limits. Budget time for the team to learn it. Partition key choice, consumer rebalancing and exactly-once settings are the usual places teams get caught out.

## Risks to watch

- **RabbitMQ:** It slows down when queues grow very long (consumers falling behind), so watch queue depth and set alerts. Scaling past one cluster takes deliberate sharding.
- **Kafka:** Unfamiliarity is a correctness risk, not just a speed risk. Offset mistakes can drop or duplicate orders. Costs can grow through retention and partition count.

## Next step

**Benchmark it.** Load-test RabbitMQ with quorum queues on your expected peak load, at two to three times that load, and with your real message sizes. If it holds with headroom, the decision is made. If it doesn't, you have hard evidence for moving to managed Kafka.
