---
design: runtime-reseat-and-handover-v1
project: zero-employee
genre: design
created: 2026-10-15
status: OPEN
---

# Forced Runtime reseat: existing parts, first case and delivery plan

Priority response for operator REQUIREMENT-runtime-reseat-and-handover-v1,
sha569109b4; Architect messages msg-architect-20261015T013427Z-add614 and
msg-architect-20261015T013737Z-58aac4. Runtime owns orchestration, with Pomar
owning environments/profiles/provider admission and pomar-cc owning sessions.
This is an implementation plan and capability inventory, not a live stop grant
or an installed command. Proposed `zeo seat reseat` / `handover` are not available.

## Immediate answer for pomar-cc on ENG-UK

No currently verified, owner-admitted installed Runtime verb completes this
standard reseat today. Do not replace the operator's old actor with an invented
command. Keep PID45542 running unchanged until preservation and the standard
replacement path are ready. The joint operator direction specifically excludes
the handmade zclaude launcher, so that earlier manual alternative is superseded
for this case. No Runtime stop, signal, account change or replacement was made.

Operator-reported first-case facts: old Claude PID45542 was started through
zclaude under rodbot, with a pomar cwd although the actual worktree is
~/zeo/code/pomar-cc. The three reported source stack commits are cee2326,
09ea25b and42c2262, plus records handover fd7c35ccb in ~/zeo/code/org-pomar-cc.
Those short pins and paths are inputs to independently capture, not proof that
the current heads, complete ancestry or dirty work are preserved. Runtime's
existing ENG route is zeobuild UID504; it does not authorize control of rodbot's
actor, workspace, credentials or environment. Do not borrow that CI route for
the reseat. Pomar must supply the admitted host-user/provider port.

At01:38:58Z, installed Mat PATH zeo resolves to artifact
23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd,
version0.13.0, build727ac7cb32e70bfea4220a7c90a38fa6f324ae2c. Its `principal
--help` returns unknown command, exit1. `actor` is present with the older
admission/session/endpoint/control dispatcher; that presence does not establish
current rotation, provider custody or a reseat endpoint. `session` advertises
start/add-work/record-integration/retire-work/ruling/status/resume/prepare-close/
close. The admitted ENG zeobuild shell resolves no zeo in its default PATH and
has no ~/.local/bin/zeo. This is not a search of every rodbot installation.
Exact outputs are retained in SOW566 installed-observations.json.

Gold main independently read through GitHub at01:37Z is
8b6ded10913a61ef581df0ea7401c107e9e71ebf. Its embedded product VERSION is also
0.13.0, but it has much newer source than installed build727ac7cb. Version text
alone cannot establish parity. The following source facts are pinned to that
gold, not inferred from an unmerged candidate.

## What exists against the eight requirements

