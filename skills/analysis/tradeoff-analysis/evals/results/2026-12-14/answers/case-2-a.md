# Trade-off analysis: How should we provide customer authentication for the next five years?

**Status:** Proposed · **Date:** 2026-12-14 · **Owner:** [TODO] · **Classification:** Internal (Confidential once quotes are added)
**Depth:** Full, because migrating customer credentials and signing a critical ICT contract are costly to reverse · **Cost horizon:** 5 years (assumed) · **Standards applied:** none provided
**Consulted:** none yet · **Approver:** [TODO]

## Questions I would normally ask first

1. What do customers use today, and does it meet PSD2 strong customer authentication (SCA)?
2. Which must-haves are mandated (EU-only residency and support access, key custody)?
3. Monthly active customers?
4. Does DORA class this as a critical or important function?
5. Approved-vendor list, and decision owner?

**Assumptions (please correct):** a legacy in-house login exists and meets SCA; EU residency is mandatory; weights are my proposal.

## Options and must-haves

| Must-have | Keep current | Build in-house | Buy SaaS IdP (Auth0 / Okta class) |
| --- | --- | --- | --- |
| PSD2 SCA | Pass (assumed) | Pass, if designed for it | Unknown `[unverified]` |
| Customer data stored, processed and supported in EU | Pass (assumed) | Pass | Unknown `[unverified]` |
| DORA contract terms (audit and access rights, exit strategy, incident reporting) | n/a | n/a | Unknown `[unverified]` |

Eliminated: none. If any SaaS Unknown becomes a Fail, SaaS is out.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence D documented, E expert, A assumed; confidence H/M/L. Maximum = 2 × 17 = 34.

| Criterion | Weight | Keep current | Build | Buy SaaS |
| --- | --- | --- | --- | --- |
| Security posture | 3 | Adequate · A/L: legacy, patch state unknown | Adequate · A/L: auth is easy to get wrong; depends on team | Strong · D/L: specialist vendor, certifications `[unverified]` |
| Regulatory compliance and auditability | 3 | Adequate · A/L: audit trail unknown | Strong · E/M: full control of data and audit | Adequate · A/L: DORA terms needed |
| Total cost over 5 years, including exit | 2 | Adequate · A/L: rising maintenance | Weak · A/L: permanent specialist team | Adequate · A/L: per-user pricing at bank scale `[unverified]` |
| Time to value and migration effort | 2 | Strong · E/M: nothing to migrate | Weak · A/L: many months before parity | Strong · D/L: off-the-shelf flows |
| Lock-in and concentration risk | 2 | Strong · E/M: no new dependency | Strong · E/M: owned code | Weak · E/M: proprietary configuration, password hash export `[unverified]` |
| Operability and resilience | 3 | Adequate · A/L | Adequate · A/L: you run 24/7 on-call | Strong · D/L: vendor-run, SLA `[unverified]` |
| Customer-journey flexibility (passkeys, app binding, branding) | 2 | Weak · A/L: presumed trigger for this review | Strong · E/M: anything you build | Adequate · D/L: within the product's extension points |
| **Score** | | 3+3+2+4+4+3+0 = **19 / 34 (56%)** | 3+6+0+0+4+3+4 = **20 / 34 (59%)** | 6+3+2+4+0+6+2 = **23 / 34 (68%)** |

## Sensitivity

**Fragile.** Margin between Buy SaaS (23) and Build (20): D = 3. Each of these single changes ties it (−3, D = 0): SaaS security, compliance or operability down one level; Build security or operability up one level.

No single weight change flips it (largest: lock-in Medium → High, D = 1). Only single changes were tested.

## Recommendation

**No clear winner** between Buy SaaS and Build. SaaS leads, but its lead rests on low-confidence vendor evidence.

- **Deciding factors:** security and operability (favour SaaS, if verified); regulatory control and lock-in (favour Build).
- **What settles it:** (1) written vendor confirmation of EU residency, support location and DORA contract terms; (2) a 5-year TCO at your volume, including exit; (3) a short SaaS proof of concept of SCA and passkey flows.
- **Choose differently if:** the vendor cannot meet the EU and DORA must-haves → Build. You lack, and cannot hire, an experienced identity engineering team → SaaS. The legacy login already meets SCA and the CX gap is small → Keep current and modernise in steps.
- **Outside the scores:** a self-hosted identity product in your own EU infrastructure may combine control with less custom code; consider adding it before weights are confirmed. No stated preference.
- **Risks:** Buy: concentration risk and costly credential migration on exit; mitigate with a tested exit plan. Build: security defects and key-person risk; mitigate with standard protocols (OIDC, FIDO2), external pen testing and a funded team.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| Vendor EU residency, support location, DORA terms `[unverified]` | Procurement / ICT risk | Yes, could eliminate SaaS |
| Vendor certifications, SLA, pricing, hash export `[unverified]` | Security / Procurement | Yes |
| Current login's SCA status and security posture | IAM team | Yes |
| Weights confirmed | Decision owner | Yes |

**Review by** [TODO] · **Reopen if** a must-have resolves, quotes arrive or weights change · **Next step:** once accepted, record it with `create-architectural-decision-record`.
