---
sow: session-handover-2026-08-21-zeocore-security
project: zeocore
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: none
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
status: HANDOVER
lifecycle: DECISION-RECORD
requested_by: "operator, live in-session 2026-08-21: 'ok, we prepare the sow
  to handover to your successor'"
resolved_by: "ruling: RULING-357"
done_when: "a successor session has read RULING-357 in full and re-run its
  s0 verification commands before acting on any number in it"
restaufwand: 0
genre: sow
ledger:
  - claim: session-closed-v0-4-0-live-board-ghosts-eliminated-two-hazards-named-not-fixed
    state: SHIPPED
    commit: "zeocore@332adda3 (tag v0.4.0); zero-employee@c996c04"
    check: "Verified at handover, not asserted from memory: PyPI simple
      index lists zeocore-0.4.0 wheel+sdist with provenance; a clean-venv
      install of zeocore==0.4.0 imports and its _atomic_write carries
      mode: int | None = None; a behavioural probe against that INSTALLED
      package tightens a pre-existing 0644 file to 0600 and preserves 0644
      on a default write. Board re-read at close: 2 open questions (from 10
      at session start), both filed by OTHER streams during the session and
      neither ruled by this seat. PATH zeo and uv run zeo agreed on the
      open-count at time of writing (3 each by grep) -- but a peer has
      pushed to zero-employee since the reinstall, so the staleness
      condition recurs and s4 of RULING-357 gives the re-check."
    gate: "make verify green twice per merge (branch, then main) across
      three merges this session; the Publish workflow re-ran it in CI before
      uploading; post-publish behavioural probe against the PyPI artifact."
---

# SOW — session-handover-2026-08-21-zeocore-security, Rev 1 (successor briefing)

## Read this, then read the ruling

**`RULING-357` is the briefing.** This SOW exists so the handover is visible on the board as
HANDOVER rather than as a silent gap; the substance is in the ruling and is not duplicated here
(RULING-004: cross-reference, never duplicate).

Read, in order:

1. `projects/zeocore/ruling/RULING-357-...-read-this-first.md` — this session's handover.
2. `ruling/RULING-356-...` — what governs the shipped work (then `RULING-355`, SUPERSEDED but
   carrying the mechanism findings 356 relies on).
3. `ruling/RULING-346-...` — why the board's 10 NEEDS-MASTER ghosts are gone.

## The three things most likely to mislead you

1. **A stale `zeo` wheel reports a false board while printing the same version number**
   (RULING-357 §4). Your mandated first act runs through this instrument. It was reinstalled this
   session and currently agrees with source — but a peer has landed in `zero-employee` since, and
   `zeo --version` cannot detect the condition. The re-check is two commands and is in §4.
2. **Every count in the handover is a snapshot.** The board moved from 10 open questions to 2
   *during* the session, and peer Masters pushed to `org` and `zero-employee` while it was being
   written. Re-run before acting.
3. **A green CI job is not proof of publication.** The Publish run reported success while PyPI's
   JSON API still served the old version. Check the simple index, not the JSON API alone.

## What is genuinely open

- **2 open questions**, neither ruled by this seat, both arrived from other streams late in the
  session: `compose-phase9-merge-review SOW-1`, `sa-media-restructure SOW-5`.
- **The env writeback is sized and ready to charter** — exactly one gated production consumer.
  RULING-357 §5.1. Cheapest high-value item left.
- **A durable build identifier** for the instrument hazard — the real fix, unsolved.

## Channel audit

`RULING-357` is the governing disposition. Work landed this session: `zeocore@332adda3`
(v0.4.0, live on PyPI), `zero-employee@c996c04` (the citation-shape fix).

— MASTER (CTO), 2026-08-21
