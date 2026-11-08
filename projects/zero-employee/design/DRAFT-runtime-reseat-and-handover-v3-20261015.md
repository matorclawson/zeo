---
design: runtime-reseat-and-handover-v3
project: zero-employee
genre: design
created: 2026-10-15
updated: 2026-10-15
status: OPEN
supersedes_design: runtime-reseat-and-handover-v2
---

# Runtime reseat successor: durable transitions and complete custody

Created: 2026-10-15 · Last-updated: 2026-10-15 · Status: OPEN for exact review.
Runtime report SOW629, namespace-only successor to SOW599 design v2. This document
neither changes the original reviewed draft nor claims joint contract approval.
Council shape response ans_0300563cf92149e7 permits capture-only source after
B2 and B4 boundaries are written. Full stop/start composition stays held until
B1-B6, all owner ports, exact gates and operator authority are satisfied.

QUESTION:
How can the existing Runtime lifecycle preserve complete work before a fenced
seat replacement, with replayable effects and an independently verified resume,
without asking the old actor to checkpoint itself or introducing another manager?
The first implementation boundary is capture and preservation only. Is the B2/B4
contract below sufficient for that bounded source slice, with unsupported owner
ports returning explicit gaps and no live stop/start or ledger mutation?

APPROACHES:
- name: Extend the existing Runtime lifecycle with Pomar and pomar-cc adapters
  evidence: Original source inventory at e6c0ba50131f3653f3467b01dff835355c041bad, Pomar inventory at 4afc4aca1b319b4bf5c1f77707290b87b8aeff89, and Council ans_0300563cf92149e7 identify existing ownership, lifecycle, profile and session components. Proposed; no full installed path is proved.
  tradeoff: Reuses authority and state boundaries but requires explicit new adapters and closure of each unfenced surface. Recommended source direction.
- name: Keep actor-authored checkpoints and manual per-phase replacement
  evidence: The imported operator requirement records missed checkpoints, lost settings and unpushed work; the original first-case inventory cannot prove complete custody or a standard stop/start port.
  tradeoff: Retained only as historical comparison; it fails the required forced mechanical process. No new manual launcher is implemented.

NOT DECIDING HERE:
No live reseat, foreign-account admission, root service activation, credentials,
Pomar profile catalogue, Git publication permission or new authoritative ledger
is granted. This proposal does not choose an account-switch/host-move transport,
claim installed CAS enforcement, or expand the first slice into stop/start.
The existing operator manual process remains the interim under the Architect;
this successor does not authorize Runtime to run that process itself.

## Primary requirement and scope

The full imported primary requirement is in evidence599, byte-identical to
/Volumes/ZeoWork/zeo-evidence/architect/threads/REQUIREMENT-runtime-reseat-and-handover-v1-2026-10-15.md,
SHA256 569109b49ff58885e1a17ec9cf2d2283b15335d131a01a7b645bd162cb80d1f3.
Its eight requirements remain: mechanical capture, preservation, fenced stop,
declared-profile start, real resume verification, shared receipts, sequential
bulk and at most one operator approval. Narrative is optional and bounded.
No provider, session manager, second ledger, raw SSH launcher or handwritten
zclaude replacement is introduced. The source capture interface will use the
existing lifecycle's identities and return typed coverage; it will expose no
stop/start/control or arbitrary execution method.

## B2: durability, idempotency and replay

All durable state belongs to the existing lifecycle operation storage. Each
intent and receipt is serialized canonically, written to a same-directory temp,
fsynced, atomically renamed, and its parent directory fsynced before an effect
or next transition. A failed file or directory sync is a storage failure, never
successful capture. No external effect occurs before its durable intent. The
exact input digest, owner/admission revision, step and deadline are in the intent.

