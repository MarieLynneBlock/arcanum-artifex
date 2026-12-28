# Which date library should the internal admin dashboard use behind its helper module?

**Light**, because the library sits behind your own helper module, so swapping it later means rewriting one module, not the dashboard.

Weights High 3 · Medium 2 · Low 1 (proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0.

| Criterion | Weight | Keep current (native `Date` + `Intl`, assumed) | date-fns | Day.js |
| --- | --- | --- | --- | --- |
| Feature coverage (formatting, arithmetic, parsing, time zones, locales) | 3 | Weak: `Intl` formats well, but arithmetic and parsing are hand-written (assumed) | Strong: broad set of standalone functions (assumed) | Adequate: small core; most needs met by plugins you register globally (assumed) |
| Fit behind the helper (plain `Date` in and out, no global set-up) | 2 | Strong: nothing to wrap | Strong: functions take and return native `Date`, so no library type leaks out of the helper | Adequate: helper must convert `Dayjs` objects back to `Date` and call `dayjs.extend` once at start-up |
| Footprint in the bundle | 1 | Strong: zero added | Adequate: tree-shakeable, size grows with the functions you import (assumed) | Strong: small core (assumed) |
| **Score** | | 6 / 12 (50%) | **11 / 12 (92%)** | 7 / 12 (58%) |

Footprint is Low because an internal dashboard is unlikely to be bandwidth-constrained. Team familiarity is left out: only the helper's maintainers touch the library's API.

**Recommendation: date-fns**, because it covers the most ground without plugins, and its native-`Date` style keeps the helper's public signatures library-free, which is exactly what makes your later swap cheap.

**Choose Day.js instead if** both hold together: Day.js's plugins cover everything you need (Feature coverage Strong) **and** you let the helper expose `Dayjs` objects (Fit Strong). That gives Day.js 12 / 12 (100%) against date-fns 11 / 12 (92%). Either change alone leaves date-fns ahead (10 or 9 against 11). Native `Date` only becomes competitive if the dashboard just formats dates for display: Feature coverage Adequate gives 9 / 12 (75%), still behind.

**Assumptions:** there is no date library today and the helper wraps native `Date`/`Intl`; the dashboard is a browser front end in TypeScript or JavaScript; it needs some date arithmetic and parsing, not only display. Licence terms and maintenance status of both libraries are [unverified]; check them before adding the dependency.

**Questions that could change this:**

1. Do you need time-zone conversion (for example, showing events in each user's or each site's zone)? Heavy time-zone use makes the plugin and add-on quality of each library worth testing first.
2. Is Moment, Day.js or date-fns already used elsewhere in your organisation, or named on a tech radar? An existing standard would usually decide this on its own.
3. Does the helper currently return library objects or plain `Date` values to its callers?
