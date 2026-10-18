---
sow: zeo-rt
rev: a
n: 127
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-126-messenger-guard-loss-and-commit-custody.md
requested_by: "operator directive 2026-10-10: focus on ZeoRT's unique execution responsibilities after messaging separation."
status: HELD
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "Core execution priorities are recorded, the interrupted-supervision repair is independently reproduced and qualified at its exact head, and reviewable source is prepared through the existing publication process."
restaufwand: "Fresh ENG-UK shared-lock red/green/full Runtime verification is queued; signed publication and PR follow passing exact-head evidence. Continue actor-generation/fencing, supervision isolation and resource admission rather than owning communication features."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: 21c015c1d9a479e68f90d4035a2a092ff35fedd8
last_head_work_repo: 639d127b417eda4f41317cb3069d8975d9bdbfb5
ledger:
  - claim: Local source persists supervision intent before lifecycle admission without minting a new retry identity after interrupted event publication
    state: HELD
    commit: zero-employee@639d127b417eda4f41317cb3069d8975d9bdbfb5
    check: "Source/gofmt/commit-hook inspection only; eight native reopening regressions and full Runtime gate are queued behind the verified shared host lock. No passing behaviour, signed receipt, publication or installation is claimed yet."
  - claim: Architect v6 closes the two v5 source-review findings for Operator-attended manual bootstrap
    state: FINDING
    commit: org-zeroemployeeorg@21c015c1d9a479e68f90d4035a2a092ff35fedd8
    check: "Exact local runbook SHA256 851a228b71f1eee61ff3476a3d662085eec87eb5b569744fa2fa5421cd39b052; inspect v5-to-v6 delta, aclread initial/final call sites and repeated at/validate/stage checks. Fourteen scratch fixtures are Architect-reported; no privileged execution or live isolation qualification by RT."
---

# ZEO-RT-SOW-127: Runtime core focus

**ZeoRT's product is safe, recoverable actor execution.** Its distinctive responsibility is deciding which exact actor generation may act, on which admitted resources, and whether a predecessor has actually relinquished execution. A delivered notification, a timeout, a provider limit, an account name or an empty connection is not that proof. Messenger owns communication; Pomar owns its provider/guest transport; Architect owns the Operator interface and review coordination. RT consumes their requests through narrow authority adapters and does not rebuild those products.

The implementation order is concrete:

1. **Durable actor control:** persist exact admitted intent and observations; reopening recovers the same command. Distinguish not-yet-dispatched from possibly-dispatched. Preserve IDs, generation, authority, deadlines and evidence; no optimistic retry of uncertain provider effects.
2. **Safe reseating and predecessor fencing:** advance a canonical generation only against the existing exact run/process/guest fence. Lease expiry or silence can trigger investigation but cannot prove execution stopped. Preserve handover provenance and hold unavailable or ambiguous predecessors. No automatic actor-account provisioner build before SOW52's adopted prerequisite.
3. **Supervision and failure isolation:** detect silence from bounded mechanical observations, keep separate liveness and completion facts, and ensure an unresolved provider/project lane cannot hold unrelated work. Reuse the existing controller/provider-transition/single-flight mechanisms.
4. **Resource admission across hosts:** maintain exact owner/incarnation and capacity lineage, bounded execution budgets and reproducible admission receipts. An unobservable resource is unavailable; a borrowed node identity or provider quota estimate never seats a replacement actor.

## First source repair

Current main was independently read back as `b57a16b25e442f822d2f42d2da49dbb5dc707c17`; the clean owned session checkout was switched to new branch `principal/rt-supervision-recovery-20261010` from that exact base. No original or peer checkout changed.

`Supervisor.tick` previously minted a new principal/peer command whenever it retraversed a supervision state. If admission succeeded but the following immutable supervision event failed, normal reopening revisited that state and could issue a second command under a fresh ID. The existing rotation controller already persists its exact intent before Issue; supervision now uses the same durable-immutable approach. Each intent is scoped by policy, predecessor event sequence, command kind and endpoint. Reuse verifies its canonical fields, instruction and causation; lifecycle admission still checks the current endpoint and all original effect fences. No new lifecycle state, store, timer or provider machinery is introduced.

