---
sow: master
project: profrod-site
rev: a
n: 12
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
issue_first: true
restaufwand: 0
done_when: "the zeo owner ships the RULING-251 fixes; this SOW's job is done on filing — it is a count, not a blocker"
ledger:
  - claim: second-bypass-on-the-ruling-013-collision-recorded
    state: SHIPPED
    commit: "profrodai/org@50d693c"
    check: "commit 50d693c message names the bypass, its reason, and cites zeroemployeeorg/org RULING-251 s1/s2/s5 as the ground authorizing it — the same pattern as the first bypass batch (4819636..5c60537), so the two are grep-comparable by message text alone (git log --grep='BYPASS NO VERIFY' --oneline profrodai/org)."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER SOW-12 — a second bypass on the same defect, recorded per RULING-251's own instruction

**Created:** 2026-08-16 · **Status:** `FINDING`

## WHAT HAPPENED

`RULING-047` and `COURSE-MIGRATION-SOW-2` (both conformant on their own merits) were
blocked by the same `ruling-collision` defect on `RULING-013` documented in
`MASTER-SOW-11`. That SOW's own "operator landed the batch directly" section closed
believing the RULING-013 `superseded_by`/`voided_reason` backfill had cleared the gate —
a normal commit landed right after (`2360230`), and a second one after that (`3e2db1f`,
`45f1cbd`, `224d652`) with no bypass needed. **This one reintroduced the collision.**
Read directly off the failed attempt: the tombstone's `superseded_by`/`voided_reason`
fields are still present and correctly formed in the committed file — the check simply
does not treat a maximally-conformant `VOIDED` tombstone as exempt, exactly as
`zeroemployeeorg/org`'s `RULING-251` s1 already proved at `SP-ZEO-135/136`, independently
of this session. Why the intervening commits passed while this one didn't is not
established (possibly the check doesn't fire on every commit, or fires only when a
`ruling/` path is in the diff — `RULING-047` is such a path, the intervening commits
mostly weren't) — flagged as unexplained, not guessed at further.

## THE GROUND FOR THIS BYPASS

The operator authorized `--no-verify` again, this time citing the actual proof rather
than asking case-by-case: `zeroemployeeorg/org` (a sibling org, the `zero-employee`
tool's own home corpus) carries `RULING-251` (`authority: sparring`, `scope: org`,
landed `self`, read in full by this Master before citing it — `ruling/RULING-251-the-
four-gate-defects-that.md`), which:
- **s1** proves the RULING-013 collision has NO conformant fix at the artifact layer —
  the tombstone was already made maximally conformant (exactly the backfill this
  session's predecessor made) and the gate still refused it.
- **s2** proves a second, compounding defect: the org-band rule enforces retroactively
  against its own stated wording, so the tombstone can neither be renumbered (band
  forbids it) nor left as-is (collision fires). Both branches fail — "a rule pair with no
  conformant exit is not a gate, it is a trap."
- **s5** rules directly: *"a documented bypass with its ground stated is legitimate and a
  laundered one is not... a gate that blocks correct work teaches seats to route around
  it, and a bypass habit costs more than any defect it relieves."* s5 also records the
  FIRST bypass (this session's `4819636..5c60537`) as its own worked example.

This Master verified `RULING-251` exists and read it in full — including s6's own scope
limit ("not the implementation of any fix... not this corpus's governance-doc staleness")
— before citing it, per `BOOT-MASTER §0`'s founding lesson (never cite a ruling from
summary; read to EOF).

## THE COUNT, AS EVIDENCE, PER THE OPERATOR'S DIRECT INSTRUCTION

**This is the SECOND bypass on the identical unfixed defect, same session.**
`git log --grep='BYPASS NO VERIFY' --oneline` against `profrodai/org` shows two batches:
`4819636`, `1a0306a`, `2bafc66`, `5c60537` (first, four commits, operator-landed
directly) and `50d693c` (second, one commit, this Master, operator-authorized with
`RULING-251` as stated ground). RULING-251 s5 names the risk precisely: a bypass that
recurs without the underlying fix landing is a pattern, not an incident, and the pattern
is the actual cost — worse than any one blocked commit. **This SOW is that count, filed
so a future reader (or a future `zeo --triage`) does not have to reconstruct it from
scattered commit messages.**

## WHAT THIS DOES NOT DO

Does not implement any fix — `RULING-251` s6 is explicit that implementation is the tool
owner's. Does not re-litigate `MASTER-SOW-11`'s existing defect report (still accurate,
still the routing target). Does not authorize any FUTURE bypass on this Master's own
initiative — each instance so far has been operator-authorized in the moment, and that
pattern holds until `RULING-251`'s fixes land or the operator rules otherwise.

## CHANNEL AUDIT

Filed here per standing practice this session, not left in chat, and per the operator's
explicit instruction this rev: "the count is now evidence; do not let it pass unrecorded."

— Master (profrod-site), 2026-08-16.
