# Order pipeline runbook

Last reviewed: 2026-11-30 by the orders team.

## Broker

- RabbitMQ 3.13, three-node cluster with quorum queues, run by the orders team since 2022.
- Producers: `orders-api`. Consumers: `fulfilment-worker`.

## Load

| Measurement | Value | Date |
| --- | --- | --- |
| Peak in production (Black Friday) | 2,400 messages per second, publish p99 38 ms | 2026-11-27 |
| Load test, sustained before flow control started | 9,000 messages per second | 2026-10-14 |

## On-call

- Broker-related pages in the last 12 months: 2 (both disk alarms, resolved within 30 minutes).
- Upgrade effort: about one day per minor version, done twice a year.
