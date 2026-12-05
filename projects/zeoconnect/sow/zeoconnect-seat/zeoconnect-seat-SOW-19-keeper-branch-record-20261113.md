---
created: "2026-11-13"
done_when: Wave-1 provider key custody (LLM and voice keys) is entered ONLY through the generic Broker-side intake command, never the browser card, and is accepted by both readers at an exact head with a passing full gate; then the model router first operation (M-A), ledger and spend cap, scoped app token, streaming. Nothing here is merged, applied or installed by the seat.
genre: sow
lifecycle: DECISION-RECORD
"n": 19
project: zeoconnect
requested_by: Architect ans_f40766ef7ea858a7 and ans_2df5c977d8fe8bce and ans_873039208038ef7b (12 Nov 2026)
restaufwand: 1
rev: 7
schema_rev: 17
seat: zeoconnect
sow: zeoconnect-seat
sow_repo: rodriveracom/org-zeroemployeeorg
status: PROGRESS
supersedes: 6
updated: "2026-11-13"
work_repo: rodriveracom/zeoconnect
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma
    purpose: M-A step 1, PR 344 (head pushed as zeoconnect/model-ledger-moonshot-provider-20261113)
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma2
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma2
    purpose: M-A step 2, PR 346 (head pushed as zeoconnect/model-ops-catalogue-20261113)
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma3
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-ma3
    purpose: M-A step 3, PR 347 (head pushed as zeoconnect/moonshot-api-client-20261113)
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/worktrees/zeoconnect-maintainer/zeoconnect-seat-SOW-19-keys
    branch: zeoconnect-maintainer/zeoconnect-seat-SOW-19-keys
    purpose: wave-1 key custody; PR 345 merged 13 Nov 22:34Z; to be removed on the Architect's line
    status: merged
your_next: Build the generic Broker-side intake command and the generic enrolment service for wave 1 (10 provider ids), then the migration and its venue receipt; custody page 19 Nov 18:00Z, M-A 18 Nov, ledger and spend cap 21 Nov to both readers.
---

# zeoconnect-seat-SOW-19 rev 7 (keeper branch record; rev 6 kept three active worktrees): router and key custody, two rulings, round-2 pause

sow: zeoconnect-seat-SOW-19

Rev 7 records the operator branch rule's keep step (below). Rev 6 corrected only the worktrees list of rev 5 (reviewer finding ORG2357-ACTIVE-WORKTREE-CAP-01: four active rows against the cap of three): PR 345 has merged, so its worktree is listed as merged; PR 342 merged too and its planned worktree is dropped (it was never created); the three M-A steps are the three active lines. Rev 5 records the 13 Nov state: the open PRs, the revised M-A sequence and dates, and the Architect's rulings of 13 Nov. Rev 4 corrected only the two PR branch names in the map of rev 3 (reviewer finding ORG2355-PLANNED-BRANCH-MAP-01): they are now the planned target branches <seat>/<sow-id>-<variant>. Rev 3 corrected only the worktrees map of rev 2 (reviewer finding ORG2355-MAIN-AS-ACTIVE-WORKTREE-01): the main checkout is no longer listed as an active worktree. Everything below is rev 2's text, unchanged in substance. Rev 1 (24 Oct, HELD) is the actor-binding record and is not changed. This revision is the seat's record of the 12 Nov 2026 orders it works under; it does not claim any rev-1 scope. The Architect told the seat to file this rev itself (ans_f40766ef7ea858a7).

## Ruling 1: the router goes first (ans_2df5c977d8fe8bce, accepted dates ans_873039208038ef7b)
Order: (1) the custody page for LLM and voice keys; (2) M-A rebased, the first non-streaming model operation behind the allowlist, with the ledger and per-application spend cap (option B), gated, to both readers; (3) the scoped app token per seat or app; (4) streaming text, then voice. OpenAI-compatible operation right after Moonshot. Dates accepted: custody 19 Nov 18:00Z, M-A 18 Nov, ledger and cap 21 Nov, Twilio key class 24 Nov, Twilio design 20 Nov and source 28 Nov, the inbound webhook design with threat model to Council 20 Nov and source not before 5 Dec. The 14 Nov interim wheel is done (commit 532b97c5, version 0.1.154, sha256 ae4b373e694a48dd49e76316bb52b01365f525903b1813b04eb4f088309fb0bb) and the 16 Nov seam-1 decision stays. PR 341/342 reviews only if they block the router.

## Ruling 2: key entry (ans_d80071218742e5b8, then ans_f40766ef7ea858a7 "B")
The first ruling required the key-entry card to show the Broker key fingerprint for the operator to compare with a Broker CLI. zeoreviewer found (KEY-CUSTODY-FINGERPRINT-TRUST-01) that a fingerprint shown by the same WEB that serves the encryption script proves nothing against a compromised WEB, and the Architect superseded the fingerprint check with B: in wave 1 the generic Broker-side intake command (key typed at a no-echo prompt over ssh -t on the Broker host, never through WEB, the pattern of zeoconnect-hubspot-intake) is the ONLY route for keys that can spend money, until the browser path is authenticated. One short operator line per key, the provider name the only argument, printing only the stored state, never the key. The browser card path stays for later. The WEB-served Broker public key risk is recorded and pre-existing.

