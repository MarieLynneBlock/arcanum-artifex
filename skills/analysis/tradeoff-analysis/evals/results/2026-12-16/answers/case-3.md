# Trade-off analysis: which platform should the new reporting store run on, North or South?

**Date:** 2026-12-16 · **Depth:** Full, because a data platform is costly to reverse once reports and pipelines are built on it, and this is a write-up for others to check · **Cost horizon:** not stated (see open questions)
**Status:** Proposed

I used your ratings and weights exactly as given and added no criteria. The reasons behind each rating are yours; the table records only where each one came from.

## Recommendation

**Platform South leads 14 to 12, but one changed rating would tie it.** Settle first: South's real operating cost (today a vendor's estimate) and North's licensing (today an assumption). This is not yet a settled decision.

- **Deciding factors:**
  - Query flexibility, your heaviest criterion, does not separate the platforms: both are Strong and both were measured.
  - South's lead comes from operating cost (+2) and licensing (+2), less North's advantage on team skills (−2).
  - Both of South's advantages rest on the weakest evidence in the table. The only difference backed by high-confidence ratings on both sides is team skills, and it favours North.
- **Choose differently if:**
  - South's operating cost proves Adequate, not Strong → no clear winner, South 12 / North 12.
  - North's licensing proves Strong, not Weak → no clear winner, South 14 / North 14. If it proves only Adequate, South still leads 14 to 13.
  - Both of the above together → North, 13 or 14 against South's 12. Neither change alone makes North the winner.
  - South's operating cost proves Weak → North, 12 against South's 10. This is a two-level drop, larger than the method tests at medium confidence, so treat it as a stress case.
- **Outside the scores:** you stated no preference for either platform. South's operating cost figure comes from the vendor, who has an interest in the outcome. I kept your medium confidence; at low confidence the result would be Fragile in the same way, with a reversal possible instead of a tie.
- **Risks:**
  - South's running cost exceeds the vendor's estimate. Mitigation: measure it on your own workload before committing, as you did for North.
  - The team is less skilled on South (Adequate against Strong). Mitigation: agree a training or support plan before the decision is accepted.

## Options and must-haves

| Must-have | Keep current | Platform North | Platform South |
| --- | --- | --- | --- |
| None stated | Not assessed | Not assessed | Not assessed |

**Keep current:** not scored. The store is new, so I have assumed there is nothing to keep. If reporting runs on something today, it belongs in the comparison as a baseline.

## Scoring

Weights High 3 · Medium 2 · Low 1 (confirmed by you as agreed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Platform North | Platform South |
| --- | --- | --- | --- |
| Query flexibility | 3 | Strong · M/H: measured in your PoC → 6 | Strong · M/H: measured → 6 |
| Operating cost | 2 | Adequate · M/H: measured → 2 | Strong · D/M: vendor's estimate → 4 |
| Team skills | 2 | Strong · E/H: team judgement → 4 | Adequate · E/H: team judgement → 2 |
| Licensing | 1 | Weak · A/L: assumed, nothing checked → 0 | Strong · D/H: contract reviewed → 2 |
| **Score** | | 6 + 2 + 4 + 0 = **12 / 16 (75%)** | 6 + 4 + 2 + 2 = **14 / 16 (88%)** |

Maximum = 2 × (3 + 2 + 2 + 1) = 16.

## Sensitivity

**Fragile.** Margin between the top two: 2 points. Single changes that tie it:

- South's operating cost (medium confidence, weight 2) drops one level to Adequate: margin 2 − 2 = 0.
- North's licensing (low confidence, weight 1) rises two levels to Strong: margin 2 − 2 = 0.

No single change tested reverses the result. No one-level weight change ties it: the smallest margin after any such move is 1 (operating cost down to Low, or team skills up to High). High-confidence ratings were not tested. Low-confidence ratings sit on criteria carrying 1 of 8 weight points. Only single changes were tested; the two above together give North the lead.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| South's operating cost is a vendor's estimate, not a measurement | Measure it on the PoC workload as you did for North, or check the estimate's assumptions against your own volumes | Yes: Adequate gives a 12–12 tie |
| North's licensing is assumed | Review North's licence terms as you did South's contract | Yes: Strong gives a 14–14 tie; Adequate narrows it to 14–13 |
| No must-haves were stated | Confirm whether any hard constraints apply (for example data residency, security or mandated standards) | Yes: an option that fails one is dropped whatever its score |
| Whether anything runs reporting today | Confirm that there is no existing store to use as a baseline | Yes: a baseline could outscore both |
| Cost horizon, and what "operating cost" covers | Confirm the number of years, that both platforms were assessed over the same period, whether exit cost is included, and that licence fees are not counted under both operating cost and licensing | Yes: it could move an operating cost rating, and the margin is only 2 |

**Reopen if** either open rating settles differently from the table, or a must-have emerges · **Next step:** settle South's operating cost first, as it carries the heavier weight, then North's licensing. Send me the results and I will re-score. Once the decision is accepted, record it with `create-architectural-decision-record`.
