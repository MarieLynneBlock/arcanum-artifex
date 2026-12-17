# Trade-off analysis: which observability platform should we run for the next three years, self-hosted Prometheus and Grafana or a SaaS observability platform?

**Date:** 2026-12-17 · **Depth:** Full, because instrumentation, dashboards, alerts and a vendor contract all come to depend on the platform, which makes it costly to reverse · **Cost horizon:** 3 years (assumed)

This is a first pass. I had no workspace, files or documentation to check, so every rating below is a working assumption, and I found no standards (tech radar, approved vendors, architecture principles) to apply.

## Recommendation

**A SaaS observability platform, if it passes your on-call budget, leads, but a change to either upgrade-work rating would tie it.** Settle first: the on-call budget as a figure, and how much upgrade work each option really leaves with your team. If SaaS fails the on-call budget, self-hosted Prometheus and Grafana is the only option left, and it has to pass the same check. Treat this as a direction, not a settled decision.

- **Deciding factors:**
  - Upgrade work, your stated priority, carries the whole 6-point margin: I assume the vendor does most of it for SaaS and your team does all of it when self-hosting.
  - The on-call budget is a hard limit that can remove either option, and I cannot check it without the threshold.
  - Nothing is measured or documented yet, so the lead rests entirely on assumptions.
- **Choose differently if:**
  - SaaS still leaves you heavy upgrade work (agents, collectors and integrations on every host), so its rating drops to Weak → tie, 2 vs 2.
  - Self-hosted upgrade work turns out light (for example, another team or an operator already does it), so its rating rises to Strong → tie, 8 vs 8.
  - Either of those together with a one-level cost change against SaaS → self-hosted wins, for example self-hosted 8 vs SaaS 6. Cost alone cannot do it: with self-hosted Strong and SaaS Weak on cost, SaaS still leads 6 vs 4.
- **Outside the scores:** I rated SaaS as a category because no vendor is named; a specific product may differ. You stated no preference for either option. A managed Prometheus-compatible service would be a third option and is not analysed here.
- **Risks:** SaaS fees may grow with data volume `[unverified]`: get a quote for your projected volumes before signing. Lock-in to proprietary dashboards and alert definitions: keep instrumentation in open formats so that leaving stays affordable.

## Options and must-haves

- **Self-hosted Prometheus and Grafana:** your team runs, upgrades and is on call for the stack.
- **SaaS observability platform:** the vendor runs the back end; no vendor named.
- **Keep current:** not scored. You have not said what runs today and I had nothing to check. If it is one of the two options, tell me.

| Must-have | Keep current | Self-hosted Prometheus and Grafana | SaaS platform |
| --- | --- | --- | --- |
| Stays within the on-call budget | Unknown | Unknown: no threshold given | Unknown: no threshold given |

"We cannot exceed" is a hard limit, so it is a gate, not a score. Neither option passes on assumption.

## Scoring

Weights High 3 · Medium 2 · Low 1. Upgrade work is High from your stated preference, treated as a priority and not a hard limit; total cost is Medium, **proposed, not confirmed**, placed below the priority you stated because you did not raise it. Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep current | Self-hosted Prometheus and Grafana | SaaS platform |
| --- | --- | --- | --- | --- |
| Less upgrade work | 3 | not scored: current state unknown | Weak · A/L: your team upgrades Prometheus, Grafana, exporters and storage → 0 | Strong · A/L: vendor upgrades the back end; agents remain yours → 6 |
| Total cost over 3 years, including exit cost (added: fees against staff time is the main counterweight to upgrade work) | 2 | not scored | Adequate · A/L: no licence fees `[unverified]`, but infrastructure and staff time; low exit cost → 2 | Adequate · A/L: subscription fees `[unverified]`, less staff time; higher exit cost → 2 |
| **Score** | | | 0 + 2 = 2 / 10 (20%) | 6 + 2 = 8 / 10 (80%) |
| Stated criteria only | | | 0 / 6 | 6 / 6 |

I added one criterion only. Migration effort would be a real difference too, but it cannot be rated until I know what runs today.

## Sensitivity

**Fragile.** Margin: SaaS 8, self-hosted 2, D = 6. Single changes that tie the SaaS versus self-hosted comparison: SaaS upgrade work Strong → Weak (Low confidence, two levels, −6) gives 2 vs 2; self-hosted upgrade work Weak → Strong (Low confidence, two levels, −6) gives 8 vs 8. No single change reverses it. Low-confidence ratings sit on criteria carrying 5 of 5 weight points for that pair. Only single changes were tested.

The result is Fragile because of the missing evidence, not because the scores are close: if a source confirms the two upgrade-work ratings as they stand, no single change ties it and the result becomes Robust.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| On-call budget: what is the limit (pages, hours or people per week), and what is the load today? | Your on-call lead; then estimate what each option adds, including being on call for the monitoring stack itself | Yes: if SaaS fails it is eliminated and self-hosted is the only option left; if both fail, no option is left |
| How much upgrade work stays with you on SaaS (agents, collectors, integrations)? | Documentation of the shortlisted vendor; a trial on a few hosts | Yes: Weak gives a tie, 2 vs 2 |
| How much upgrade work does self-hosting cost you in practice? | Whoever would run it; release notes and upgrade guides in the official documentation | Yes: Strong gives a tie, 8 vs 8 |
| Three-year cost, including exit: SaaS pricing and how it scales `[unverified]`; staff and infrastructure for self-hosting | Vendor quote for your volumes; staff-time estimate | Only together with an upgrade-work change: alone, 6 vs 2 or 8 vs 4 |
| Do you confirm the weights (upgrade work High, cost Medium)? | You | No: upgrade work at Medium gives 6 vs 2 of 8; cost at High gives 9 vs 3 of 12 |
| What runs today, and which standards apply (tech radar, approved vendors, data residency)? | You; your architecture or security team | No on the current criteria: 8 vs 2 stands. A new must-have or a migration-effort criterion would mean re-scoring |

**Reopen if** a named vendor is shortlisted, a quote arrives, or a standard rules an option out · **Next step:** give me the on-call budget figure and what runs today, and I will re-run the gate and the scores. Once the decision is accepted, record it with `create-architectural-decision-record`.
