# Build vs buy: customer authentication for an EU bank

## Questions I would normally ask first

1. **Scope:** is this retail and SME customer login (CIAM) only, or workforce identity too?
2. **Scale:** how many customers and channels (mobile app, web, open-banking APIs)?
3. **SCA today:** how do you meet PSD2 Strong Customer Authentication now? Is it app-based push, card reader, or SMS OTP?
4. **Cloud posture:** has your regulator, board and DORA register already accepted US-headquartered SaaS for critical functions?
5. **Team:** do you have an in-house identity and security engineering team, or would you have to hire one?
6. **Timeline:** is there a driver such as a core banking migration, a new digital bank launch or a deadline on the EUDI wallet?

## Assumptions (labelled)

- **A1:** retail CIAM for between 1 and 10 million customers, with mobile and web channels.
- **A2:** authentication is a **critical or important function** under DORA, so its ICT provider falls under the full third-party risk requirements.
- **A3:** "Build" means building on proven open standards and libraries (OIDC, FIDO2/WebAuthn), not writing cryptography yourselves.

## What actually differs

The protocol layer is a commodity: OIDC/OAuth 2.x, passkeys and MFA. Any serious option will do it well. The options really differ in five areas:

- **Regulatory control:** who answers to the supervisor when something fails?
- **Data sovereignty:** where identity data and logs live, and which governments can legally reach them.
- **SCA specifics:** dynamic linking for payments, transaction signing and device binding.
- **Fraud and risk integration:** how the login journey connects to your fraud engine.
- **Change velocity and exit cost:** how fast you can change the journey, and how hard it is to leave.

## Option comparison

| Criterion | Build (in-house, on open standards) | Buy SaaS (Auth0 / Okta CIC) |
|---|---|---|
| Time to first production | 12–24 months for a bank-grade result | 3–9 months, mostly spent on integration and compliance |
| Upfront cost | High: team of roughly 6–15 engineers plus security testing | Low to moderate |
| Run cost at scale | Mostly people; flat-ish per user | Per-MAU pricing; can become expensive at millions of customers, so negotiate hard |
| PSD2 SCA and dynamic linking | Full control over transaction signing UX and binding | Login MFA is strong; transaction signing and dynamic linking often need custom work or an add-on vendor |
| DORA third-party risk | No third-party concentration, but you carry all operational resilience yourself | Needs Art. 28–30 contract terms (audit rights, exit plan, sub-outsourcing, incident reporting) and an entry in your register of information |
| Data residency and access | Fully EU, your own infrastructure | EU-region hosting is available, but the vendor is US-headquartered. That brings US CLOUD Act / FISA exposure and needs a transfer impact assessment under GDPR |
| Security posture | Only as good as your team; one bad design flaw is your breach | Mature, dedicated security team, but a large shared target (Okta disclosed incidents in 2022 and 2023) |
| Feature velocity (passkeys, EUDI wallet) | You implement it yourself | Usually arrives faster, on the vendor's roadmap rather than yours |
| Customisation of journeys | Unlimited | Good via actions/hooks, but constrained in places |
| Lock-in and exit | None external, but key-person risk inside | Moderate: users, password hashes, MFA enrolments and custom rules must migrate; DORA requires a tested exit strategy |
| Availability | You own the SLOs and incident response | Vendor SLA, plus your dependency on their outages |

## The options you didn't list (and probably should)

1. **Self-hosted product.** For example Keycloak (open source, with Red Hat support) or a commercial on-prem/private-cloud suite such as Ping Identity (now merged with ForgeRock). You run it in your EU infrastructure, keeping sovereignty and DORA simplicity, but you don't build the identity engine. Many EU banks end up here.
2. **Hybrid.** Buy or self-host the identity core (login, federation, passkeys, session management). Build or specialise the bank-specific layer: SCA transaction signing with dynamic linking, device binding, risk-based authentication tied to your fraud engine, and the consent flows for open banking.
3. **EU-headquartered vendors.** This reduces the CLOUD Act concern. Check their maturity, scale references and financial stability, which DORA also requires you to assess.

## Key risks per path

**Build**
- Talent scarcity, and key-person dependency.
- Slow delivery of passkeys and EUDI wallet support.
- Subtle security flaws, such as token handling, account recovery or session fixation. Account recovery is where most custom CIAM gets broken.
- A permanent maintenance burden.

**Buy SaaS**
- Supervisor scrutiny of a critical US provider.
- Per-MAU cost growth.
- Gaps in transaction-signing SCA.
- A vendor outage locks every customer out at once.
- A hard migration if you leave.

**Self-host product**
- You still need a competent platform team to operate, patch and scale it.
- Upgrades can lag behind.

## Recommendation (under assumptions A1–A3)

For most EU banks the best balance is the **hybrid option on a self-hosted or EU-sovereign identity core**:

- **Don't build the identity engine from scratch.** It is undifferentiated and risky, and standards-compliant products already exist.
- **Do own the parts that are regulated and differentiating.** That means SCA transaction signing and dynamic linking, device binding, the integration with risk and fraud, and the customer journey.
- **Choose SaaS (Auth0/Okta) only if** all of the following hold:
  - speed to market dominates;
  - your DORA register and supervisor dialogue already accommodate US hyperscale providers for critical functions;
  - the contract secures EU-only data processing, audit rights and a tested exit plan;
  - per-MAU pricing at your projected scale still beats a platform team of about 4–6 people.

## Next steps

1. Run a two- to four-week proof of concept with one self-hosted product and one SaaS vendor. Test them against your hardest journey: a payment with dynamic linking, plus account recovery.
2. Get early input from compliance and the DPO on the DORA classification and the GDPR transfer impact assessment.
3. Build a five-year TCO model for each option. Include exit and migration costs, not just licence and headcount.
4. Write an exit plan for whichever option you choose. Under DORA you need one anyway.
