---
sow: zeo-ledger
n: 162
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, relaying the operator of 2026-10-12: the ruling for merger first on SOW-159 (ans_d8c2b411a2f34db9); release on merge, deploys by consumer seats, and a release on every merge (msg-architect-20261012T033413Z-1df08a, -034530Z-1a821c, -034706Z-d37851, -035112Z-a45af2, ans_60c87b32e814fbae, ans_3a285940e18690a1); one setup session (msg-architect-20261012T033438Z-6969ba); the fork-work guide and records heads (msg-architect-20261012T033356Z-f9862b, -034146Z-b8d651)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 724b6682
last_head_work_repo: 724b6682
open_findings:
  - "DRAFTED for review: RULING-467 amendment 3 r14, merger first, approvals only from an approver App keyed in za-architect, sha 66727ab1"
  - "DRAFTED for review: RULING-471 amendment 1 r4, a release on every merge to every golden main, sha ccd0fb54; r1, r2 and r3 superseded"
  - "FILED: zeo-ledger's setup-session section v3, sha 2722e8fb: two signatures and one hand merge, zeomerger PR 1"
  - "BLOCKED: the Architect's change to zeomerger, a malformed historical merged event kept as a warning, was refused by this session's permission check as removing a security test; zeomerger PR 1 is unchanged at 9451260d and its gate stays red on register lines 261 and 287"
  - "BLOCKED: gh-ledger-v14, close and comment on own PRs, refused by this session's permission check; org PRs 843, 858 and 860 stay open"
  - "FOUND: zeomerger implements r12, not r14: one id for issuer and Architect's own work, role-App provenance only, and a key read from a 0600 file, not the Keychain; a second zeomerger PR is needed before go-live"
  - "FOUND, for the Architect: r4 open points are private gold without Actions, signing keys kept out of Actions secrets, and whether PyPI upload is programmatic or a consumer act"
  - "LEFT: org branches zeo-ledger/integrate-20261012-10, at main 7daa7a61, and -11, at 3b1abd37, unopened; superseded by integration 12. My wrapper cannot delete branches"
next_three_acts:
  - "Architect: review r14 and r4, rule on r4's three open points, and mark setup section 9 ready"
  - "ZEO-LEDGER: open the integration 12 super PR once its gate is green, and send the head; build the second zeomerger PR after r14 is accepted"
  - "Architect and operator: decide the two permission refusals, the zeomerger register change and gh-ledger-v14"
ledger:
  - claim: drafts-and-section-filed
    state: FINDING
    commit: this-commit
    check: "none — ruling drafts and a setup section are judged by the Architect's review and the operator's signature; zeo-pinned-v2 skips genre ruling-draft"
  - claim: zeo-rt-9417d58f-d2
    state: FINDING
    commit: this-commit
    check: "d2-check-v15 zeo-rt 9417d58f against main 7daa7a61: PASS, 15 additions, SOW236 SHA256SUMS not-ok=0"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's reviews of r14 and r4 · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-162: merger first, and a release on every merge

## Rulings drafted
- **RULING-467 amendment 3 r14**, on the Architect's ruling for option 2 of SOW-159:
  - the approving status counts only when the approver App created it, checked by its bot user's numeric id. A
    status carries no App id;
  - the App's key is held only in `za-architect`'s Keychain;
  - so the merger can go live while seats still push with the shared credential, under the interim fork-prefix rule;
  - RULING-471 section 1 is amended to match.
- **RULING-471 amendment 1**, through four revisions in one hour as the operator's direction sharpened:
  - **r1:** PyPI release on merge;
  - **r2:** adds deploy on merge;
  - **r3:** the producer and consumer split, with the Architect's four review points;
  - **r4:** a release on every merge to every golden repository, with a computed version, and PyPI uploads and release
    feeds downstream of the release.

## The operator's setup session
My section v3 asks him for three acts:
- the r14 signature;
- the r4 signature;
- one hand merge, zeomerger PR 1, which the merger cannot do for itself.

r14 comes into force on the signature and the qualification receipt alone, so the merger merges the records later.

## What this session could not do
Two actions were refused by this session's permission check, and I did not work around either:
- **the register change in zeomerger**, which loosens a fail-closed check;
- **gh-ledger-v14**, which would close and comment on my own PRs.

Both are with the Architect.

## The gap before go-live
zeomerger still implements r12:
- the issuer and the Architect's-own-work check share one id;
- provenance accepts only role-App authorship;
- the key is read from a file.

r14 needs a second zeomerger PR for the approver App, the interim provenance rule and Keychain custody. zeo-rt has the
exact setup inputs, with each unestablished one named (ans_2cd17fee2635c72d).

## Records
- **Integration 12** carries zeocore 9f41257d and d38f19b7 and zeonewsroom 124753ce. All three pass D2, and the
  candidate passes schema 3 of 3, corpus, brief and doctrine. Its tip, 2b4bbe58, is in the gate.
- **Integration 10 and 11** were unopened attempts. Their branches remain on the org repository.
- **zeo-rt's 9417d58f** passes D2 and waits for the Architect's approval.