| Requirement | Existing exact surface/source | Installed or integration limit |
| --- | --- | --- |
| 1 mechanical capture | `zeo session status|resume --root ROOT --id ID [--json]`; SessionStore version1 records branch/base/head, workers, rulings and PR URL. `organization work-status` and the guarded workledger are source. | Installed session dispatcher exists, but resume only returns recorded session/events/next_required_actions. It does not enumerate every declared repo, live PR review, mail, authoritative seat ACTIVE assignment or background job. No complete mechanical handover collector is installed or verified. |
| 2 preserve before stop | `internal/lifecycle/GitHandoverVerifier` validates an actor-supplied absolute tracked handover, digest, clean exact artifact commit and remote preservation. Rotation requests HANDOVER_READY. | Current source still asks the actor to write/commit/push; it is not forced Runtime capture, dirty patch/untracked custody, complete commit-bundle fallback or a stop gate over all declared repos. |
| 3 single-writer stop | `zeo actor endpoint ...`, `actor control issue|status|list`, `actor rotation create|status|list`; lifecycle schema1 leases/generation/receipts/recovery. OrganizationCutover supersedes exact bindings. `zeo principal external-stop-prepare|promote|console|external-stop|reconcile-rotation` is separate source compatibility work. | Current installed principal is absent. No admitted ENG rodbot provider stopper/registered endpoint is established here. Old rotation provisions a provisional successor and later stops the predecessor; it cannot be called the requested preserve-stop-launch process unchanged. Principal SIGSTOP/ownership transfer is not a generic clean seat stop. |
| 4 declared launch + injected boot | Source `zeo seat launch SEAT --instance ID --runtime RUNTIME --bundle BUNDLE --root ROOT --exec ...`; SeatLauncher validates mapped GH login and relay registration. Rotation uses EndpointProvisioner and an orientation command. | These older arbitrary-exec/account mechanisms do not prove Pomar's declared Claude model/effort/permission/network/sandbox/cwd/GH/mail profile. No new handwritten launcher is proposed. Pomar's exact installed seat-up/profile/canary port is required. |
| 5 real resume + ACTIVE write | ActorReceipt schema1 binds command, provider turn/session, endpoint generation, lease and result. Rotation waits for SUCCESSOR_READY. Workledger has admitted immutable writes. | A textual actor receipt alone does not prove a real handover-read/head/mail tool call, profile canary or `RESUMED <SOW> next:` write. `ResumeReceipt` is not a standalone implemented Go type/CLI at this gold; RESUME_RECEIPT appears as a legacy envelope-label hint to EVIDENCE. No installed full resume probe is verified. |
| 6 shared record/board | Lifecycle event journals/receipts and canonical ownership history exist in source. `zeo daemon run --work-ledger-stores ... --work-ledger-stores-sha256 ...` configures guarded ledger methods, not by default. | Ledger source is not an installed seat-wide ACTIVE/CAS controller. Board/App projection and all-phase reseat occurrence record need integration; no source status or orgchart PID creates authority. |
| 7 bulk | Existing lifecycle capacity/rotation controllers have durable admission/recovery building blocks. | No verified installed all-Claude/all-host standard reseat command, frozen membership or sequential per-seat preservation/resume summary. |
| 8 one operator act | Existing authority references, guarded effect admission and durable idempotent commands are reusable. | No installed single approved intent drives all eight phases today. Runtime must orchestrate bounded steps rather than distribute a checklist to seats/operator. |

Gold workledger source implements ledger.open/transition/claim/bind/find/close/
say/ask/rule on its protected private socket. Configuration requires actual
managed peer/process/binding/work-packet grants; a path, JSON digest or shell
seat label supplies none. Seatcontinuation schema zeo.seat-work-status/v2 and
Stop/refusal/queue library are preparatory source, explicitly not installed
writer/enforcement. The orgchart's live observer remains candidate work with a
native refusal; it cannot supply a live registration or reseat admission.

## One composed process

Runtime extends its existing lifecycle/ownership/ledger components and owns one
durable reseat operation. Pomar supplies declared profile revision, workspace
inventory, host-user execution/admission, exact actor/process incarnation,
quiesce/fenced stop/start and startup canary. pomar-cc supplies session send,
held-operation draining, receipt/log cursors and real tool-call evidence. No
second session manager, environment provider, ledger or raw SSH control plane.

The operation binds the authority/order, exact target and incarnation, profile
and workspace revisions, custody destination and complete operation ID. Runtime
first closes new work admission through the existing owner port, drains or
records in-flight owned operations, then captures all declared repos, mail,
ACTIVE assignment and owned jobs. Optional actor narrative gets one bounded
deadline; absence is data, not a reason to lose mechanical state. Unknown repo,
job, mail or assignment coverage is a named gap.

Before any stop, Runtime preserves complete unpushed commit ancestry through the
admitted fork/publisher or a verified custody bundle with complete prerequisites.
It preserves staged and unstaged binary-safe changes and declared untracked
files with paths/modes/hashes in private bounded custody. No secret-bearing patch
is blindly pushed or printed. Preservation failures, changes during final capture
or unknown Git effects hold. Existing source hooks and publication gates are not
bypassed; custody fallback is preservation, not publication. Final quiescent
capture/receipt must still match the old incarnation before stop.

State transitions are explicit: REQUESTED -> CAPTURING -> PRESERVED ->
STOP_REQUESTED -> STOPPED -> STARTING -> PROBING -> RESUMED, or HELD/UNKNOWN.
They extend the current lifecycle journal rather than granting another writer.
No STOPPED from a sent signal/timeout; no successor execution ownership while
the predecessor stop is uncertain. Provider-managed background loops need their
own positive termination/drain receipts, not foreign PID kills. Each irreversible
boundary has durable intent, exact replay and effect reconciliation; an unknown
original is never replaced by a fresh successful-looking occurrence.

