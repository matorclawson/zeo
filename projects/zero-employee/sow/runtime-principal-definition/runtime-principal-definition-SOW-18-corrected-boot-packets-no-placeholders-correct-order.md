---
sow: runtime-principal-definition
n: 18
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
done_when: "Master reviews the corrected v2 boot packets below (no placeholders, corrected ordering) and either clears them for the seat or returns further corrections -- tracked by the next SOW revision in this chain, never by this stream treating silence as clearance"
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-17-two-console-specs-and-boot-packets-for-launch-review.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's independent verification of both console specs (accepted for launch preflight) and three concrete defects in the v1 boot packet: unresolved <pinned python3> placeholders, an impossible send-before-registration ordering, and no exact existing canary target -- with an explicit required step order (interpreter given, orientation first, real session identity, tool-surface verification, registration only after review, canary against a resolved existing target, then the ResumeReceipt)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 9ae17ddbb6349448a08e51f9ae29560aefa3bcd9
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: v1-packet-defects-corrected-no-placeholders-correct-step-order
    state: SHIPPED
    commit: none
    check: "no host execution -- both v2 packets contain a concretely inspected interpreter path (ls -l / file / readlink -f only, no candidate code run) in place of the v1 <pinned python3> placeholder; ordering corrected so orientation precedes identity-check precedes tool-surface-check precedes registration precedes the ledger canary (which now resolves its target fresh via relay resolve --seat master rather than a hardcoded id) precedes the ResumeReceipt -- send-before-register is structurally impossible in the new order, since relay send requires a registered sender and registration is now step 4, canary step 5"
    gate: "n/a -- packet content, held for Master's review before either seat boots"
  - claim: relay_foreign_instance-disposition-and-ruling-435-correction-already-delivered-not-redone
    state: FINDING
    commit: none
    check: "none -- a pointer, not a re-derivation. Both items Master named as still owed were already filed in SOW-16 (org@62eb7e73): the project.relay_foreign_instance integration disposition (Q1-Q3 answered from the verified bytes, coherent-fix-plus-live-transition path named, Sparring's status in the interval stated plainly) and the RULING-435 paraphrase correction (security warning preserved verbatim, the ruling itself never claimed amended, primary-source quotes from ruling/RULING-435-destructive-host-commands-in-tests.md, dual citations: Principal DECISION msg_76d74383-6298-47b4-b242-80553ce4c995 and root envelope allocation-refusal-is-raw-git-not-planned-interface-v1.txt GH676 #5618858851). Pointed to rather than redone, to avoid a confusing duplicate of already-filed content."
    gate: "n/a"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-18 — corrected boot packets, no placeholders, correct step order

## Already delivered, pointed to rather than redone

