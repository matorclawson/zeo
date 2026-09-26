# Principal rotation handover — issue 713

**Created:** 2026-09-15 · **Last-updated:** 2026-09-15 · **Status:** HANDOVER

Authorized by Operator ruling on issue 713 (comment following 5687729283): supported managed
rotation before SOW43 implementation, including supported lease renewal/rebinding. No expanded
privileges. No interval of dual authoritative dispatch. Successor reads durable records; do not
replay reconciled operations for lack of conversational context.

## Predecessor identity (this session)

Canonical Principal `principal-claude-successor-20260915` (relay promote 2026-09-15T16:34:00Z,
ledger `/Users/rodbot/.local/share/zeo/principal-succession-20260915-v1/relay`), claude-code,
model claude-fable-5, provider session `6781eec5-dbc5-49cd-a3b4-61544f4ab252`, endpoint
`endpoint_0548b9019508415688e0` gen 1, binding `binding_ce5408548b7b4086aae5` epoch 1, packet
`packet_a8f564152a6f4437af50`. **Endpoint lease expires 2026-09-16T15:57:32Z.** GitHub identity
profrod-principal (325801611) via `GH_CONFIG_DIR=/Users/rodbot/.config/gh-principal`.
Rotation cause: context exhaustion surfaced honestly (issue713 comment 5687729283); not a fault.

## Assignment, priorities, acceptance (current)

Priority 1 — finish Woodpecker CI migration (issue703; elders sequencing in issue713):
- (a) PR128 console review → protected merge → qualify resulting main → console documentation
  and supported installation closure. Opening PR128 does NOT close the console obligation.
- (b) SOW43: implement bounded multi-repo worker admission; ACCEPTANCE = an ordinary Runtime PR
  update automatically receives BOTH `ci/zeo/runtime` and `ci/zeo/runtime-native` through the
  supported path, results read back on the exact head. Honest incompleteness evidence: Woodpecker
  repo2 pipelines 10/12/13/14 + main-push pipeline remain pending-unallocated (started=0).
- (c) remaining repositories + Actions retirement under existing acceptance requirements.
Priority 2 — issue693 local inference (UNPARKED): first act is actual Mac mini inspection
(installed models, inference service, storage/memory) BEFORE choosing implementation; integrate
via Runtime capability boundary; one end-to-end workload with recorded results + resource
measurements; a material ambiguity returns to Operator as one exact decision question.
Follow-ups retained: SQLite durable inbox + zeoapp/zeoruntime split (issue713 ruling; split only
AFTER SOW43 gate; boundaries/protocol/contract fixtures first).

## Unresolved decisions

- Autonomy-loop admission for bypassPermissions Principal seats (4-plane ENFORCED isolation
  cannot be truthfully claimed) — Runtime design decision pending (issue712 cmt 5686001818).
- should_spawn legacy advisory defect (internal/relay/command.go:333) — record-only, do not
  repair inside a handover.

## Repository/worktree inventory (verified 2026-09-15 ~20:40Z, all CLEAN)

- Reporting WT (org repo): `/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-woodpecker-20260914`,
  branch `principal/runtime-woodpecker-20260914`. Issue-712 artifacts committed by Codex at aca75330.
- Implementation WT: `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-woodpecker-20260914`,
  branch `master/runtime-woodpecker-20260914` @ dae4a6dc (native-plan-bound; temporarily detached
  during qualifications, always restored).
- Succession/console WT: `.../zero-employee-worktrees/runtime-succession-20260915`,
  branch `principal/runtime-succession-20260915` @ 1d27a90 (local V6 chain objects retained;
  rebased tips exist as 3dc26342 on origin branch principal/console-terminal-v6b-20260915).
- SOW43 WT: `.../zero-employee-worktrees/runtime-worker-handoff-20260915`,
  branch `stream/runtime-worker-handoff-20260915` @ 20a70014, clean, NO code yet.
  Reconcile against current main before editing (main may move if PR128 merges).
- Runtime main: `20a70014` (qualified; both App checks success, readback 19:31/19:34Z).
- Preserve all other standing worktrees untouched (per original succession handover).

## PR state and console evidence chain

- PR126 MERGED → main 20a70014 (my three console commits 67d35de/51704f4/1d27a90).
- PR127 CLOSED — reason: its base 1d27a90 is parallel to merge 20a70014; the check publisher's
  candidate validator requires receipt base == live main head AND the trusted publisher only
  fast-forwards; therefore unpublishable. Recorded on the PR.
