# Boot packet: zeoruntime-sparring-g6 (restore, write_authority: ruling-only)

## Identity
- instance_id: zeoruntime-sparring-g6
- seat: sparring (registry logical seat -- unchanged by runtime/session naming; this is
  a RESTORE of the project's sparring seat, not a re-point -- the prior sparring-g5
  binding is already retired)
- session: zeoruntime-sparring-g6
- workspace (primary, org): /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-org
  (branch sparring/zeoruntime-g6-org, HEAD de5f983027793a0e8b54e2e4f5c42bfd7f550d8c, backed by canonical org.git)
- workspace (additional, runtime): /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-runtime
  (branch sparring/zeoruntime-g6-runtime, HEAD 50d28c501cba6d462797796259ab9178c6908128,
   backed by the DEDICATED clone /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seating-runtime-source-v1/.git
   -- NOT canonical main's .git. Do not re-point, do not substitute.)

## FIRST ACT: pin the Python entrypoint -- never bare `zeo`
Same discipline as Principal's packet, never a bare `zeo`:

    ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay \
    ZEO_INSTANCE_ID=zeoruntime-sparring-g6 \
    PYTHONPATH=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoruntime-g6-runtime/src \
      <pinned python3> -m zero_employee.cli relay <subcommand> ...

## SECOND ACT: verify the tool surface at REAL BOOT
Same requirement as Principal's packet: confirm and record
"tool surface verified at boot: ListAgents present/absent, SendMessage present/absent"
before anything else. Fix via supported role config only, never permission mode.

## THIRD ACT: orient
Read `.claude/agents/zeo-sparring.md` in the primary org workspace, oriented from this
packet, not a directory scan.

## FOURTH ACT -- REGISTRATION IS HELD. DO NOT RUN IT.
This seat's console may be launched and may orient, but **registration
(`relay register --seat sparring --runtime claude ...`) is explicitly HELD** pending a
code change and its live deployment. Verified from the bytes
(internal/service/project_relay.go, syncProjectRelay, lines 96-100): an ACTIVE
`sparring` row with a non-`zeo-console` runtime (`claude`) DOES trigger
`project.relay_foreign_instance`, aborting the whole project's Go-side relay sync on
every ~10-second monitor tick, logged as "project relay held" for as long as the row
exists. The fix (extending the existing non-zeo-console exemption, symmetric to how
`principal` is already treated, to an explicit allowlisted `claude` runtime for
master/sparring) has not been written or applied, and would have no effect on the
currently running accepted-35 binary even if it were, until a new signed build is
deployed -- the same held signing/native-custody boundary named elsewhere in this chain.
Registering this seat before that transition would reproduce the verified failure
immediately. Wait for explicit clearance naming the new build before running step 6 for
this seat.
