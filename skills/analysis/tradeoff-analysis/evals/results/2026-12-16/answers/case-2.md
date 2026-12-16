# Trade-off analysis: should the bank build its own customer authentication or buy a SaaS identity provider?

**Date:** 2026-12-16 · **Depth:** Full, because customer authentication is a platform and contract choice that takes years to reverse · **Cost horizon:** 5 years (assumed)

This is a first pass. I had no workspace, documents or vendor documentation to check, so every rating below is an assumption and the questions that would firm it up are in the last table.

## Recommendation

**No clear winner** between building in-house and buying a SaaS identity provider: both score 17 / 28 (61%). What would separate them: whether a SaaS vendor passes the three regulatory must-haves, how strong your in-house identity engineering is, and what you run today.

- **Deciding factors:**
  - Security assurance favours buying only as long as a specialist supplier out-defends your own team.
  - Oversight favours building: authentication is likely a critical function under DORA, so buying adds a supervised outsourcing with audit rights and an exit plan.
  - Cost and time favour buying; control and fit with payment flows favour building.
- **Choose differently if:**
  - No team builds and runs authentication in production today (Build's security rating falls to Weak) → Buy, 17 against 14.
  - A deadline makes time to first production use High → Buy, 19 against 17 of 30.
  - A proven in-house team already runs it well (Build's security rating rises to Strong) → Build, 20 against 17.
  - Payment signing or in-app approval needs heavy custom work in the SaaS product (fit falls to Weak) → Build, 17 against 15.
  - A SaaS vendor fails any must-have → Build, by elimination.
- **Outside the scores:**
  - A middle option is not scored: buy an identity product and run it on your own infrastructure, or buy the standard login core and build only the payment-signing layer. It could remove SaaS's oversight and control disadvantages without the full cost of building. Tell me if you want it added.
  - If you build, build on established standards and libraries (OpenID Connect, FIDO2/WebAuthn), not from scratch: home-made protocols and credential storage are where in-house systems fail.
  - You stated no preference.
- **Risks:**
  - Build: dependence on a few key people and slow reaction to new attack techniques. Mitigation: a permanently funded team and regular external penetration tests.
  - Buy: a supplier outage or breach locks every customer out at once. Mitigation: contractual audit rights, a tested exit plan and a fallback login path.

## Options and must-haves

You stated no must-haves. These three are my reading of what applies to an EU bank, from memory and not checked against the legal texts: proposed, not confirmed.

| Must-have | Keep current | Build in-house | Buy SaaS (Auth0, Okta or similar) |
| --- | --- | --- | --- |
| PSD2 strong customer authentication, including dynamic linking for payments | Unknown | Pass (assumed): built to the requirement | Unknown: payment signing support `[unverified]` |
| DORA terms for a third party supporting a critical function: audit rights, exit, subcontracting | Unknown | Pass: no third party | Unknown: contract terms `[unverified]` |
| GDPR: lawful processing and transfer of customer data | Unknown | Pass (assumed): under your control | Unknown: hosting region, support access, sub-processors `[unverified]` |

Keep current is not scored: you did not say what customers authenticate with today, and I will not invent its ratings.

## Scoring

Weights High 3 · Medium 2 · Low 1 (Proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

You stated no criteria, so all six are added by me and there is no stated-only score. Security and oversight are High because a failure in either means customer losses or supervisory action; the rest are Medium until you say otherwise.

| Criterion | Weight | Keep current | Build in-house | Buy SaaS |
| --- | --- | --- | --- | --- |
| Security assurance (added: the purpose of the system) | 3 | Not scored | Adequate · A/L: depends on your team keeping pace with new attacks → 3 | Strong · A/L: specialist supplier, though a shared target → 6 |
| Oversight and audit effort (added: differs beyond the gates) | 3 | Not scored | Strong · A/L: no critical third party; evidence in your hands → 6 | Adequate · A/L: a critical outsourcing to oversee, with exit plan → 3 |
| Total cost over 5 years, including exit (added: the usual case for buying) | 2 | Not scored | Weak · A/L: permanent engineering, security and on-call team → 0 | Adequate · A/L: subscription growing with customer numbers `[unverified]`, costly exit → 2 |
| Time to first production use (added: build and buy differ most here) | 2 | Not scored | Weak · A/L: long build before parity with standard features → 0 | Strong · A/L: integration rather than construction → 4 |
| Fit with banking flows: payment signing, in-app approval, fraud signals (added: bank-specific) | 2 | Not scored | Strong · A/L: built to your flows → 4 | Adequate · A/L: general-purpose product needing extension `[unverified]` → 2 |
| Control over availability and roadmap (added: login is the door to every service) | 2 | Not scored | Strong · A/L: you can fix and change it yourself → 4 | Weak · A/L: a supplier outage or change is out of your hands → 0 |
| **Score** | | Not scored: current state unknown | 3 + 6 + 0 + 0 + 4 + 4 = 17 / 28 (61%) | 6 + 3 + 2 + 4 + 2 + 0 = 17 / 28 (61%) |

## Sensitivity

**Tied: there is no leader to test.** Margin between the two: 0 points. Any single change on any criterion breaks the tie, for example:

- security weight down to Medium → Build, 16 against 15 of 26;
- oversight weight down to Medium → Buy, 16 against 15 of 26;
- cost weight up to High → Buy, 18 against 17 of 30;
- any one rating moving one level → a lead of 2 or 3 points for one side.

Low-confidence ratings sit on criteria carrying 14 of 14 weight points. Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| What customers authenticate with today (keep current) | Ask the owner of the current login and mobile app | Yes: the baseline is unscored, and migration affects cost and time for both options |
| The six weights are proposed | You or the decision owner confirm or change them | Yes: any one-level change breaks the tie |
| Must-haves rest on my reading of PSD2, DORA and GDPR; any internal rule such as "customer data stays in the EU" is missing | Compliance and legal | Yes: one failed gate eliminates SaaS |
| `[unverified]` vendor facts: EU hosting and support-access locations, sub-processors, certifications, availability commitment, DORA contract terms, pricing at your customer volume, credential export on exit, and whether Auth0 and Okta are one supplier (I recall Auth0 being owned by Okta) | Vendor documentation and draft contracts for each shortlisted vendor | Yes: gates and the cost rating |
| Whether a team builds and runs authentication in production today, and its record | Head of engineering and the CISO | Yes: moves Build's security rating either way |
| Number of customers and any deadline | Product owner | Yes: cost and time |
| Whether the SaaS product handles payment signing and in-app approval | Proof of concept with one vendor | Yes: the first must-have and the fit rating |

**Reopen if** a must-have is confirmed as failed, the rules on strong customer authentication change, or the middle option is added · **Next step:** tell me what runs today, confirm the weights and say whether an identity team exists, and I will re-score; then check the SaaS must-haves with compliance and the vendors. Once the decision is accepted, record it with `create-architectural-decision-record`.
