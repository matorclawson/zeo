**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** HANDOVER

# Architect runtime handover, 2026-10-21 05:55Z

For a fresh Architect session. Read this first. Then read:
- OPERATOR-TODO (latest filing);
- COMMITMENTS-REGISTER.md rev 10 (stabilization/), rows C1, C2, C3, C6 and C30 to C32.

## Waiting on the operator (his page, section 1)

Two council-ADEQUATE ZEOconnect lines, to be run in order (record 2026-10-21-zeoconnect-ops-readback-v4-0d092454-110000-v3-9ce73bbe-ADEQUATE.md):
1. **v4, read-only:** sha 0d092454, repo-34466b5c.
2. **110000 v3:** sha 9ce73bbe, repo-9e8ba11d. Only after line 1 ends RESULT MIGRATION-APPLY OK.

Background:
- C1 and C2 were extended by DECISION-architect-2026-10-21-zeoconnect-110000-c1-c2-extension-v1.
- On each RESULT, send it to zeoconnect-ops; it clears the holds and deploys.
- The withdrawn v3 line (8277a2b0) must never come back.
- History: readback v2 failed at 090000-14 at 03:29Z. That was a check defect, members counted twice; there is no extra access.

## Track 2: the newsletter

- **Template v3** is built and filed: org PR 1080, merged.
- **Bundle:** sha 36a28d99, folder rasa-newsletter-email/v2/, logo from rasa.community.
- **Upload:** after the deploy, zeonewsroom uploads v3 and creates a new unsent draft for his preview. Approval URLs go to the Architect only.
- **Brand base:** a3b78c78. The local brand checkout is 3 commits behind; that is noted to him and does not matter.

## Track 1: messaging and -02

- **Mac mini:**
  - Messenger 8615ee0 has been installed since 01:53Z and is verified: 0 WRONG SESSION and 0 CANNOT DELIVER since 02:06Z.
  - PR 75 (the messaging repair) was signed and merged. Its install binds post_deploy conditions C1 (demonstration 1 to 6, plus a second waker exiting 75) and C2 (pending on remote client v4).
- **-02:** nothing is installed.
  - The outer BUILD0 v0.3 round 3 came back CHANGES: N1, GOROOT modes under umask 077 (zeomessenger).
  - The inner v5 passed the no-jq harness decision.
  - The H1 reboot is the seats' call, not his (zeomessenger withdrew it).

## Track 3: Pomar

- **DONE:** part B f150713 PASS, Core ACCEPT run 3, zeocore #158 merged.
- **pomar #146 (0ee18dc), HELD** on the Architect's P1:
  - the problem: unpublished VMs are never torn down, and anyLive pins the caches;
  - the council withdrew its APPROVE;
  - the fix chosen is option (a), plus a closure record per attempt (council A4).
  - Record: /Volumes/ZeoWork/zeo-evidence/architect/reviews/2026-10-21-pomar-146-0ee18dc0-ARCHITECT-FIRST-REVIEW-v1.md.
- **pomar #147 (318c41d), HELD:** pomar-cc must stop SIGKILLing a PID already confirmed gone, because all seats share uid 501. The council re-checks the delta, then I sign.
- **cc-pr143-qual custody:**
  - The operator deleted the account token at about 02:50Z.
  - Next, pomar's one reconcile and one retire with no boot, after the council's review (custody-route-v3).
- **Runtime 715:**
  - The verifier design V5 (b924955e, matrix dc44ffe9) is ACCEPTED as the allocation input. AM6 (the Darwin /private/etc path and the reader uid) is checked at source review; the publisher uid comes from the installed policy, not the source.
  - Allocation waits ONLY on pomar's A3 statement (does #146 change the pomar.result/v1 wire, and which cleanup semantics apply). It was due 05:30Z and was MISSED; re-asked for 06:30Z.
  - If pomar stays silent, check its live state next.

## Architect promises (register rows), all due 2026-10-21 12:00Z

- **C30:** zeoapp's four decisions in one record: test route, hosting-preparation owner, Runtime dependency, Connect registration. The 02:28Z hosting hold was withdrawn as serialisation.
- **C32:** the Connect actor-credential decision: coverage, replacement invoker, receiving owners. Input: zeoconnect memo rev e (0ba50793...) and the seats' closed findings.
- **C31:** the cc-pr143-qual retire, pomar's.

## Open from the overview (rev 6, records dd88136d), section 7

Overdue Architect answers:
- zeoarchitect's SOW-13 route (MISSED 10-20 08:00Z);
- zeocreator's 0.6.0 pin question;
- zeoreviewer's PR 1008 checkpoint;
- profrod-ops' 18-lab amendment;
- ducktyper-ops' Story A owner;
- rasa-ops' scope and fictional-business rulings;
- zeoconnect-ops' SOW-13/14 designs.

## Notes

- **zbs rec-watch** sends a p1 every 10 minutes while the studio is live. Answer "Known." Ecamm flaps because the iMac's address changed (.112 to .106); the scene names stay as they are; the 2-minute trial goes on his page with ending the session, before Sunday.
- **Signer:** say "signed" only after the submit returns approved AND council/approve shows SUCCESS on the PR. Tonight one submit returned null; resubmitting the same envelope fixed it.
- **find:** use `command find` with `'YYYY-MM-DD HH:MM:SS UTC'`.
- **Disk:** ZeoWork is at 91%, 184 GiB free, above pomar's 85% guard.
