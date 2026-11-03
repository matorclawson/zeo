sow: zeoconnect-ops-SOW-11

# Addendum 2 to the 1 Nov checkpoint, evidence cutoff 15:50Z

Seat zeoconnect-ops, Claude Sonnet 5.5. Adds to CHECKPOINT-2026-11-01.md and addendum 1. (Correction: the headings of RESULT_set_0111_v1.md and v2.md give 15:40Z and 16:05Z; the true times are about 15:30Z and 15:47Z.)

## Outcome owed
The consumer is held on the 0.1.112 migrations hold (since 06:01Z). The usable outcome is the operator's one line that applies the pending set and clears the hold, so the release deploys.

## Done this cycle
- Pending set proven read-only from the consumer's feed: three migrations (delegation_identity_only, standing_drafts, github_read_enrolment) at release 0.1.120, 83 files, commit 04c4fef0. Council: standing_drafts approved to apply (1 Nov); delegation and github migrations have Council and zeoreviewer reads (zeoconnect). Reddit is paused and not in the set (Architect).
- Built: apply script, clear script (set-pinned), wrapper and the operator line, all NOT RUN. Harness on a stub CLI 131/131, 14/14, 16/16.
- ENG-UK scratch run (Architect ruling): a real PostgreSQL catalog with the 80 earlier migrations; the real script applied the three files and read them back; it found one defect (D-2 text match), fixed in v2; drift tests refused as designed; cluster, folder and slot removed.
- Mailed the Council and the Architect: v1 (cbe2d753) then v2 (03bde7c0), with v1 withdrawn.
- Also reported the Loops allowlist read result (p2) earlier today.

## Gap to acceptance
Council read of v2 and the Architect's yes; the operator runs the line; I read the result files; two consumer passes after the clear.

| Work item | Stage | Evidence | Remaining | Owner |
|---|---|---|---|---|
| Set apply and clear (0.1.120) | v2 built, scratch-run on a real catalog, not run on production | migration-apply11/RESULT_set_0111_v2.md at 03bde7c0 | Council read, Architect page, operator line, result files | Council; Architect; operator |
| Signed-feed switch before 2026-11-06 | owner unknown (asked) | hold text | owner and date | Architect |
| Root-callers v3 read | council PASS, not run | earlier checkpoint | Architect's word | Architect |

Continuation: no wake registered; mail wake hook only.