Phase A is nondestructive capture under an admitted read/custody capability.
Its capture_id is SHA256 of the canonical capture request including purpose=phase-a; immutable replay
returns the same occurrence. Phase B is one operator approval AFTER capture,
binding the complete capture-manifest digest, seat/incarnation, profiles,
accepted individual gaps and template digest. Its op_id is SHA256 of that exact
approved plan. It references the existing capture occurrence in the same
journal; there is no second source of lifecycle truth. Phase A's capture key is
not authority for Phase B effects. An unapproved, changed or new plan cannot
borrow the approved op_id. Phase B step keys are op_id plus the fixed step name.

The post-STOPPED B6 final capture is a distinct canonical request with
purpose=final-capture, the approved op_id and exact old incarnation/scope.
Its capture_id therefore differs from Phase A. Replay reconciles that final
occurrence, never returns Phase A as a fresh final observation. Any final
delta needs new preservation under the approved policy or a hold. This is a
future composition requirement, not an implemented or admitted final-capture API.

| Transition | Intent and effect boundary | Durable receipt before advance | Replay or unknown outcome |
| --- | --- | --- | --- |
| REQUESTED to CAPTURING | Persist bounded capture request, old binding and generation, workspace union and read/custody grants. Then collect through admitted adapters. | Per-collector coverage/cursor/time and immutable capture manifest with file/object hashes. | Same capture_id returns or reconciles the original collection. Changed identity or uncertain coverage gives UNKNOWN then HELD, not an empty success. |
| CAPTURING to PRESERVED | Persist exact content-addressed custody/publication requests. Verify reconstructed bundle closure in an empty isolated Git store; preserve binary patches, index and all file inventories below. | Reconstruction and inventory comparison, object completeness, sealed custody durability and each admitted remote publication receipt. | A lost push acknowledgment is reconciled with ls-remote at its exact qualified fork/ref and expected object. Never blindly repush, change a PR head, or replace the key. An unknown result holds. |
| PRESERVED to STOP_REQUESTED | Revalidate final quiescent coverage and bind post-capture operator approval. Persist stop intent and revoke generation G from every admitted write surface before dispatch. | Revocation acknowledgments plus exact owner stop request keyed by op_id and old incarnation. | Missing revocation, newly discovered work/gaps or uncertain dispatch holds. Never declare stop from intention or a timeout. |
| STOP_REQUESTED to STOPPED | Reconcile the original owner-managed stop of the captured process tuple, descendants, background loops and provider session. | Positive exact-incarnation termination/fence receipt and no remaining owned writer. | A missing-before-stop, reused PID, wrong UID/birth, unknown loop or ambiguous provider response is UNKNOWN then HELD. No successor dispatch. |
| STOPPED to STARTING | Repeat complete final capture (B6); preserve any delta or hold. Persist one Pomar start intent, same approved profile, one generation G+1 and candidate id bound to op_id. | Owner start receipt identifying exactly that candidate and actual profile/canary metadata. | Lookup candidate by op_id and G+1 on replay. Do not mint G+2 or launch again unless G+1 was positively stopped/fenced under the approved retry bound. |
| STARTING to PROBING | Persist deadline and fresh nonce bound to op_id, G+1, provider session and exact handover/profile hashes. Deliver through the admitted session port. | Independent tool-call evidence for handover read, preserved-head comparison, peek-only mail and profile startup canary; no echoed-text substitute. | Reconcile the same candidate/probe. Unknown evidence or exceeded deadline goes to a visible alarm and positive candidate stop/fence, then HELD_VACANT. |
| PROBING to RESUMED | Persist exact ledger transition intent for same ACTIVE SOW, successor incarnation and expected prior revision. | Successor's admitted workledger writer commits RESUMED with op_id, G+1 and next step; controller verifies the returned revision before journaling completion. | If crash follows ledger commit but precedes journal receipt, find the existing exact ledger event and reconcile it. No second transition or private-file approximation. |
| Any uncertain effect | Persist UNKNOWN with original key and bounded evidence before recording HELD. | Reconciliation disposition from the responsible owner, or explicit unresolved gap/alarm. | No fresh occurrence used to hide uncertainty, no fabricated successful receipt and no automatic restart of the old actor. |