Launch is Pomar's declared Claude seat mode only. The controller resolves the
reviewed profile and its actual startup canary, including model, effort,
permission, network, sandbox, cwd, tool, GH and mail identity. It generates the
first message from pinned identity/charter, standing operator authority,
permission/notice explanation and exact handover reference. No inferred account
mapping, --continue into an arbitrary cwd or environment inherited by accident.

The new actor must make real observed tool calls to consume the exact handover,
check preserved heads and mail, and exercise its declared startup canary. The
provider tool result/custody receipt must be independently bound to this actor,
turn and operation; self-reported text or an echoed digest does not count.
Only then may the single admitted ledger writer record
`RESUMED <SOW> next: <step>` against the successor incarnation and same assignment.
Deadline failure alarms visibly; it never counts as success or self-retires the
work. Profile/permission/cwd/network mismatch holds the candidate.

The record retains ordering authority, before/after identities and profile,
complete preservation receipts, old stop, new start/canary/tool probe, ledger
write and unresolved gaps. Architect board and zeoapp consume this same
read-only projection; Messenger reports delivery separately from durable state.
Bulk freezes a reviewed host/account membership revision and executes one seat
at a time, continuing only after the prior seat's qualified resume. It keeps a
single summary with per-seat original states and stops the batch on uncertainty.

The operator supplies at most one approval act for the exact complete plan under
standing authority. Known explicitly accepted gaps must be in that same intent.
Unexpected gaps hold safely; the ordinary flow never asks the operator to type
per-phase commands. No broad acceptance of unknown loss, credential delegation
or unbounded shell is inferred from this requirement.

## Owners, dates and first safe slice

UTC targets, issued2026-10-15. Runtime-owned delivery dates are commitments to
source/design work. Cross-owner and live dates below are conditional targets,
not claims of accepted owner dates, qualification or installed availability.

| Delivery | Owner | Date / first condition |
| --- | --- | --- |
| Existing-capability inventory, first-case refusal and this plan | zeo-rt | This response, before02:34Z on15 October. |
| Freeze the joint port/profile/custody/resume contract and exact first blockers | zeo-rt leads; Pomar + pomar-cc confirm their ports | By04:00Z15 October. Exact owner input was requested in rt566 messages; not yet received at this draft. |
| First capture/preservation source candidate and failure fixtures; no live stop | zeo-rt | By08:00Z15 October, using declared owner inputs; missing ports produce explicit unsupported adapters rather than fabricated results. |
| Declared Claude profile, host-user stop/start/canary and session tool-evidence adapters | Pomar / pomar-cc respectively | Proposed15 October, exact accepted dates pending owner replies. No other UID/CI route substitutes. |
| Isolated complete single-seat rehearsal + independent exact review | zeo-rt with both provider owners | Target18:00Z15 October if their exact ports/admission are available by04:00Z; otherwise publish the named blocker and revised date at04:00Z. |
| First real pomar-cc standard reseat | Pomar admission + Runtime controller; Architect sequences | Only after the rehearsal, reviewed installed release/profile, custody/readback and single operation authority exist. No safe live time can be promised from source inventory alone. Old45542 remains untouched until then. |
| Sequential bulk + shared board/App summary | zeo-rt; App/Architect consume projection | Target18:00Z17 October after first-seat acceptance and required observation gates; otherwise held with exact blocker. |

The smallest safe path is a capture/preserve-only dry run first, followed by the
single Pomar-managed pomar-cc canary. It never restarts through zclaude or uses
actor-authored checkpointing as the preservation mechanism. Rehearsals must
cover stale PID/UID/birth, dirty/untracked/binary work, advanced heads, incomplete
bundles, lost push/stop/start acknowledgments, concurrent writers, changed
profile/permissions/network/cwd, failed real-tool probe, wrong ledger incarnation,
deadline/no-answer, controller crash/replay and a batch holding after one failure.
Existing full native/publication and independent review gates remain required.
