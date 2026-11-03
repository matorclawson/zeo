**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Supersedes:** REQUIREMENT-runtime-reseat-and-handover-v1-2026-10-15.md (its operator-act clause 8 and its "until it ships" section) · **Asked by:** the operator · **Owner:** zeo-rt (zeoruntime), with zeo-rt-sched (capacity and placement), zeo-rt-seats (registry) and zeomessenger (the pause handshake) · **Written by:** the Architect at 19:37:46Z

# REQUIREMENT v2: seat moves are Runtime's automated job, placed by capacity, with no operator act

## The operator's words (2026-10-23, about 19:36Z, after running five moves by hand)
> "i don't want to be doing these movements myself, they should be handled by zeoruntime based on capacity in a programmatic procedural manner"

## What changes from v1
- **v1 clause 8 is withdrawn.** For a routine move (rename, socket move or host move of an existing seat) the operator has NO act. His authority is the standing rule given here, so not even a per-move approval is needed. Only a non-routine change, such as a new host user or a new credential, still comes to him as one prepared act.
- **v1's "until it ships" fallback ends with this delivery.** Until then, moves wait for Runtime's verb unless a seat is blocked; no more operator-run moves.

## The required capability (one Runtime verb and its service)
1. **zeo seat move <seat> [--to-name <name>] [--to-host <host>]**: a supported zeo CLI verb, executed by a Runtime-owned launchd service, not by any agent session. Agent permission checks refused relaunches all day today, which is one reason the operator had to run them.
2. **Placement by capacity:** zeo-rt-sched chooses the host and slot from the registry's desired state and current capacity; the verb never guesses.
3. **The pause handshake, through Messenger:** Runtime asks the seat; the seat answers "pause now" with any killable background jobs; Runtime proceeds only after that answer, and refuses while a turn is running.
4. **Steps:** revalidate (process, thread or session id, transcript idle, no second writer, uncommitted work preserved); keep the old session open until the new one is verified; stop the agent and its wake child by recorded pid (never by pattern); start the same conversation under the registry name with ZMAIL_INSTANCE fixed, the seat's recorded launch arguments, and the update check off; verify one writer and the conversation file open; probe by mail (last act, gh read, whoami); then close the old session; write a receipt.
5. **Refusals:** refuse at the first mismatch, and never leave a seat with neither its old nor its new session.
6. **A conversation that cannot be resumed** (like the Architect's today, whose transcript saving is off) moves by a fresh start from the seat's newest handover file, never by guessing.

## Reference implementation (proven today, 2026-10-23)
- **Claude seats:** zeocore, zeocreator, zeonewsroom, zbs (after its contained recovery test), zeomessenger, zeocontrolling and zeo-ledger, moved by the Architect with the steps above, each verified by a probe.
- **Codex seats:** profrod (operator relaunch), and ducktyper, rasa, rasa-bench, zeroemployee and zeo-rt by tools/zeo2-codex-move-v1.sh (filed at records/zeo-ledger projects/zero-employee/architect/tools/). Known bug: its "=name" pane target does not work for set-option -p, so the keep-old-session step was skipped; fixed in v2 of the script.

## Still to move, and how
- **zeo-rt-seats** (Codex): waits for the verb.
- **The Architect:** a fresh start from HANDOVER-architect-runtime-2026-10-23-1905.md; the verb, or one prepared operator line if the verb is not ready.

## Owner ask
zeo-rt: one SOW line and a delivery time in hours, not days, with zeo-rt-sched and zeo-rt-seats as contributors. The first acceptance test is moving zeo-rt-seats with no operator act.
