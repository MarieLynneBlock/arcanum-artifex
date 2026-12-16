# Trade-off analysis: should the bank build its own customer authentication or buy a SaaS identity provider?

**Date:** 2026-12-16 · **Depth:** Full, because every customer credential and channel depends on this platform and a vendor contract or an in-house build is costly to reverse · **Cost horizon:** 3 years (assumed)

This is a first pass. I had no files, repository or search tools in this conversation, so every rating below is my working assumption, and I found none of your standards (approved vendors, architecture principles, tech radar). You stated no criteria or priorities, so all six criteria and their weights are my proposals: the result rests on them, and you should confirm them.

## Recommendation

**SaaS identity provider, provisionally.** Check first: security posture of both options, then regulatory and audit effort, then the four Medium-weight ratings. No must-have has been checked yet, and a failed must-have removes an option whatever its score.

- **Deciding factors:** run effort and specialist skills, time to value, and security posture. Build leads only on control and on regulatory effort.
- **Choose differently if:**
  - the SaaS fails a must-have (for example the contract cannot meet the outsourcing rules) → it is eliminated, and build is what remains;
  - your security review rates the SaaS Weak **and** your own identity security capability is rated Strong (both needed) → build, 16 vs 15;
  - your security review rates the SaaS Weak **and** the outsourcing compliance effort proves Weak (both needed) → build, 13 vs 12.
- **Outside the scores:** build versus buy is not the whole field. A self-hosted identity product (open source or licensed) run in your own environment sits between the two and is not scored here; say if you want it added. I assumed "build" means building on standard protocols and vetted libraries, not writing your own cryptography. You stated no preference.
- **Risks:** with a SaaS, a supplier outage locks every customer out and a supplier breach is your breach; mitigate with contractual resilience terms, a tested exit plan and confirmed credential export. With a build, the risk is a subtle security flaw in home-grown code; mitigate with independent testing.

## Options and must-haves

- **Keep current:** not scored. I do not know what you run today, and I will not invent its ratings. Please tell me (see the table at the end).
- **Build in-house:** your own team builds and runs customer authentication.
- **SaaS identity provider:** Auth0, Okta or similar, scored as one option. As far as I know Auth0 is an Okta product `[unverified]`, so your two examples may be one supplier.

You stated no must-haves. I propose these three because you are an EU bank; I named the regulations from memory and did not check their texts in this session, so confirm them with compliance.

| Must-have | Keep current | Build in-house | SaaS identity provider |
| --- | --- | --- | --- |
| Meets PSD2 strong customer authentication for the journeys in scope | Unknown | Unknown: depends on the design | Unknown: product support `[unverified]` |
| Meets DORA requirements for ICT third-party providers (audit rights, exit, sub-outsourcing) | Unknown | Unknown: no supplier for the core function, but hosting and SMS or push suppliers are not known | Unknown: contract terms `[unverified]` |
| Meets GDPR and your data residency policy for customer identity data | Unknown | Unknown: hosting not known | Unknown: hosting regions and support locations `[unverified]` |

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Build in-house | SaaS identity provider |
| --- | --- | --- | --- |
| Security posture (added: authentication is the main attack surface, and the options differ in who carries the security engineering) | 3 | Adequate · A/L: depends on your in-house identity security capability, which I do not know → 3 | Strong · A/L: authentication is the supplier's core business, though it is a shared, high-value target → 6 |
| Regulatory and audit effort (added: only the SaaS brings the outsourcing regime) | 3 | Strong · A/L: no supplier to oversee for this function; evidence comes from your own controls → 6 | Adequate · A/L: supplier assurance reports may be reusable `[unverified]`, but a register entry, contract clauses, exit plan and transfer assessment are added → 3 |
| Total cost over 3 years, including exit (added: the cost structures differ) | 2 | Weak · A/L: a standing specialist team to build, then run around the clock; low exit cost → 0 | Adequate · A/L: subscription that grows with customer numbers `[unverified]`; high exit cost from credential migration → 2 |
| Time to value and migration effort (added: build starts from nothing) | 2 | Weak · A/L: long build and assurance before first production use → 0 | Strong · A/L: ready-made flows; integration and customer migration remain → 4 |
| Run effort and specialist skills (added: who is on call differs) | 2 | Weak · A/L: on-call, patching and keeping up with standards such as passkeys fall to you → 0 | Strong · A/L: the supplier runs the platform; you run the integration → 4 |
| Control over the authentication journey (added: build's main advantage) | 2 | Strong · A/L: full control of flows, transaction signing and integration with your apps and core banking → 4 | Adequate · A/L: limited to the product's extension points and roadmap → 2 |
| **Score** | | 3 + 6 + 0 + 0 + 0 + 4 = **13 / 28 (46%)** | 6 + 3 + 2 + 4 + 4 + 2 = **21 / 28 (75%)** |

Stated criteria only: none were stated, so there is no such score.

## Sensitivity

**Provisional.** Margin between the two: 8 points. Single changes that tie or reverse it: none, because the largest move a single change can make is 6 points. Low-confidence ratings sit on criteria carrying 14 of 14 weight points. Only single changes were tested; two together can flip it, as shown above.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| The three must-haves, per shortlisted supplier: SCA support, contract terms, hosting regions, certifications `[unverified]` | Compliance and legal, against the supplier's contract, data processing agreement and official documentation | Yes: a fail eliminates the option whatever its score |
| What you run today, its age, customer numbers and the team behind it | You tell me, or share architecture documents | Cannot be computed until keep current is rated; it may then lead |
| SaaS security posture (assumed Strong) | Your security review: incident history, test reports, architecture | Only together with the next row (12 vs 13) or with your own capability rated Strong (15 vs 16); alone, 15 vs 13 at worst |
| Outsourcing compliance effort (assumed Adequate) | Estimate from compliance and procurement | Only together with the row above; alone, 18 vs 13 |
| Supplier pricing at your customer numbers `[unverified]` | Supplier quotes; finance model over 3 years with exit cost | No: even with both cost ratings reversed, 19 vs 17 |
| Proposed criteria and weights; your standards (approved vendors, architecture principles) | You confirm or correct; send the standards | No for weights: the largest effect, time to value or run effort dropping to Low, gives 19 vs 13 of 26. A standard could add a must-have |

**Reopen if** a must-have fails, supplier pricing or contract terms change materially, the strong customer authentication rules change, or the shortlisted supplier has a serious security incident · **Next step:** confirm the must-haves with compliance and tell me what you run today, and I will rescore; once the decision is accepted, record it with `create-architectural-decision-record`.
