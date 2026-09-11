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