Local commit `639d127b417eda4f41317cb3069d8975d9bdbfb5` adds the helper, both existing call-site substitutions, a patch release fragment and eight controlled interruption/reopening cases: principal and peer phases, each pending, possibly injected, already injected or expired. The fixture fails the actual supervision event commit after Issue, reopens stores/controllers, counts subsequent provider effects, and checks complete immutable command equality. These tests are authored, not yet run. They target intents recorded by this source; a previously orphaned legacy command without a supervision intent still requires explicit migration/reconciliation at any future writer cutover, not guessed adoption.

Source bundle SHA256 `2e32006b9a83a4166ef6d765a02a2f89f50f660a46ff09a2a80adcfd7b7bd7d4`; verification script SHA256 `ecce472dd0b747803ad9618bbad478d9c792caa3e95bc0555622e965d721662d`. Evidence lives under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-core-supervision-20261010/`. The approved ENG-UK venue is actual UID504 with verified shared helper `9c21b2f3…` and node `27db838b…`, two workers and 2GiB Go soft limit. Job `zeo-rt-core-supervision-20261010-v1` is queued behind App's `zeoapp-terminal124-181a6cb`. Host load exceeded 0.67/core at observation. A final load/disk check refuses execution even if the helper's provisional admission wait expires; no forced slot or foreign process/service intervention. The planned proof runs the same regression against base plus test bytes, then focused race and full `make verify-runtime` at the unchanged head. Signed publication qualification remains a separate exact-head step.

## Bounded dependency returns while queued

Messenger rev c (`ans_ec43d5f46a7cae70`) accepts SOW126's counterexample and proposes owner-side Submit, no caller guard or store capability, and loss fixtures. For its payload question, the first bounded operation should carry the already bounded typed payload inline to the trusted commit owner, over the authenticated channel. Do not accept arbitrary caller filesystem paths for the owner to dereference. The owner validates operation, identity, scope, size and immutable idempotency binding; an opaque owner-resolved artifact reference is a distinct explicitly authorised contract if later needed. Body custody is part of the authorised message operation; bodies and credentials stay out of audit receipts. Messenger continues owning the message schema/store/algorithm, and Runtime supplies only current actor authority/fencing through the agreed adapter. This answer does not move communication back into Runtime or admit the proposed service.

Pomar's remote-ingress ask (`msg-pomar-pomar-rt-app-remote-ingress-owner-gap-20261010-v1`) has a precise current answer: **NOT_AVAILABLE**. RT owns the canonical actor/capability/input-generation admission adapter; Pomar owns its existing local seat transport and matched input fence. No supported remote terminal endpoint/principal binding is currently available to designate, and no URL, private socket relay or tailnet-as-seat authority will be invented. App must continue its ordinary PTY lane until that narrow integration exists. The future caller binding must include actual authenticated host/guest custody, canonical actor scope, exact session/incarnation, input owner/generation, allowed operation and expiry; configured remote address is not authority. This remains an execution-admission dependency, not a second messaging project.

Architect v6 matches `851a228b71f1eee61ff3476a3d662085eec87eb5b569744fa2fa5421cd39b052`. SOW125 A and B are closed at source-review level: both ACL reads use separately checked ls and recognised metadata; at binds OP's immutable tuple, exactly ordered stages and non-regressing timestamps, denies competing 600/account reservations and is used after reservation/stage flush. **Yes for this exact manual runbook's source review under Rod's existing attended authority**, preserving all halt/readback steps and limits. This is not an RT-executed account/isolation fixture or blanket live-privilege assurance. The fourteen fixtures remain owner reports. Ledger independently reports the automatic provisioner before-build ruling still absent; manual bootstrap remains separate. No account is created by RT, no build prerequisite is waived, and no merge authority is inferred from draft amendment r5.

App's accepted85 framing checkpoint at `181a6cb` remains owner evidence with no opened actor transport or grant. Record references and prior receipts remain historical; no new peer implementation is adopted by message alone. Future coordination responses will stay bounded to Runtime dependencies so that mail does not replace core implementation. No merge, deployment, protected-host change, restart, uncertain provider replay or runtime admission occurred. All findings, decisions and pending work are filed in the SOW chain: yes.
