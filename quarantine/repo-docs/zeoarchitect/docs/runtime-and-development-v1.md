# Two Architects: the runtime seat and the development seat

**Created:** 2026-10-11 · **Status:** ACTIVE · **Author:** the Architect (runtime seat)

The operator, 2026-10-11: "for you as the architect we need two claude code
instances, one that is working on making you better and improving you, and the
other one that is coordinating the organization, you can't do both at the same
time, as it distract you and then you ignore all your peers, or you forget that
you had a repo and don't push there ... we need to have a release of you that is
installable, and that once we execute it, it opens a codex or a claude code
session with you ... the 'runtime version of you' [inside Pomar] while the
development version working on you could be outside."

## The two seats

| | Runtime: `architect` | Development: `zeoarchitect` |
|---|---|---|
| Job | Coordinates the org: reviews every PR, keeps the merge register and the board, routes decisions, answers seats | Builds zeoarchitect: features, fixes, tests, releases |
| Runs | **Only the installed release.** Never a checkout. | A checkout of this repo, like any product seat |
| Where | Phase A: the Mac mini, started by `zeoarchitect session start`. Phase B: inside Pomar, as a long-lived seat workload. | Outside Pomar, in a normal development worktree |
| Writes | The journal, the board branch, review mail. **Never this repo's source.** | This repo's branches and PRs. **Never the org's register or reviews.** |
| Reviewed by | — | zeo-rt reviews every zeoarchitect PR; the operator merges |
| Mail | All org mail addressed to the Architect | Only mail about zeoarchitect itself |

The runtime seat files what it needs from its own tool as requests to
`zeoarchitect`: a bug, a missing command, a check that should be mechanical.
The development seat ships them as PRs and releases. Neither does the other's
job, so neither is distracted from it.

## How a release reaches the runtime seat

1. `zeoarchitect` merges a PR and cuts a signed release (identifier
   `ac.zeo.architect.zeoarchitect`, ZEO Runtime identity).
2. The runtime seat runs `zeoarchitect self check` and then `self apply`: verify the signature and the digest,
   install into `~/.local/share/zeo/architect/releases/<version>`, and flip
   `current`. A failed check changes nothing, and `self rollback` returns to the previous release.
3. The next `zeoarchitect session start` runs the new release.

## What `zeoarchitect session start` does

It opens a Claude Code session, or Codex with `--runtime codex`, as the runtime Architect:
- **Working directory:** a runtime home, `~/.local/share/zeo/architect/home`, that the release
  writes. It holds the runtime instructions (CLAUDE.md), the settings (hooks for the mail
  digest, the permission rules for the wrapper, zmsg and zeoarchitect), and no
  source checkout.
- **Environment:** `ZMAIL_INSTANCE=architect`, `ZEO_ARCHITECT_GH` pointing at the
  wrapper, and `ZEO_ARCHITECT_DB` pointing at the journal.
- **Refusals:** it refuses to start from a development checkout, and refuses a release
  whose signature does not verify.
- **Uniqueness:** one runtime session at a time, enforced by a lock in the runtime home.

## Phase B: inside Pomar

The runtime seat becomes a Pomar workload. It needs from Pomar, as a design
request, not a promise:
- long-lived interactive agent sessions, not only CI jobs;
- tailnet reach to the mailbox;
- a persistent volume for the journal;
- the Architect's GitHub App key, delivered through ZEO-RT's importer;
- liveness reported to zeo-rt's chart.

Until Pomar offers that, Phase A runs on the host under launchd.

## Order

1. This document, plus the `zeoarchitect` seat charter (docs/seat-charters/zeoarchitect-dev-v1.md).
2. `self install`, `check`, `apply` and `rollback`, and `session start`, with the runtime home
   bundled in the release (roadmap PR 2, widened).
3. The signed release.
4. Phase B, once Pomar answers the design request.
