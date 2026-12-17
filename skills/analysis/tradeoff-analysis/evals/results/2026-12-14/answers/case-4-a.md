# Trade-off analysis: Which CI platform should our team standardise on for the next three years?

## Questions I'd normally ask first

1. Where is your code hosted: GitHub.com, GitHub Enterprise Server, GitLab or Bitbucket?
2. What do you use for CI today? Is it Jenkins, nothing, or something else? How many pipelines?
3. Do you have any must-haves, such as on-prem or air-gapped builds, data residency, regulated workloads or an approved-vendor list?
4. Roughly how many build minutes do you use a month, and on which OS (Linux, Windows or macOS)?
5. Who owns the decision, and who would run Jenkins if you chose it?
6. Which matters most: low run effort, low cost or maximum flexibility?

Since I can't wait for your answers, I've gone ahead with the assumptions below. Any one of them could change the result.

| # | Assumption |
| --- | --- |
| A1 | Code is on GitHub.com |
| A2 | There's no established CI today (or only ad hoc scripts), so there are no Jenkins pipelines to migrate |
| A3 | Your only must-have is an automated build and test on every pull request |
| A4 | Cost horizon is 3 years. Small to mid-size team, mostly Linux builds |

---

**Status:** Proposed · **Date:** 2026-12-14 · **Owner:** [TODO] · **Classification:** Internal (no pricing or contract terms included)
**Depth:** Full. Rewriting pipelines, secrets and runner infrastructure costs weeks, and you'd live with the choice for years. · **Cost horizon:** 3 years (A4) · **Standards applied:** none provided
**Consulted:** none yet · **Approver:** [TODO]

## Options and must-haves

| Must-have | Keep current (no shared CI) | GitHub Actions | Jenkins |
| --- | --- | --- | --- |
| Automated build and test on every PR (A3) | Fail | Pass | Pass |
| Data residency or on-prem build requirement | Unknown | Unknown | Unknown |

Eliminated: Keep current, because it fails the PR-build must-have. **If you already run Jenkins, the Jenkins column becomes the baseline. Re-rate migration effort (see below).**

## Scoring

Weights: High 3 · Medium 2 · Low 1 (**Proposed, not confirmed**). Ratings: Strong 2 · Adequate 1 · Weak 0. Evidence: A = assumed; confidence L = low. You haven't given me any measured or documented evidence, so every rating is A/L.

| Criterion | Weight | Why this weight | GitHub Actions | Jenkins |
| --- | --- | --- | --- | --- |
| Total 3-year cost (licences/minutes, infrastructure, staff time) | 3 | Recurring cost over the whole horizon | Adequate · A/L: hosted-minute charges grow with volume `[unverified]` | Adequate · A/L: no licence fee `[unverified]`, but you pay for servers and admin time |
| Run effort (upgrades, patching, on-call) | 3 | Hidden ongoing cost for a small team | Strong · A/L: managed service, no controller to maintain | Weak · A/L: you patch and upgrade the controller, agents and plugins yourself |
| Security posture (supply chain, secrets) | 3 | CI holds deploy credentials | Adequate · A/L: risk from third-party actions, so pin versions | Adequate · A/L: plugin vulnerabilities depend on your patching discipline |
| Fit with landscape (SCM, identity) | 2 | Depends on A1 | Strong · A/L: built into GitHub | Adequate · A/L: integrates through plugins and webhooks |
| Pipeline flexibility (complex or on-prem builds) | 2 | Matters if builds are unusual | Adequate · A/L: self-hosted runners possible | Strong · A/L: Groovy pipelines and a large plugin ecosystem |
| Team skills | 2 | Unknown | Adequate · A/L | Adequate · A/L |
| Time to value and migration effort | 2 | Depends on A2 | Strong · A/L: workflow YAML lives in the repo, no server to set up | Adequate · A/L: you need to provision a controller and agents first |
| **Score** (max 2 × 17 = 34) | | | 3+6+3+4+2+2+4 = **24 / 34 (71%)** | 3+0+3+2+4+2+2 = **16 / 34 (47%)** |

## Sensitivity

**Robust under single changes.** GitHub Actions leads by D = 24 − 16 = **8**.

- **Weight changes.** Rating differences (GHA − Jenkins) are 0, +2, 0, +1, −1, 0 and +1. The biggest single effect on D is 2: dropping run effort from High to Medium leaves D = 6.
- **Rating changes.** All ratings are Low confidence. The largest weight is 3, so one rating change can cut D by at most 3, which leaves D = 5.
- No single change ties or reverses the result. I only tested single changes. **Breaking A1 and A2 together can flip it** (see below).

## Recommendation

**GitHub Actions**, provisionally. The method says the result is robust, but every rating is an assumption and the weights are only proposed.

- **Deciding factors:**
  1. Run effort: no Jenkins controller or plugins to patch.
  2. Native fit with GitHub (A1).
  3. Fast start with pipelines stored in the repo (A2).
- **Choose differently if:**
  - **You already have a substantial Jenkins estate.** Migration then becomes Weak for GHA and Strong for Jenkins, so GHA scores 20 and Jenkins 18 (D = 2, **Fragile**). Get a migration estimate before you decide.
  - **Your code isn't on GitHub, as well as having that Jenkins estate.** Fit for GHA drops to Weak (18 vs 18). That's a tie, so there's **no clear winner** and Jenkins (or your SCM's own CI) deserves a serious look.
  - **You need air-gapped or on-prem-only builds**, or have unusual build tooling. Flexibility and residency would move to must-haves, which favours Jenkins or self-hosted runners.
- **Outside the scores:** none stated. Tell me if you lean either way so I can record it.
- **Risks:**
  - GHA minute costs grow with volume. Mitigate with usage monitoring and self-hosted runners for heavy jobs.
  - Third-party actions bring supply-chain risk. Mitigate by pinning to commit SHAs and keeping an allow-list.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| Where code is hosted (A1) | [TODO] | Yes |
| Existing Jenkins pipelines and migration effort (A2) | [TODO] | Yes |
| On-prem, air-gapped or residency must-haves | [TODO] | Yes, could eliminate an option |
| GHA minute pricing and included quota for your plan `[unverified]` | [TODO] | Possibly, at high volume |
| Jenkins hosting and admin cost (FTE share) `[unverified]` | [TODO] | Possibly |
| Confirmation of the proposed weights | Decision owner | Yes, if run effort isn't actually a priority |

**Review by** 2027-06-14 · **Reopen if** the hosting platform changes, build volume grows a lot, or compliance adds on-prem requirements · **Next step:** answer the questions above (I'll re-rate only the affected rows), then record the accepted decision with `create-architectural-decision-record`.
