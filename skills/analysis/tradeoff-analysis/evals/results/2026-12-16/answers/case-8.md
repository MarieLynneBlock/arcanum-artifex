# Trade-off analysis: which log management platform should we run for the next three years?

**Date:** 2026-12-16 · **Depth:** Full, because a vendor contract and a log platform migration are costly to reverse · **Cost horizon:** three years (yours)
**Status:** Proposed · **Classification:** Confidential (contains vendor quotes)

## Recommendation

**Birch leads, but only by one point (16 against Alder's 15), and any one of three single changes would tie or reverse it.** Settle first: whether Birch's run effort really is Strong, and whether its integrations really are Weak.

Moving off ELK is the firm part of the result: it trails Birch by 7 points and Alder by 6. Which vendor to buy is not settled yet.

- **Deciding factors:**
  - Run effort (High): ELK is Weak on your own on-call records. Both vendors are rated Strong, but only on their own statements.
  - Three-year cost (Medium): Birch's quote is 120k euros below Alder's (290k against 410k). That difference is Birch's entire lead.
  - Integrations (Low): Alder's were tested in the PoC; Birch's are assumed Weak without a test.
- **Choose differently if:**
  - Birch's run effort proves Adequate while Alder's stays Strong → Alder, 15 against 13.
  - Integrations deserve Medium rather than Low → tie, 16 against 16 (of 20). At High → Alder, 17 against 16 (of 22).
  - Cost deserves Low rather than Medium → tie, 14 against 14 (of 16).
  - Keep ELK: no single change gets it there. Even if both vendors' run effort fell to Weak, which takes two changes together, the scores are Birch 10, Alder 9, ELK 9.
  - In Birch's favour: if its integrations test as Adequate → Birch 17 against 15; as Strong → 18 against 15.
- **Outside the scores:** your head of platform prefers Alder. I scored Alder like the other options and the preference is not in the numbers. It is a defensible choice if tested integrations matter more to you than the Low weight says. The weights were agreed before scoring and I have not touched them; if you change one now, record that it came after seeing the scores and show both results.
- **Risks:**
  - Either vendor's run-effort claim does not hold in your environment. Mitigation: verify before signing (see open questions).
  - Birch's integrations gap is real and costs engineering time. Mitigation: test the integrations you use in production before committing.
  - Cut-over from ELK. Mitigation: run both in parallel for a period and agree a rollback point.

## Options and must-haves

| Must-have | Keep ELK | Alder | Birch | Cedar |
| --- | --- | --- | --- | --- |
| Log data and backups stay in the EU | Pass: runs in your Frankfurt data centre (you); backup location not stated, assumed EU | Pass: Legal's review of the data processing agreement, November 2026 | Pass: Legal's review of the data processing agreement, November 2026 | Fail: backups replicated to the US (same review) |

Eliminated: Cedar, because its backups leave the EU.

## Scoring

Weights High 3 · Medium 2 · Low 1 (confirmed: agreed with the platform lead). Ratings Strong 2 · Adequate 1 · Weak 0. Evidence M measured, D documented, E expert, A assumed; confidence H/M/L. All ratings are yours.

| Criterion | Weight | Keep ELK | Alder | Birch |
| --- | --- | --- | --- | --- |
| Search speed | 3 | Adequate · M/H: production measurements → 3 | Strong · M/H: measured in your PoC → 6 | Strong · M/H: measured in your PoC → 6 |
| Run effort | 3 | Weak · M/H: on-call records → 0 | Strong · D/M: vendor's statement → 6 | Strong · D/M: vendor's statement → 6 |
| Three-year cost including exit | 2 | Strong · D/H: finance figures → 4 | Adequate · D/H: quote of 410k euros, November 2026 → 2 | Strong · D/H: quote of 290k euros, November 2026 → 4 |
| Integrations | 1 | Strong · M/H: in production → 2 | Adequate · M/H: tested in the PoC → 1 | Weak · A/L: assumed, not tested → 0 |
| **Score** | | 3 + 0 + 4 + 2 = **9 / 18 (50%)** | 6 + 6 + 2 + 1 = **15 / 18 (83%)** | 6 + 6 + 4 + 0 = **16 / 18 (89%)** |

## Sensitivity

**Fragile.** Margin between the top two: 1 point (Birch 16, Alder 15). Single changes that tie or reverse it:

1. Birch's run-effort rating (medium confidence) drops one level to Adequate → Alder leads, 15 against 13.
2. The integrations weight moves from Low to Medium → tie, 16 against 16.
3. The cost weight moves from Medium to Low → tie, 14 against 14.

Search speed and run effort are rated the same for both vendors, so changing those weights moves nothing. Birch's one low-confidence rating (integrations) is already at the bottom of the scale, so correcting it can only help Birch. Low-confidence ratings sit on criteria carrying 1 of 9 weight points. ELK is 7 points behind the leader, beyond the reach of any single change. Only single changes were tested.

If Birch's run effort is confirmed Strong and its integrations test as Adequate or better, the margin becomes 2 or 3 and none of the three changes above ties it any more.

## Open questions and unverified facts

| Item | How to settle it | Could it change the recommendation? |
| --- | --- | --- |
| Run effort for Birch and Alder rests on each vendor's own statement | Ask each for reference customers at your log volume, run the PoC long enough to include an upgrade and an incident, and get the operational split written into the contract | Yes: Birch at Adequate with Alder at Strong puts Alder ahead, 15 against 13 |
| Birch's integrations are assumed Weak | Test the integrations you rely on in production against Birch, as you did for Alder | Yes: Adequate or Strong widens Birch's lead to 2 or 3; a confirmed Weak leaves it at 1 |
| Do the cost ratings cover exit and migration, or only the quotes? | Ask procurement and finance for data export and termination terms, plus migration and parallel-running cost | Yes: if Birch's cost dropped to Adequate, Alder leads 15 against 14 |
| Where ELK's backups are stored | Check with the team that runs the Frankfurt backups | No: ELK is third either way |

**Reopen if** a quote changes before signing, or either vendor changes where it stores data or backups · **Next step:** verify Birch's run effort, then test its integrations. Once you have accepted a decision, record it with `create-architectural-decision-record`.
