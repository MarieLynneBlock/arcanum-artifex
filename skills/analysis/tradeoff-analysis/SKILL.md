---
name: tradeoff-analysis
description: >-
  Compares two or more options against weighted criteria and produces an auditable recommendation:
  the source of every rating, one fixed scoring formula, how robust the result is, and the
  conditions under which another option wins. Use when deciding between technologies, vendors,
  tools, architectures or approaches: "should we use X or Y?", "which is better for us?", "help me
  decide between…", build vs buy, vendor or tool selection, a write-up of options for stakeholders
  or an architecture board, or re-examining an earlier decision because something changed. Not for
  assessing the risks of a single option (use risk-analysis), recording a decision that is already
  made (use create-architectural-decision-record), factual comparisons with no decision behind
  them, or small code-level choices one person can change in an hour.
metadata:
  skill-author: 'Marie-Lynne Block'
  version: '3.1.0'
---

# Trade-off analysis

Compare options so that someone who was not in the room can check every step: where each rating came from, weights set before scoring, one fixed formula, and a statement of how easily the result could flip. The arithmetic is fixed. The criteria, weights and ratings are judgement, so the report shows whose judgement each one is and how much of the result rests on assumptions.

## Workflow

1. **Name the decision** as one question with its scope: "Which message broker should the order pipeline use for the next three years?"

2. **Set the depth** by how hard the choice is to undo, and say which and why.
   - **No scoring:** one person could change it in an hour (a code idiom, a style preference). Answer directly in a few sentences and stop.
   - **Light:** cheap to undo within weeks (a library behind an interface, a tooling trial). Follow the Light depth section below.
   - **Full:** costly or impossible to reverse (platform, database, vendor contract, public API), or the user wants a write-up for stakeholders or a board. When in doubt, Full.
   - **Re-examination:** always use Full depth, even when the original choice was cheap to undo; the comparison needs the original and new scores and a Confirm / Revise / Reopen verdict.

3. **Look before you ask.** Check what you can reach before you ask or assume anything:
   - the workspace (dependency manifests, infrastructure and pipeline code, runbooks, ADRs, earlier reports) for what exists today, its load and the standards that apply;
   - files the user supplied;
   - the team's mandatory must-haves and default weights in [references/team-rules.md](references/team-rules.md), where its lines are filled in, at Light and Full depth. Apply its standards and default weights too; consult the broader criteria catalogue when the decision warrants it;
   - official documentation for vendor facts, when you have search or fetch tools.

   Cite what you use with its source and date. If you found no standards to apply (tech radar, approved vendors, architecture principles), say so; ask for them in the first round only when step 7 allows it, otherwise put them in the open questions.

4. **List the options.** Include **keep current** as a baseline, or say why there is none. If you could not find out what exists today, leave it unscored and ask; never invent its ratings. With fewer than two real options, ask for alternatives and stop.

5. **Set criteria.**
   - **Must-haves** are pass/fail gates. Mandatory must-haves from the team rules always go here. A fixed ceiling or ban the user states ("we cannot exceed our on-call budget", "data must stay in the EU") is a must-have even without a number: until it can be checked it is Unknown for every option, and you ask for the threshold.
   - **A matter of degree** ("can't afford a large ops burden", "we'd prefer less on-call") is a weighted criterion at High. Call it a priority, not a hard limit.
   - **Weighted criteria** start with the ones the user stated. Preserve the user's already agreed criteria for pre-scored inputs; do not add or remove criteria just to meet a count. When eliciting a new set, add a criterion only when leaving it out would hide a real difference, mark it `(added)` with the reason, and aim for 4–8 in total. [references/criteria.md](references/criteria.md) lists candidates. Merge overlaps. Never weight what a must-have already gates: if something varies beyond the gate, weight that under its own name (must-have "meets DORA", weighted "audit effort"). Express cost as total cost over the horizon, including exit cost.

6. **Set weights before scoring:** High = 3, Medium = 2, Low = 1. Apply any configured team default weights; for weights not supplied by the user or team rules, propose them with reasons and mark them **Proposed, not confirmed**. Never change weights or criteria yourself after seeing scores. If the user changes them after seeing scores, apply the change, show both results and record that it came after scoring.

7. **Ask once, or not at all.**
   - **Ask first** only when the user wants a paper for a board or stakeholders and you would have to guess the priorities or the must-haves. Send one short round of about 400 words and stop there: at most seven one-line questions, only those whose answer could change the result, plus your proposed criteria and weights for confirmation.
   - **Otherwise, and whenever you cannot ask, do not wait.** Deliver a first pass in the same answer: label each gap as an assumption and put the questions in the report's open-questions table.

