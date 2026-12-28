# Trade-off analysis: should the bank build its own customer authentication or buy a SaaS identity provider?

**Date:** 2026-12-16 · **Depth:** Full, because customer authentication sits in front of every channel, and a vendor contract plus the migration of customer credentials takes years to reverse · **Cost horizon:** 3 years (assumed)

This is a first pass. You gave me the decision but not your priorities, constraints or current set-up, and I had no documents or vendor documentation to check. Every rating below is therefore my working assumption, and the weights are proposed. The questions that could change the result are in the last table.

## Recommendation

**Buying a SaaS identity provider leads (17 v 13 out of 28), but a single change would tie or reverse it**, for example your security review rating the SaaS option Weak, or building turning out light to run because you already have an identity team. **Settle first:** whether a shortlisted vendor covers PSD2 strong customer authentication including dynamic linking, and what your security team concludes about that vendor. Do not treat this as settled.

- **Deciding factors:** (1) buying takes the 24/7 run burden and the race against new attacks off your team; (2) building keeps a critical function in-house, with lighter third-party oversight and full control; (3) a specialist vendor is assumed to start ahead on security, where a build has to earn it.
- **Choose differently if:**
  - your security review rates the SaaS option Weak → build, 13 v 11;
  - you already run a 24/7 identity engineering team, so build's run burden is Strong → tie at 17 v 17; only together with build's cost rising to Adequate does build win, 19 v 17;
  - the SaaS option fails a must-have → buy is eliminated, whatever the scores.
- **Outside the scores:** Auth0 is part of Okta (from memory; confirm), so your two examples are one supplier, not a market comparison. A real selection should include others, EU-based vendors among them. There is also a middle option you did not name: an identity product you host and run yourselves. Add it before deciding. You stated no preference.
- **Risks:** With buy, a vendor outage locks every customer out of every channel; mitigate with contractual availability commitments and a tested exit plan. With either option, moving existing customers' credentials and enrolled devices is the riskiest step; phase it.

## Options and must-haves

- **Keep current:** not scored. I do not know what authenticates your customers today; tell me and I will add it as the baseline.
- **Build:** design, build and run the service in-house on open standards (OpenID Connect, FIDO2/passkeys).
- **Buy:** a multi-tenant SaaS customer identity platform, vendor still to be selected.

You stated no must-haves. These are inferred from "EU bank"; confirm them. None can be checked yet, so none is passed.

| Must-have | Keep current | Build | Buy |
| --- | --- | --- | --- |
| PSD2 strong customer authentication, including dynamic linking for payments | Unknown | Unknown: depends on the design | Unknown: vendor coverage `[unverified]` |
| DORA: ICT risk management and, for a third party supporting a critical or important function, contract terms, audit rights and an exit strategy | Unknown | Unknown | Unknown: vendor terms `[unverified]` |
| GDPR: lawful processing and transfer of customer identity data | Unknown | Unknown | Unknown: hosting and support locations `[unverified]` |

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. You stated no criteria, so all six are added by me and there is no stated-only score. Keep current is not scored: current state unknown.

| Criterion | Weight | Build | Buy |
| --- | --- | --- | --- |
| Security of the authentication core (added: the main risk in a bank's login) | 3 | Adequate · A/L: home-grown authentication is a common source of flaws; a bank's security team narrows the gap → 3 | Strong · A/L: specialist teams and attack data across many customers, though a shared platform is a bigger target; incident history `[unverified]` → 6 |
| Regulatory oversight effort beyond the gates (added: the options differ sharply) | 3 | Strong · A/L: no third party runs the critical function → 6 | Adequate · A/L: due diligence, audits and exit testing recur, but the path is well trodden → 3 |
| Total cost over 3 years, exit included (added: the classic build-or-buy difference) | 2 | Weak · A/L: permanent specialist team, on-call rota, repeated penetration tests → 0 | Adequate · A/L: fees grow with customer numbers, pricing `[unverified]`; leaving is expensive → 2 |
| Time to production and migration risk (added: build starts from nothing) | 2 | Weak · A/L: the longest route to a hardened service → 0 | Adequate · A/L: login is quick to stand up; procurement, due diligence and migration still take time → 2 |
| Run burden and resilience (added: someone must be on call for the front door) | 2 | Weak · A/L: 24/7 on-call and constant work to keep pace with attacks and standards → 0 | Strong · A/L: the vendor runs it; availability commitment `[unverified]` → 4 |
| Control and dependency (added: lock-in exists only with buy) | 2 | Strong · A/L: own roadmap and customer journey → 4 | Weak · A/L: roadmap, pricing and availability sit with one vendor → 0 |
| **Score** | | 3 + 6 + 0 + 0 + 0 + 4 = **13 / 28 (46%)** | 6 + 3 + 2 + 2 + 4 + 0 = **17 / 28 (61%)** |

## Sensitivity

**Fragile.** Margin between the top two: 4 points. Single changes that tie or reverse it, each a two-level move of a Low-confidence rating: buy's security to Weak (build leads 13 v 11); buy's run burden to Weak (13 v 13); build's cost, time or run burden to Strong (17 v 17 each). No single weight change does it. Low-confidence ratings sit on criteria carrying 14 of 14 weight points. Only single changes were tested.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Does a shortlisted vendor cover PSD2 strong customer authentication with dynamic linking, and offer terms that meet DORA? `[unverified]` | Vendor documentation and contract addendum; your compliance team | Yes: a fail eliminates buy |
| Is EU-only storage, processing and support access a hard limit for you? | Your data protection officer and risk policy | Yes, if it is and the vendor cannot meet it: buy is eliminated |
| How secure is the SaaS option? | Your security team's review; the vendor's incident history and audit reports | Yes: Weak gives build 13 v 11 |
| What authenticates customers today, and is there an identity engineering team on call? | Your platform owner | Yes: build's run burden or time at Strong ties at 17 v 17 |
| How many customers, and how does a vendor quote compare with a build staffing estimate? | Vendor quote; finance | Yes: build's cost at Strong ties at 17 v 17 |
| Are the six criteria and their weights right? | You; a change now is recorded as made after scoring | No single weight move: the closest leaves buy ahead 17 v 15 (control and dependency at High) |

**Reopen if** a must-have fails for the chosen option; the vendor changes owner, pricing model or hosting region; or the rules that succeed PSD2 change the authentication requirements. · **Next step:** get the PSD2 and DORA answers from two or three vendors and your security team's view of them, and I will re-score. Once the decision is accepted, record it as an architecture decision record.
