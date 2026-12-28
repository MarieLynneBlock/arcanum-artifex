# Trade-off analysis: which observability platform should you run for the next three years, self-hosted Prometheus and Grafana or a SaaS observability platform?

**Date:** 2026-12-16 · **Depth:** Full, because an observability platform is costly to reverse (instrumentation, dashboards, alerts and, for SaaS, a vendor contract) · **Cost horizon:** 3 years (assumed)

## Recommendation

**SaaS observability platform, provisionally.** Check first: the upgrade-work ratings (weight 3), then the cost and resilience ratings (weight 2 each). All six are my assumptions. Your on-call limit is also unchecked for both options, because I do not have the number, and it overrides the scores.

- **Deciding factors:**
  1. Upgrade work, your one stated priority: a SaaS moves backend upgrades to the vendor, while self-hosting leaves every component with you. That is 6 of the 8 points between them.
  2. Resilience: a self-hosted stack needs extra components for high availability and long retention (2 points).
  3. Cost does not separate them yet, because I have no figures for either side.
- **Choose differently if:**
  - Either option exceeds your on-call budget → it is out, whatever its score.
  - A cost reversal alone is not enough: with self-hosted Strong and SaaS Weak on cost, SaaS still leads 10 / 14 to 6 / 14.
  - Self-hosted wins only when three things hold together: that cost reversal, cost reweighted to High, and self-hosted upgrade work at Adequate (for example, upgrades already automated) → self-hosted 3 + 6 + 2 = 11 / 16 against SaaS 6 + 0 + 4 = 10 / 16.
- **Outside the scores:** you stated no preference between the two. A compliance or data-residency rule could remove the SaaS, since telemetry leaves your network. A managed Prometheus-compatible service is a middle path I did not score, because you did not ask for it.
- **Risks:** a SaaS bill that grows with data volume `[unverified]`: get a quote at projected volume and cap ingestion. Lock-in: keep instrumentation in open formats so leaving stays affordable.

## Options and must-haves

I had no workspace, files or organisation standards to check, so nothing here is verified against your environment.

| Must-have | Keep current | Self-hosted Prometheus and Grafana | SaaS platform |
| --- | --- | --- | --- |
| Stays within the on-call budget (threshold not given) | Unknown | Unknown | Unknown |

Keep current is not scored: I do not know what you run today. If it is one of these two, say so and it becomes the baseline.

"We'd prefer less upgrade work" is treated as a priority, not a hard limit.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep current | Self-hosted | SaaS |
| --- | --- | --- | --- | --- |
| Upgrade work (stated) | 3 | not scored: current state unknown | Weak · A/L: you upgrade the server, dashboards, alerting and exporters → 0 | Strong · A/L: vendor upgrades the backend; agents remain yours → 6 |
| Total cost over three years, including exit cost (added: build versus buy moves spend between subscription and staff time) | 2 | not scored | Adequate · A/L: infrastructure and engineer time; no subscription `[unverified]`; open formats keep exit cheap → 2 | Adequate · A/L: subscription that usually grows with data volume `[unverified]`; dashboards and alerts to rebuild on exit → 2 |
| Scalability and resilience (added: self-hosted needs extra components for high availability and long retention) | 2 | not scored | Adequate · A/L: fine at modest scale; the rest is yours to build → 2 | Strong · A/L: included in the service; availability commitment `[unverified]` → 4 |
| **Score** (maximum 2 × 7 = 14) | | | 0 + 2 + 2 = 4 / 14 (29%) | 6 + 2 + 4 = 12 / 14 (86%) |
| Stated criteria only | | | 0 / 6 | 6 / 6 |

Migration effort is left out because it depends on what you run today.

## Sensitivity

**Provisional.** Margin between the top two: 8 points. Single changes that tie or reverse it: none: no single change can move the margin by more than 6. Low-confidence ratings sit on criteria carrying 7 of 7 weight points. Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| On-call budget: what is the limit (pages, hours, people or money) and today's load? | You state it; estimate each option's load against it | Yes: an option that exceeds it is eliminated |
| What do you run today? | You tell me | Yes: adds a scored baseline and a migration-effort criterion |
| Compliance or data-residency must-haves | Ask security or compliance | Yes: could eliminate the SaaS |
| Which SaaS vendor; pricing, availability commitment and agent upkeep `[unverified]` | Vendor quote and documentation at current and projected data volume | No on its own: cost fully reversed still leaves SaaS ahead 10 to 6 |
| Self-hosted upgrade effort and running cost | Hours per quarter and infrastructure spend, if you run it now | No on its own: the largest single move leaves SaaS 2 points ahead |
| Weights for cost and resilience (proposed Medium) | You confirm or change them | No on its own: one weight step moves the margin by at most 2 |
| Should a managed Prometheus-compatible service be scored? | You decide | Yes: a third option could lead |

**Reopen if** the on-call limit rules an option out, a compliance must-have appears, or the SaaS quote is far above your self-hosted running cost · **Next step:** tell me the on-call limit and what you run today; once the decision is accepted, record it as an architecture decision record.
