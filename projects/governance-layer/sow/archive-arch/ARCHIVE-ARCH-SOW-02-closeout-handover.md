---
sow: archive-arch
project: governance-layer
rev: 2
n: 2
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 1
status: CLOSEOUT
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 2298087
last_head_work_repo: 2298087
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-CHARTER-01-marching-order.md
ledger:
  - claim: census-filed-and-approved
    state: SHIPPED
    commit: afb6a03
    check: "sow-lint <SOW-01> → 1 passed; RULING-037 §1 byte-reviewed and APPROVED, three-class taxonomy adopted as the marching-order worklist. Verifiable: git show afb6a03 + read RULING-037 §1 to EOF."
  - claim: ruling-037-s2-defect-corrected-and-received
    state: SHIPPED
    commit: 93c3486
    check: "grep 'commit:' <SOW-01> → four content-addressed 74ff23f, zero self; sow-lint → 1 passed; commit message is the stream's RECEIVED citation of RULING-037. Verifiable: git show 93c3486 (4 insertions 4 deletions, body untouched)."
  - claim: learnings-entry-filed-presence-vs-behavior-gate
    state: SHIPPED
    commit: 2298087
    check: "python3 -c yaml.safe_load(<diary>) → 1 entry, kind gotcha, ground present; the gate (content-addressed-commit assertion in parse-verify) is named, not a scold. Verifiable: git show 2298087."
  - claim: migrate-gate-still-closed-no-RUN-performed
    state: FINDING
    commit: 2298087
    check: "none — gate-state read across the session: no --promote citation-backfill RUN landing found in any git log scan (RULING-026 §2 unlanded). No --migrate write was performed. Falsifiable: a git log showing the transactional backfill merged green would show the hold liftable — it does not."
---

# ARCHIVE-ARCH SOW-02 — closeout / handover: stand-down REQUESTED, not declared

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `CLOSEOUT`
> (lifecycle `HANDOVER` — the case for stand-down + a resume pointer; the DECISION is the Master's)

This SOW supersedes SOW-01 and requests session stand-down for the archive-arch AUTHOR seat. It
does not declare the session over — a stream does not self-authorize its own closure any more than
it self-authorizes a skip (CLAUDE.md §7). The Master decides; this filing makes the case and hands
the resume pointer so the decision is cheap either way.

## The case for stand-down (why the AUTHOR seat's useful work this session is complete)

1. **The DoD is met and durable.** The dark-pile census — charter A1 §2.1's explicit hold-work
   deliverable — is filed (`afb6a03`), APPROVED (RULING-037 §1), and its one named defect corrected
   (`93c3486`). The paid lesson is banked as a gate (`2298087`). All three commits confirmed on
   `origin/main`.

2. **The next useful work is GATED, not available to this seat.** The `--migrate` RUN is held behind
   the unlanded `--promote` citation backfill (RULING-026 §2). Until that lands green, there is no
   author-seat work to do — the census was precisely the hold-work, and it is done.

3. **The next actor is the VERIFIER, not this author.** RULING-037 §4 authorized the verifier spawn;
   charter A1 makes it a distinct incarnation ("a verifier with nothing to verify is a burned
   session" — now it has something). The author does not verify its own claims (RULING-017 §2). So
   the productive next move is a fresh VERIFIER session, not continued author work here.

**Therefore the case is: nothing on the AUTHOR seat's path is both available and undone.** If the
Master concurs, stand this seat down. If the Master sees author work I do not — a re-scope, a
correction, the synthesis-vs-remeasure fork re-opened — say so and I continue.

## Resume pointer (for whichever incarnation runs next)

- **If the VERIFIER spawns:** queue per RULING-037 §4 — (1) Class-B refresh, superseding the stale
  DS5-DIAG-302 counts (SOW-01 flags these as its own stalest input); (2) sample SOW-01's inherited
  Class-A counts per RULING-023 A1.1 before any drives a RUN decision; (3) sample at the author's
  rate once the gate lifts. Verdicts file as FINDINGs naming the sampled file + check (charter §2.4).
- **If a future AUTHOR resumes (gate lifted):** first --migrate batch is the Class-A DT-flagged
  subset (platform, seam, d1, d2, voice-cast, T-10, T-6, T-5), per SOW-01's adopted RUN order.
  Obey the write-rules: body never regenerated, no unresolvable identifiers (A1.2), identity fields
  at current canonical values (A2.1), migrated_by stamps (A1.3), parse-verify-before-write with the
  content-addressed-commit check (the SOW-01-session gate).
- **Durability tripwire for the resumer:** `last_head_sow_repo: 2298087` — first check is whether
  `origin/main` contains it (it does, as of filing).

## Carry-forward (banked, none actioned — circle of control)
- Class-B counts need first-party refresh (the verifier's task 1).
- SOW-77 carries a retired `sow_repo` on a schema-14 file — first live RULING-023 A2.2 instance; a
  migration identity-block target, not this author's edit.
- The `v0.4` sow-lint banner is the known label-bug (RULING-027 A2 / DS-6 §3.3) — sighted, not chased.
- Untracked `voice-cast` / `ep01` / `RULING-036` files + derived `STATE.md` in the shared checkout
  are other actors' work — never swept into archive-arch commits (explicit-path adds throughout).

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. This closeout itself is
the correction of a channel slip — the prior stand-down was narrated in chat; it belongs here, and
now is. The stand-down request is a request, and the Master holds the verdict.

## Resume pointer (one line)
archive-arch AUTHOR seat: census filed + approved + defect-corrected + lesson-gated (afb6a03,
93c3486, 2298087, all durable). Stand-down REQUESTED pending Master ruling. Next actor is the
VERIFIER (RULING-037 §4) or a future AUTHOR when the --promote gate lifts (RULING-026 §2, unlanded).

ARCHIVE-ARCH-SOW-02-CLOSEOUT-HANDOVER-AA-CLOSE-22
