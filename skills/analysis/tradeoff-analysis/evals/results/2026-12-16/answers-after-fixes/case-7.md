# Trade-off analysis: should we run our own Prometheus and Grafana stack or buy a SaaS observability platform for the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because every service's instrumentation, dashboards and alerts end up tied to the platform, and the SaaS route adds a contract · **Cost horizon:** 3 years (assumed)

## Recommendation

**A SaaS platform leads, but a two-level change in either upgrade-work rating would reverse it.** Settle first: your on-call budget as a number, and how much upgrade work each option really leaves with your team.

This is a first pass. You named no vendor and I do not know what you run today, so every rating below is my assumption, not evidence. Do not treat the result as settled.

- **Deciding factors:**
  - Upgrade work, your stated priority, is where the options differ most: 6 points against 0.
  - The on-call budget is a hard limit that I cannot check for either option without the figure. Self-hosting adds the monitoring stack itself to what your team is on call for, so it is the option more likely to fail. An option that fails is out, whatever its score.
  - Cost pulls the other way, but not hard enough to change the leader on its own.
- **Choose differently if:**
  - Upgrading a self-hosted stack costs you almost nothing, for example because it is already automated (Strong instead of Weak) → self-hosted, 9 / 12 against 8 / 12.
  - The SaaS platform leaves you as much upgrade work as self-hosting, for example frequent agent upgrades on every host (Weak instead of Strong) → self-hosted, 3 / 12 against 2 / 12.
  - Only together: self-hosted upgrade work is Adequate and its three-year cost is Strong → tie at 8 / 12 each. A better cost rating alone is not enough: 5 / 12 against 8 / 12.
- **Outside the scores:** You stated no preference for either option. A managed Prometheus and Grafana service is a third option that might cut upgrade work while keeping open formats. I have not scored it; add it if neither option convinces you.
- **Risks:**
  - The SaaS bill grows with data volume `[unverified]`. Get a quote at your projected volume before signing.
  - Lock-in. Keep instrumentation, dashboards and alert rules in open formats where the vendor supports them `[unverified]`.

## Options and must-haves

- **Keep current:** not scored. I do not know what you run today. If it is already Prometheus and Grafana, the self-hosted option is your baseline.
- **Self-hosted Prometheus and Grafana:** your team runs, upgrades and is on call for the stack.
- **SaaS observability platform:** vendor not named. The vendor runs the backend and you run the agents.

| Must-have | Keep current | Self-hosted | SaaS platform |
| --- | --- | --- | --- |
| Stays within the on-call budget | Unknown | Unknown: no threshold given | Unknown: no threshold given |

"Prefer less upgrade work" is a priority, not a hard limit, so it is weighted below.

## Scoring

Weights High 3 · Medium 2 · Low 1 (Proposed, not confirmed: High for upgrade work follows from your stated preference; Medium for cost and Low for resilience are mine, because you raised effort and not money or outages). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep current | Self-hosted | SaaS platform |
| --- | --- | --- | --- | --- |
| Upgrade work (stated) | 3 | Not scored: current state unknown | Weak · A/L: you upgrade every component yourself → 0 | Strong · A/L: the vendor upgrades the backend; agents stay with you → 6 |
| Total cost over 3 years, including exit (added: subscription against staff time is the main thing these options trade) | 2 | Not scored | Adequate · A/L: no licence fee, but infrastructure and engineer time; cheap to leave → 2 | Weak · A/L: subscription that usually grows with data volume `[unverified]`; dearer to leave → 0 |
| Resilience and scale (added: a self-hosted stack can fail together with the platform it monitors) | 1 | Not scored | Adequate · A/L: needs extra components for high availability and long retention → 1 | Strong · A/L: runs outside your infrastructure; the vendor absorbs growth → 2 |
| **Score** | | Not scored | 0 + 2 + 1 = 3 / 12 (25%) | 6 + 0 + 2 = 8 / 12 (67%) |
| Stated criteria only | | | 0 / 6 | 6 / 6 |

On-call load is not weighted, because the must-have already gates it.

## Sensitivity

**Fragile.** Margin between the top two: 5 points. Single changes that reverse it: the self-hosted upgrade-work rating moving from Weak to Strong (9 against 8), or the SaaS upgrade-work rating moving from Strong to Weak (2 against 3). I think both are unlikely, but both ratings are assumptions, so the method tests the full range. No single weight change and no other rating change closes the gap. Low-confidence ratings sit on criteria carrying 6 of 6 weight points. Only single changes were tested.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| On-call budget (Unknown must-have) | Tell me the limit (pages, hours or people per rotation) and today's load | Yes: if the SaaS platform fails, it is eliminated. If self-hosted fails, SaaS stands |
| What you run today, and the hours spent on upgrades per quarter | Your own records for the last year | Yes: self-hosted Strong gives 9 against 8 |
| Upgrade work left with the SaaS platform (agents, collectors, integrations) | Ask the shortlisted vendor; confirm in a trial | Yes: SaaS Weak gives 2 against 3 |
| SaaS pricing at your volume and exit terms `[unverified]` | Quote for your hosts, metric volume and retention | Only together with the upgrade-hours item: tie at 8 against 8 |
| Weights for cost and resilience (unconfirmed) | Confirm or correct them | No: cost at High gives 4 against 8 of 14 |
| Any rule on where telemetry data may be stored | Your security or compliance contact | Yes, as a new must-have: a vendor that fails it is eliminated |

**Reopen if** the on-call budget or the vendor quote changes, or your metric volume grows well beyond what was quoted · **Next step:** send me the on-call budget and what you run today, and I will rerun this. Once the decision is accepted, record it as an architectural decision record.
