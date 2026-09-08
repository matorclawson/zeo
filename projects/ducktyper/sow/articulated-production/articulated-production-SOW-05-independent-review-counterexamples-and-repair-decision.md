---
sow: articulated-production
n: 5
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: make verify exits 0, independent counterexamples have regression controls,
  corrected single-file dossier is reviewed before PR 143 merge
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-07
branch: master/dtp3-rigging-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
last_head_sow_repo: 50909f91547dfc63113ce00b6c232dc0ade04195
last_head_work_repo: bb4e166cd3ce36f8e7d77ea837bb271a878916b1
last_host: Mac-mini.local
next_three_acts:
- Repair and expand regression coverage for both reviewers required findings
- Repair rigging Sharp platform closure and run scoped and full gates
- Publish the corrected exact-head single-file dossier and obtain corrected-commit
  review
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-dtp3-rigging-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/master-dtp3-rigging-20260907
---

# Independent review counterexamples and repair decision

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** ACTIVE

Both external reviews on issue 612 assessed bb4e166 and independently reproduced the 155-record
dossier and 35 tests. Both verdicts are ACCEPT WITH REQUIRED FIXES, not merge clearance.
Comments: 5575223158 and 5575228421. Nine attachments were downloaded with existing GitHub
authentication and byte-hashed. The five attached implementation files are byte-identical to
the reviewed source; they are references, not patches. Steward supplied three executable probes
and a full review. They contain six test declarations; the comment's ten-test count is not the
same as the attached runnable test count. Preserve the exact receipts without inflating them.

## Required fixes and falsification

Nine newly written regression cases fail on the reviewed code for the described reasons:
actual output clipping can PASS, a target definition changes without contract digest change,
source and cel-request mutations during await alter serialized provenance, raster binding map
mutation changes transport after validation, rigid polygon and raster attachment reflection
bypass mirror permission, and pointing products overflow or underflow at 1e200 and 1e-200.
The first repair run passes the original suite plus these cases. Saved RED/GREEN logs are under
code .llm/rigging/. These tests falsify the expected old behavior, not merely confirm a new hash.
Additional required work is committed planar2R microcase/refusal coverage and Sharp portability.

## Principal decisions under the operator delegation

Crop uses the intersection of the authored permitted region and actual output bounds. Input
source/render bindings are owned before the first async boundary; the same raw source snapshot
is serialized and hashed, while admission may normalize its separate clone. Preparation executes
and serializes its parsed owned request. Attachment reflection requires actor permission.
Pointing scales each finite direction independently before dot/cross products and refuses
nonfinite subtraction, so a finite atan2 cannot conceal overflow in its inputs.

Contract identity adopts a conservative protected dependency closure: the entire admitted
production except its candidate revision and explicitly granted in-range numeric pose/timing
leaves. Grant definitions, expected values and bounds remain hashed. Thus targets, anchors,
parts, event/interval definitions, key identities, time maps, delivery geometry/timebase and
all ungranted values are protected. This deliberately binds more than only directly referenced
targets; no implicit mutable definition can hide behind an ID. A valid authorized key-time patch
retains contract identity; changing a target or scope definition does not. A changed contract
cannot replace an existing store selection. Build manifest advances to /2; old /1 builds must
be re-frozen rather than silently treated as satisfying the new verifier. No production Runtime
authorization is invented. This is a local draft contract boundary, with later Runtime integration
still required by SOW 03.

The rigging nested Sharp 0.33.5 lock entry contains only macOS-arm64 platform binaries. Repair
its platform dependency closure while preserving the reviewed renderer version where possible.
Sharp's official install documentation confirms npm cross-platform lock caveats:
https://sharp.pixelplumbing.com/install/#cross-platform . The Steward's claim that this caused
the skipped hosted zeo job is contradicted by .github/workflows/zeo.yml: the job is gated on
non-draft PR state and never installs Node or Sharp. Do not state that speculative causal link.
A separate Linux rigging install/test check is needed for portability evidence.

## Later-stage dispositions retained

L1 constraint-overrides-layer diagnostics: required before optimization consumes IK writes.
L2 enclosed key-colour semantic policy and L3 persisted transparent RGB convention: production
prepared-cel consumer blockers. L4 source-edge reference warning: source admission work.
L5 full Sharp renderer dependency tuple: qualification work. L6 authoritative Runtime receipt:
production selection consumer blocker. L7 scale grant semantics: production optimization work;
current exact leaf grants are already explicit, and any broader permitted-scale contract needs
its own design. L8 non-ASCII bone sorting is not reachable in the current strict ASCII ID schema,
so no comparator change is justified by that counterexample. L9 kernel support margin remains
an experimental preparation limitation pending explicit resampling contract. None of these is
waived by the bounded review. Steward's straight-alpha fringe hypothesis is withdrawn on the
measured tuple; keep the edge probe as evidence rather than asserting universal behaviour.

Dossier v1 incorrectly described the swing error as degrees. The fixture and implementation use
radians; correct this explicitly in the next append-only dossier version. Do not rewrite the
already-consumed evidence file. Broad implementation obligations remain unchanged from SOW 03.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
