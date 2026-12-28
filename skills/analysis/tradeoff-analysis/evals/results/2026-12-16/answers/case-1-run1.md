# Trade-off analysis: which message broker should the order pipeline use, Kafka or RabbitMQ?

**Date:** 2026-12-16 · **Depth:** Full, because producers, consumers and operations all get built around the broker, so replacing it later means migrating every one of them · **Cost horizon:** 3 years (assumed)

This is a first pass. I had no repository, load figures or documentation to check, so every product rating below is a working assumption, and the questions that could change the result are in the last table.

## Recommendation

**RabbitMQ, provisionally.** Check first: the throughput ratings and the ops-burden ratings (weight 3 each), then the team's Kafka experience (weight 2).

- **Deciding factors:** RabbitMQ is the lighter system to run, and your team already knows it. Kafka's only lead is throughput, and that lead matters only if your load is beyond what RabbitMQ can carry.
- **Choose differently if:**
  - your measured peak load is beyond RabbitMQ (its throughput drops to Weak) → RabbitMQ 10 / 16, Kafka 6 / 16. Not enough on its own.
  - you can buy Kafka as a managed service and that brings its ops burden to Strong → Kafka 12 / 16, RabbitMQ 13 / 16. Not enough on its own.
  - both of the above hold together → **Kafka**, 12 / 16 against 10 / 16.
  - managed Kafka together with real Kafka production experience on the team (expertise Adequate) → **Kafka**, 14 / 16 against 13 / 16.
- **Outside the scores:**
  - If you have a hard minimum throughput and RabbitMQ fails it in a load test, RabbitMQ is out whatever the scores say.
  - The two products work differently: Kafka keeps a log that consumers can re-read, RabbitMQ is built around queues that hand each message on and remove it. If the pipeline needs to replay order events, that could outweigh the numbers. I have not scored it because you did not ask for it.
  - You stated no preference for either option.
- **Risks:** order volume outgrows RabbitMQ within the horizon. Mitigation: load-test at expected peak plus growth before committing, and keep producers and consumers behind a thin messaging interface so that a later move costs less.

## Options and must-haves

- **Keep current:** not scored. I do not know what the order pipeline runs on today.
- **Kafka** and **RabbitMQ:** both assumed self-managed.

No must-haves. "Can't afford a large ops burden" reads as a priority, not a hard limit, so it is weighted High. "High throughput" has no number yet; if you have a fixed minimum, it becomes a pass/fail gate.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**: throughput and ops burden follow your wording, team expertise at Medium is my proposal). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

No criteria added: the three you stated already separate the options.

| Criterion | Weight | Keep current | Kafka | RabbitMQ |
| --- | --- | --- | --- | --- |
| Throughput | 3 | not scored: current state unknown | Strong · A/L: built for very high sustained volume → 6 | Adequate · A/L: enough for most order volumes, lower ceiling → 3 |
| Ops burden | 3 | not scored | Weak · A/L: more to size, tune and upgrade when self-managed → 0 | Strong · A/L: fewer moving parts to run → 6 |
| Team expertise | 2 | not scored | Weak · A/L: you mentioned no Kafka experience → 0 | Strong · E/M: you said the team knows it → 4 |
| **Score** | | not scored | 6 + 0 + 0 = **6 / 16 (38%)** | 3 + 6 + 4 = **13 / 16 (81%)** |

## Sensitivity

**Provisional.** Margin between the top two: 7 points. Single changes that tie or reverse it: none, because no single change can move the margin by more than 6. Low-confidence ratings sit on criteria carrying 8 of 8 weight points, which is why the recommendation is provisional rather than firm. Only single changes were tested; the two pairs under "Choose differently if" do reverse it.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| What does the order pipeline use today? | Tell me, or point me at the repository | Yes: if it already carries the load, keeping it could win |
| Peak load: messages per second, message size, growth over three years | Your traffic figures, then a load test of RabbitMQ at that peak | Yes: together with managed Kafka it reverses the result, and as a hard minimum it could rule RabbitMQ out |
| Is a managed broker service allowed and budgeted? Managed-service pricing is `[unverified]` | Platform team or procurement; vendor price list | Yes: it lifts Kafka's ops-burden rating, and with one other change Kafka leads |
| Does anyone on the team have Kafka production experience? | Ask the team | Only together with managed Kafka |
| Do consumers need to replay or re-read order events? | Ask the teams that consume the pipeline | Yes: it would become a new criterion, recorded as added after scoring |
| Are the weights right, in particular team expertise at Medium? | Your confirmation | No: moving any one weight a level leaves the margin at 5 or more |

**Reopen if** a load test shows RabbitMQ cannot carry the expected peak, replay becomes a requirement, or a managed Kafka service becomes available to you · **Next step:** give me the peak-load figure and what runs today, and I will re-rate; once you accept the decision, record it as an ADR with `create-architectural-decision-record`.
