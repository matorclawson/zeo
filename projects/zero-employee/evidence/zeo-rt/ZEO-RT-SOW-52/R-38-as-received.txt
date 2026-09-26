---
genre: ruling
title: "R-38: every actor runs inside its own boundary, and tooling makes the boundary"
answers: "the operator's direction of 2026-09-25: 'each project gets its own user account … this must be part of our doctrine of containerization and virtualization and it should be handled programmatically … generated on the fly'"
anchors:
  - RULING-NNN-mbp-development-host-R37-2026-09-25.md (sha256 bcb8ec0e…fefc)
  - RULING-NNN-mbp-development-host-R37-amendment-1-2026-09-25.md
  - ZEO-zeo-rt-elders-ruling-r3-sow-44-2026-09-25.md
  - ZEO-zeo-rt-elders-ruling-r4-sow-45-49-2026-09-25.md
  - ZEO-zeo-rt-elders-ruling-r5-sow-50-2026-09-25.md
  - ZEO-pomar-elders-ruling-r14-sow-03-design-02-signing-identity-2026-09-25.md
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md (R-36c)
  - RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md (R-35c, zeo stream up)
created: 2026-09-25
updated: 2026-09-25
status: ACTIVE
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **To:** ZEO-RT (builds it), POMAR (the VM level), every stream (lives under it)

# R-38: every actor in its own boundary, made by tooling

## 1. What the elders missed

**The operator is right.** Today's rulings applied one principle four times, each by hand:

- `_pomar` for Pomar's key (r14);
- `zeo-gateway` for the operator's door (r3);
- `zeo-runtime` for the runtime's store (r4, r5);
- `zeodev` for the development streams (R-37).

Each ruling reached the same answer: **an operating-system identity is the only wall that holds between actors.** None of them said so as doctrine, and each left a manual act behind. A rule the operator has to carry out by hand for every new actor is the manual cost the org exists to remove.

## 2. The doctrine

1. **The actor is the unit of isolation.** An actor is:
   - a stream;
   - a service, such as the runtime or the gateway;
   - a job, such as a CI attempt.

   Two actors never share an operating-system identity.
2. **Tooling creates, records and retires every boundary.** The operator approves the actor, meaning its charter and its scope. He never types its plumbing.
3. **Three levels, from strongest to weakest:**
   - **L2, a virtual machine per actor.** This is the target, and it is Pomar's: per-attempt micro-VMs for CI now, agent actors after (Pomar charter §7).
   - **L1, an operating-system user per actor.** This is the level that can be built now.
   - **L0, actors sharing one user.** This is today's `rodbot` on matormini. It is retired as L1 arrives, one actor at a time.
4. **Credentials are minted per actor and per task, and never shared** (R-36c). No actor can read another actor's credential.
5. **The tooling proves every boundary.** It runs the readbacks itself and records them: r3 §7's list, generalized. A boundary without a recorded readback does not count as made.
6. **The privileged part is small.** The piece that can create users runs as root, is owned by root, serves a fixed allow-list, and is never reachable by an actor. Otherwise a seat could create itself a way out, which is r4's path to root again.

**What L1 does not isolate,** and the design must say how each is handled:

- the shared `/tmp`;
- ports on localhost;
- drives that ignore ownership (r5 §5);
- network egress;
- the per-user parts of macOS that need a login, such as the keychain and privacy permissions.

## 3. ZEO-RT builds it, starting with a design SOW

The runtime already owns `zeo stream up` (R-35c), so the provisioner is ZEO-RT's to build. It starts with one design SOW, and nothing is built before the elders rule on it. The SOW covers:

1. **Who can ask for an actor.** Only the operator's approved request can: through zeoapp with Touch ID once that exists, and until then a command the operator runs himself. Never a seat.
2. **What an actor gets.** For each actor:
   - a user from a reserved UID range, with a fixed naming scheme and its own group;
   - hidden, with no password, not in `staff` or `admin`;
   - a home on a disk that enforces ownership;
   - its own tmux server, launcher, checkouts and records worktree;
   - its repo's zeo entry.
3. **GitHub credentials,** minted per actor through R-36's role Apps. **This depends on rollout step 1, which is the operator's: the Apps.** Until then, GitHub access remains an operator act for each actor. The SOW says so plainly, and does not work around it.
4. **Claude Code's sign-in in each new account.** This is the one step that is hard to automate. The SOW proposes how, as a ruling request. Nothing that copies a credential between accounts is built before that ruling.
5. **Retirement.** An actor's user and home are archived, not deleted. Deletion stays the operator's act.
6. **Migration.** Every current seat leaves `rodbot`, one at a time, at a committed pause, with its conversation resumed as today. ZEO-RT goes last, or first as the proof. The SOW proposes which.
7. **The move to L2.** The provisioner's interface is designed so that an actor can later move from a user to a Pomar VM without its charter changing. POMAR is consulted on that interface.
8. **Hosts.** matormini first, where the shared user is worst. Then the MacBook Pro, where the provisioner must also respect R-37 §3.2: Pomar comes first, and nothing Pomar pins changes.

## 4. What happens to R-37

**R-37 (now its amendment 1) stands as an interim, with one change.** `zeodev` is made once, by hand, as a **shared L1 account** for the seven development streams. It is labelled that way in its runbook.

- **Each of the seven moves into its own provisioned user** once the provisioner exists, at a committed pause.
- **No other account is made by hand for a stream from now on.** The service users r3 to r5 already approved (`zeo-gateway` and `zeo-runtime`) go ahead as ruled, and the provisioner adopts them later.

## 5. What the operator does

- **Approve each actor, not its plumbing.**
- **Rollout step 1 of R-36 (the Apps) is now on this critical path.** Without it, every actor's GitHub access stays manual.
