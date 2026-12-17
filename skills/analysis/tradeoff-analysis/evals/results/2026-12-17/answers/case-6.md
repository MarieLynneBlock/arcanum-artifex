# Which date library should the internal admin dashboard use: date-fns or Day.js?

**Light**, because the library sits behind your own helper module, so replacing it later is a contained change.

**Recommendation: date-fns**, because it works on the built-in `Date` object, so nothing library-specific can leak past your helper; because its functions are imported one by one and checked at build time; and because bundle size, where Day.js is ahead, matters little for an internal tool.

Weights High 3 · Medium 2 · Low 1 (proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0.

| Criterion | Weight | date-fns | Day.js |
| --- | --- | --- | --- |
| Swap stays cheap (nothing leaks past the helper) | 3 | Strong: takes and returns built-in `Date` values (assumed) | Adequate: returns its own wrapper objects, which the helper must convert (assumed) |
| Mistakes caught at build time | 2 | Strong: written in TypeScript, each function imported explicitly (assumed) | Adequate: plugins extend one object at run time, so a missing plugin fails at run time (assumed) |
| Team familiarity with the API style | 2 | Adequate: not known (assumed) | Adequate: not known (assumed) |
| Bundle size | 1 | Adequate: only imported functions are bundled, but each adds weight (assumed) | Strong: very small core (assumed) |
| **Score** | | 6 + 4 + 2 + 1 = 13 / 16 (81%) | 3 + 2 + 2 + 2 = 9 / 16 (56%) |

**Choose Day.js instead if** the team already works in the Moment-style chaining API (Day.js familiarity becomes Strong) and the helper already hands out only built-in `Date` values or strings (Day.js swap becomes Strong). Both together give Day.js 14 / 16 (88%) against date-fns 13 / 16 (81%); either alone leaves date-fns ahead, 13 against 11 or 13 against 12.

**Assumptions:**

- Every rating rests on what I know of the two libraries, not on documentation checked here.
- Licence terms and maintenance status of both are `[unverified]`; check each project's repository before committing.
- I do not know what the dashboard uses for dates today, so there is no keep-current baseline. If built-in `Date` and `Intl` already cover your needs, say so and I will add that option.
- You named no criteria, so the four above and their weights are my proposal.

**Questions that could change this:**

1. Does the team already know one of the two styles: Moment-style chaining, or plain functions over `Date`?
2. Does the helper expose only built-in `Date` values and strings, or do library objects reach calling code?
3. Must the dashboard show times in zones other than the viewer's own? Both libraries need an add-on for that, and it would become a criterion of its own.
