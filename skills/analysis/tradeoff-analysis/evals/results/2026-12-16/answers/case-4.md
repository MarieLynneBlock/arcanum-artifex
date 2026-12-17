# Trade-off analysis: Should our CI run on GitHub Actions or Jenkins for the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because moving CI means rewriting every pipeline, so the choice is costly to reverse · **Cost horizon:** 3 years (assumed)

This is a first pass. You gave me no priorities or constraints and I have no workspace to inspect, so the criteria, the weights and every rating below are my assumptions. The questions that would firm it up are at the end.

## Recommendation

**GitHub Actions, provisionally.** Check first: how much effort Jenkins would really cost you to run, and whether your code is hosted on GitHub. Those two assumed ratings carry most of the result.

- **Deciding factors:**
  - Run effort: with hosted runners there is no CI server for you to patch, upgrade and keep available; Jenkins is a service you operate yourselves.
  - Fit: Actions sits next to the code and pull requests, if that code is on GitHub.
- **Choose differently if:**
  - Your code is not on GitHub and will not move there → Jenkins. Fit becomes Weak for Actions and Strong for Jenkins: Actions 10 / 20, Jenkins 12 / 20.
  - You already run Jenkins well at little effort (run effort Strong) → Actions 16, Jenkins 15. That alone is not enough. It tips to Jenkins only together with one of:
    - Jenkins being clearly cheaper at your build volume (cost Strong) → Actions 16, Jenkins 17;
    - a build need that Actions runners cannot meet (control Weak for Actions) → Actions 14, Jenkins 15.
- **Outside the scores:** if your code lives on another host, Actions is in practice not an option, whatever the numbers say. You stated no preference for either tool.
- **Risks:**
  - Workflows depend on third-party actions → pin them to a commit and restrict which ones are allowed.
  - Hosted-runner cost grows with build minutes → track usage and move heavy jobs to self-hosted runners.
  - Workflow files are GitHub-specific → keep build logic in scripts the workflow calls, so a later move is cheaper.

## Options and must-haves

- **GitHub Actions** and **Jenkins**.
- **Keep current:** not scored. I do not know what you run today; it may be one of these two.
- **Must-haves:** none stated, so neither option is eliminated. Any hard limit you have (see the open questions) could still rule one out.

## Scoring

Weights High 3 · Medium 2 · Low 1 (Proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | GitHub Actions | Jenkins |
| --- | --- | --- | --- |
| Run effort (added: the options differ most here) | 3 | Strong · A/L: hosted runners, no server to maintain → 6 | Weak · A/L: controller, agents and plugins to upgrade and patch yourselves → 0 |
| Fit with your landscape (added: depends on where the code lives) | 3 | Strong · A/L: built into the code host, assuming GitHub → 6 | Adequate · A/L: works with any code host, but is integrated through plugins → 3 |
| Total cost over 3 years, including exit (added: different cost structures) | 2 | Adequate · A/L: usage-based, pricing `[unverified]` → 2 | Adequate · A/L: no licence fee `[unverified]`, but infrastructure and staff time → 2 |
| Control over build environments and pipeline logic (added: Jenkins's main strength) | 2 | Adequate · A/L: self-hosted runners cover most special cases → 2 | Strong · A/L: any hardware, network or pipeline shape → 4 |
| **Score** | | 6 + 6 + 2 + 2 = **16 / 20 (80%)** | 0 + 3 + 2 + 4 = **9 / 20 (45%)** |

Stated criteria only: not applicable. You stated none, so all four criteria are mine and the whole result rests on them.

## Sensitivity

**Provisional.** Margin between the top two: 7 points. Single changes that tie or reverse it: none, because no single change can move the margin by more than 6. Low-confidence ratings sit on criteria carrying 10 of 10 weight points. Only single changes were tested; the conditions above show two-change cases that do reverse it.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Where is your code hosted? | You tell me | Yes: off GitHub, Jenkins leads 12 to 10 |
| What runs your CI today, and how many pipelines? | You tell me | Yes: adds the keep-current baseline and a migration-effort criterion |
| Does someone already run Jenkins for you, and at what effort? | Ask the team that would own it | Yes, together with cost or control |
| Build volume, and special needs (isolated network, specific hardware or operating systems) | Usage figures from the current system; your requirements | Yes, together with run effort |
| Hard limits: data residency, self-hosting, approved vendors | Your security and architecture standards | Yes: a must-have could eliminate an option |
| Actions pricing and included minutes `[unverified]`; Jenkins licence cost `[unverified]` | Official pricing and licence pages | No on its own: cost is weighted Medium |
| Weights are proposed, not confirmed | You confirm or change them | No on its own: no single weight change reverses the result |

**Reopen if** your code host changes, or a build requirement appears that Actions runners cannot meet · **Next step:** answer the first three questions and I will re-score with a keep-current baseline; once you accept the result, record it as an architectural decision record.
