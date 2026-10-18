**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Supersedes:** DECISION-repo-registry-in-runtime-v1-2026-10-17.md (v1 kept for history)

# Decision: one central register of every seat and repo under zeo; nothing runs unless it is registered first (v2)

**Decided by:** the operator, 2026-10-17 about 18:16 UTC, after installing the council config: "we need the central register for all seats and repos that are running under zeo, and that we respect that i.e., that we can't execute a repo if it is not first logged in our system".
**What changed from v1:** v1 made the runtime's list the SOURCE that zeomerger and the council read. v2 makes it the GATE: registration comes first, and every part of the system refuses work for a seat or repo that is not in it.
**Why:** in one day, three hand-kept lists drifted apart. zeomerger lacked 8 repos and 10 seats; the council's installed config lacked dt-publication-platform and 8 seats; and a branch prefix (codex/) matched no seat. Each needed a root paste from the operator to repair. Approved PRs sat for a day, and new seats worked in repos that no list knew.

## The rule
**Register first, then run.** A seat or repo exists for zeo only once it is in the central register. Until then:
- **Seats:** `zeo session start` (and today's launcher) refuses a seat that is not registered. A registered seat has an owner, its repos, its host constraints and its mailbox.
- **Repos:** `zeo repo create` registers the repo, with its ruleset and App installs, BEFORE creating it. An existing repo is adopted by a registration, never just used.
- **Jobs:** zeo-rt's admission refuses a gate, build or deploy job for an unregistered repo or seat.
- **PRs:** `zeo pr open` refuses an unregistered seat, repo or branch prefix. The council's serve and zeomerger read only the register's signed snapshot, so an unregistered repo is never reviewed or merged.
- **Mail and wake:** the messenger's wake map and its sender list come from the register.

## The register (unchanged from v1, plus the gate)
1. It lives in the runtime's store (zeo-rt-ledger), served by runtime.zeo.ac later. Per repo: owner/name, GitHub id, visibility, seats, merge policy, state. Per seat: name, owner, runtime (codex or claude), host, repos, mailbox, state.
2. `zeo repos list --json` and `zeo seats list --json` read it.
3. Every write is recorded and council-reviewed.
4. Consumers (council serve, zeomerger, the messenger, admission, `zeo pr`) keep a pinned, signed local snapshot, so a runtime outage never stops work that is already registered.
5. A drift check runs every tick, comparing the register with GitHub (rulesets, App installs) and every consumer's snapshot. It reports outside-in to the Architect.

## Interim, until it ships (today's state)
- zeomerger config d276bacb (26 repos) and the council config 844083b9 (both installed 2026-10-17 by the operator) are the de facto register. They must be kept identical by hand until the register replaces them.
- The Architect starts NO new seat and creates NO repo without first adding it to BOTH configs through one reviewed paste. The launcher's checks stay as they are.
- Deadline: zeomerger's interim block expires 2026-10-26.

## Owners
- **zeo-rt-ledger:** the register, `zeo repos list` and `zeo seats list` (registry SOW, now ACTIVE priority).
- **zeo-rt-seats:** `zeo session start` and `zeo repo create` register first.
- **zeo-rt:** admission refuses unregistered work.
- **zeo-rt-pr:** `zeo pr open` refuses unregistered work.
- **zeocouncil and zeo-ledger** (zeomerger's maintainer): read only the snapshot.
- **zeomessenger:** the wake map and senders come from the register.
- **zeo-rt-sched:** the drift check.
- **The council** reviews every write and every consumer change.