- PR128 OPEN — branch `principal/console-terminal-v6b-20260915` head `3dc26342` = Operator's
  V4-V6 chain (8289f03,9446498,6621c66,52f7d26) rebased onto 20a70014.
  **Tree identity proof: `git rev-parse 52f7d260^{tree}` == `3dc26342^{tree}` == `02cff611c2d4c2f2c987cdd149c917e8d6b8f7fd`**
  — Operator-pinned local test/build evidence transfers by content. Both required checks SUCCESS
  on 3dc26342. Independent review pending; author must not approve.

## Qualification/publication records (ROOTCI=/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1)

All PASSED, all published, no pending background callbacks (verified: no ci run processes live):
- main 6d4e9c05: linux ccb138fa (log 28ffa9e9) + native 267e489e (log 44f905d3) → checks success.
- console 67d35de: linux 1903243b (log 59417b12) — superseded by tip, recorded, NOT published.
- console tip 1d27a90: linux 86c411a0 (log d91c798b) + native 69cd8019 (log cb4f8d2d) → PR126.
- main 20a70014: linux 45ed4f60 (log 39c068a8) + native 4f02ecc9 (log f0ccb72c) → checks success.
- console v6 52f7d26 (pre-rebase): linux 0346fcc3 (log 834e5a96) + native e8f10b92 (log 987079e3)
  — content-identical evidence, branch published then superseded by v6b; checks NOT published.
- console v6b 3dc26342: linux 566b2a7f (log 86247a84) + native 27822a76 (log 199386f9) →
  source PUBLISHED (receipt dadd6da8) + both checks success on PR128.
Files: `ROOTCI/{main-6d4e9c05,main-20a70014,console-fix,console-tip,console-v6,console-v6b}-*`.
Publisher policies minted (bounded, PR125 precedent): runtime-succession-console-publisher-20260915-v1
(+native variant), runtime-console-v6-publisher-20260915-v1 (+native variant, expiry 2026-09-16T20:15Z),
in CIROOT and NROOT delivery-authority stores respectively.

## Coordinator/client identities and launch paths

- Succession coordinator: LaunchAgent org.zeroemployee.zeo.principal.succession.20260915,
  binary ROOTCI/qualified-build-server-lifecycle-v14/zeo-darwin-arm64
  (sha256 6461b3b4…, pinned in scripts), root /Users/rodbot/.local/share/zeo/principal-succession-20260915-v1.
- Running terminal client = V4 repair; V6 delivered via PR128 (takes effect at supported client
  restart after review/merge). Do not improvise a replacement provider outside Runtime.
- Standing org CI preserved: org.zeroemployee.zeo.ci.server.org.20260914 (ACTIVEORGROOT policy
  org-production-20260914-v2) + worker canary org.zeroemployee.zeo.ci.worker.canary.20260914
  (plan org-worker-20260914-v4, agent1, capacity1). Custody qualification valid to 2026-10-15T11:03Z.

## SOW43 implementation entry state (grounded in current bytes)

- Live worker policy: single-repository schema zeo.worker-admission-policy/v1; ONE RepositoryID
  validated at internal/localci/worker_admission_host.go:31,62. Policy file:
  ROOTCI/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v4/policy.json
  (org repo3, agent1, storage reservations on /Volumes/ZeoCI20260914).
- Change: immutable v5 plan admitting EXACTLY org repo3 + Runtime repo2. Invariants (SOW43):
  one global claim across transitions; label registration only while paused via bounded
  registration transport (Woodpecker 3.18.1 agent PATCH cannot set labels); pause + proven
  quiescence before profile replacement; durable interrupted-transition recovery; exact incoming
  revalidation before enable; NEVER transition inside Check's mutex (registration heartbeat
  deadlock); never stop a foreign owner / clear an uncertain claim / delete
  .zeo-worker-admission-owner.json; do not stop the live worker merely to verify.
- `zeo ci worker <install|serve|reconcile> --runtime-root ROOT --plan ID` is the CLI surface.

## Rotation mechanics for the successor

Verify relay promote record before acknowledging (principal-authority.json decider block must
name the successor instance/write_authority). First reconciled action after transfer:
re-read PR128 review state and Runtime main; if PR128 merged, qualify resulting main via the
existing signed flow (prepare/run/publish pattern in ROOTCI scripts qualify-main-6d4e9c05-v1.py
and main-20a70014-* records); then SOW43. Do not re-run any qualification listed above.
Report successor identity, effective lease expiry, predecessor retirement evidence and first
reconciled action per Operator ruling. Continue without routine prompts.
