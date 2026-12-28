# Trade-off analysis: Kafka or RabbitMQ for the order pipeline

**Date:** 2026-12-16 · **Depth:** Full, because the message broker sits under the order pipeline and is costly to replace · **Cost horizon:** not stated; assumed 3 years, to confirm

*No workspace or source documents were available, so every product fact below comes from memory and is marked Assumed. Nothing here is checked against vendor documentation.*

## Recommendation

**RabbitMQ, provisionally.** Check first: the throughput ratings and the ops-burden ratings, both Assumed. These are the two heaviest criteria (3 points each).

- **Deciding factors:**
  1. Ops burden, which you have stated as a hard constraint, favours RabbitMQ on the assumed model of a self-hosted cluster.
  2. Team expertise: your team already knows RabbitMQ, and no Kafka experience has been stated.
  3. Throughput is the one criterion where Kafka leads. It is also the one that most needs measuring.
- **Choose differently if:** all three of these hold together, not one alone: (a) measured peak load shows RabbitMQ cannot keep up (rated Weak, 0); (b) Kafka runs as a managed service the team can operate (rated Adequate on ops burden, 3); (c) the team has or gains Kafka skills (rated Adequate, 1). Kafka then scores 6 + 3 + 2 = 11 and RabbitMQ 0 + 6 + 4 = 10, so Kafka leads. Any one change alone leaves RabbitMQ ahead.
- **Outside the scores:** if the pipeline needs long event retention, replay of history, or several independent consumers reading the same stream, Kafka's model fits better. That is a qualitative factor that could outweigh the scores. You have stated no preference beyond the constraints above.
- **Risks:** the ratings are unmeasured. A proof of concept at expected peak load on both brokers would turn the throughput rating into Measured evidence with High confidence, and would settle the question.

## Options and must-haves

| Must-have | Keep current | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| None stated (the organisation file has no mandatory must-haves filled in) | n/a | n/a | n/a |

Keep current is not scored because the current state of the order pipeline is unknown. Please confirm whether a broker already exists there. Eliminated: none.

## Scoring

Weights High 3 · Medium 2 · Low 1 (*Proposed, not confirmed*: throughput and ops burden are High from your wording; team expertise at Medium is my proposal). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Kafka | RabbitMQ |
| --- | --- | --- | --- |
| Throughput (high volume) | 3 | Strong · A/L: built for high-volume streams (memory, unverified) → 6 | Adequate · A/L: plausible at your load, unmeasured → 3 |
| Ops burden | 3 | Weak · A/L: self-hosted cluster assumed → 0 | Strong · A/L: lighter run model assumed → 6 |
| Team expertise | 2 | Weak · A/L: no Kafka experience stated → 0 | Strong · E/M: you state the team knows RabbitMQ → 4 |
| **Score** | | **6 / 16 (38%)** | **13 / 16 (81%)** |

Keep current is not scored (current state unknown). All three criteria come from your message, so no criteria were added and no stated-only score is needed.

## Sensitivity

**Provisional.** Margin D = 13 − 6 = 7. No single change can tie or reverse the result: the largest possible single change is a Low-confidence rating moving two levels on a High-weight criterion, worth 6 points, which leaves D = 1. Low-confidence ratings sit on all three criteria, which carry 8 of 8 weight points, so the verdict is Provisional rather than Robust. Only single changes were tested; two together can flip the result, as the Kafka case above shows.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Peak message rate, ordering and replay needs | Load figures from the order flow; a proof of concept at peak on both brokers | Yes: throughput is Kafka's lead and is unmeasured |
| Whether a broker already exists (keep-current baseline) | Architecture docs or the team | Yes, if the current state scores best |
| Team experience with Kafka | Ask the team | Yes: it drives the Kafka team rating |
| Operating model: self-hosted or managed, and which cloud | Platform team; approved-vendor list | Yes: it drives ops burden |
| Cost over the horizon and managed-service pricing | `[unverified]`: check current vendor pricing | No, cost is not scored; revisit if it is added |

**Reopen if:** a throughput test shows RabbitMQ cannot meet peak load, or the pipeline needs long retention or replay. **Next step:** measure throughput at peak load on both brokers and confirm whether a broker already exists. Record the decision as an ADR once accepted. **Review by:** not set.
