# Reporting store: North vs South trade-off

## Questions I would normally ask first

1. **Numeric scale.** Is there an agreed mapping from ratings to points? Below I assume Strong = 3, Adequate = 2, Weak = 1 and High = 3, Medium = 2, Low = 1.
2. **Deal-breakers.** Is any criterion a hard gate? For example, would a licensing model that turns out to be Weak rule North out completely?
3. **Operating cost scope and horizon.** Does it include staffing and egress, and over how many years?
4. **Timing.** Is there time to run a short check on South's cost and North's licensing before the decision?

I've written the analysis on the assumptions in point 1, with no hard gates. The weights are agreed, so I've left them as they are.

---

## Summary

**South is slightly ahead (22 vs 20 out of 24), but the gap is too small to trust yet.** Two inputs that are not well evidenced decide the result: South's operating cost, which comes from the vendor, and North's licensing, which is assumed. If either is wrong in the plausible direction, the gap disappears. The scores do not yet support a firm decision. Check those two ratings first. They are cheap to check, and nothing else changes the outcome.

## Criteria and weights

| Criterion | Weight | Points |
|---|---|---|
| Query flexibility | High | 3 |
| Operating cost | Medium | 2 |
| Team skills | Medium | 2 |
| Licensing | Low | 1 |

## Scored matrix

| Criterion (weight) | North | Evidence | South | Evidence |
|---|---|---|---|---|
| Query flexibility (3) | Strong, 3 → **9** | Measured in PoC, high | Strong, 3 → **9** | Measured, high |
| Operating cost (2) | Adequate, 2 → **4** | Measured, high | Strong, 3 → **6** | Vendor estimate, **medium** |
| Team skills (2) | Strong, 3 → **6** | Team judgement, high | Adequate, 2 → **4** | Team judgement, high |
| Licensing (1) | Weak, 1 → **1** | Assumed, **low** | Strong, 3 → **3** | Contract reviewed, high |
| **Total (max 24)** | **20** | | **22** | |

## What the numbers say

- **The most important criterion doesn't separate them.** Both platforms are Strong on query flexibility, and both ratings were measured. That is reassuring, because either platform meets the main need. It also means the decision rests on the Medium and Low criteria.
- **On cost and skills, each platform wins one.** North's team-skills lead (+2) cancels out South's operating-cost lead (+2). The North skills rating is solid. The South cost rating is not: it is the vendor's own figure, and vendor figures usually come in low.
- **Licensing decides it.** South's 2-point lead comes entirely from licensing, the Low-weight criterion. North's side of that comparison is an assumption held with low confidence.

## Sensitivity: how fragile is the result?

| Scenario | North | South | Outcome |
|---|---|---|---|
| As scored | 20 | 22 | South +2 |
| South cost is really Adequate (vendor estimate optimistic) | 20 | 20 | **Tie** |
| North licensing is really Adequate | 21 | 22 | South +1 |
| North licensing is really Strong | 22 | 22 | **Tie** |
| Both of the above (South cost Adequate, North licensing Adequate) | 21 | 20 | **North +1** |

**Reading:** South only stays ahead if both uncertain ratings hold. One plausible correction ties the scores, and two reverse the result. None of the high-confidence ratings could change the outcome unless they were wrong, so the uncertainty is concentrated in two places.

## Confidence in the conclusion

**Low to medium.** The measured and high-confidence ratings cancel out. What is left to decide between the platforms is a medium-confidence vendor estimate and a low-confidence assumption.

## Recommendation

1. **Don't sign off on the score alone yet.** South is the provisional front-runner, but the 2-point margin is within what the evidence can actually support.
2. **Check South's operating cost independently.** Model it on your own workload, ideally by extending the query-flexibility PoC to record compute and storage use. If it holds up as Strong, South's lead is real.
3. **Replace the North licensing assumption with a review.** Ask procurement or legal to read North's licence terms, as was done for South's contract. This should take little effort.
4. **Score again after both checks.** If South still leads, choose South and plan for the team-skills gap (training or a ramp-up period), because the team rated themselves only Adequate on it. If the scores tie, use the criterion the team trusts most, team skills (high confidence), as the tie-breaker. That would favour North.

## What would change this

- Any hard gate on licensing or cost (question 2) would override the weighted totals.
- A different point scale (for example 1/3/9, which stretches the gaps between ratings) would increase South's licensing advantage. Agree the scale before re-scoring.

## Assumptions (labelled)

- Linear 3/2/1 scale for both ratings and weights.
- No criterion is a hard gate.
- "Measured" ratings are high confidence, as you instructed.
- Totals are compared directly. Confidence is shown alongside the scores, not used to reduce them.
