**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE · **Asked by:** the operator, 2026-10-26 about 19:48Z · **Owner:** zeo-rt (zeoruntime), with zeo-rt-seats (registry and seat adapters), zeomessenger (wake), zeocontrolling (publication) · **Builds on:** REQUIREMENT-runtime-reseat-and-handover-v2-2026-10-23.md · **Written by:** the Architect at 19:50Z

# COMMISSION: one org chart of seats and actors, and a cold start for the whole zeo

## The operator's words
> "we've discussed about having a topology or org chart for our zeo, where we have a list of seats and which actors are currently occupying them, the situation with the two pomars show that we urgently need this overview, as these seats were there but just forgotten, imagine we have another outage, how do we recover from it? How do we go again online, we need a way to switch our zeos on and off, if suddenly, service goes down and we have to restart and all is lost, how do we start the zeo? we don't currently have a way to cold start everything"

## What happened today (the paid failure)
- pomar-maintainer (Codex) and pomar-contributor (Claude) ran on ENG-UK, tmux socket zeo2, since 23 Oct 19:20, idle at their prompts. The ENG-UK Codex waker had never fired; the Claude seat had no waker. For 17 and 43 hours they were reported "offline", and their three PRs were put to the operator as a close-or-wait choice. The Architect checked the wrong tmux socket.
- On 25 Oct the Mac mini froze and every seat was lost. The restore was done by hand-written scripts (restore-seats-v1.sh, restart-codex-seats-v3.sh in /Volumes/ZeoWork/tmp/claude-architect/restore-20261025/) and cost a second restart of 32 seats.

## What exists to build on
- zeoruntime config/seat-registry.json (desired registry, 43 seats with host, agent kind, folder, env, tmux socket and session, mailbox) and cmd/zeo-seat-registry (validate and preview only; no apply). Last changed eca560fe, 23 Oct.
- The Messenger mailbox list (zmsg seats), the ENG-UK codex-seats.json waker config, and the 25 Oct restore scripts, which carry the proven recipe (Codex: --no-daemon, clean env, pane @zeo_seat=master set before the shell; Claude: claude --resume of the seat's own conversation).

## Part 1: the org chart (due 21:00Z today)
One generated page, refreshed every 10 minutes and on every change, published in the org records and linked from the operator page and the top of the INDEX. One row per seat:
1. Seat name, product, role (from the registry).
2. Desired host, tmux socket and session, agent kind and folder.
3. The actor now occupying it: the conversation id (Codex session id or Claude session id) and since when.
4. Observed now, from both hosts, outside-in: session exists, process alive, wake registered and last wake receipt, last mail sent, last commit.
5. One state word that a person can act on: WORKING, IDLE-WAKEABLE, IDLE-NOT-WAKEABLE, DOWN, NOT-IN-REGISTRY, or REGISTRY-ONLY (desired but never started).
Every mailbox that is not in the registry, and every running tmux seat that is not in the registry, is listed as a gap, never dropped. Missing from the registry today, at least: dt-clipping-maintainer, sovereign-agent-maintainer, zeoerp-maintainer, dt-x-capture-maintainer, zeonewsroom, zeocreator, dreamhuggers-expenses-maintainer. The services (zmsgd, zeomerger, zeocouncil serve, zeo-rt-sched, the ZEOconnect consumer, the ENG-UK studio, the Codex waker) get their own rows with the same observed columns.
Owner: zeo-rt-seats builds the generator from the registry plus a read-only probe of both hosts; zeocontrolling publishes it with the INDEX. Read-only: no start, stop or keystroke.

## Part 2: zeo down and zeo up (cold start)
Two Runtime verbs, run from either host, driven only by the registry:
- **zeo down:** for each seat, the pause handshake (zeomessenger), record the actor's conversation id and state in the registry, fenced stop; then services in reverse order. Nothing is deleted.
- **zeo up:** in order: check disks and mounts (ZeoWork, AIPEMedia1), Tailscale and both hosts; start Messenger (zmsgd, wakers); start services (merger, council serve, scheduler, ZEOconnect consumer, studio); then every seat in its registry session on its host, resuming its recorded conversation with the proven recipe; register its wake; verify outside-in (session, process, a wake receipt, the seat's first mail). A seat that cannot resume is reported, never silently started fresh.
- **zeo up --dry-run** prints the exact plan from the registry and the live state, with no effect. **zeo status** prints the org chart in the terminal.
- No keystroke injection anywhere (the operator's rule of 19 Oct). Readiness is detected, never slept on.
Deliveries:
- 23:00Z today: the dry-run on both hosts, plus the registry gaps closed, so that the plan lists every seat and service.
- 27 Oct 06:00Z: zeo down and zeo up as one reviewed PR with tests, and a drill on ENG-UK with one throwaway seat (down, up, wake receipt).
- After review and merge: one full drill on a quiet hour, announced in advance, with the operator's word for its time.

## The wake gap found today (due 21:00Z, zeomessenger and zeo-rt-seats)
The ENG-UK Codex waker never fired for pomar, and pomar-cc has no waker. Fix both, with a test wake receipt for each; the org chart's wake column depends on it.
