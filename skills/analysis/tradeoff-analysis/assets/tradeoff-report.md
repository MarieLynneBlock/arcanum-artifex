# Trade-off analysis: [decision question]

**Date:** YYYY-MM-DD · **Depth:** Full, because [why it is hard to undo] · **Cost horizon:** [years, or "3 years (assumed)"]
*(Optional fields: print one only when you have its value, never a placeholder.)* **Status:** Proposed / Accepted / Rejected / Superseded · **Owner:** [name or team] · **Approver:** [person or forum] · **Consulted:** [names] · **Standards applied:** [list] · **Classification:** [level] · **Review by:** YYYY-MM-DD

## Recommendation

**[Opening line for the verdict, from the table below.]** [If a different option leads on the stated criteria alone, add: the criteria I added decide this result; please confirm them.]

- **Deciding factors:** [two or three]
- **Choose differently if:** [condition] → [alternative], [recomputed scores] *(at most three conditions, each the smallest set of changes that does it)*
- **Outside the scores:** [qualitative factors; any preference stated before the analysis]
- **Risks:** [risk and mitigation]

Opening lines by verdict. Print only the matching line, never this table. When re-examining, start the line with Confirm, Revise or Reopen. When the option named has an Unknown must-have, write **[Option], if it passes [must-have]** in place of its name, whatever the verdict, and add: If it fails, [the option that then leads, or "no option is left"].

| Verdict | Opening line |
| --- | --- |
| Robust | **[Option].** |
| Provisional | **[Option], provisionally.** Check first: [the Low-confidence ratings that carry the result]. |
| Fragile | **[Option] leads, but [single change] would tie or reverse it.** Settle first: [information]. |
| Tied | **No clear winner** between [options]. What would separate them: [information]. |
| One option left after the must-haves | **[Option], the only option left after the must-haves.** It is not a winner on score: there is nothing to compare it with. |
| No option left after the must-haves | **No option passes the must-haves.** [The must-have each option fails, and what would have to change.] |
| No weighted criteria, at least one option passes every must-have | **[Option or options] on the must-haves alone.** [Options with a must-have still Unknown, and what to check.] [When several pass: nothing else stated separates them. What would: [information].] |
| No weighted criteria, no option passes every must-have yet | **No recommendation yet:** every option left has an unchecked must-have. Check first: [the must-haves, by option]. |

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

With no weighted criteria, write "No weighted criteria: the must-haves decide" and leave the table out.

## Re-examination *(only when revisiting an earlier decision; these tables replace the one under Scoring)*

Original: [report or ADR, date]

| What changed | Criteria affected |
| --- | --- |
| [new fact] | [criteria re-rated, or none] |
| [changed priority, and who changed it] *(only when the user says priorities changed)* | [criteria re-weighted] |

| Criterion | Weight | Option A then | Option A now | Option B then | Option B now |
| --- | --- | --- | --- | --- | --- |
| [criterion] | 3 | Strong → 6 | Adequate · E/M: [reason] → 3 | … | … |
| **Score** | | 13 / 16 (81%) | … | … | … |

Margin then: [D] · now: [D]

Keep the original weights unless the user says priorities changed. When they did, replace the Weight column with **Weight then** and **Weight now**, score each "now" column on the new weights, and add to the margin line: new ratings on the old weights: [D]. That figure shows how much of the change comes from evidence and how much from priorities.

## Sensitivity

**Robust / Provisional / Fragile / Tied.** Margin against each surviving alternative: [scores and D]. Single changes that tie or reverse any comparison: [list the affected pair and changes, or "none: no single change can move any margin that far"]. Low-confidence ratings sit on criteria carrying [n] of [total] weight points for [affected pair(s)]. Only single changes were tested. *(With no verdict, write in place of this paragraph: "No verdict: [one option left after the must-haves / no option left / no weighted criteria]".)*

At most six rows, the ones most likely to change the result first. The last column must agree with the formula: "Yes" only when that item alone ties or reverses the result, or when it is an Unknown must-have of the option named in the recommendation, which eliminates that option if it fails.

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| [question, `[unverified]` fact, Unknown must-have or unconfirmed weight] | [who to ask, what to measure or which document to check] | Yes: [scores] / Only together with [item] / No: [scores] |

**Reopen if** [triggers] · **Next step:** [the first item to settle; then record as an ADR once accepted]
