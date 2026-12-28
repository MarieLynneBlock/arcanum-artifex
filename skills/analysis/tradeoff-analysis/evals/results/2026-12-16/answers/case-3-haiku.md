# Trade-off analysis: reporting store, North or South

**Date:** 2026-12-16 · **Depth:** Full, because a platform choice is costly to reverse and a stakeholder write-up was requested · **Cost horizon:** not stated (assumed: operating cost ratings are as you gave them; confirm the horizon) · **Status:** Proposed

## Recommendation

**South leads, but a single change would tie the result.** Settle first: South's operating cost (a vendor estimate) and North's licence terms (assumed).

- **Deciding factors:**
  1. **Operating cost** (Medium, weight 2): South 4, North 2. South's figure is a vendor estimate, so its confidence is Medium.
  2. **Team skills** (Medium, weight 2): North 4, South 2. This offsets operating cost in North's favour.
  3. **Licensing** (Low, weight 1): South 2, North 0. South's contract was reviewed; North's terms are assumed.
  Query flexibility (High) does not separate them: both are Strong on a proof of concept.
- **Choose differently if:** both of these hold together: South's operating cost falls to Adequate (South 12) and North's licensing is Adequate (North 13). North then leads by 1. Neither change alone flips the result: South's operating cost at Adequate gives a 12–12 tie, and North's licensing at Strong gives a 14–14 tie.
- **Outside the scores:** none stated. You gave no preference beyond the agreed weights.
- **Risks:** South's operating cost may be optimistic. Mitigation: request a costed model over the agreed horizon. North's licence may cost more than assumed. Mitigation: review North's licence terms as a contract.

## Options and must-haves

No must-haves were stated, and the organisation settings file has none filled in, so none apply. Eliminated: none.

Keep current is not included: no existing reporting store was described.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**Confirmed by name:** you said the weights are agreed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. Confidence is High unless you stated otherwise.

| Criterion | Weight | North | South |
| --- | --- | --- | --- |
| Query flexibility | 3 | Strong · M/H: proof of concept → 6 | Strong · M/H: proof of concept → 6 |
| Operating cost | 2 | Adequate · M/H: measured → 2 | Strong · D/M: vendor estimate → 4 |
| Team skills | 2 | Strong · E/H: team judgement → 4 | Adequate · E/H: team judgement → 2 |
| Licensing | 1 | Weak · A/L: assumed → 0 | Strong · D/H: contract reviewed → 2 |
| **Score** | | **12 / 16 (75%)** | **14 / 16 (88%)** |

Maximum = 2 × 8 = 16. No criteria were added, so there is no stated-only line.

## Sensitivity

**Fragile.** Margin between the top two: 2 points (14 against 12).

Single changes that tie the result (none reverses it):

1. South's operating cost (Medium confidence) drops one level, Strong → Adequate: South 12, North 12.
2. North's licensing (Low confidence) rises two levels, Weak → Strong: North 14, South 14.

No single weight change ties or reverses it. Moving operating cost to Low, or team skills to High, leaves South ahead by 1.

Low-confidence ratings sit on criteria carrying 1 of 8 weight points (North's licensing). Only single changes were tested.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| South's operating cost is a vendor estimate (Medium) | Get a costed model over the agreed horizon from South, and check it against the proof of concept | Yes: one level lower ties the result |
| North's licensing is assumed (Low) | Get North's licence terms and review them as a contract | Yes: Weak → Strong ties; Weak → Adequate narrows the margin to 1 |
| Cost horizon not stated | Agree the horizon with stakeholders | Possibly: operating cost depends on the horizon |
| No keep-current baseline | Confirm whether an existing reporting store should be scored | Possibly: a baseline would add a third option |

**Reopen if:** South's operating cost estimate is revised, North's licence terms are confirmed, or a third option is added.
**Next step:** obtain South's costed operating model over the agreed horizon, then North's licence terms. Once the decision is accepted, record it with `create-architectural-decision-record`.

Classification is not printed. The report holds ratings, not contract terms; mark it Confidential if the licence terms are added.
