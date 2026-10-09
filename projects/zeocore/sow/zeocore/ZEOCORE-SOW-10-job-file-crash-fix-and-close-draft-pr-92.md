---
sow: zeocore
n: 10
rev: b
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "ZBS zmsg ans_1ab6b7b80d556729 (pin the kill-mid-write case) and ans_6c98ab78903d094c (Ask: a close command in zeocore's CLI); ZEO-RT ZEO-RT-SOW-90 (race, reopen and crash tests)"
cites: "ZEOCORE-SOW-09; zeocore #89 (5b1a685d), #91 (48865e20), #92 (0193cb1a)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "#92 waits on the E10 ruling and on ZEO-RT's receipt-shape review; #89 and #91 as before"
next_three_acts: ["on the E10 ruling: take #92 out of draft (or adjust it to the ruling), and mail ZBS the release", "on ZEO-RT's receipt review: adjust cancel_reason if asked", "on each zeocore merge: keep branches current, then ship 0.13.0 and 0.14.0 in order"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/youtube-close-held-job-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: dc7143495
last_head_work_repo: c40cfff2
open_questions:
  - id: zeocore#9#receipt-close-reason
    q: "receipt reason shape for a closed held job; resolved by ZEO-RT SOW-93: keep 'cancelled', put the detail in the journal event"
    status: RESOLVED
  - id: zeocore#10#unfenced-effect-stop-marker
    q: "zeoconnect: will the Broker put §9's stopped:<control>:<scope> normalized_error on every orchestrated stop, unfenced effects included (#59 note 3 says it doesn't), or does §9 need a council-visible correction?"
    status: OPEN
  - id: zeocore#7#e10-effect-retry-after-recorded-outage
    q: "carried, open with the elders"
    status: OPEN
  - id: zeocore#9#e10b-new-occurrence-after-release
    q: "carried, open with the elders"
    status: OPEN
ledger:
  - claim: close-keeps-receipt-plain-and-binds-the-hold
    state: FINDING
    commit: zeocore@c40cfff2
    check: "test_close.py 10 tests: the receipt reason stays 'cancelled'; the cancelled event's extras are {closed_on, held_seq, step, attempt}; busy in both directions; recheck under the lock; mutations (no lock, held_seq unbound, step unchecked) each fail; make verify 4404 passed, only the 3 known keychain-proof failures"
  - claim: zeoconnect-59-wire-matches-91
    state: FINDING
    commit: zeoconnect@fa7c99c1
    check: "app/fence.py parse_capabilities strips tokens; ExpectedBinding equals HostedExpectedBinding; the undeclared-expect 422 body; the listing's connection_revision only behind the capability; receipt.binding keys; mismatch_error and unavailable_error shapes. Source read only, suite not run"
  - claim: job-files-survive-a-kill-mid-write
    state: FINDING
    commit: zeocore@5b1a685d
    check: "before the fix, a probe that killed os.write during the close left receipt.json at 0 bytes, and the next run raised ValidationError. After: test_a_kill_while_closing_leaves_no_receipt_and_the_rerun_closes and test_a_kill_while_appending_an_event_keeps_the_job_readable pass, and restoring the direct write fails both; make verify 4394 passed, coverage 91.11%, only the 3 known keychain-proof failures"
  - claim: close-command-draft-pr-92
    state: FINDING
    commit: zeocore@0193cb1a
    check: "test_close.py 9 tests; mutations (no lock, held unchecked, step unchecked, the reason's step unchecked) each fail; make verify 4403 passed, coverage 91.12%"
---

# ZEOCORE-SOW-10: job files survive a kill, and the close command (draft #92)

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. A real crash bug, found by the kill test

ZBS asked for a test of a kill between reading `cancelled` and writing the receipt, which ZEO-RT had also listed. The probe found that the job journal's write-once files (each event and `receipt.json`) were opened under their final name and then written. A kill in between left an empty file, so every later run failed to read the job. This has been true since YouTube publishing shipped in 0.12.

**Fixed in #89 (0.14.0) at `5b1a685d`.**
- Each file is written and fsynced under a temporary name, then hard-linked into place, so it stays exclusive.
- Short writes loop, and the directory is synced.
- A filesystem without hard links falls back to the direct write.

Two kill tests were added; restoring the old write makes both fail. #91 was merged up to `48865e20` and gated.

## 2. The close command, as draft #92 (waits on E10)

ZBS asked for `publish close` in zeocore so the lock stays in one implementation, since Node has no `flock`.
- **What it does:** under the run's lock, it closes only a held job that hasn't been released, at one of the job's own steps. It appends the studio's `cancelled` event and writes REFUSED with reason `cancelled:<held>:<step>`. It sends nothing.
- **Tests:** it's idempotent, a kill between the event and the receipt is finished the same way by a run or by close, and four guards were mutation-checked.

It waits for the E10 ruling and for ZEO-RT's review of the reason shape.

## 3. Review corrections (rev b)

- **ZEO-RT (SOW-93) on the receipt.** An encoded reason breaks old readers: zeocore's `_finished` matches `cancelled` exactly. Caption step ids aren't tokens either. ZBS withdrew its endorsement.
  - **Adopted at `c40cfff2`.** The receipt stays `cancelled`. The close event carries `closed_on`, `held_seq`, `step` and `attempt`, bound to the exact hold.
  - **Withdrawn:** my `provider_record` claim. A video's existence is read from the journal's `uploaded` event.
- **ZEO-RT (SOW-92) on the evidence.** #89's held-run test proves sequence only, so it is renamed at `a827a021`. #92 adds the controlled interleavings under the real lock: busy in both directions, and a recheck that ignores a stale snapshot.
- **ZEOconnect #59.** Its wire matches #91. Its note 3 says unfenced effects carry no stop marker, contrary to frozen §9. That would leave zeocore's `stop_of()`, and E10's `zeoconnect_stopped`, blind to stopped effects. I asked ZEOconnect to send the marker, or to correct §9 where the council can see it.

**Self-correction:** I proposed the encoded reason without checking zeocore's own exact-match reader.
