# Which date library should sit behind the admin dashboard's date helper?

**Light**, because the library is hidden behind your own helper module: swapping it later means rewriting one module, not the dashboard.

Weights High 3 · Medium 2 · Low 1 (proposed, not confirmed). Ratings Strong 2 · Adequate 1 · Weak 0. Ergonomics and bundle size are Low because only the helper's authors touch the API, and an internal dashboard is less sensitive to download size.

| Criterion | Weight | Keep current (native `Date` + `Intl`) | date-fns | Day.js |
| --- | --- | --- | --- | --- |
| Feature coverage (format, parse, arithmetic, ranges, relative time) | 3 | Weak: `Intl` formats well, but parsing and arithmetic are hand-written | Strong: broad function set, including interval and range helpers (assumed) | Adequate: common cases covered, many through plugins you register (assumed) |
| Maintenance and ecosystem health | 2 | Strong: part of the platform, no dependency | Adequate (assumed) | Adequate (assumed) |
| Ergonomics for the helper's authors | 1 | Weak: mutable `Date`, zero-based months | Adequate: functional and immutable, one import per function | Strong: chainable, Moment-style API |
| Bundle size | 1 | Strong: nothing added | Strong: tree-shakes to what the helper imports (assumed) | Strong: small core plus chosen plugins (assumed) |
| **Score** | | 0+4+0+2 = **6 / 14 (43%)** | 6+2+1+2 = **11 / 14 (79%)** | 3+2+2+2 = **9 / 14 (64%)** |

**Recommendation: date-fns**, because it covers more of what dashboards typically need (date ranges, filters, durations) without extra plugins, its immutable functions are hard to misuse inside a helper, and any choice here is cheap to reverse. The margin over Day.js is two points, so this is a mild preference, not a strong one.

**Choose Day.js instead if** the helper only needs formatting, relative time and simple add/subtract, which makes Day.js coverage Strong: Day.js 6+2+2+2 = 12 / 14 (86%) against date-fns 11 / 14 (79%).

**Assumptions:** there is no date library today, so "keep current" means native `Date` and `Intl` inside the helper; no must-haves were given, so nothing is ruled out; ratings rest on general knowledge of the two APIs, not checked against current documentation in this session; maintenance activity, licences (believed permissive for both) and bundle sizes are `[unverified]`.

**Questions that could change this:**

1. Must the dashboard show or convert times across time zones (per user or per record)? If so, check each library's current time zone support first; it could decide the coverage rating.
2. Which operations does the helper actually need: formatting and relative time only, or ranges, intervals and business-day arithmetic?
3. Does your organisation have an approved-dependency list, or does the team already know Moment (which favours Day.js)?
