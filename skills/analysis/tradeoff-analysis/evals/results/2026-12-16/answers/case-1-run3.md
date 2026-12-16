# Trade-off analysis: which message broker should the order pipeline use?

**Date:** 2026-12-16 · **Depth:** Full, because a broker is costly to replace once producers and consumers are built on it · **Cost horizon:** 3 years (assumed)

## Recommendation

**RabbitMQ leads, but one change would tie it: a managed Kafka service that takes the running off your team.** Settle first: your peak throughput target, and whether a managed service is an option for you.

This is a first pass, not a settled answer. I had no repository or documentation to check, so every product rating below is my working assumption.

- **Deciding factors:** ops burden (RabbitMQ 6 points, Kafka 0) and team expertise (4 against 0). Kafka's throughput advantage (6 against 3) does not make up for them.
- **Choose differently if:**
  - a managed Kafka service is available to you (Kafka ops burden Weak → Strong) → a tie, 14 – 14. Kafka wins only if a second condition also holds: RabbitMQ falls short of your throughput target in a test (Kafka 14, RabbitMQ 11), or several consumers need to replay order events, raising that weight to Medium (Kafka 16 / 20, RabbitMQ 15 / 20).
  - RabbitMQ proves heavy to run at your load (ops burden Strong → Weak) → a tie, 8 – 8.
- **Outside the scores:** "high throughput" has no number yet. If a load test shows RabbitMQ cannot reach your peak, throughput becomes a pass/fail requirement and RabbitMQ is out whatever it scores. You stated no preference for either option.
- **Risks:** order volume outgrows RabbitMQ → load-test at peak with headroom before committing, and keep publishing and consuming behind a thin interface so that a later move costs less.

## Options and must-haves

- **Kafka** and **RabbitMQ**, both assumed to be run by your own team.
- **Keep current:** not scored. I do not know what the order pipeline runs on today, and I will not guess its ratings.

No must-haves apply: you stated no hard limit. I read "can't afford a large ops burden" as a priority and weighted it High. If it is a fixed ceiling (for example an on-call budget), tell me the threshold and it becomes a pass/fail gate.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput | 3: you said "need" | Strong · A/L: a partitioned log built for sustained high volume → 6 | Adequate · A/L: enough for many order pipelines, lower ceiling → 3 |
| Ops burden | 3: you cannot afford a large one | Weak · A/L: more to size, tune and upgrade when self-run → 0 | Strong · A/L: a smaller system to run → 6 |
| Team expertise | 2: lowers delivery risk, but skills can be learned | Weak · A/L: no Kafka experience mentioned → 0 | Strong · E/M: you say the team knows it → 4 |
| Replay of order events (added: the two differ here, and it matters if other systems will read the order stream later) | 1: you did not ask for it | Strong · A/L: messages are kept and can be re-read → 2 | Adequate · A/L: possible, but not its default way of working → 1 |
| **Score** | | 6 + 0 + 0 + 2 = **8 / 18 (44%)** | 3 + 6 + 4 + 1 = **14 / 18 (78%)** |
| Stated criteria only | | 6 / 16 | 13 / 16 |

The criterion I added does not decide the result: RabbitMQ leads with or without it.

## Sensitivity

**Fragile.** Margin between the two: 6 points. Single changes that tie it:

- Kafka's ops burden rating moving from Weak to Strong: 14 – 14.
- RabbitMQ's ops burden rating moving from Strong to Weak: 8 – 8.

Both ratings are assumptions, which is why they are allowed to move that far. No single change puts Kafka ahead, and no single weight change ties the result (the closest leave a margin of 4). Low-confidence ratings sit on criteria carrying 9 of 9 weight points. Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Peak throughput target: messages per second, message size, growth over three years | You state it; then load-test RabbitMQ at that load | Yes: if RabbitMQ cannot reach it, RabbitMQ is out |
| Is a managed broker service allowed and affordable? Pricing not checked | Ask your platform or procurement team | Yes: managed Kafka ties the score at 14 – 14 |
| What runs the pipeline today, and does the team run RabbitMQ in production or only build against it? | You tell me | Yes: it would replace my assumed ops burden rating with real evidence, and lets me score "keep current" |
| Does anyone on the team have Kafka experience? | Ask the team | No, not alone: Kafka reaches at most 12 against 14 |
| Will several systems need to replay order events? | Ask the downstream teams | No, not alone: at Medium weight RabbitMQ still leads 15 to 10 of 20 |
| Weights are my proposal | You confirm or correct them | No, not alone: the smallest margin after one change is 4 |
| All product ratings come from my general knowledge, not from documentation checked today | Check the official documentation, or run a short proof of concept | Yes: see Sensitivity |

**Reopen if** your throughput target exceeds what RabbitMQ sustains in a test, a managed Kafka service becomes available, or other teams need to replay order events · **Next step:** give me the peak throughput target and say whether a managed service is on the table; I will rescore. Once you accept a decision, record it as an architecture decision record (the `create-architectural-decision-record` skill does this).
