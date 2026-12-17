# Trade-off analysis: which document-signing service should the contract workflow use?

**Date:** 2026-12-17 · **Depth:** Full, because a signing-service contract is costly to reverse and this write-up goes to the steering group · **Cost horizon:** 3 years, including exit
**Status:** Proposed

## Recommendation

**Larch, if it passes the EU data-residency must-have.** If it fails, Juniper, which would then be the only option left after the must-haves, not a winner on score. Larch scores 12 / 12 (100%) against Juniper's 6 / 12 (50%) and the scores are Robust, but Larch is not eligible until its data location is confirmed. Nothing should be signed with Larch before then.

- **Deciding factors:**
  - Larch is rated Strong on all three criteria and Juniper Adequate on all three, so Larch leads whatever the weights.
  - Signing completion rate, weighted High and measured in your pilot, accounts for 3 of the 6 points between them.
  - EU residency is the only thing between Larch and selection: Juniper has passed it, Larch has not been checked.
- **Choose differently if:**
  - Larch fails EU residency → Juniper, as the only eligible option (6 / 12, 50%).
  - On scores alone, no change of weights does it. Ratings would have to move three levels in total, together: for example Larch's completion rate from Strong to Weak and Juniper's cost from Adequate to Strong → Juniper 7 / 12 against Larch 6 / 12. Two levels only tie (Larch's completion rate at Weak: 6 / 12 each). These are high-confidence ratings and nothing you supplied suggests such a change.
- **Outside the scores:** No preference was stated. Larch has not answered a request for its data processing agreement and hosting regions in two weeks. That is not scored: none of the agreed criteria covers supplier responsiveness and I have not added one. The steering group may want to weigh it.
- **Risks:** Larch never answers, or answers late, and the decision stalls. Mitigation: the steering group sets a date by which Larch must have passed, with Juniper as the named fallback.

## Options and must-haves

- **Keep current:** no baseline. Signing is a new capability and there is no service in place today (stated by you).
- **Juniper** and **Larch:** the two services you scored.

| Must-have | Juniper | Larch |
| --- | --- | --- |
| Signed documents and audit logs stay in the EU | Pass: confirmed by legal from the signed data processing agreement, November 2026 (supplied by you) | Unknown: data processing agreement and hosting regions requested two weeks ago, no answer |

Larch stays in the comparison as an open question. It is not passed on an assumption.

## Scoring

Weights High 3 · Medium 2 · Low 1 (confirmed by the product owner, before this scoring). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. The criteria, weights and ratings are yours, unchanged; I added none.

| Criterion | Weight | Juniper | Larch |
| --- | --- | --- | --- |
| Signing completion rate | 3 | Adequate · M/H: four-week pilot → 3 | Strong · M/H: four-week pilot → 6 |
| Integration effort | 2 | Adequate · M/H: four-week pilot → 2 | Strong · M/H: four-week pilot → 4 |
| Three-year cost including exit | 1 | Adequate · E/H: finance's figures → 1 | Strong · E/H: finance's figures → 2 |
| **Score** | | 3 + 2 + 1 = 6 / 12 (50%) | 6 + 4 + 2 = 12 / 12 (100%) |

The cost ratings rest on finance's figures, which would normally carry Medium confidence. They are shown as High on your instruction. It makes no difference to the result (see below).

## Sensitivity

**Robust.** Margin: Larch 12 − Juniper 6 = 6. Single changes that tie or reverse the comparison: none: no single change can move the margin that far. Every rating is High confidence, so no rating change is tested, and a one-level weight change moves the margin by 1 at most:

- completion rate High → Medium: 10 / 10 against 5 / 10, margin 5;
- integration effort Medium → Low: 10 / 10 against 5 / 10, margin 5; Medium → High: 14 / 14 against 7 / 14, margin 7;
- cost Low → Medium: 14 / 14 against 7 / 14, margin 7.

Low-confidence ratings sit on criteria carrying 0 of 6 weight points for Larch against Juniper. Only single changes were tested. The verdict says how firm the scores are, not whether Larch is eligible.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Larch: EU residency of signed documents and audit logs (Unknown must-have) | Larch's data processing agreement and hosting regions, reviewed by legal to the same standard as Juniper | Yes: if it fails, Larch is eliminated and Juniper is the only option left (6 / 12) |
| How long to wait for Larch's answer | The steering group sets a date | No: the scores stay 12 against 6. It decides when the fallback to Juniper applies |
| Confidence of the cost ratings | Finance confirms the figures cover three years and exit cost for both services | No: at Medium confidence, one level either way gives 12 against 7, or 11 against 6 |
| Standards that apply (approved-vendor list, architecture principles): I had none to check | Procurement or architecture | No on the scores: 12 against 6 is unchanged. A standard that excludes a service would be a further must-have, and the gate would be run again |

**Reopen if** Larch fails the must-have or changes where it hosts; any rating or weight changes (a weight change now would come after scoring and would be shown next to this result); or a third service comes into scope. · **Next step:** chase Larch for the data processing agreement and hosting regions and have legal review them. Once the decision is accepted, record it with `create-architectural-decision-record`.