The capture-only slice implements neither phase-B approval nor effect dispatch.
It can exercise request/manifest identity and explicit unsupported coverage in
fixtures. It cannot report a live seat as stop-eligible merely because fixture
capture succeeded. The current ACTIVE SOW comes from authoritative source or a
named unsupported adapter, not the filename maximum or private run-state JSON.

## B4: complete custody and privacy boundaries

Coverage is the UNION of the versioned declared workspace and owner-observed
cwd/open repositories. Each root has a stable identity, observed inode/device,
owner/capture revision and observation time. Missing observation permissions
produce exact coverage gaps. A declared-only list is never complete by default.
For every worktree and repository, preserve and account for:

- Every local head, detached HEAD, stash tip, local tag, note and other local ref
  whose commits lack independently verified remote preservation, with complete
  reachable ancestry. Remote-tracking refs or an assumed upstream are not proof.
- Exact staged and unstaged binary-safe patches, index semantics and conflict
  stages, deletions, executable bits, symlink text without following targets,
  intent-to-add and supported index flags. Unsupported semantics hold explicitly.
- Every untracked nonignored path, mode, size and full hash. Ignored material is
  either privately preserved or explicitly listed as an accepted coverage gap;
  the default ignore filter cannot silently discard useful work or settings.
- Every linked worktree and merge/rebase/cherry-pick/bisect state; nested repos,
  submodules and LFS pointers/objects. Missing bodies, unsupported state or
  incomplete object closure are gaps, not preservation success.
- Per-repository/fork/branch PR and review metadata in canonical JSON, with each
  item hash and an overall manifest hash, observed revision and actual coverage.
- Unread and unanswered mailbox IDs, cursor and reply-token STATE through a
  peek-only metadata port. Do not consume, acknowledge, read-mark, acquire a
  reply token or expose token values during capture/probing.
- pomar-cc held operations and bounded log cursors, provider session/transcript,
  cwd-keyed project memory (including the old pomar versus new pomar-cc cwd),
  settings.local and other profile-required continuation material.

Secret-bearing content, patches, transcripts, settings, project memory, private
paths and credentials NEVER enter model context, public Git records or mail.
Capture of another seat/account must be performed by that admitted owner into
sealed custody. Runtime receives only a bounded metadata receipt, coverage/gap
codes and hashes needed for orchestration; no raw body or executable command.
A missing owner port is UNSUPPORTED_OWNER_CUSTODY, not permission to read through
the shared OS user or the zeobuild qualification account. Existing credential
stores are not blindly copied; the owner names the supported encrypted/sealed
continuation material or an exact gap. No additional private session is read by
this design work.

Custody directories are 0700 under the admitted seat UID; files and executable
metadata are retained privately with restrictive custody permissions. Bounds
apply to count, per-item bytes, total bytes and deadline. Exceeding any bound
holds without truncation. The old pomar worktree remains read-only to this
process. Same-disk custody does not protect against loss of that disk; an
independent admitted destination or an explicitly accepted fault-domain gap
is required before claiming that additional protection.

Bundles are content-addressed and reconstructed in an empty isolated store:
verify every captured tip, prerequisite closure, all refs, patches, index and
working content against the manifest. Checksums alone do not establish recovery.
A valid empty worktree differs from a failed inventory command. Collector output
changes during capture, unreadable files, special files, outside-root traversal,
malformed output, disk full, missing bodies and timeout all yield named gaps or
refusal. A partial dry run is useful evidence but cannot yield PRESERVED.

Custody publication is an alternative only through a genuinely admitted publisher
bound to the seat's fork and host-user port. Proposed namespace is exclusively
refs/heads/reseat/<capture_id>/<safely-encoded-branch>, with safe branch encoding and collisions
refused. Phase A cannot depend on a future approved op_id; Phase B binds the
existing capture_id, manifest and publication receipt before minting op_id.
The provider/publisher must actually admit that exact namespace; a
path string in this document grants nothing. No existing PR head is moved;
changed reviewed heads require re-review. Lost acknowledgment is reconciled at
the exact ref and expected object, never a blind retry. Bundle fallback cannot
be called remote publication or bypass qualification hooks.

