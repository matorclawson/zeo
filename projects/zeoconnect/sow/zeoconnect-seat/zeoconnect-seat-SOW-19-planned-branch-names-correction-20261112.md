---
created: "2026-11-12"
done_when: Wave-1 provider key custody (LLM and voice keys) is entered ONLY through the generic Broker-side intake command, never the browser card, and is accepted by both readers at an exact head with a passing full gate; then the model router first operation (M-A), ledger and spend cap, scoped app token, streaming. Nothing here is merged, applied or installed by the seat.
genre: sow
lifecycle: DECISION-RECORD
"n": 19
project: zeoconnect
requested_by: Architect ans_f40766ef7ea858a7 and ans_2df5c977d8fe8bce and ans_873039208038ef7b (12 Nov 2026)
restaufwand: 1
rev: 4
schema_rev: 17
seat: zeoconnect
sow: zeoconnect-seat
sow_repo: rodriveracom/org-zeroemployeeorg
status: PROGRESS
supersedes: 3
updated: "2026-11-12"
work_repo: rodriveracom/zeoconnect
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-keys
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-keys
    purpose: wave-1 key custody source (descriptors, generic enrolment, Broker-side intake, migration); authoring, not yet gated
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-pr342
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-pr342
    purpose: PR 342 (identity status check) at its PLANNED canonical path and PLANNED target branch; neither exists yet, see the held discrepancy in the body
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-pr341
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-pr341
    purpose: PR 341 (identity renewal and migration) at its PLANNED canonical path and PLANNED target branch; neither exists yet
    status: active
your_next: Build the generic Broker-side intake command and the generic enrolment service for wave 1 (10 provider ids), then the migration and its venue receipt; custody page 19 Nov 18:00Z, M-A 18 Nov, ledger and spend cap 21 Nov to both readers.
---

# zeoconnect-seat-SOW-19 rev 4 (planned branch names; rev 3 corrected the worktrees map of rev 2): router and key custody, two rulings, round-2 pause

sow: zeoconnect-seat-SOW-19

Rev 4 corrects only the two PR branch names in the map of rev 3 (reviewer finding ORG2355-PLANNED-BRANCH-MAP-01): they are now the planned target branches <seat>/<sow-id>-<variant>. Rev 3 corrected only the worktrees map of rev 2 (reviewer finding ORG2355-MAIN-AS-ACTIVE-WORKTREE-01): the main checkout is no longer listed as an active worktree. Everything below is rev 2's text, unchanged in substance. Rev 1 (24 Oct, HELD) is the actor-binding record and is not changed. This revision is the seat's record of the 12 Nov 2026 orders it works under; it does not claim any rev-1 scope. The Architect told the seat to file this rev itself (ans_f40766ef7ea858a7).

## Ruling 1: the router goes first (ans_2df5c977d8fe8bce, accepted dates ans_873039208038ef7b)
Order: (1) the custody page for LLM and voice keys; (2) M-A rebased, the first non-streaming model operation behind the allowlist, with the ledger and per-application spend cap (option B), gated, to both readers; (3) the scoped app token per seat or app; (4) streaming text, then voice. OpenAI-compatible operation right after Moonshot. Dates accepted: custody 19 Nov 18:00Z, M-A 18 Nov, ledger and cap 21 Nov, Twilio key class 24 Nov, Twilio design 20 Nov and source 28 Nov, the inbound webhook design with threat model to Council 20 Nov and source not before 5 Dec. The 14 Nov interim wheel is done (commit 532b97c5, version 0.1.154, sha256 ae4b373e694a48dd49e76316bb52b01365f525903b1813b04eb4f088309fb0bb) and the 16 Nov seam-1 decision stays. PR 341/342 reviews only if they block the router.

## Ruling 2: key entry (ans_d80071218742e5b8, then ans_f40766ef7ea858a7 "B")
The first ruling required the key-entry card to show the Broker key fingerprint for the operator to compare with a Broker CLI. zeoreviewer found (KEY-CUSTODY-FINGERPRINT-TRUST-01) that a fingerprint shown by the same WEB that serves the encryption script proves nothing against a compromised WEB, and the Architect superseded the fingerprint check with B: in wave 1 the generic Broker-side intake command (key typed at a no-echo prompt over ssh -t on the Broker host, never through WEB, the pattern of zeoconnect-hubspot-intake) is the ONLY route for keys that can spend money, until the browser path is authenticated. One short operator line per key, the provider name the only argument, printing only the stored state, never the key. The browser card path stays for later. The WEB-served Broker public key risk is recorded and pre-existing.

## Round-2 junk-vs-gold pause
The Architect's round-2 brief (db55d5b2) is paused for this seat by ans_2df5c977d8fe8bce. State at the pause: 22 branches in one verified self-contained bundle (zeoconnect-gold-superseded-20261112.bundle, sha256 74f6d6f8c8ce186bd015b07f37f091db22502817a2f80dac8a4bac8363feaa6e, 22 refs, fetched into an empty bare repo, fsck connectivity ok): 21 GOLD-SUPERSEDED and 1 HELD (connect-revolut). 47 branches are GOLD-LIVE? and not reviewed. No PR, no delete list; round-1 lists are void. The model-ledger branches are GOLD-LIVE and feed ruling 1.

## Design record
Wave-1 key custody design v2.4 (Council ADEQUATE to start code on v2.2; zeoreviewer's two MEDIUMs on v2 answered in v2.4): /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect/router-20261112/DESIGN-wave1-key-custody-v2.4-DRAFT.md. No wave-1 descriptor declares a paid test; no paid-dispatch path ships.

## Held discrepancy (not fixed by this file)
The checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/main still sits on the PR 342 branch (zeoconnect/delegate-status-20261111, head ad143bfe). Operator rule: main/ holds main only. The two PR worktrees above are planned, not created; the move is in MOVE-PLAN.tsv (zeo-evidence/zeoconnect/restructure-20261112/) and is run by the Architect's line, not by this seat. The two PR heads that are open today keep their legacy names, zeoconnect/delegate-status-20261111 (PR 342) and zeoconnect/identity-refresh-20261111 (PR 341), because renaming a head branch closes its pull request. The planned target branches in the map above are what a worktree created for each line would carry; whether the open PRs are moved to them (new PRs, same work) or keep the legacy names until they merge is the Architect's ruling, not yet given. No physical move or rename is made by this file.

## Not claimed
Nothing is merged, applied, installed or signed by this seat; no key, no provider call, no gate has run on the new branch.
