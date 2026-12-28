Before I write the paper I need one round of answers from you. A board paper stands or falls on the priorities and the hard constraints, and right now I would be guessing both: there is no repository or document for me to check here, and no organisation standards have been supplied.

**Decision as I understand it:** should the 40 services stay in separate repositories or move to a monorepo, judged over the next three years (horizon assumed)?

**Depth:** Full. It goes to the board, and moving 40 services' history, pipelines and working habits is expensive to reverse.

Short answers are fine. "Don't know" is a valid answer and becomes an open question in the paper.

## 1. What is driving this

1. What prompted the question (for example painful cross-service changes, dependency drift, duplicated pipeline configuration, onboarding)? Is there an incident or a figure behind it?
2. Does anyone already prefer one option: you, a team, a board member? I will record the preference and score that option like the others.

## 2. Today's set-up

I need this to rate "keep current" rather than invent its ratings.

3. How many teams own the 40 services, and how many languages and build systems are involved?
4. How often does one change span several services or a shared library, and how is shared code versioned and distributed today?
5. Which hosting platform and CI system do you use, and what are typical pipeline times, if you have them?
6. Are services released independently today?

## 3. Options

I propose three. Tell me which to drop or add.

- **Keep current:** 40 separate repositories, as they are.
- **Single monorepo:** all 40 services in one repository.
- **Hybrid:** a small number of repositories grouped by domain or team.

Say if "separate repositories plus investment in shared tooling" should be a fourth.

## 4. Must-haves

These are pass/fail: an option that fails one is dropped before scoring. Which of these are hard limits for you, and what is the threshold?

- Restricted code access: must some services be visible only to certain teams, contractors or suppliers?
- A regulatory, audit or security requirement to keep certain code separate.
- Independent deployment per service must remain possible.
- A budget ceiling, a deadline or a freeze period for any migration.
- Mandated standards: tech radar, architecture principles, approved tooling.

## 5. Proposed criteria and weights

You stated no priorities, so all of these are my proposals. Confirm, reweight, remove or add. They are fixed before scoring and I will not change them afterwards.

| Criterion | Proposed weight | Why |
| --- | --- | --- |
| Effort of cross-service changes and shared-code consistency | High | The main thing a monorepo claims to improve |
| Team autonomy and independent release | High | The main thing separate repositories protect |
| Build and CI operability: pipeline times, tooling to build and run | Medium | Grows with repository size; someone has to own it |
| Migration effort and cut-over risk | Medium | One-off, but it disrupts every team |
| Total cost over the horizon, including exit cost | Medium | Tooling, platform staff time, migration, cost of moving back |
| Ownership and access boundaries | Low | Only if it is not already a must-have above |
| Onboarding and discoverability | Low | A real difference, but rarely decisive |

## 6. For the paper itself

7. Is three years the right cost horizon?
8. Who owns the decision, who should be listed as consulted, and when does the board meet?
9. Can you share any figures on tooling cost or platform-team capacity? I will not quote vendor pricing or licence terms from memory, so anything you cannot supply is listed as unverified.

Once I have your answers I will write the full paper: recommendation first, then the scoring with the source of every rating, how easily the result could flip, and the conditions under which another option wins.

If you would rather see a first pass now, say so and I will write it on labelled assumptions. Expect it to come out provisional at best.
