# Trade-off analysis: Should we run our own Prometheus and Grafana stack or buy a SaaS observability platform?

**Status:** Proposed · **Date:** 2026-12-15 · **Owner:** [TODO] · **Classification:** Internal (Confidential once pricing or contract terms are added)
**Depth:** Full, because a platform and vendor contract are costly to reverse (dashboards, alerts and data are hard to move) · **Cost horizon:** 3 years (assumed) · **Standards applied:** none provided
**Consulted:** none yet · **Approver:** [TODO]

Provisional: the questions at the end come first at this depth; until answered, gaps are labelled assumptions.

## Options and must-haves

"Cannot exceed our on-call budget" is a hard limit, so a must-have; with no threshold given it is Unknown for every option.

| Must-have | Keep current | Self-hosted Prometheus + Grafana | SaaS platform |
| --- | --- | --- | --- |
| On-call load stays within budget | Unknown | Unknown (the stack itself needs paging) | Unknown (you are still paged for your own alerts) |

Eliminated: none. **Keep current** is unscored: I don't know what you run today.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. All ratings are Assumed, Low confidence (A/L). Weight reasons: upgrade effort is your stated priority; cost drives build-vs-buy; delivery criteria matter but you didn't stress them; data control has no stated requirement.

| Criterion | Weight | Self-hosted | SaaS |
| --- | --- | --- | --- |
| Upgrade and maintenance effort (your stated priority) | 3 | Weak · A/L: you upgrade Prometheus, Grafana, Alertmanager and storage | Strong · A/L: vendor upgrades; you maintain agents only |
| Total cost over 3 years, including exit | 3 | Adequate · A/L: no licences, but infrastructure and staff time | Adequate · A/L: usage-based pricing `[unverified]` grows with volume |
| Time to value and migration | 2 | Adequate · A/L: HA and retention need design | Strong · A/L: hosted, faster start |
| Scalability and resilience | 2 | Adequate · A/L: needs extra components | Strong · A/L: vendor scales it; SLA `[unverified]` |
| Team skills | 2 | Adequate · A/L: unknown | Adequate · A/L: unknown |
| Data control and residency (no requirement stated) | 1 | Strong · A/L: data stays in-house | Adequate · A/L: vendor regions `[unverified]` |
| **Score** | | 3×0 + 3×1 + 2×1 + 2×1 + 2×1 + 1×2 = **11 / 26 (42%)** | 3×2 + 3×1 + 2×2 + 2×2 + 2×1 + 1×1 = **20 / 26 (77%)** |

## Sensitivity

**Robust, on assumed inputs.** Margin D = 20 − 11 = 9.

- Weight changes: rating differences (SaaS − self-hosted) are +2, 0, +1, +1, 0, −1; the worst single move (upgrade effort High → Medium) leaves D = 7.
- Rating changes: at most 3 (the largest weight), leaving D = 6.
- No single change ties it. Only single changes were tested, and all inputs are Low confidence: the ranking follows your priorities, not proven facts.

## Recommendation

**SaaS observability platform**, *provided it passes the on-call must-have*.

- **Deciding factors:** less upgrade work (your priority); faster time to value; no scaling or HA to operate.
- **Choose differently if:**
  - SaaS fails a must-have (on-call threshold, or a residency rule the vendor can't meet) → **self-hosted**, if it passes.
  - Self-hosted is clearly cheaper (cost: self-hosted Strong, SaaS Weak) **and** your team already runs Prometheus well (upgrade effort: self-hosted Adequate): self-hosted 3 + 6 + 2 + 2 + 2 + 2 = 17, SaaS 6 + 0 + 4 + 4 + 2 + 1 = 17, a **tie** (no clear winner). Neither change is enough alone: cost alone gives 14 vs 17, upgrade effort alone 14 vs 20.
- **Outside the scores:** if nobody can be paged when a self-hosted stack fails, it fails the gate whatever its score. A vendor accepting PromQL and Grafana `[unverified]` would lower exit cost.
- **Risks:** bill spikes as volume grows (quote on real volumes, cardinality limits, budget alerts); lock-in (instrument with OpenTelemetry or Prometheus exporters).

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| On-call budget threshold (hours, people, pages or cost), and what each option adds | [TODO] | Yes: it can eliminate either option |
| What do you run today (keep current)? | [TODO] | Yes |
| Vendor pricing at your volumes and retention `[unverified]` | [TODO] | Yes |
| Residency or compliance rules; vendor regions and SLA `[unverified]` | [TODO] | Yes, if it becomes a must-have |
| Team's Prometheus/Grafana experience | [TODO] | Yes, together with cost |
| Shortlisted or approved vendors; tech-radar standards | [TODO] | Possibly |
| Weights, horizon, decision owner, approver | [TODO] | Possibly |

**Review by** [TODO] · **Reopen if** answers change a rating or gate · **Next step:** answer these, then record as an ADR with `create-architectural-decision-record` once accepted.
