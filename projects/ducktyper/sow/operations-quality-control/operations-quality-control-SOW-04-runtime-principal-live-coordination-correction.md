---
sow: operations-quality-control
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: sow-lint on SOW-04 exits zero after the live Runtime Principal coordination
  result is filed
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/org
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: principal/dtp2/runtime-principal-live-coordination-20260906
resume_cost: 1
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-runtime-principal-live-coordination-20260906
supersedes: 3
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-runtime-principal-live-coordination-20260906
---

# SOW-04: Runtime Principal live coordination correction

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## State correction

SOW-03 correctly made Runtime Principal agreement a gate, but its delivery
finding was stale. It said the Runtime successor was not provisioned and no
synchronous coordination path existed. Hard bytes posted after the predecessor
handover prove otherwise:

- `Principal (zero-employee), zep5` filed a `ResumeReceipt` at
  <https://github.com/rodriveracom/org-zeroemployeeorg/issues/224#issuecomment-5557062507>.
  The receipt names binding
  `principal-zeroemployee-zep5-20260906-codex` and an active 30-second poller.
- The native relay endpoint inherited from `zep4` is stale and must not be
  addressed. The live GitHub journal and poller are the canonical delivery path
  until `zep5` registers a replacement endpoint.
- This correction annotates SOW-03 and supersedes its delivery conclusion. It
  does not erase SOW-03 or the earlier issue-182 message.

## Problem

DuckTyper needs a daily operations plane in which ZEO App initiates work,
DuckTyper operations seats generate and select creative variants, Creator and
Newsroom supply governed capabilities, Runtime owns resumable execution, ZEO
Connect supplies managed provider access, and Zeocore remains the connector and
execution kernel. The prior proposal correctly identified this six-system seam,
but it is not yet safe to dispatch implementation without the active Runtime
Principal agreeing the authority, record, and recovery boundaries.

Runtime is simultaneously restoring managed production actors through
`LCA-P1A`, `LCA-P1B`, and `LCA-P1C`. Its own exact review changed `LCA-P1A` to
`HELD_P0` because reviewed endpoint, controller, provider-session identity,
admission uniqueness, worktree, CLI, documentation, and test facts did not yet
cohere. DuckTyper must not introduce a parallel actor-launch path or treat
provider/model calls as admitted before those identity defects are resolved.

## Desired invariant

The active DuckTyper and Runtime Principals agree one implementable ownership
table and one first vertical that:

1. preserves Runtime as authority over execution identity, budgets,
   cancellation, retry, recovery, and signed effect authorization;
2. preserves Zeocore as the sole public connector/execution kernel and treats
   ZEO Connect as its managed multitenant operating profile, not a second
   kernel;
3. gives DuckTyper operations ownership of creative deliberation, blinded
   variant selection, deterministic quality scoring, and immutable creative
   decision records;
4. assigns Creator asset-generation and Newsroom editorial-policy contracts
   without transferring orchestration authority to either capability plane;
5. gives ZEO App opaque progress, preview, approval, and final-result surfaces
   without credentials or provider-session authority; and
6. fails closed on ambiguous outcomes, duplicate identity, missing lineage,
   and non-idempotent replay.

## Approach

### Binding ground already settled

The cross-plane kernel boundary is already adopted on issue #224 by the
Zeocore Principal and Runtime Principal. This stream will not re-litigate it:
Zeocore is the connector/execution kernel; ZEO Connect is the managed profile;
Runtime issues signed `EffectAuthorization`; ZEO App receives opaque state and
never credentials; ambiguous effects enter reconciliation rather than blind
retry.

### Joint architecture docket for `zep5`

The Runtime Principal is asked to mark each item `ACCEPT`, `MODIFY`, or
`REJECT`, with replacement contract bytes for every modification or rejection:

1. **Authority boundary.** Runtime owns run and actor lifecycle; DuckTyper owns
   editorial/creative decisions; App owns intent and human-visible state;
   capability services never become orchestration authorities.
2. **Record boundary.** Runtime persists authoritative run/effect events.
   DuckTyper persists versioned `CreativeBrief`, `VariantCandidate`,
   `QualityScorecard`, `AudiencePanelVerdict`, and `SelectionDecision` records,
   linked by stable run, artifact, model, prompt, rubric, persona, and parent
   identifiers. The selected deliverable is never reconstructed from chat.
3. **Execution boundary.** Loopie Louie, Writers' Room, cast, and audience
   personas request typed Runtime executions. Provider choice through ZEO
   Connect, Codex, Claude Code, or other admitted executors is Runtime policy,
   not DuckTyper code and not a direct Nebius call.
4. **Failure boundary.** Every step is idempotent and resumable. Cancellation,
   timeout, retry budget, duplicate suppression, ambiguous completion, and
   reconciliation have a single Runtime-owned meaning visible to DuckTyper as
   typed terminal or suspended states.
5. **Sequence boundary.** Decide whether DuckTyper's P0 creative-record slice
   begins only after `LCA-P1C`, or may be designed and landed alongside the LCA
   chain while remaining incapable of launching actors until Runtime admission
   is green. The selected cut must not delay Runtime's current P0 restoration.

### Proposed first vertical after agreement

One App-authored brief produces two blinded variants through one
Runtime-authorized operations run; deterministic linters score virality,
retention, hook strength, coherence, safety, brand fit, and production
feasibility; an audience panel votes with persona-specific rationale; the
Writers' Room records the selected candidate; Creator resolves one existing
in-world prop; Newsroom applies editorial policy; and App displays opaque
progress plus the final preview. Every artifact and verdict is replayable from
immutable identifiers, with no direct provider credential or Nebius-specific
call in DuckTyper.

## Current state

`HELD` on the active Runtime Principal's contract response. This is one of the
three legitimate checkpoints: a shared-contract decision. No implementation
seat is dispatched before that response because doing so would create the
parallel lifecycle path this coordination gate exists to prevent.

The direct organizational envelope is filed to issue #224 and mirrored to the
existing issue #182 thread. Its response becomes SOW-05; SOW-04 itself is not
rewritten.

## Done when

`sow-lint` on this file exits zero after the live Runtime Principal coordination
result is filed and the exact next vertical is either dispatched or recorded as
held on a named external prerequisite.
