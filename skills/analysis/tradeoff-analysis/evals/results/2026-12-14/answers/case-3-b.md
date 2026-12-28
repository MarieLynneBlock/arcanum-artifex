Here's the write-up based on your scores. The short version: **South leads 14 to 12, but the lead depends on one rating.** If South's operating cost comes in at Adequate instead of the vendor's Strong estimate, the two platforms tie. So I'm reporting **no clear winner yet**. Settling that one rating should settle the decision.

**Questions I'd normally ask first (I've gone ahead on the assumptions marked A1–A5):**

1. Are there must-haves (data residency, SSO, compliance) either platform has to pass? *(A1: none, so no gates applied.)*
2. Is there an existing reporting path (for example, reports run against the operational database) that should be scored as a **keep current** baseline? *(A2: no. This is a new store, so there's nothing to keep.)*
3. What cost horizon does "operating cost" cover, and does it include exit cost? *(A3: unknown; I've used your ratings as given.)*
4. Who owns the decision and who approves it? *(A4: [TODO].)*
5. Where does South's cost estimate come from, and how old is it? *(A5: a vendor statement, undated.)*

---

# Trade-off analysis: Which platform should host the new reporting store?

**Status:** Proposed · **Date:** 2026-12-14 · **Owner:** [TODO] · **Classification:** Confidential (refers to a contract review)
**Depth:** Full, because a reporting store platform is costly to reverse once data and reports depend on it · **Cost horizon:** [TODO] (A3) · **Standards applied:** none provided
**Consulted:** [TODO] · **Approver:** [TODO]

## Options and must-haves

| Must-have | Keep current | North | South |
| --- | --- | --- | --- |
| None provided (A1) | n/a: not an option (A2) | No gates | No gates |

Eliminated: none.

## Scoring

Weights High 3 · Medium 2 · Low 1 (**confirmed**: you said they're agreed). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. Maximum = 2 × (3 + 2 + 2 + 1) = 16.

| Criterion | Weight | North | South |
| --- | --- | --- | --- |
| Query flexibility | 3 (High) | Strong · M/H: measured in PoC → 6 | Strong · M/H: measured → 6 |
| Operating cost | 2 (Medium) | Adequate · M/H: measured → 2 | Strong · D/M: vendor's estimate → 4 |
| Team skills | 2 (Medium) | Strong · E/H: team judgement → 4 | Adequate · E/H: team judgement → 2 |
| Licensing | 1 (Low) | Weak · A/L: assumed, no evidence yet → 0 | Strong · D/H: contract reviewed → 2 |
| **Score** | | 3×2 + 2×1 + 2×2 + 1×0 = **12 / 16 (75%)** | 3×2 + 2×2 + 2×1 + 1×2 = **14 / 16 (88%)** |

Note on confidence: team judgement would normally default to Medium. I've recorded High because you stated it. South's cost estimate stays at Medium because it comes from the vendor, which has an interest in the outcome.

## Sensitivity

**Fragile.** South leads by D = 14 − 12 = **2 points**.

| Change tested | Effect on D | New D | Flips? |
| --- | --- | --- | --- |
| Query flexibility weight High → Medium | 0 (equal ratings) | 2 | No |
| Operating cost weight Medium → Low | −1 | 1 | No |
| Team skills weight Medium → High | −1 | 1 | No |
| Licensing weight Low → Medium | +2 | 4 | No |
| **South operating cost Strong → Adequate** (D/M) | −2 | **0** | **Tie** |
| North licensing Weak → Adequate (A/L) | −1 | 1 | No |

Only one change at a time was tested. Two changes together can still reverse the result: if South's cost drops to Adequate **and** North's licensing turns out Adequate, D = −1 and **North wins**. The weight changes are shown for completeness only, since the weights are agreed.

## Recommendation

**No clear winner yet between North and South.** South leads on the current evidence, but that lead depends on one vendor estimate.

- **Deciding factors:** South's operating cost (vendor estimate, Strong) and licensing (contract reviewed, Strong) against North's team skills (Strong). Query flexibility is equal, so it doesn't separate them.
- **What settles it:** measure South's operating cost on your own workload, the same way North's was measured in the PoC. If it holds at Strong, South wins 14 to 12 and the only remaining sensitivity is North's assumed licensing (D = 1, no flip).
- **Choose differently if:** South's measured operating cost is Adequate or worse → tie or North lead. Check North's licensing next: if it turns out Adequate or better, **North** wins.
- **Outside the scores:** no preference was stated before the analysis. North's team-skills advantage may matter more in the first year than its Medium weight suggests. Note this as context; don't use it to change the weight.
- **Risks:** choosing South on a vendor figure before measuring it. To mitigate this, run a short cost PoC before you sign. Choosing North with licensing unchecked. To mitigate this, get North's licence terms reviewed the same way South's were.

## Open questions and unverified facts

| Item | Owner | Could it change the recommendation? |
| --- | --- | --- |
| South operating cost: vendor estimate `[unverified]`; source and date not given | [TODO] | **Yes**: on its own it ties the result |
| North licensing: assumed Weak, no evidence | [TODO] | Yes, combined with the item above |
| Must-haves not stated (A1) | [TODO] | Yes, a failed gate eliminates an option |
| Cost horizon and exit cost not defined (A3) | [TODO] | Possibly, as it may change the operating cost ratings |
| Only 4 criteria scored. Security, data residency and scalability weren't considered. Agree before re-scoring whether to add any; don't add them after seeing these results | [TODO] | Possibly |

**Review by** [TODO] · **Reopen if** the South cost measurement or North licence review comes back, or a must-have emerges · **Next step:** once a winner is accepted, record it as an ADR with `create-architectural-decision-record`.