8. **Gate, rate, score.** Drop options that fail a must-have. A must-have you cannot check against evidence is Unknown, never passed on an assumption; the option stays in as an open question. Rate the rest Strong / Adequate / Weak with a one-line reason, an evidence type and a confidence level. What you know about a product from memory is Assumed. Calculate the scores, the score on the user's stated criteria alone (when you added any), and the sensitivity verdict exactly as in [references/scoring-method.md](references/scoring-method.md). Show the arithmetic.

9. **Recommend, by verdict.**
   - **Robust:** recommend the leader.
   - **Provisional:** recommend the leader provisionally and name the Low-confidence ratings to check first, heaviest criterion first.
   - **Fragile:** say which option leads, which single change would tie or reverse it, and what information settles that. Do not present it as settled.
   - **Tied scores:** say there is no clear winner and what would separate the options.
   - **No verdict** (defined in the scoring method):
     - no option left after the must-haves: recommend none and say which must-have each option fails;
     - one option left: recommend it as the only option left, not as the winner on score;
     - no weighted criteria: report each option's must-have outcomes as Pass or Unknown and recommend only an option that passes them all. If several do, say that nothing stated separates them; if none does yet, recommend none and say which checks are outstanding.

   The verdict says how firm the scores are, not whether an option is eligible: an option left after the must-haves is eligible only once it passes them all. When the option you name has an Unknown must-have, make the recommendation conditional whatever the verdict: say in the opening line which must-have it has to pass, and which option leads if it fails.

   Then give the two or three deciding factors and the conditions under which an alternative wins. Work out each condition with the formula and show the resulting scores; a condition that only holds together with another must say so, and must be the smallest set of changes that does it. If a different option leads on the user's stated criteria alone, say so up front: the criteria you added decide the result, and the user should confirm them. Note any qualitative factor that overrides the numbers, and why.

10. **Write the report** from [assets/tradeoff-report.md](assets/tradeoff-report.md): recommendation first, evidence after. Aim for about 1,000 words, tables included, for a first pass with two options; more options or a board paper may need more. Print an optional field only when you have its value, never a placeholder. Once the decision is accepted, suggest recording it with `create-architectural-decision-record`.

## Light depth

A short answer of about 400 words from [assets/tradeoff-report-light.md](assets/tradeoff-report-light.md), with nothing the template has no place for. The workflow is the same, with these differences:

- **Never stop to ask.** Label each gap as an assumption and end with at most three questions that could change the answer. The one exception: with fewer than two real options, say there is nothing to compare yet, suggest two or three alternatives, and stop without scoring.
- **Evidence:** use what is in the conversation and a quick look at the workspace. No evidence codes and no sensitivity verdict; mark a rating `(assumed)` when nothing supports it.
- **Criteria:** 3–5, without `(added)` marks, except that an already agreed set of criteria for a pre-scored input stays unchanged. Filled-in mandatory must-haves and default weights from the team rules still apply; use those defaults rather than proposing a different weight.
- **Keep current:** if you do not know what exists today, leave it out and say so under assumptions.

## Re-examining an earlier decision

Start from the original report or ADR, looking for it in the workspace before asking. Without it, run a fresh analysis and say so. Keep the original criteria and weights unless the user says priorities changed; then show the old and new weights, and the new ratings scored on the old weights, so that a change of priorities can be told apart from a change of evidence. List what is new, re-rate only what it affects, and show old and new scores side by side in the template's re-examination section. Always use Full depth for a re-examination. Conclude with exactly one verdict:

- **Confirm:** same winner, not Fragile, and no score, condition or risk changed.
- **Revise:** same winner, not Fragile, but scores, conditions or risks changed, including a must-have that is now Unknown for the winner; update the record.
- **Reopen:** a different winner, a tie, the result is now Fragile, or the earlier winner now fails a must-have, including when no option is left.

## Rules

- **No vendor facts from memory.** Pricing, licence terms, certifications, SLAs, support dates and roadmaps count only if the user supplied them or you found them in step 3, with source and date. Otherwise mark them `[unverified]` and list them as open questions.
- **Stay neutral.** Score a preferred option like the others and record the stated preference.
- **Classify only on grounds.** Mark the report Confidential when it contains pricing or contract terms, or use the level the team rules set. Otherwise print no classification.
