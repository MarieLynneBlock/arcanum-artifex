# Trade-off analysis: [decision question]

**Date:** YYYY-MM-DD · **Depth:** Full, because [why it is hard to undo] · **Cost horizon:** [years, or "3 years (assumed)"]
*(Optional fields: print one only when you have its value, never a placeholder.)* **Status:** Proposed / Accepted / Rejected / Superseded · **Owner:** [name or team] · **Approver:** [person or forum] · **Consulted:** [names] · **Standards applied:** [list] · **Classification:** [level] · **Review by:** YYYY-MM-DD

## Recommendation

**[Opening line for the verdict, from the table below.]** [If a different option leads on the stated criteria alone, add: the criteria I added decide this result; please confirm them.]

- **Deciding factors:** [two or three]
- **Choose differently if:** [condition] → [alternative], [recomputed scores] *(at most three conditions, each the smallest set of changes that does it)*
- **Outside the scores:** [qualitative factors; any preference stated before the analysis]
- **Risks:** [risk and mitigation]

Opening lines by verdict. Print only the matching line, never this table. When re-examining, start the line with Confirm, Revise or Reopen.

| Verdict | Opening line |
| --- | --- |
| Robust | **[Option].** |
| Provisional | **[Option], provisionally.** Check first: [the assumed ratings that carry the result]. |
| Fragile | **[Option] leads, but [single change] would tie or reverse it.** Settle first: [information]. |
| Tied | **No clear winner** between [options]. What would separate them: [information]. |

## Options and must-haves

[One line per option, with the source for what exists today.]

| Must-have | Keep current | Option A | Option B |
| --- | --- | --- | --- |
| [constraint] | Pass: [evidence] | Fail: [evidence] | Unknown |

With no must-haves, write "No must-haves stated" and leave the table out. Eliminated: [option and the must-have it fails] *(omit if none)*

## Scoring

Weights High 3 · Medium 2 · Low 1 ([Confirmed by name / Proposed, not confirmed]). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L.

| Criterion | Weight | Keep current | Option A | Option B |
| --- | --- | --- | --- | --- |
| [criterion the user stated] | 3 | Adequate · E/M: [reason] → 3, or "not scored: current state unknown" | Strong · M/H: [reason, source] → 6 | Weak · A/L: [reason] → 0 |
| [criterion] (added: [why]) | 2 | … | … | … |
| **Score** | | 3 + … = 9 / 16 (56%) | … | … |
| Stated criteria only *(only when criteria were added)* | | 3 / 6 | … | … |

## Re-examination *(only when revisiting an earlier decision; keep the original weights, and these tables replace the one under Scoring)*

Original: [report or ADR, date]

| What changed | Criteria affected |
| --- | --- |
| [new fact] | [criteria re-rated, or none] |

| Criterion | Weight | Option A then | Option A now | Option B then | Option B now |
| --- | --- | --- | --- | --- | --- |
| [criterion] | 3 | Strong → 6 | Adequate · E/M: [reason] → 3 | … | … |
| **Score** | | 13 / 16 (81%) | … | … | … |

Margin then: [D] · now: [D]

## Sensitivity

**Robust / Provisional / Fragile / Tied.** Margin against each surviving alternative: [scores and D]. Single changes that tie or reverse any comparison: [list the affected pair and changes, or "none: no single change can move any margin that far"]. Low-confidence ratings sit on criteria carrying [n] of [total] weight points for [affected pair(s)]. Only single changes were tested.

At most six rows, the ones most likely to change the result first. The last column must agree with the formula: "Yes" only when that item alone ties or reverses the result.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| [question, `[unverified]` fact, Unknown must-have or unconfirmed weight] | [who to ask, what to measure or which document to check] | Yes: [scores] / Only together with [item] / No: [scores] |

**Reopen if** [triggers] · **Next step:** [the first item to settle; then record as an ADR once accepted]
