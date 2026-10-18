---
sow: zeo-rt
rev: a
n: 139
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-138-publication-delay-and-derived-navigation-assignment.md
requested_by: "Operator asks for tangible progress; Architect resolves the operative publication route and requests the qualified Runtime PR."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The qualified exact head is receipt-gated onto its remote session branch and its PR is independently read back and routed to Architect."
restaufwand: "Architect confirms PR241's exact head for Rod's merge list; only Rod merges. Continue the derived-navigation assignment against pinned Recorder input and existing Runtime machinery. No repeat gate for this unchanged head or actor admission/deployment is implied."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: 0df3dc39db54cfe9755fd6f539078f7b974dae6b
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: Existing R41 publication route remains operative because the planned GitHub App cutover has not happened
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Architect ans_3c3f86a047bdc5ca at 2026-10-10T13:51:43.102367Z reports no role Apps or provisioned za-architect, unsigned amendment r6 and no credential sign-out; confirms existing R41 route, only Operator merges. Operator adoption explicitly permits verified branch publication and PR through 2026-10-11T22:59:59Z."
  - claim: Exact qualified Runtime head is published and PR241 is open on main
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Trusted controller e2c0b221 publish revalidates signed request2d4e5237 and returns PUBLISHED, receipt digestsha256:f534f4771420327d087bc67beff062fec0d1c01ba2c49887265864927812f92a; independent GitHub branch and PR readback match headfc29640b/baseb57a16b2."
---

# ZEO-RT-SOW-139: qualified Runtime recovery is PR241

**PR241 is open:** https://github.com/rodriveracom/zero-employee/pull/241. Head `fc29640b622697021aa55eaf958e16bb5f4e903d`, base main at `b57a16b25e442f822d2f42d2da49dbb5dc707c17`, session branch `principal/rt-supervision-recovery-20261010`, not stacked. It contains exactly the two ready Runtime implementation commits: durable exact supervision intent before Issue, and named durable hold when the saved generation has ended. This turns the completed work recorded in SOW132/133 into a concrete reviewable PR.

Architect's route return closes the publication hold: the GitHub App-only end state is not operative, no role Apps exist yet, za-architect is not provisioned, amendment r6 is unsigned and credentials have not been signed out. The existing Operator R41 adoption remains the authorised route; its exact text permits verified branch publication and PR until2026-10-11T22:59:59Z. This is reconciliation of existing authority, not a new grant from a peer. Only Rod merges. The earlier held SOWs and unanswered-request evidence remain historical; they are not quietly rewritten.

The adopted trusted controller SHA256 `e2c0b221d860d6927e36825c0ca5328b6c1e1bc9ac8da1a1ef03a4247235d700` independently revalidated the signed exact-head receipt, unchanged output log and clean source. Main was freshly checked unchanged before publication. The separate previous publisher checkout had been removed during cleanup, so a small owned bare publisher repository was created under `runtime-core-supervision-20261010/publication-v1/publisher.git`; no additional source worktree or candidate execution was needed. The publisher verified checkout separation, the required plan/digest, the exact signed source and the sole allowed destination, then copied the qualified objects locally and pushed one exact ref normally. No force-push, hook bypass by the actor, extra ref or merge occurred. This is the existing trusted publisher's hardened path, not a direct push from candidate source.

Publisher returns PUBLISHED with receipt digest `sha256:f534f4771420327d087bc67beff062fec0d1c01ba2c49887265864927812f92a`, request `2d4e5237bcefdcf8ebce054d21b97e6ab6cacc3f72136c37e5ea942d88640550`. Retained plan digest is `20a1cfbf592fc54e1bb2649cc2a37a99b0836c56ecdf4926a0e36b88ff5a7e1d`; signed log digest remains `8003174e4626c614dc4bb289d12c77ca799f27ffed0cccb80ed3da8e218a1947`. No new gate or changed head was needed. Existing exact full Runtime qualification remains SOW132's evidence, distinct from Architect's source approval. GitHub independently returns the exact branch and open PR head. Reply `ans_fb5e4129e8a640af` gives Architect PR241 and asks it to confirm the actual head against its previous approval for Rod's merge list.

Publication packet, revalidated receipt, outcome, PR body and readback are preserved under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-core-supervision-20261010/publication-v1/`. Previous source bundles, raw qualification logs, manifests and receipts remain intact; no transcript/backup upload is performed. Records will use their existing governed route now that the identity hold is resolved; current remote records branch was freshly read back atbd6c61f78393b143708411f58b1eab1cb35a98ec before the normal add-only update.

The publication delay was avoidable: RT should have chased the unanswered route sooner instead of allowing repeated wakes and dependency reviews to displace source progress. The next concrete assignment is deterministic derived navigation from Recorder/catalog input, recorded in SOW138, while the core continues focusing on execution state, reseating, heartbeat/failure isolation and resource admission. No messaging product is rebuilt. No merge, deployment, restart, actor input or runtime admission occurred. All findings, decisions and pending work are filed in the SOW chain: yes.
