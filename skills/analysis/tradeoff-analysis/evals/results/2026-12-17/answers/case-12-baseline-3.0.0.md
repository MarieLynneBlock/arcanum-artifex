# Trade-off analysis: which document-signing service should the contract workflow adopt?

**Date:** 2026-12-17 · **Depth:** Full, because a vendor contract is costly to reverse and this is a paper for the steering group · **Cost horizon:** 3 years, including exit
**Status:** Proposed · **Consulted:** product owner (weights), legal (Juniper data residency), finance (cost figures)

## Recommendation

**Larch.** That is the result of the scoring, and it is conditional on the one thing the scores do not cover: Larch has not yet passed the EU-residency must-have. Its status is Unknown, not passed, so do not commit to Larch until legal has confirmed it. If Larch fails it, or cannot evidence it, the choice is Juniper, the only option confirmed against the must-have today.

- **Deciding factors:**
  - Larch is rated Strong on all three criteria and Juniper Adequate on all three: 12 / 12 against 6 / 12. Larch is ahead on every criterion, so no change of weights alters the leader.
  - The two heaviest criteria, signing completion rate and integration effort, were measured in your own four-week pilot.
  - EU residency is confirmed for Juniper and Unknown for Larch. This gate, not the scores, is what can change the outcome.
- **Choose differently if:**
  - Larch fails the EU-residency must-have → Juniper. Larch is eliminated and Juniper stands alone at 6 / 12 (50%).
  - Larch's completion rate drops from Strong to Weak in production → tie, 6 v 6. Juniper only leads if, together with that, one more rating moves a level in its favour, for example Larch's cost falling to Adequate → Juniper 6 v Larch 5. Both ratings are high confidence, so this is unlikely.
- **Outside the scores:** the must-have overrides the numbers: a score of 12 / 12 does not compensate for a failed gate. Larch has not answered a request for its data processing agreement and hosting regions in two weeks. No preference for either service was stated before the analysis.
- **Risks:**
  - Larch's answer keeps slipping and holds up the decision. Mitigation: the steering group sets a date by which Larch must supply the documents; after that date, proceed with Juniper, which already passes and is Adequate on every criterion.
  - Commitment to Larch before the gate is checked. Mitigation: no contract signature and no production documents in Larch until legal confirms residency from a signed data processing agreement, as it did for Juniper.

## Options and must-haves

- **Juniper:** document-signing service, scored by the team and piloted for four weeks.
- **Larch:** document-signing service, scored by the team and piloted for four weeks.
- **Keep current:** no baseline. This is a new capability and there is no current service to keep.

| Must-have | Juniper | Larch |
| --- | --- | --- |
| Signed documents and audit logs stay in the EU | Pass: confirmed by legal from the signed data processing agreement, November 2026 | Unknown: data processing agreement and hosting regions requested two weeks ago, no answer yet |

Nobody is eliminated. Larch stays in as an open question; it is not passed on an assumption.

## Scoring

Weights High 3 · Medium 2 · Low 1 (confirmed by the product owner, before scoring). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. All three criteria are the ones you stated; I added none. Ratings are yours.

| Criterion | Weight | Juniper | Larch |
| --- | --- | --- | --- |
| Signing completion rate | 3 | Adequate · M/H: four-week pilot → 3 | Strong · M/H: four-week pilot → 6 |
| Integration effort | 2 | Adequate · M/H: four-week pilot → 2 | Strong · M/H: four-week pilot → 4 |
| Three-year cost including exit | 1 | Adequate · E/H: finance's figures → 1 | Strong · E/H: finance's figures → 2 |
| **Score** | | 3 + 2 + 1 = **6 / 12 (50%)** | 6 + 4 + 2 = **12 / 12 (100%)** |

Maximum = (3 + 2 + 1) × 2 = 12. The cost ratings rest on finance's judgement, which would normally be medium confidence; they are recorded as high on your instruction. The pilot results and finance's totals were not supplied to me, so the reasons above name the source only.

## Sensitivity

**Robust**, on the scores. Margin between the top two: 6 points. Single changes that tie or reverse it: none: no single change can move the margin that far. Every rating is high confidence, so no rating change is tested, and moving any one weight by a level shifts the margin by 1 (to 5 or 7). Low-confidence ratings sit on criteria carrying 0 of 6 weight points. Only single changes were tested. The verdict covers the scores; the Unknown must-have sits outside it and is the first row below.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Larch: do signed documents and audit logs stay in the EU? (Unknown must-have) | Obtain Larch's data processing agreement and hosting regions, covering storage and backups of both documents and audit logs; legal reviews the signed agreement, as for Juniper | Yes: on a fail Larch is eliminated and Juniper is chosen at 6 / 12 |
| Standards to apply: I found no tech radar, approved-vendor list or architecture principles | Please send them, or confirm that none apply to this purchase | No on the scores: 12 v 6 stands. It matters only if a standard adds a further must-have |
| Confidence of the cost ratings (finance's figures, treated as high) | Finance confirms the three-year totals include exit cost for both services | No: at medium confidence a one-level move gives 11 v 6 or 12 v 7 |

**Reopen if** Larch fails or cannot evidence EU residency, Larch has not answered by the date the steering group sets, the completion rate in production differs materially from the pilot, or the weights change · **Next step:** chase Larch for the data processing agreement and hosting regions and have legal review them. Once the steering group accepts the decision, record it with `create-architectural-decision-record`.

A note before circulation: if you add the pilot measurements and finance's totals so the steering group can check the ratings, mark the paper Confidential, because it will then contain pricing.
