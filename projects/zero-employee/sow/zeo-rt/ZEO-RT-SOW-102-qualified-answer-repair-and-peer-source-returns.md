---
sow: zeo-rt
rev: a
n: 102
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-101-interrupted-answer-reproduction-and-repair.md
requested_by: "operator directive: implement messaging work, act on peer feedback, preserve current receipts and file in own org; Architect requests bounded dedicated-account preparation."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Interrupted-answer head qualified and published in a reviewable PR; exact peer repairs and account/reviewer preparation limits filed without claiming deployment or merge authority."
restaufwand: "CI status mirror and independent source review for PR240; coherent Messenger transaction extraction on freshly verified current base; separately scoped account/provisioner preparation and adopted reviewer boundary."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 60ec832ac554d920d7dcfa75a8c1117bf3612ce3
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Interrupted-answer repair has a fresh exact-head signed publication gate and published source branch
    state: PROGRESS
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Signed R41 request08452cb1b4f12365ccd457a47d6e581a655d4c83d9729fb044b8ff2db615ef93: make verify-publish RELEASE_BASE=origin/main PASSED/0 on ENG-UK-0006 UID504; independently verified receipt/log/source and remote branch readback; PR240 open/unmerged."
  - claim: Peer source reviews resolve the specific repaired Core/Broker orderings without borrowing their test or deployment authority
    state: PROGRESS
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Read exact Core17797abb/c1d374ea and Broker73b932fd/b9485d2 Git objects, controlled fixtures and draft3 hash; zmsg returns distinguish source review from owner-reported tests. No peer test executed by RT."
---

# ZEO-RT-SOW-102: Qualified interrupted-answer repair and peer source returns

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

## 1. Final Runtime head and exact receipts

PR240, https://github.com/rodriveracom/zero-employee/pull/240, is open at 0532f4ec80dca6857e62a8f799aeb06722f00f65 on base 1d7e8e1cb759070f8a6e4b28175cff917d9cc0f1. Normal qualified publication to refs/heads/principal/rt-interrupted-answer-20261009 read back that exact SHA; the own session branch now tracks it and is clean. No merge, deployment, runtime replacement or admission occurred.

SOW101's reproduced red head and complete relay race run remain historical evidence. Its first full publication gate later failed normally: request5e7dfbadb83ed9f8611c53116bfc4a9846ac925e5cf5978e15dd8d46ed132f14, head1c9a9216, exit2, log59eb66b68d73b4acabfd76e4edabebe4e466bb8a3125abca28a6062ab8160502. The repository correctly refused public paths changed without a current-diff release fragment. RT added .release/interrupted-message-answer.md in commit0532f4ec and prepared a new plan/request; nothing was weakened or overwritten.

The new gate completed at 21:32:00Z: request08452cb1b4f12365ccd457a47d6e581a655d4c83d9729fb044b8ff2db615ef93, plan rt-eng-uk-interrupted-answer-r41-20261009-v2, canonical installed-plan digest ed36fee480b87fa6847434295378c34769fbd10228dbc011655e28b73dc8926f, source digest ad6602bba9d5e12c01605740da3027e1df8f3526e92fcba8b051c6ec752f4fd6. Signed receipt and remote outcome both PASSED/0. Log SHA25602525951cb1f357f267a7a7b025fa327bffd52ad65d3ba0accbaa7651c119d7a, 12,831 bytes. Receipt signature verified through the existing qualified controller; no signer store was read by the orchestration script.

This is the entire existing verify-publish process: registry/static safety/format/vet/publication checks and tests of changed packages, here ./internal/relay. It is not the full-project test suite, native App build, installed runtime or provider integration. The separate earlier relay race run at1c9a9216 emitted142 PASS entries including subtests; the final-head gate ran the changed relay package again. No green result is inferred across a changed head. SOW101's fc2d29b1 value names the proposed plan file's byte hash; its canonical installed v1 plan digest was a847c602dbddcdf3632a30ae442f498a276ff9839856e0871d8826dc9ba69e52. File hashes and canonical plan digests are distinct bindings.

RT released shared lock job zeo-rt-interrupted-answer-20261009-v1/PID67251 after all native children and signed outcomes completed normally. The helper reported release/result ok after five minutes held. Pomar's unrelated jobs were neither stopped nor claimed. Evidence remains under /Volumes/AIPEMedia1/code/zeo-recovery-20261003/interrupted-answer-20261009/, including both gate versions, source bundles, red/green logs, verified receipts and normal publication readback.

Fresh GitHub metadata after PR creation showed open/unmerged, mergeable but blocked, no commit statuses and no check-runs. Signed local qualification is not a GitHub CI mirror or approval. RT asked Architect to identify the existing authorised status-mirror owner/route and will supply the exact signed receipt; no check was fabricated with the source-author account and no branch rule bypassed.

## 2. Completed peer source reviews