## Remaining composition fences: B1, B3, B5 and B6

Only one nonterminal reseat may exist per seat; other requests return
RESEAT_IN_PROGRESS. STOP_REQUESTED revokes G. STARTING creates exactly G+1,
bound to op_id and the one successor. Every Runtime-mediated mail mutation,
ledger/RESUMED write, publication/custody push and endpoint control must reject
stale G. Unfenced surfaces must be explicitly closed through owner admission
before composition can proceed. Source-only generation fields are not an
installed end-to-end fence.

Before stop, fsync the exact UID, PID, process birth, executable path/hash,
process group/session, tmux pane and provider session tuple. Pomar's owned
stop must prove that tuple exited and no owned descendants, process-group
members, loops or provider session remain. A signal sent, no PID found later,
timeout or PID match alone is insufficient. External zclaude PID45542 remains
UNSUPPORTED_EXTERNAL_ACTOR_ADOPTION until Pomar supplies a qualified owner port;
zeobuild UID504 is not that port.

The successor is provisional and read-only until the independent probe and
admitted RESUMED write complete. No mail acknowledgment/reply-token/push/merge
approval or ordinary ledger write is allowed during probing. Probe origin
binds real provider tool execution to actor/session/nonce; another UID or an
actor echo cannot satisfy it. Profile mismatch, deadline or failed probe
requires positive stop/fence of that candidate, then HELD_VACANT with custody,
old G and explicit alarm. Never revive the old actor automatically. At most
N relaunches of the identical profile are allowed only if N is in the approved
plan and each previous candidate is positively fenced. Other changes need a
new approval.

After STOPPED and before STARTING, take one final capture of the exact declared
and observed scope. Preserve any delta under the same custody rules or hold.
The proposed RESUMED writer is the successor through the admitted workledger
port, verified by the controller; installed writer/CAS admission is still a
separate unmet requirement. RESUMED proves orientation and assignment only,
not model/effort/profile/health unless those are separately observed receipts.

## One operator act, owner ports and first source boundary

Phase A is nondestructive capture and preservation. After its manifest exists,
Phase B has one explicit operator act for the exact whole plan, op_id,
incarnation, profiles, custody and individually accepted gap hashes. Standing
authority is not a substitute for this act. A new or changed gap requires a new
plan/act, not wildcard loss acceptance. Generated boot material binds a template
hash, charter, permission/notice explanation, identity and exact handover.

Runtime owns the composition using existing lifecycle/ownership/workledger.
Pomar owns the declared profile and host-user capture, quiesce/fenced stop,
start and canary. pomar-cc owns session evidence, held-operation drain and
sealed continuation custody. Messenger must expose the admitted peek-only
metadata contract; missing adapters return typed gaps. App/Architect consume
the same read-only operation projection. No separate board ledger is created.

The 08:00 UTC first source target remains a capture/preserve-only candidate with
private fixtures. It must cover complete refs/stash/worktrees and binary/untracked
state, incomplete bundles, bounds/disk-full, uncertain publication, lost receipts
and replay. The first real target is pomar-cc, whose reported unpushed short pins
are not yet verified preservation. Live stop/start and account/host moves remain
held until exact owner ports, admission, positive fences, full native and
independent review gates exist. No safe live date or joint acceptance is claimed.

## Exact successor scope

This v3 incorporates only the namespace and distinct-final-capture corrections
already recorded in SOW601 and requested again in Council ans_a3059761e51765c9.
The original v2 and its exact review remain unchanged. No publisher lane,
owner port, B1/B3/B5/B6 composition, stop/start authority or live reseat is
admitted here. Current metadata API accepts phase-a only. Exact independent
review of this successor is owed; past design confirmation is not transferred.

