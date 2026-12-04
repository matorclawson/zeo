# Addendum: fresh admission counts and the corrected unblock condition (zeonewsroom)

sow: ZEONEWSROOM-SOW-56. Written 2026-10-24 after dt-library's 19:29-19:30Z checkpoint. Corrects section 3 ("latest real run") of NEWSROOM-COUNCIL-CHECKPOINT-2026-10-24.md (commit 820d8983) and the counts line of EXECUTION-UPDATE-2026-10-24T19Z.md (commit 659023a5). The figures below are **dt-library's**, from its message; I did not recompute them. Its evidence: /Volumes/ZeoWork/dt-library/delivery/newsroom-counts-and-three-page-checkpoint-20261024.txt; cohort index sha256 97435d6ee1344a5037a61a1da311990f8697023deb71813717b3e25d18236d35 (their figure).

## Reconciliation of 203 -> 95 -> 96
- 203 unique original inputs captured. The old selected cohort (12 Oct inclusive to 19 Oct exclusive) was **96 identities = 95 existing LIVE exports + 1 fresh held export of an already captured original identity**. So "95 in the window" was only the LIVE export subset, not the complete cohort; 96 does not exceed it. 107 original identities were outside the cohort. The extra export added no provider input (new_provider_inputs 0).
- Old-96 audit funnel: 4 unique native audits (3 maximum-size refusals, 1 awaiting privacy), 4 MIME holds, 88 then unprocessed = 96. Historical status, not a conversion denominator.
- Completed D5 (2026-10-20T04:14:14Z): 1,572 source occurrences = **1,390 unique Gmail identities + 182 overlapping occurrences** (same identity and same raw). **1,390 of 1,390 converted; 0 failed, 0 skipped, 0 duplicate conversions.** The 182 are overlap, not shown to be provider retries; the retry-attempt total is not supplied and is unknown. Coverage: 12 Jul to 20 Oct 2026 (exclusive 03:58:26Z), 180,426,907 unique raw bytes; nonempty Markdown outputs are conversions, not admissions.
- Shifted 13-20 Oct window: 100 = 82 shared with the old 96 + 18 new. Old 96 = 82 shared + 14 outside the shifted dates (date exclusions, not failures).
- **Formal admitted count: 0**, including 0 of the 3 requested public pages. Coverage ends 20 Oct: no claim about completeness for the current week.

So my earlier line "converted 4 audited, 199 not attempted" described the old audit, and is superseded by "1,390 of 1,390 converted historically; 0 admitted".

## Corrected unblock condition for Prof Rod issue 1
Not "an item id". It is: the actual admission DECISION record for each of the three pages plus the stable li_ id, produced by dt-library's HTML producer/receiver (producer 781eeef, receiver b80f00a, P2 correction aacf9e0). dt-library: currently 0 of 3; the 21:30Z target is review-ready source and gates, not admitted ids; it needs zeofetch #33 integrated first; committed ProfRod Markdown pins remain verified provenance but a new Markdown source kind is not substituted. dt-library says Newsroom needs no parallel code contribution.
