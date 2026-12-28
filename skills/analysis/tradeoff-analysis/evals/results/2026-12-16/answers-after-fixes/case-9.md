Before I write the board paper I need one short round of answers from you. A paper for an architecture board stands or falls on its priorities and hard constraints, and you have not stated any yet. If I guessed them, the recommendation would be mine, not yours.

**Decision:** Should our 40 services stay in separate repositories or move to a single monorepo?

**Depth:** Full. Moving 40 services, their pipelines and their history is costly to reverse, and the write-up is for a board.

**Options I plan to compare**

- **Keep current:** separate repositories (the baseline).
- **Monorepo:** all 40 services in one repository.
- **Hybrid (my suggestion, see question 6):** a small number of repositories grouped by domain or team.

I have no repository, pipeline code or earlier decision records to look at in this conversation, so everything about your current set-up has to come from you.

## Questions

Only the ones whose answer could change the result.

1. **What is driving this now?** For example: changes that span several services are painful, shared libraries drift between versions, pipeline configuration is duplicated 40 times, onboarding is slow. This sets the weights.
2. **Are there hard limits any option must meet?** For example: code that only certain people may see (regulated components, contractors, separation of duties), audit requirements on history, a mandated hosting or CI platform. These become pass/fail gates, not weighted criteria.
3. **How coupled are the services in practice?** Roughly how often does one change touch more than one repository, and how is shared code versioned and distributed today?
4. **What does the technical landscape look like?** Languages and build tools across the 40 services, the CI/CD platform, and whether a platform team has capacity to own monorepo build tooling.
5. **How is ownership organised?** Number of teams and engineers, and whether teams need to release independently on their own cadence.
6. **Should the hybrid option be included, and has anyone already stated a preference?** I will score a preferred option like the others and record the preference. If an earlier decision or ADR on this exists, please share it.
7. **What horizon and migration constraints apply?** I will use three years unless you say otherwise. Tell me about any delivery freeze, deadline or budget ceiling for the migration.

## Proposed criteria and weights

**Proposed, not confirmed.** You stated none, so all of these are mine. Please confirm, change or strike them before I score anything; I will not alter them after seeing the scores.

| Criterion | Proposed weight | Why I propose it |
| --- | --- | --- |
| Effort of changes that span services (atomic changes, shared code, consistent dependencies) | High (3) | The main thing a monorepo is meant to improve |
| Team autonomy and independent releases | High (3) | The main thing separate repositories protect |
| Migration effort and cut-over risk | Medium (2) | Zero for keep current, substantial for the others |
| Build and pipeline run effort at this scale (build times, tooling upkeep, on-call for the pipeline) | Medium (2) | Costs shift from 40 small pipelines to one large one |
| Access control and ownership boundaries | Medium (2) | Dropped as a weighted criterion if question 2 makes it a hard limit |
| Total cost over the horizon, including the cost of moving back | Medium (2) | Tooling, staff time and exit cost differ between the options |
| Team skills with the required tooling | Low (1) | Trainable, but it affects time to value |

## What happens next

Once I have your answers I will deliver the full paper: recommendation first, then must-haves, scored options with the source of every rating, the arithmetic, how easily the result could flip, and the conditions under which another option wins.

If you would rather see a first pass straight away, say so and I will produce one on the proposed weights above, with every gap labelled as an assumption.
