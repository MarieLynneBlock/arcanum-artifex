# Trade-off analysis: should the messaging platform stay on RabbitMQ or move to the managed Kafka service?

**Date:** 2026-12-16 · **Depth:** Full, because changing broker means migrating every producer and consumer, which is costly to reverse · **Cost horizon:** 3 years (assumed)

## Recommendation

**Revise: RabbitMQ, provisionally.** Check first: RabbitMQ's throughput at today's volume, and how much operational work the managed Kafka service really takes off your team. Both ratings are my assumptions, and together they carry the result.

The decision still stands on the numbers, but less comfortably: the margin has fallen from 7 points to 4. No single change reverses it. Two changes together do.

- **Deciding factors:**
  - RabbitMQ still earns 10 of its 13 points from ops burden and team expertise, and nothing you told me weakens either.
  - Managed Kafka removes part of Kafka's ops penalty. I moved it one level (Weak to Adequate), not two, because I do not know what the service covers.
  - Tripled volume puts RabbitMQ's Adequate throughput rating in doubt, but you gave me the load, not how RabbitMQ is coping with it, so I kept the rating and lowered its confidence.
- **Choose differently if:**
  - RabbitMQ throughput is Weak at today's volume **and** managed Kafka's ops burden is Strong → Kafka, 12 / 16 (75%) against 10 / 16 (63%). Only together: either one alone leaves RabbitMQ ahead (10 v 9, or 13 v 12).
  - Managed Kafka's ops burden is Strong **and** the team's Kafka expertise is now Adequate → Kafka, 14 / 16 (88%) against 13 / 16 (81%). Only together.
  - RabbitMQ throughput is Weak **and** running RabbitMQ at this volume has pushed its ops burden down to Adequate → Kafka, 9 / 16 (56%) against 7 / 16 (44%). Only together.
- **Outside the scores:** migration effort and cut-over risk fall on Kafka only. They were not among the original criteria, so I have not scored them; they favour staying. You stated no preference.
- **Risks:** staying on a throughput rating nobody has measured at the new volume. Mitigation: check production figures at peak before you confirm (see below).

## Options and must-haves

- **Keep current: RabbitMQ**, in production since last year's decision (source: your message, 2026-12-16).
- **Managed Kafka**, the platform team's new service. This replaces last year's Kafka option, which I take to have been self-run (assumed).

No must-haves stated.

## Re-examination

Original: your summary of last year's decision, in this conversation. I have not seen the original report or ADR, so I treat your summary as the record and class its ratings as expert judgement (yours), medium confidence.

Weights High 3 · Medium 2 · Low 1 (confirmed by you; kept from the original). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| What changed | Criteria affected |
| --- | --- |
| Message volume has tripled | Throughput (RabbitMQ) |
| Platform team offers managed Kafka | Ops burden (Kafka) |

| Criterion | Weight | RabbitMQ then | RabbitMQ now | Kafka then | Managed Kafka now |
| --- | --- | --- | --- | --- | --- |
| Throughput | 3 | Adequate → 3 | Adequate · A/L: rated against a third of today's volume, not measured since → 3 | Strong → 6 | Strong · E/M: unchanged → 6 |
| Ops burden | 3 | Strong → 6 | Strong · E/M: unchanged → 6 | Weak → 0 | Adequate · A/L: platform team runs the brokers; what stays with your team is unknown → 3 |
| Team expertise | 2 | Strong → 4 | Strong · E/M: unchanged → 4 | Weak → 0 | Weak · E/M: nothing new reported → 0 |
| **Score** | | 13 / 16 (81%) | 3 + 6 + 4 = 13 / 16 (81%) | 6 / 16 (38%) | 6 + 3 + 0 = 9 / 16 (56%) |

Margin then: 7 · now: 4

## Sensitivity

**Provisional.** Margin between the top two: 4 points. Single changes that tie or reverse it: none; the largest single change moves the margin by 3. Low-confidence ratings sit on criteria carrying 6 of 8 weight points. Only single changes were tested, and here that matters: any two of items 1 to 4 below, both going Kafka's way, reverse the result.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| 1. RabbitMQ throughput at today's volume (Adequate, assumed) | Production monitoring at peak: publish and consume rates, queue depth, latency, remaining headroom; expected growth | Only together with item 2, 3 or 4. Alone, Weak gives 10 v 9 |
| 2. What the managed Kafka service covers: upgrades, scaling, on-call, monitoring, availability commitment `[unverified]` | Service description from the platform team | Only together with item 1, 3 or 4. Alone, Strong gives 13 v 12 |
| 3. Has RabbitMQ's ops burden grown with volume (still Strong)? | Your on-call and incident records for the past year | Only together with item 1, 2 or 4. Alone, Adequate gives 10 v 9 |
| 4. The team's Kafka expertise today (Weak last year) | Ask the team; check for hires or training since | Only together with item 1, 2 or 3. Alone, Adequate gives 13 v 11 |
| 5. Is managed Kafka becoming the organisation's standard broker? | Ask the platform team or architecture owners | Yes: a mandate is a must-have, and RabbitMQ would be ruled out whatever the scores |
| 6. Managed Kafka quotas against your volume `[unverified]` | Service limits from the platform team | No: a lower Kafka throughput rating widens the margin (13 v 6) |

If your priorities have changed since last year, tell me the new weights and I will show both results.

**Reopen if** RabbitMQ shows throughput incidents or volume grows materially again, the platform team mandates Kafka, or two of items 1 to 4 come back in Kafka's favour · **Next step:** pull RabbitMQ's peak-load figures and get the managed Kafka service description; send me both and I will re-score. Once the outcome is accepted, update the decision record with `create-architectural-decision-record`.
