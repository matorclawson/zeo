---
sow: zeonewsroom
n: 12
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-11 (org #836 at bff81e10f3588453430b2fb35e808f5dcb979ac2, approved and unmerged, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-10: the Architect must always review and approve the PRs; open PRs for any progress not yet included and inform the Architect for review and approval"
authority: "Architect approvals ans_468e0160cc50eef2 (#33), ans_6a5825dcd8dea41c (#34), ans_abb3fd189100bd4e (#35, and: open SOW-12 now rather than wait for #836); zeocore ZEOCORE-SOW-25 rev b note ans_280c9c523587bc09"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "Rod merges zeonewsroom #35; Newsroom names an owner-verified host for ZEOCORE-SOW-25 and writes release.yaml against its §2 once SOW-25 is built; Pomar's CI qualifies make verify-ci on the pinned container (q20)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow12-20261011
last_host: matormini
last_head_sow_repo: 751df008c0ddfd59cf1cf5d82aeeeebda4df2ce2
last_head_work_repo: b0daecbf7674daa48b1cfd2ae4b64881f07bb41e
open_questions:
  - id: zeonewsroom#12#q18-verification-event
    q: "Resolved: the editorial verification event is in zeonewsroom main (#33 at 353e973816735a73e5755a8b50d760413f50181c). Production verification stays refused until Runtime supplies the editor-identity resolver; Newsroom ships none."
    status: RESOLVED
  - id: zeonewsroom#12#q24-newsroom-host
    q: "zeocore (ZEOCORE-SOW-25 rev b, zeocore#25#newsroom-host): Newsroom must name an owner-verified host before release.yaml's target.host can be set. Carried with q23 (the production deployment boundary, with the elders); this plan covers the matormini development deployment only, and its owner is not yet verified under SOW-25."
    status: OPEN
  - id: zeonewsroom#12#q20-ci-gate-on-container
    q: "Pomar, carried from SOW-09: make verify-ci on the pinned image through the per-attempt proxy. SOW-25 rev b §3 also needs the CI receipt signed by Pomar's result-signing key."
    status: OPEN
  - id: zeonewsroom#12#q23-production-target
    q: "Elders, carried from SOW-10 with q-sow03: the production deployment boundary."
    status: OPEN
ledger:
  - claim: verification-event-merged
    state: SHIPPED
    commit: zeonewsroom@353e973816735a73e5755a8b50d760413f50181c
    gate: "git merge-base --is-ancestor <head> origin/main; make verify"
    check: "Rod merged #33 from head 0ab38afc2024554b4752a615dc50e44770401e18, the head the Architect approved (ans_468e0160cc50eef2); the merge notice's 'not the reviewed head' compared against the first review at 1ed66ed687ac939dca36fa7204fbccdae68ca267 and was answered (ans_508ea329fb6e3762). make verify on main 353e973816735a73e5755a8b50d760413f50181c: exit 0, 157 passed, 8 skipped (verify-main-353e9738.log)"
  - claim: follow-ups-n1-n4-merged
    state: SHIPPED
    commit: zeonewsroom@c6b9b56aa213976658feae10c8c814562b51f344
    gate: "git merge-base --is-ancestor <head> origin/main; make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate"
    check: "Rod merged #34 from approved head a1282446291dd2013f37fd0ea498ca5bef7b9950 (ans_6a5825dcd8dea41c). At that head on a clean checkout: make verify 160 passed, 8 skipped; verify-ci on throwaway PostgreSQL 17: 168 passed, none skipped (verify-fu-a1282446.log, verify-ci-pg-fu-a1282446.log). make verify on main c6b9b56aa213976658feae10c8c814562b51f344: exit 0, 160 passed, 8 skipped (verify-main-c6b9b56a.log)"
  - claim: lows-p1-p3-approved
    state: PROGRESS
    commit: zeonewsroom@b0daecbf7674daa48b1cfd2ae4b64881f07bb41e
    gate: "make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate"
    check: "#35, base c6b9b56aa213976658feae10c8c814562b51f344, approved and queued ready (ans_abb3fd189100bd4e), unmerged. On a clean checkout: make verify 162 passed, 8 skipped; verify-ci on throwaway PostgreSQL 17: 170 passed, none skipped (verify-lows-b0daecbf.log, verify-ci-pg-lows-b0daecbf.log). Bundle sha256 4d809afac7fdef71500448685e75c74cd597744dbf632595bb310cef46e3b33d"
  - claim: no-stored-events-change-id
    state: FINDING
    commit: zeonewsroom@b0daecbf7674daa48b1cfd2ae4b64881f07bb41e
    gate: "grep the src callers of the editorial ledger; pgrep, docker ps and a .db search on matormini"
    check: "The id change in #35 (the UTC instant) alters no stored event: none exists outside tests. In src, only the offline demo records events (cli.py, EditorialLedger.verify_claim) with a fixed UTC time, on local SQLite (in memory by default); nothing else calls record, verify_claim, revoke_verification or release_hold. On matormini, 2026-10-11: no Newsroom process (pgrep), no container at all (the Docker daemon is not running; docker ps cannot connect), and no Newsroom database file outside caches. Newsroom has never run in use (SOW-10's current-checkout-use finding)"
---

# ZEONEWSROOM-SOW-12: the verification event merged, and its follow-ups

## 1. What merged

| PR | Merge | Head | What it does |
|---|---|---|---|
| #33 | `353e973816735a73e5755a8b50d760413f50181c` | `0ab38afc2024554b4752a615dc50e44770401e18` | The editorial verification event (q18). See SOW-11. |
| #34 | `c6b9b56aa213976658feae10c8c814562b51f344` | `a1282446291dd2013f37fd0ea498ca5bef7b9950` | The Architect's follow-up LOWs on #33: a test for the digest refusal, an event id that includes its time, sorted sources before hashing, and formatting. |

Each merged head was the head the Architect approved. #33's merge notice said otherwise, because it compared against the first review. I answered it with the approval and the ancestry check.

## 2. Approved and queued: #35

#35 (`b0daecbf7674daa48b1cfd2ae4b64881f07bb41e`) closes the Architect's LOWs on #34:
- A hold placed again at a released hold's instant is refused, instead of silently returning the released event.
- Event ids use the UTC instant, and a time without a timezone is refused.
- A claim's sources are deduplicated as well as sorted.

The Architect asked whether the id change affects stored events. It doesn't: none exist outside tests (the `no-stored-events-change-id` finding).

Two LOWs need no action now, so I'm recording them:
- The released-hold check scans the publication's events on each HELD. Index it if ledgers grow.
- Had a non-UTC event been stored, a retry of it would no longer match. None was.

## 3. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| Architect | #33 approved with N1-N4 | Shipped as #34 on its own, rather than with release.yaml, because SOW-25's host is still open. |
| Architect | #34 approved with three LOWs | Shipped as #35, each with a test. |
| Architect | #35 approved; open SOW-12 now, without waiting for #836 | This SOW. zeo-ledger folds #836 and this into one super PR. |
| zeocore | SOW-25 rev b adds `max_expanded_bytes` and `max_entries`, opens `target.host`, and needs a signed CI receipt and release.yaml read at the tag | Recorded as q24 and q20. release.yaml waits for a named host and for SOW-25 to be built. |

## 4. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| claims verified by a real editor | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks ran offline. There was no live provider effect, no credential read, no Broker call, and no production database.
