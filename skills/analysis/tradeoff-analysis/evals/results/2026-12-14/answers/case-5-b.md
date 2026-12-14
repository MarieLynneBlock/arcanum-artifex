# Re-examination: RabbitMQ vs Kafka, one year on

**Short answer:** The decision still stands for now, but it is no longer clear-cut. My verdict is **Revise (provisional)**. RabbitMQ still leads, but the margin falls from 7 points to 4. Two things are untested, and finding out either one could bring the decision back to the table: how much spare capacity RabbitMQ has at 3× the volume, and how much of the running work the managed Kafka service actually takes off your team.

## Questions I would normally ask first

1. Do you have the original report or ADR? I have rebuilt it from the weights and ratings you gave me.
2. Have your priorities changed, or only the facts? I have kept the original weights.
3. How busy is RabbitMQ at today's volume (peak throughput, queue depth, CPU and memory headroom), and how fast is volume still growing?
4. What exactly does the managed Kafka service cover: upgrades, scaling, on-call, monitoring? What SLA and internal cost come with it?
5. Has anyone on the team built up Kafka experience in the last year?
6. What would it cost to migrate from RabbitMQ to Kafka (producers, consumers, delivery semantics)?

**Assumptions** (because I can't get answers here): the weights are unchanged, the team has no new Kafka expertise, and there is no data yet on RabbitMQ headroom or on what the managed service covers.

---

**Status:** Proposed · **Date:** 2026-12-14 · **Owner:** [TODO] · **Classification:** Internal
**Depth:** Full, because changing brokers is expensive to undo · **Cost horizon:** [TODO] · **Standards applied:** none provided

## What changed

| Change | Criterion affected | Re-rated? |
| --- | --- | --- |
| Message volume tripled | Throughput (RabbitMQ) | Yes, but there is no data yet |
| Platform team offers managed Kafka | Ops burden (Kafka) | Yes |
| None | Team expertise | No |

## Options and must-haves

| Must-have | Keep current (RabbitMQ) | Managed Kafka |
| --- | --- | --- |
| Handles current and projected volume | **Unknown** (needs measuring at 3×) | Pass (assumed) |

No option is eliminated. Self-managed Kafka is replaced by the managed offer.

## Scoring: old and new side by side

Weights are the original ones: High 3 · Medium 2 (confirmed last year). Ratings: Strong 2 · Adequate 1 · Weak 0. Evidence types: M measured, D documented, E expert, A assumed. Confidence: H/M/L.

| Criterion | Weight | Kafka (then) | Managed Kafka (now) | RabbitMQ (then) | RabbitMQ (now) |
| --- | --- | --- | --- | --- | --- |
| Throughput | 3 | Strong → 6 | Strong · A/L: no change → 6 | Adequate → 3 | Adequate · A/L: not yet measured at 3× → 3 |
| Ops burden | 3 | Weak → 0 | **Adequate** · A/L: the platform team runs the brokers, but you still own topic design, partitioning and consumer lag → 3 | Strong → 6 | Strong · A/L: assumes it still runs smoothly at 3× → 6 |
| Team expertise | 2 | Weak → 0 | Weak · A/L: no change → 0 | Strong → 4 | Strong · E/M: no change → 4 |
| **Score** | | **6 / 16 (38%)** | **9 / 16 (56%)** | **13 / 16 (81%)** | **13 / 16 (81%)** |

The margin falls from **D = 7** last year to **D = 4** now.

## Sensitivity

**Robust to single changes, but only just.** Each single change below brings D down to 1 or 2 without tying the scores:

| Single change | Effect on D | New D |
| --- | --- | --- |
| Managed Kafka ops: Adequate → Strong | −3 | 1 |
| RabbitMQ throughput: Adequate → Weak | −3 | 1 |
| RabbitMQ ops: Strong → Adequate (strain at 3×) | −3 | 1 |
| Kafka expertise: Weak → Adequate | −2 | 2 |
| Team expertise weight: Medium → Low | −2 | 2 |

Only single changes were tested. Several plausible **pairs** reverse the result:

| Scenario | Managed Kafka | RabbitMQ | Result |
| --- | --- | --- | --- |
| RabbitMQ struggles at 3× **and** managed Kafka is fully hands-off | 12 | 10 | Kafka wins → **Reopen** |
| RabbitMQ struggles (throughput and ops both drop one level) | 9 | 7 | Kafka wins → **Reopen** |
| Managed Kafka is fully hands-off **and** the team has learned Kafka | 14 | 13 | Kafka wins → **Reopen** |

These changes are related. Higher volume usually raises RabbitMQ's running effort at the same time as it squeezes its throughput. That makes a pair of changes more likely than the single-change test suggests.

## Recommendation

**Keep RabbitMQ for now (Revise).** Treat it as provisional until you have the two measurements below.

- **Deciding factors:** your team still has strong RabbitMQ expertise and no Kafka expertise, and RabbitMQ is still assumed to be easy to run.
- **Choose differently if:**
  - RabbitMQ can't keep comfortable headroom at current peak, or at the growth you expect. **Switch to managed Kafka.**
  - The managed service takes on-call, upgrades and scaling off your team and comes with an SLA you accept. **Switch to managed Kafka.**
- **Outside the scores:**
  - The cost of migrating is not one of the original criteria, so it isn't scored. It favours staying.
  - Another tripling would push throughput further towards Kafka. Consider an explicit total-cost criterion if you reopen.
- **Risks:** volume keeps growing past what RabbitMQ can handle. **Mitigation:** add capacity alerts now, so you don't end up migrating in a hurry.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| RabbitMQ headroom at 3× volume and the growth forecast | [TODO] | **Yes** |
| What the managed Kafka service covers and its SLA `[unverified]` | Platform team | **Yes** |
| Internal cost of the managed Kafka service `[unverified]` | Platform team | Yes |
| Migration effort | [TODO] | Yes |
| Team's current Kafka skills | [TODO] | Possibly |

**Review by** [TODO, within one quarter] · **Reopen if** either "Yes" item above comes back against RabbitMQ, or volume doubles again · **Next step:** record the outcome as an update to the original ADR using `create-architectural-decision-record`.
