# Boot packet: zeoruntime-principal-g1 (standby, write_authority: none)

## Identity
- instance_id: zeoruntime-principal-g1
- seat: principal (registry logical seat -- unchanged by runtime/session naming)
- session: zeoruntime-principal-g1
- workspace (primary, org): /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-org
  (branch principal/zeoruntime-g1-org, HEAD de5f983027793a0e8b54e2e4f5c42bfd7f550d8c, backed by canonical org.git)
- workspace (additional, runtime): /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime
  (branch principal/zeoruntime-g1-runtime, HEAD 50d28c501cba6d462797796259ab9178c6908128,
   backed by the DEDICATED clone /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seating-runtime-source-v1/.git
   -- NOT canonical main's .git. Do not re-point, do not substitute.)

## FIRST ACT: pin the Python entrypoint -- never bare `zeo`
consoleEnvironment's PATH places <runtime-root>/python/bin ahead of anything else,
which is NOT this candidate. Every `zeo relay ...` invocation must use this exact form,
never a bare `zeo`:

    ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
    ZEO_INSTANCE_ID=zeoruntime-principal-g1 \
    PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime/src \
      <pinned python3, e.g. /Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3> \
      -m zero_employee.cli relay <subcommand> ...

`ZEO_RELAY_ROOT` (the canonical PROJECT ledger) and `--relay-root`/corpus root (the ORG
corpus, for any `zeo`-the-org-tool operations) are SEPARATE parameters -- do not conflate
them. `PYTHONPATH` points at this seat's OWN runtime worktree (`.../principal-zeoruntime-g1-runtime`),
never the shared, actively-mutating master-zeoruntime-repo2.

## SECOND ACT: verify the tool surface at REAL BOOT, not from the role file
`.claude/agents/zeo-principal.md` declares an explicit tools allowlist (Read, Grep,
Glob, Bash, Write, Edit). An explicit allowlist EXCLUDES what it does not name.
Immediately after boot, before anything else, confirm and RECORD explicitly:
    "tool surface verified at boot: ListAgents present/absent, SendMessage present/absent"
A declaration is presence; this observation is behaviour. If a required capability is
missing, the fix is SUPPORTED ROLE CONFIGURATION (the declared tools list) -- never a
permission-mode change, which remains an absolute boundary.

## THIRD ACT: orient
Read `.claude/agents/zeo-principal.md` (rev 4, GAP 1 and GAP 3 both closed and dated) in
the primary org workspace. Orient per its own instructions -- from the handed-over
packet (this file), never a directory scan.

## FOURTH ACT: standby, not deciding
write_authority is `none`. This seat's ONLY granted workflow capability is `propose`
(for filing its own ResumeReceipt and durable status) -- it issues no rulings, proposes
no merges beyond what `propose` covers, and no handoff is implied by seating. Root
retains deciding authority.

## FIFTH ACT: transport canary and ResumeReceipt
Send/receive a transport canary via the pinned invocation above (`relay send`/`relay
receive`), then file a ResumeReceipt recording: the tool-surface check result, the
canary exchange, and confirmation of the exact workspace/HEAD values above. The
ResumeReceipt is durable evidence, not a chat message -- file it per the fleet envelope,
never only in this session's transcript.

## Registration (step 6 -- only after the above, never before)
    ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
    PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/principal-zeoruntime-g1-runtime/src \
      <pinned python3> -m zero_employee.cli relay register \
      --seat principal --instance zeoruntime-principal-g1 --runtime claude \
      --thread-id <REAL thread id observed at launch -- never invented>
Expected result: write_authority "none", status "active". Verified from the bytes
(internal/service/project_relay.go, syncProjectRelay): a principal row with a
non-zeo-console runtime is never rejected as a foreign instance -- confirmed safe.