## Round-2 junk-vs-gold pause
The Architect's round-2 brief (db55d5b2) is paused for this seat by ans_2df5c977d8fe8bce. State at the pause: 22 branches in one verified self-contained bundle (zeoconnect-gold-superseded-20261112.bundle, sha256 74f6d6f8c8ce186bd015b07f37f091db22502817a2f80dac8a4bac8363feaa6e, 22 refs, fetched into an empty bare repo, fsck connectivity ok): 21 GOLD-SUPERSEDED and 1 HELD (connect-revolut). 47 branches are GOLD-LIVE? and not reviewed. No PR, no delete list; round-1 lists are void. The model-ledger branches are GOLD-LIVE and feed ruling 1.

## Design record
Wave-1 key custody design v2.4 (Council ADEQUATE to start code on v2.2; zeoreviewer's two MEDIUMs on v2 answered in v2.4): /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect/router-20261112/DESIGN-wave1-key-custody-v2.4-DRAFT.md. No wave-1 descriptor declares a paid test; no paid-dispatch path ships.

## 13 Nov state and rulings (as of rev 5; PR 345 merged 13 Nov 22:34Z, PR 342 merged, PR 341 closed on the Architect's ruling, steps 2 and 3 are PRs 346 and 347)
Open PRs of this seat on rodriveracom/zeoconnect: 345 (wave-1 key custody, head 150b0534, Council APPROVE, zeoreviewer pending; no migration), 344 (M-A step 1, ledger provider checks accept moonshot, head 9a866482, both readers APPROVE, needs the operator's migration yes after merge), 342 (POST /delegate/status, head ad143bfe, readers pending), 341 (identity renewal, head 2cd24e3c, at risk of being stale: see the Architect's one-line request of 13 Nov). PR 343 was closed and replaced by 345 (same commit, lane-listed branch prefix). The Architect's ruling of 13 Nov: no exception to the three-open-PR rule; merge order 345 then 344; steps 2 and 3 of M-A are prepared locally and opened as slots free; the 341 and 342 branch names stay (renaming closes a PR). A cross-organization reuse check for wave-1 keys is a later small slice after M-A step 4.

## M-A sequence and dates (accepted by the Architect, 13 Nov)
RECEIVER-DESIGN-slice1 section 12, seven small serial pull requests, each to both readers, never a PR on an unmerged PR of this seat: 1 migration, Moonshot in the ledger provider checks (PR 344, to readers 13 Nov); 2 pure modules, 15 Nov; 3 Moonshot connector, 17 Nov; 4 receiver core, 20 Nov; 5 expired-hold settlement migration plus sweep, venue, 22 Nov; 6 wiring, NOT_ACTIVATED, 24 Nov; 7 qualification, 26 Nov. The dates assume merges and slots keep pace and the operator's migration yes for steps 1 and 5. The per-application spend cap and expiry migrations sit in steps 4 and 5.

## Branch rule, keep step (Architect, 13 Nov 2026; keep-branches-v3.sh sha256 3b956362a4e105d6c46531acc9692623a6f4c2eac36f0315e3ef9c9ae06d246f)
Fork matorclawson/zeoconnect, prefix zeoconnect/, base (gold main) 33870525b2b2beb9d2ff104a49b30b8e30e12048. One keeper branch created on the fork: zeoconnect/keep-20261113, keeper sha cd17cf42594c4a7a479aebade24c11a602592b24, folding 69 tips (a commit with gold's tree and every kept tip as a parent; never to be merged). Independent bundle of the keeper, verified by the tool before it wrote the list: KEEP-cd17cf42594c.bundle, sha256 8409acc747b9abcd139a142956717f73b8f58b61bd955d4bd45c0f480fcfe022. List KEEP-cd17cf42594c.tsv (69 KEEP rows, 5 INDEFAULT rows), sha256 f6111223767d7b3ab9677165ff2b112acb2770f4011393df183ae43a2e62745e. Both are in /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect/keepbranches-20261113/run/. The PLAN had 0 OPENPR rows; 38 OTHER rows (outside the prefix) were never touched. This seat did NOT run the delete step: the Architect's correction of 13 Nov ruled that no seat deletes and that every delete runs as a hash-pinned line he writes after both readers clear it. Work in the keeper leaves only through ordinary PRs with merge commits.

## Held discrepancy (not fixed by this file)
The checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect/main still sits on the PR 342 branch (zeoconnect/delegate-status-20261111, head ad143bfe). Operator rule: main/ holds main only. The two PR worktrees above are planned, not created; the move is in MOVE-PLAN.tsv (zeo-evidence/zeoconnect/restructure-20261112/) and is run by the Architect's line, not by this seat. The two PR heads that are open today keep their legacy names, zeoconnect/delegate-status-20261111 (PR 342) and zeoconnect/identity-refresh-20261111 (PR 341), because renaming a head branch closes its pull request. The planned target branches in the map above are what a worktree created for each line would carry; whether the open PRs are moved to them (new PRs, same work) or keep the legacy names until they merge is the Architect's ruling, not yet given. No physical move or rename is made by this file.

## Not claimed
Nothing is merged, applied, installed or signed by this seat; no key, no provider call, no gate has run on the new branch.