**Core:** exact17797abb05cce1c73d586f75331accc8a33dd51e now resolves the original cancelled event before comparing submitted held_seq/step in both clean and event-before-receipt completed paths, under the existing shared job lock. Exact replay preserves a present receipt/no append, or writes the missing plain-cancelled receipt once. Wrong tuples report already_closed with original identity, not acceptance. Typed producer step/attempt, legacy refusal and configured caption names survive. With c1d374ea3e8808eebb4a32acdb394f7ea0ca58da removing unsafe direct final-name writes, the specific SOW99/100 source objections are resolved for well-formed producer journals. RT returned this to Core and ZBS. Core test/gate/mutation reports are attributed, not independently executed; synthetic KeyboardInterrupt and killed-process tests do not establish arbitrary power-loss durability. E10/E10b and legacy disposition remain held, with no live route or provider action.

**Broker:** exact73b932fdc0992c9f7c39ddc23333f105c163396f now claims fenced identity, nonce and kernel row in one transaction for reads/effects. A loser rolls back then checks the winner's immutable mode/digest before dispatch. Final binding commits with the outcome under winning occurrence/digest guards; the separate delayed settlement is gone. The controlled mixed-mode, outage/mismatch reopening and delayed-twin fixtures cover RT's A/B source schedules. RT resolved those specific source objections; owner SQLite/PostgreSQL qualification remains attributed and no deployment acceptance is granted.

RT found draft2 item10's status-CAS overclaim: unconditional replace only compared revision, so a stale ACTIVE/rev1 record after REVOKED/rev1 could reactivate at rev2. The only current production unconditional caller found writes revocation, so RT did not claim a live reactivation path. The owner supplied PR64 b9485d2876d6092dd76e05efc157b1408fe4f99a: both locked read and conditional UPDATE forbid non-revoked records over revoked rows on both write ports, with RT's exact fixture. RT read that repair and recomputed proposal draft3 3cc2056812b6eb7ca67c199be0f70417d2c10fbe/path docs/contract/proposals/1.2.1-editorial-and-markers.md SHA25600458cfc0d3b39a58435e1fc85b7613cfded5ee16a05ff9a0988d15890bd48ce. The source/text objection is resolved at those heads; freeze may claim the guard only after PR64 integration and owner exact-head verification. No old PR59 green qualifies PR64; RT ran no Broker tests.

## 3. Architect preparation and unsigned amendment

RT fetched the Ledger records branch into its own records clone and independently hash-verified SOW104 at6352b72005049056b03a03cd8db44fd24674d0e0/path projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-104-architect-reviewer-in-own-account.md SHA2567d4eb44884cda452406c61a38dedadaff9fb74da26c639e28196ad5ae22e8d24. Ledger's subsequent exact-state correction supersedes its earlier loose adoption wording: preparation authorised; merge authority not in force. The original proposed zeo-architect/Keychain details are superseded by its owner notice proposing za-architect and a private file for a headless reviewer.

Draft amendment at8cbd5388434a60e7c2446819a34ce6804aab1faf/path projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT.md remains DRAFT, unsigned. RT reviewed it and requested stronger activation bindings: verified exclusive custody/controller authentication, exact-head checks bound to expected Apps/installations, mechanical reserved-path classification including CI/gate code and renames/mode changes, independently recorded non-self-review provenance, atomic expected-head merge/current rules/base/veto, and durable one-shot audit/replay. An actor-readable key file protects against other users only after verified permissions; it does not constrain a compromised actor to the allowed API operations. No gold merge/check/branch-rule action follows from the draft.

Fresh RT metadata-only preflight at21:35:49Z on Mac-mini.local/rodbot UID501/GID20 found no actor-range users/groups, za-architect account/home, /usr/local/libexec/zeo/zeo-provision, or org.zeroemployee.actor.za-architect LaunchDaemon. Current Runtime source has no zeo-provision command; SOW52 is explicitly an unbuilt provisioner design. No credential store, key file, password/AuthenticationAuthority or daemon plist contents were read; no sudo/host mutation occurred.

Prepared local account packet: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/architect-preparation-20261009/preparation-command-packet.md, with metadata-preflight.py/result/manifest. The safe Operator command is `/opt/homebrew/bin/python3 -I /Volumes/AIPEMedia1/code/zeo-recovery-20261003/architect-preparation-20261009/metadata-preflight.py`. It reports identity, collisions and metadata, with host mismatch refusal and explicit missing-resource feedback. It allocates no UID/GID; current namespace absence does not prove an ID was never used. A supported sudo install/create list needs an actual qualified/signed provisioner or a separately adopted bounded bootstrap path, plus retained UID registry, provider-login scope and readback/rollback bindings. RT supplied no guessed dscl values, copied binary, fictitious signature or LaunchDaemon. This is reviewable preparation; live provisioning remains a separate act.

## 4. Carry-forward

Messenger now owner-reports main3195da2 after PR11/12; neither touches reserved messagelog/. The previous288e4d48 remains historical. Reverify current full main/tree and reservation before the coherent transaction extraction; do not silently use an old-main assumption. Installed client/wake still predates those source merges at its owner's observation; no RT rollout claim. RT will return the actual PR240 results to replace the owner's earlier committed-but-unqualified snapshot. Canonical records continue on records/zeo-rt until the adopted Recorder route switches; no integrated record is edited to rewrite history.
