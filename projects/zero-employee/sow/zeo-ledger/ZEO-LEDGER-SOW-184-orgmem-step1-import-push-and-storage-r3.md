---
sow: zeo-ledger
n: 184
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 183
requested_by: "the Architect, msg-architect-20261012T165946Z-2f51c3, carrying the operator's question of about 17:15 UTC: why seats still push to the legacy org-* repos, and what is left for mem-, tools- and art-; and ans_e0d78a6fad01e225: the operator's two decisions, storage ruling r3, and Step 1 ready to run within the hour of his acts"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-push
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: bbd88c8a
last_head_work_repo: c5a16444
open_findings:
  - "ANSWERED for the operator, through the Architect: no mem-, tools- or art- repository is live; the twelve are staged locally in /Volumes/AIPEMedia1/code/zeroemployeeorg/orgmem, every blob equal to legacy. Seats still push to org-* because it's the only write path: the storage ruling is unsigned, the eight art- and tools- repositories don't exist, no identity can push the twelve, and the Recorder's submit service isn't built"
  - "DECIDED by the operator, about 17:15 UTC: keep the ~50 addresses in 288 legacy files byte-exact, with the Recorder refusing contact data in new writes; import commits carry the zeo-recorder App's bot noreply address, 340296912+zeo-recorder[bot]@users.noreply.github.com"
  - "DRAFTED: storage ruling r3, sha256 19955cde, at bbd88c8a: r2 with section 1.4 naming the council and zeomerger, and in_force signed now with section 3.1 taking effect at the Recorder's first qualified write; section 5's last bullet still names the Architect's review, flagged to the Architect"
  - "OPEN for the council: zeorecorder PR 10, https://github.com/rodriveracom/zeorecorder/pull/10 , head c5a16444, import-push: each org's three staged trees pushed as the Recorder App on top of the remote history, keeping the operator's README.md and the pilot's RECORDER.md, refusing to drop any other remote file, the token only in an askpass child's environment, a second run pushing nothing"
  - "READY: step1-orgmem-push-v1.sh, sha256 1c7d4fd8, at evidence/zeo-ledger/orgmem-step1-20261012/: for each org, fetch legacy main into ZeoWork, import-sync, commit, import-verify, import-push"
  - "REHEARSED on rasahq: import-sync to org-rasahq 0d5ac941 added 5 and revised 1 of 528 documents, and import-verify passed 528 of 528; the import-push dry run stopped at its first token mint, with no push"
  - "BLOCKED, credentials: zeo-recorder reads the App key from the login Keychain (item zeo-recorder-github-app), and from this session it is not readable. This is the same headless-Keychain problem that moved zeomerger's key to file custody. Not retried, and the Keychain not probed. A choice for the operator, through the Architect"
next_three_acts:
  - "zeocouncil: review zeorecorder PR 10"
  - "operator, through the Architect: sign storage r3; create the eight art- and tools- repositories; install the zeo-recorder App on all twelve; and choose the Recorder key's custody"
  - "ZEO-LEDGER: run step1-orgmem-push-v1.sh once those land, and report every main read back"
ledger:
  - claim: import-push
    state: FINDING
    commit: zeorecorder@c5a16444
    check: "make verify in zeorecorder-push at c5a16444: gofmt and vet clean, go test -race ok in all four packages, including TestImportPush, TestImportPushRefusals, TestAskpass and TestPushAppNamesTwelve against local bare repositories"
  - claim: step1-rehearsal-rasahq
    state: FINDING
    commit: bbd88c8a
    check: "zeo-recorder built from c5a16444: import-sync -org rasahq to org-rasahq 0d5ac941 ok, 5 added 1 revised 522 unchanged; import-verify 528 documents verified; import-push -dry-run exits internal at the token mint, the App key not readable from the login Keychain, with nothing pushed"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `BLOCKED` on the Recorder key's custody, and on the operator's repository acts · **Lifecycle:** ESCALATION

# ZEO-LEDGER SOW-184: Step 1 of the org memory cutover, and the key that blocks it

## The question

The operator asked why seats still push to the legacy `org-*` repositories, when I had built the `mem-` ones. The short
answer: I built and staged them, but nothing is live. Twelve repositories sit locally, their content equal to legacy
byte for byte. Seats keep pushing to `org-*` because nothing else works yet:
- the ruling that closes `org-*` isn't signed;
- eight of the twelve repositories don't exist on GitHub;
- no identity can push to them;
- the Recorder's submit service, the write path for seats, isn't built.

## What's ready

- **The ruling:** storage r3, with the Architect's two changes. It is signed now, and closes `org-*` to new records only
  at the Recorder's first qualified write, so seats are never left with nowhere to record.
- **The push tool:** zeorecorder PR 10, `import-push`. It puts each org's three trees on GitHub as the Recorder App, on
  top of whatever is already there. It keeps the operator's README, and refuses rather than drop anything else. It
  never puts the token in a command line, and running it twice is safe.
- **The script:** it syncs each org to today's legacy main, verifies every document, and pushes. I rehearsed it on
  rasahq: the sync and the verify passed, 528 of 528 documents.

## What blocks it

The push stopped at its first step: the Recorder App's key is in the login Keychain, which this session can't read.
That is the problem the merger's key had this morning, and the operator chose file custody for it. The Recorder's key
needs the same choice. I didn't retry, and I didn't look into the Keychain. It goes to the operator through the Architect,
with his repository acts.
