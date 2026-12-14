# Criteria

Pick the 5–8 that matter for this decision. Anything non-negotiable is a must-have, not a weighted criterion. Merge overlaps so nothing is counted twice. The text after each criterion is the evidence to ask for.

## Catalogue

**Strategic fit**
- Architecture standards and tech radar: radar status, relevant principles
- Fit with the landscape: identity, data platform, hosting, integrations

**Risk and compliance**
- Regulatory compliance: applicable regulations and the controls needed
- Data residency: where data is stored, processed, backed up and supported from
- Security posture: security review outcome, vulnerability and patch history
- Privacy: personal data handled, data processing agreement

**Commercial**
- Total cost over the horizon: licences, infrastructure, staff time, migration, support
- Exit cost: data export, termination terms, effort to move away
- Licensing model: how cost grows with scale; licence compatibility
- Procurement lead time: vendor onboarding, legal and purchase approval

**Vendor and ecosystem**
- Vendor viability and lock-in: financial stability, proprietary formats, alternatives
- Support: support tiers, response times, availability commitment
- Ecosystem maturity: community, integrations, skills on the market

**Delivery and operations**
- Time to value and migration effort: effort to first production use, cut-over risk
- Team skills: current expertise, training, hiring
- Operability and observability: run effort, upgrades, on-call, fit with monitoring
- Scalability and resilience: measured limits against expected load, recovery objectives

Commercial and vendor evidence usually comes from vendors: anything not supplied by the user or checked with a tool in this session is `[unverified]`.

## Organisation overrides

Fill this in when deploying the skill to an organisation. A line without `[TODO]` takes precedence over the skill's defaults; a line still marked `[TODO]` is ignored.

- **Mandatory must-haves:** [TODO] for example "Data stays in the EU", "Single sign-on through the corporate identity provider"
- **Default weights:** [TODO] for example "Security posture: High"
- **Cost horizon:** [TODO] for example "3 years"
- **Standards to consult:** [TODO] links to the tech radar, approved-vendor list, architecture principles
- **Default classification:** [TODO]
- **Approver for decisions that are costly to reverse:** [TODO] for example "Architecture board"
- **Where accepted decisions are recorded:** [TODO] for example "ADR folder in the system's repository"
