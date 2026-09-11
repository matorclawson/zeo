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