Master's message named two items as "still owed." Both were filed in `SOW-16`
(`org@62eb7e73a32ad8ce081c6ebc7f9b092bd26f44ee`), before this message was received:
the `project.relay_foreign_instance` integration disposition (verified from
`internal/service/project_relay.go`'s bytes, all three required questions answered, the
coherent fix and its live-transition gating named, Sparring's status in the interval
stated plainly as not coherent to seat), and the RULING-435 paraphrase correction (the
security scanner's warning preserved verbatim, primary-source quotes from the ruling
file itself, both citations named:
Principal DECISION `msg_76d74383-6298-47b4-b242-80553ce4c995` and the root envelope
`allocation-refusal-is-raw-git-not-planned-interface-v1.txt`, GH676 #5618858851).
Pointed to here rather than re-filed, so this chain does not carry two differently-worded
copies of the same disposition.

## The three v1 defects, corrected

**1. No placeholders.** `<pinned python3>` is replaced, in both packets, with the
concretely inspected path: `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3`
-- a symlink to `python`, resolving to
`/Users/rodbot/.local/share/uv/python/cpython-3.12.13-macos-aarch64-none/bin/python3.12`,
confirmed a real Mach-O 64-bit arm64 executable via `ls -l` / `file` / `readlink -f`
(filesystem inspection only -- no candidate code executed to produce this fact, keeping
this inside RULING-435's actual boundary).

**2. Ordering corrected -- registration before any send.** The v1 ordering put tool-surface
verification and (implicitly) canary activity before registration; `relay send` requires
a registered sender, making that ordering impossible to execute. The v2 order, both
packets: interpreter given -> orientation first -> real session identity confirmed
against the actual boot environment -> tool-surface verification -> registration (only
after explicit review clearance) -> THEN the ledger canary -> THEN the ResumeReceipt.
Each step is now a precondition the next genuinely depends on, not just a stylistic
sequence.

**3. Exact existing canary target, resolved fresh, never hardcoded.** Principal's packet
(Sparring's canary is unreachable -- see below) now resolves the live target at send
time: `relay resolve --seat master --json`, taking whatever `instance_id` that call
actually returns as `--to` -- never a remembered or assumed master id.

## Boot packet v2 — Principal (`zeoruntime-principal-g1`)

```markdown
# Boot packet v2: zeoruntime-principal-g1 (standby, write_authority: none)
# Supersedes v1 (placeholders, impossible send-before-register ordering) -- not edited in place.

## 0. GIVEN, not a step: exact inspected interpreter -- no placeholder
Interpreter path (inspected, not assumed): `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3`
-- a symlink to `python`, resolving to
`/Users/rodbot/.local/share/uv/python/cpython-3.12.13-macos-aarch64-none/bin/python3.12`,
a real Mach-O 64-bit arm64 executable (confirmed via `ls -l` / `file` / `readlink -f`,
inspection only, no candidate code executed to produce this fact).

Every `zeo relay ...` call in every step below uses exactly this form, never a bare `zeo`:
```
ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime/src \
  /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay <subcommand> ...
```
`PYTHONPATH` is this seat's OWN runtime worktree (`principal-zeoruntime-g1-runtime`,
backed by `seating-runtime-source-v1/.git` at exact `50d28c501cba6d462797796259ab9178c6908128`) --
never the shared, actively-mutating `master-zeoruntime-repo2`.

## 1. ORIENTATION -- FIRST, before anything else this seat does
Read `.claude/agents/zeo-principal.md` (rev 4, GAP 1 and GAP 3 both closed and dated) in
the primary org workspace, `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-org`
(branch `principal/zeoruntime-g1-org`, HEAD `de5f983027793a0e8b54e2e4f5c42bfd7f550d8c`,
backed by canonical `org.git`). Orient from THIS packet, never a directory scan of
`projects/<project>/handover/`. Confirm `write_authority` stays `none` throughout every
step below -- standby, addressable, issuing nothing; no handoff is implied by seating;
root remains the sole external decider. Nothing in this packet confers, or is to be read
as conferring, an implicit bootstrap or an implicit promotion -- neither is a side effect
of any step here, and none is requested.

## 2. REAL SESSION IDENTITY -- verify against the actual environment, do not assume the packet's own claim
`consoleEnvironment` (the launch mechanism) sets `ZEO_TERMINAL_LAUNCH_ID` and, when a
project is assigned, `ZEO_INSTANCE_ID` automatically at boot. Before treating this
packet's stated identity as ground: read `$ZEO_TERMINAL_LAUNCH_ID` and (if set)
`$ZEO_INSTANCE_ID` from the seat's OWN real environment and confirm BOTH equal
`zeoruntime-principal-g1` -- the id this packet, the allocated workspace, and the
prepared console spec (`spec_digest 7474b8e2fa42251a2dd2cb41713e677ae2f73ad8468dd1bd631ce129f1eeef2c`)
all agree on. A mismatch is a hard stop -- report it, do not proceed past it, and do not
silently adopt whichever value seems more convenient.

## 3. NATIVE TOOL-SURFACE AND READINESS VERIFICATION -- observed, not assumed
`.claude/agents/zeo-principal.md` declares an explicit tools allowlist (`Read, Grep,
Glob, Bash, Write, Edit`). An explicit allowlist EXCLUDES what it does not name. Before
registration, inspect and RECORD explicitly whether `ListAgents` and `SendMessage` (the
native messaging primitives) are present in the actual tool surface available at boot --
this is an introspection of what tools this session was granted, not a relay call, and
requires no registration to perform. Record the literal result:
`"tool surface verified at boot: ListAgents <present|absent>, SendMessage <present|absent>"`.
If a required capability is missing, the fix is SUPPORTED ROLE CONFIGURATION (the
declared tools list in `zeo-principal.md`'s frontmatter) -- never a permission-mode
change, which remains an absolute boundary this packet does not authorize crossing.

## 4. STANDBY REGISTRATION -- only after explicit review clearance, never before
Do not run this step until told explicitly that review has cleared it (this packet being
handed to the seat is not, by itself, that clearance -- confirm before proceeding).
```
ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime/src \
  /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay register \
  --seat principal --instance zeoruntime-principal-g1 --runtime claude \
  --thread-id <the REAL launch/thread id confirmed in step 2 -- never invented, never copied from this packet without that confirmation>
```
Expected, and verified from the bytes this session (`internal/service/project_relay.go`,
`syncProjectRelay`): a principal row with a non-`zeo-console` runtime is never rejected
as a foreign instance -- registration is safe from that specific mechanism. Expected
result: `write_authority: "none"`, `status: "active"`. This call grants nothing beyond
that -- `register()` structurally cannot grant deciding authority; only
`bootstrap_principal_authority()`/`promote_principal_authority()` can, and this packet
invokes neither.

## 5. THEN, and only then: the ledger canary, against an exact EXISTING target
Registration must precede this step -- `relay send` requires a registered sender, and
before step 4 there is none. Resolve the CURRENT, real target at the moment of sending,
never a remembered or hardcoded id:
```
ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime/src \
  /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay resolve --seat master --json
```
Take the `instance_id` this ACTUALLY returns (the project's live, active master
instance) as the canary's `--to`. Do not hardcode a remembered master id -- resolve it
fresh, at send time. Then:
```
... relay send --from zeoruntime-principal-g1 --to <resolved master instance_id> --kind canary --body "principal standby seated, orientation and tool-surface verification complete"
... relay receive --instance zeoruntime-principal-g1
```
confirming the canary round-trips (sent, and any reply received) before the next step.

## 6. THEN, and only then: the durable ResumeReceipt
File the ResumeReceipt recording: the confirmed real session identity (step 2), the
tool-surface verification result (step 3, verbatim), the registration result (step 4:
`write_authority`, `status`), and the canary exchange (step 5: the resolved target id,
message id, and receipt/read-back confirmation). Per the fleet envelope, as a durable
artifact (an org issue/PR comment or ruling file) -- never only in this session's own
transcript, which does not exist as a decision once the session ends.

```

## Boot packet v2 — Sparring (`zeoruntime-sparring-g6`)

```markdown
# Boot packet v2: zeoruntime-sparring-g6 (restore, write_authority: ruling-only)
# Supersedes v1 (placeholders) -- not edited in place.

## 0. GIVEN, not a step: exact inspected interpreter -- no placeholder
Interpreter path (inspected, not assumed): `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3`
-- a symlink to `python`, resolving to
`/Users/rodbot/.local/share/uv/python/cpython-3.12.13-macos-aarch64-none/bin/python3.12`,
a real Mach-O 64-bit arm64 executable (confirmed via `ls -l` / `file` / `readlink -f`,
inspection only, no candidate code executed to produce this fact).

Every `zeo relay ...` call uses exactly this form, never a bare `zeo`:
```
ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-runtime/src \
  /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3 -m zero_employee.cli relay <subcommand> ...
```
`PYTHONPATH` is this seat's OWN runtime worktree (`sparring-zeoruntime-g6-runtime`,
backed by `seating-runtime-source-v1/.git` at exact `50d28c501cba6d462797796259ab9178c6908128`).

## 1. ORIENTATION -- FIRST, before anything else this seat does
Read `.claude/agents/zeo-sparring.md` in the primary org workspace,
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-org`
(branch `sparring/zeoruntime-g6-org`, HEAD `de5f983027793a0e8b54e2e4f5c42bfd7f550d8c`,
backed by canonical `org.git`). This is a RESTORE of the project's sparring seat (the
prior `sparring-g5` binding is already retired), not a re-point. Nothing in this packet
confers an implicit bootstrap or implicit promotion of anything; root remains the sole
external decider.

## 2. REAL SESSION IDENTITY -- verify against the actual environment
Read `$ZEO_TERMINAL_LAUNCH_ID` / `$ZEO_INSTANCE_ID` from the seat's OWN real environment
and confirm they equal `zeoruntime-sparring-g6` -- the id this packet, the allocated
workspace, and the prepared console spec (`spec_digest
d81eab93eed255099ed22bc5a77e9b6991eafabad08abb45e14bbb9bc6ce9bc4`) all agree on. A
mismatch is a hard stop.

## 3. NATIVE TOOL-SURFACE VERIFICATION -- observed, not assumed
Same requirement as Principal's packet: inspect and record
`"tool surface verified at boot: ListAgents <present|absent>, SendMessage <present|absent>"`
before anything further. Fix via supported role configuration only, never permission
mode.

## 4. REGISTRATION IS HELD -- DO NOT RUN IT, and no later step in this packet depends on it existing
This is not "pending review" the way Principal's is -- it is blocked on a verified code
defect with no current fix deployed. Verified from the bytes
(`internal/service/project_relay.go`, `syncProjectRelay`, lines 96-100): an ACTIVE
`sparring` row with a non-`zeo-console` runtime (`claude`) triggers
`project.relay_foreign_instance`, aborting the whole project's Go-side relay sync on
every ~10-second monitor tick (`runProjectMonitor`), logged as `"project relay held"` for
as long as the row exists. The coherent fix -- extending the exemption `principal`
already gets to an explicit allowlisted `claude` runtime for master/sparring -- has not
been written or applied to any tree, and would have no effect on the currently running
accepted-35 binary even if it were, until a new signed build is compiled and deployed
(the same held signing/native-custody boundary named elsewhere in this chain). Wait for
explicit clearance naming that new build before ever running `relay register` for this
seat.

## 5-7. Not reachable from this packet, and stated as such rather than left implicit
The ledger canary (step 5 in Principal's packet) requires a registered sender -- there is
none for this seat, and none is to be created via a shadow ledger or a substituted
runtime tag (both explicitly barred). The durable ResumeReceipt this session CAN still
file is bounded to steps 1-3: orientation complete, real session identity confirmed, tool
surface verified. It must state plainly that registration, the canary, and full
readiness are BLOCKED on the `project.relay_foreign_instance` disposition, not silently
omitted or implied complete.

```

## What remains, explicitly

`launch` has not been run for either seat -- both packets are submitted for Master's
review, not self-cleared. Principal's registration step (packet step 4) requires
explicit review clearance before it runs, independent of `launch` review. Sparring's
registration stays HELD on the `project.relay_foreign_instance` disposition (SOW-16),
unchanged by this revision -- its packet reaches only through tool-surface verification
(step 3) and states plainly that steps 4-7 are not reachable yet. `93826`, `24803`, the
fleet, and the retired `dryrun-principal` row untouched throughout.

## Location and commit record

Packet content only this revision -- no code, no role-text, no allocation change. Both
v2 packets exist as private `0600` artifacts at
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/.principal-allocations-private/scratch/boot-packet-{principal,sparring}-v2.md`,
and in full above. Local commit only, nothing pushed, per RULING-437.
