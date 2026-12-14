---
name: tradeoff-analysis
description: >-
  Compares two or more options against weighted criteria and produces an auditable, reproducible
  recommendation, including how robust it is and the conditions under which another option wins.
  Use when deciding between technologies, vendors, tools, architectures or approaches: "should we
  use X or Y?", "which is better for us?", "help me decide between…", build vs buy, vendor or tool
  selection, a write-up of options for stakeholders or an architecture board, or re-examining an
  earlier decision because something changed. Not for assessing the risks of a single option
  (use risk-analysis) or recording a decision that is already made (use
  create-architectural-decision-record).
metadata:
  skill-author: 'Marie-Lynne Block'
  version: '2.0.0'
  tags: 'decision-making, trade-offs, options-analysis, vendor-selection, governance'
---

# Trade-off analysis

Compare options so that someone who was not in the room can check every step: weights agreed before scoring, evidence for each rating, one fixed formula, and a statement of how easily the result could flip.

## Workflow

1. **Name the decision** as one question with its scope: "Which message broker should the order pipeline use for the next three years?"

2. **Set the depth.** **Light** if the choice is cheap to undo within weeks (a library behind an interface, a tooling trial). **Full** if it is costly or impossible to reverse (platform, database, vendor contract, public API). Say which and why; when in doubt, Full.

3. **List the options.** Always include **keep current** as a baseline, or say why it is impossible. With fewer than two real options, ask for alternatives first.

4. **Gather what is missing in one round of questions:** must-haves, priorities, cost horizon, decision owner, and any organisation standards (tech radar, approved vendors, the filled-in section of [references/criteria.md](references/criteria.md#organisation-overrides)). If the user wants you to go ahead anyway, label each gap as an assumption.

5. **Set criteria.** Must-haves are pass/fail gates; organisation mandates always go here. Then pick 5–8 weighted criteria, using [references/criteria.md](references/criteria.md) beyond small technical choices. Merge overlapping criteria. Never weight what a must-have already gates: if something varies beyond the gate, weight that under its own name (must-have "meets DORA", weighted "audit effort"). Express cost as total cost over the horizon, including exit cost.

6. **Agree weights before scoring:** High = 3, Medium = 2, Low = 1. If the user gave no priorities, propose weights with a reason each and ask for confirmation; if they skip that, mark the weights **Proposed, not confirmed**. Never change weights after seeing scores.

7. **Gate, rate, score.** Drop options that fail a must-have; an Unknown stays in as an open question. Rate the rest Strong / Adequate / Weak with a one-line reason, an evidence type and a confidence level. Calculate scores and run the sensitivity check (Full only) exactly as in [references/scoring-method.md](references/scoring-method.md). Show the arithmetic.

8. **Recommend** the option, its two or three deciding factors, and the conditions under which an alternative wins. Work out each condition with the formula and show the resulting scores; a condition that only holds together with another must say so. If the result is **Fragile** or tied, say **no clear winner** and name the information that would settle it. Note any qualitative factor that overrides the numbers, and why.

9. **Write the report** from [assets/tradeoff-report.md](assets/tradeoff-report.md). Once the decision is accepted, suggest recording it with `create-architectural-decision-record`.

## Re-examining an earlier decision

Start from the original report or ADR; without it, run a fresh analysis and say so. Keep the original criteria and weights unless the user says priorities changed. List what is new, re-rate only what it affects, and show old and new scores side by side. Conclude with exactly one verdict:

- **Confirm:** same winner, still robust, nothing material changed.
- **Revise:** same winner, still robust, but scores, conditions or risks changed; update the record.
- **Reopen:** a different winner, a tie, or the result is now Fragile.

## Rules

- **No vendor facts from memory.** Pricing, licence terms, certifications, SLAs, support dates and roadmaps count only if the user supplied them or you checked them with a tool in this session, with source and date. Otherwise mark them `[unverified]` and list them as open questions.
- **Stay neutral.** Score a preferred option like the others and record the stated preference. Do not add or drop criteria after scoring.
- **Keep reasoning in tables**, not prose, so it can be audited.
- **Classify the report.** If it contains pricing or contract terms, default to Confidential.
- **"No clear winner" is a valid result.** A forced winner on a fragile result is worse.
