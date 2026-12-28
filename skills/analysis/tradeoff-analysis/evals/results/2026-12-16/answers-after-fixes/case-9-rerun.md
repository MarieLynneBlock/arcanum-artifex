Before I write the board paper I need one round of answers from you. The result depends on priorities and hard limits that I would otherwise have to guess, and a board paper should not rest on my guesses.

**Decision:** Should the 40 services stay in separate repositories or move into a single monorepo, for the next three years (horizon assumed)?

**Depth:** Full. Moving 40 services changes every team's build, release pipeline and history, so it is costly to reverse, and the write-up is for a board.

## Options I plan to compare

- **Keep current:** one repository per service.
- **Monorepo:** all 40 services in one repository.
- **Grouped repositories** (my suggestion): a handful of repositories, one per domain or team. Say so if you want it left out.

## Proposed criteria and weights

Proposed, not confirmed. You stated none, so all six are mine.

| Criterion | Weight | Why it separates the options |
| --- | --- | --- |
| Effort of changes that span services | High (3) | The main thing a monorepo changes: one change and one review instead of coordinated releases |
| Team autonomy and independent releases | High (3) | Separate repositories give this by default; a monorepo has to build it |
| Build and pipeline speed | Medium (2) | A single repository needs selective builds to stay fast at 40 services |
| Consistency of dependencies and standards | Medium (2) | Easier to enforce in one place; tends to drift across 40 |
| Migration effort and cut-over risk | Medium (2) | None for keep current, largest for the monorepo |
| Total cost over three years, including the cost of reverting | Medium (2) | Tooling, pipeline compute and the staff time to run it |

No must-haves so far; question 5 checks for them.

## Questions

1. What prompted this: painful cross-service changes, dependency drift, or something else?
2. Roughly how often does one change touch more than one service, and how much code do the services share?
3. How many teams own the 40 services, and must each release on its own schedule?
4. Is there one language and build tool across the services, or several?
5. Are there hard limits: code only some people may see, regulatory separation, external contractors, or limits of your source hosting or pipeline platform?
6. Is there a team with the capacity to own shared build tooling?
7. Do the weights above match the board's priorities, and is three years the right horizon?

With these answered I will rate each option, show where every rating came from, calculate the scores, and state how easily the result could flip and under which conditions another option wins. Anything you cannot answer I will carry as a labelled assumption and an open question for the board.
