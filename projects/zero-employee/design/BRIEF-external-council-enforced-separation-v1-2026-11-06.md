**Created:** 2026-11-06 · **Last-updated:** 2026-11-06 · **Status:** ACTIVE, for external council review

# Enforced separation of seats by account and drive

## What we are trying to accomplish

No AI seat should be able to write outside the places it belongs, even if it ignores every instruction it has been given. The operating system has to enforce this. Rules in prompts, skills and CLAUDE.md files have already failed.

The operator's words: "an actor can create a folder anywhere in the system and not respect any hierarchy... we should have our hierarchy and only give write permissions within allowed directories... it is not enough to have this at the prompt level or skill.md."

## Why now

The organization runs 50 seats on one Mac mini (35 Codex, 15 Claude), plus a build and staging machine. All 50 run under one macOS account with about 600 processes, so every seat can write anywhere that account can.

- Two full days have gone to cleanup instead of work.
- Two of the drives hold about 3,100 clones, 1,026 linked worktrees and 733 bare repositories.
- About 388 GB sat in one temporary folder when measured today, and about 380 GB of recovery and quarantine folders are still unresolved.
- Cleanup so far has reclaimed about 186 GB. Much of the rest cannot be judged quickly, because unique work is mixed in with gate output.
- Tool-level refusals are not a boundary. The same delete was refused on some seats and allowed on others.
- Privileged cleanup is a risk too. On 6 Nov the Architect's own script deleted a registered seat's folder on the build machine, because the list was not compared with the org chart. No git history was lost, but any ignored files there are gone.

## Decided by the operator

- Drives are separated by purpose: code, artifacts and so on.
- Seats run under dedicated usernames.
- Write permission exists only inside allowed directories.
- Code lives in one tree, by logical owner and not by where it happens to be stored: `code/<organization>/<repo>/main` plus `code/<organization>/<repo>/worktrees`. Only organizations sit at the top of `code`.
- This starts after cleanup is far enough along. No feature work until then.

An earlier ruling, of 11 Oct, set one Mac user per seat. It was never built, and the Mac mini still has only two accounts. Machine and app identity stays with the identity gateway; separate accounts here are about file access and defence in depth.

## Proposed, not yet ruled

- Code lives only on the code drive and records only in the evidence store. Everything else on work drives is scratch, deleted once proved worthless.
- Only a provisioning account can create folders at the top of a drive or organization.
- Each seat writes only to its own repository folder and its own scratch space.
- Shared resources are read-only to seats, with one named publisher for each.

## Facts that constrain the design

- ZeoWork02 has file ownership disabled, so permissions are not enforced there today. It shares a storage container with ZeoWorkCS.
- ZeoWork and ZeoWorkCS are case-sensitive APFS, and the code drive is HFS+. The roots of all four drives belong to the one account.
- Several seats can work on one repository (maintainer, reviewer, scheduler). Linked worktrees write into a shared git store.
- Reviewers need to read across repositories.
- Seats depend on per-user state: tool logins, session history tied to folder paths, Keychain, one tmux server, and a waker that reaches every seat.
- We already decided to move all seats into Pomar instances before the next macOS upgrade. Pomar is our own isolation layer.
- We do not use Docker. The Mac mini must not restart until a recovery drill has passed.
- The organization must keep running during migration. Seats never hold admin rights, and the operator runs admin commands himself.

## Questions for the council

1. **Granularity:** should this be one account per seat, per organization or per role? What does each cost at 50 seats?
2. **Boundary:** should the main boundary be macOS accounts, Pomar instance mounts, or both? If seats are moving into Pomar anyway, does building accounts first waste the work?
3. **Shared resources:** how should we handle language caches (Go, npm, uv), libraries, fonts, the media vault and shared git stores without giving seats shared write access?
4. **Several seats on one repository:** one owner with others working through PRs, group write, or separate clones?
5. **Scratch:** where does it live, who owns it, how large can it get, and how does it expire so it cannot become the next pile?
6. **Migration:** what order moves 50 live seats and their state with no outage, and how is each step rolled back?
7. **Admin and cleanup:** how do we limit the blast radius of the provisioning account and the Architect's own scripts?
8. **Drift:** what detects a violation, and what stops a broad exception from quietly undoing all of this?

## What we would like back

- A recommended design, with the main alternative you rejected and why.
- A migration order with rollback.
- Tests that prove the boundary by trying to break it, run as a seat. For example, creating a folder at the top of `code` must fail with a permission error from the operating system.
- The failure modes you expect.

Assume the seat is capable, fast, and will not always follow instructions.
