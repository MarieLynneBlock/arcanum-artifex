# Trade-off analysis: should we stay on RabbitMQ or move to Kafka on the platform team's managed service?

**Date:** 2026-12-16 · **Depth:** Full, because replacing a production message broker is costly to reverse · **Cost horizon:** not set; cost was not one of the original criteria

## Recommendation

**Revise: RabbitMQ, provisionally.** It still leads, 13 to 9, but the margin has shrunk from 7 points to 4 and now rests on two assumptions. Check first: whether RabbitMQ still copes at three times the volume, and what the managed Kafka service actually takes off your team.

- **Deciding factors:** RabbitMQ keeps its lead on ops burden and team expertise. The managed service removes part of Kafka's biggest weakness, not all of it. Nothing you told me changes the expertise gap.
- **Choose differently if:** any **two** of these three hold together. None of them is enough alone.
  - RabbitMQ's throughput is Weak at today's volume: alone, RabbitMQ 10, Kafka 9.
  - The managed service brings Kafka's ops burden to Strong: alone, RabbitMQ 13, Kafka 12.
  - The team's Kafka expertise has reached Adequate: alone, RabbitMQ 13, Kafka 11.
  - First and second together → Kafka, 12 to 10. First and third → Kafka, 11 to 10. Second and third → Kafka, 14 to 13.
- **Outside the scores:**
  - If RabbitMQ is already dropping messages or building backlogs it cannot clear, capacity stops being a matter of degree. Kafka then wins whatever the scores say.
  - Migration effort was not one of the original criteria, and you now have a year of production on RabbitMQ. That favours staying and the scores do not count it.
- **Risks:** staying on RabbitMQ while volume keeps climbing could force a migration under pressure later. Mitigation: measure the headroom now and agree the volume at which you reopen this.

## Options and must-haves

- **Keep current:** RabbitMQ.
- **Alternative:** Kafka on the platform team's managed service. Self-run Kafka stays as originally scored, 6 / 16, and is not considered further.

You stated no must-haves and the organisation settings define none, so both options go through.

## Re-examination

Original: last year's decision as you restated it in your message. I had no report or ADR to check it against, so its ratings count as your judgement (expert, medium confidence).

| What changed | Criteria affected |
| --- | --- |
| Message volume has tripled | Throughput: RabbitMQ's Adequate was judged at a third of today's load, so it is now an assumption |
| The platform team offers managed Kafka | Ops burden for Kafka |

Weights High 3 · Medium 2 · Low 1 (as you stated them, unchanged from the original). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | RabbitMQ then | RabbitMQ now | Kafka then | Kafka now |
| --- | --- | --- | --- | --- | --- |
| Throughput | 3 | Adequate → 3 | Adequate · A/L: no measurement at today's volume → 3 | Strong → 6 | Strong · E/M: more volume does not lower it → 6 |
| Ops burden | 3 | Strong → 6 | Strong · E/M: unchanged → 6 | Weak → 0 | Adequate · A/L: the platform team runs the cluster; I assume topic design, client tuning and consumer lag stay with you → 3 |
| Team expertise | 2 | Strong → 4 | Strong · E/M: unchanged → 4 | Weak → 0 | Weak · E/M: a managed service does not teach the client model → 0 |
| **Score** | | 3 + 6 + 4 = 13 / 16 (81%) | 3 + 6 + 4 = 13 / 16 (81%) | 6 + 0 + 0 = 6 / 16 (38%) | 6 + 3 + 0 = 9 / 16 (56%) |

Margin then: 7 · now: 4

## Sensitivity

**Provisional.** Margin between the top two: 4 points. Single changes that tie or reverse it: none. The largest single moves each take 3 points off the margin and leave RabbitMQ ahead by 1:

- RabbitMQ throughput falls to Weak.
- RabbitMQ ops burden falls to Adequate.
- Kafka ops burden rises to Strong.

No one-level weight change moves the margin by more than 2.

Low-confidence ratings sit on criteria carrying 6 of 8 weight points (throughput and ops burden), which is why the result is provisional and not robust. Only single changes were tested; as shown above, two together do flip it.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| RabbitMQ's headroom at today's volume | Compare peak publish and consume rates, queue depth and broker resource use over the last quarter with a load test at the volume you expect in 12 to 24 months | Yes: with either Kafka item below, it flips the result |
| What the managed Kafka service covers `[unverified]`: on-call, upgrades, capacity, quotas, availability commitment, what stays with your team | Ask the platform team for the service description and talk to a team already using it | Yes: Strong on ops burden narrows the lead to 1, and with one other change it flips |
| Has the team's Kafka expertise grown since last year? | Ask the team; count people who have run Kafka clients in production | Yes: in combination with either item above |
| Is volume expected to keep growing? | Product or capacity forecast | Yes: it decides how much headroom RabbitMQ needs |
| Has running RabbitMQ become harder since volume tripled? | Incident and paging history for the past year | Yes: Adequate on ops burden narrows the lead to 1 |

**Reopen if** two of the three conditions above turn out to hold, RabbitMQ has a capacity incident, or the volume forecast rises again · **Next step:** measure RabbitMQ's headroom, then get the managed service's scope from the platform team. Once you accept the outcome, update the decision record with `create-architectural-decision-record`.
