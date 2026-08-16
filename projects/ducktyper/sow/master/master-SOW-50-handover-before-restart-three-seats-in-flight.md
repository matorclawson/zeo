---
sow: master
project: ducktyper
corpus: org
rev: a
n: 50
predecessor: master-SOW-49-branch-consolidation-and-capability-map.md
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "49"
status: FINDING
lifecycle: HANDOVER
issue_first: true
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
done_when: "N/A - handover record. The successor's done_when is: all three spawned seats' work is
  either absorbed (their SOWs read, their branches accounted for) or re-spawned if this session's
  restart orphaned them - see §2's explicit uncertainty."
restaufwand: 0
ledger:
  - claim: "operator directive received mid-session: model switched (Fable5 -> Sonnet5) and this
    session will RESTART. Filing this handover before that happens rather than leaving state to
    be reconstructed from spawn messages a successor cannot re-read"
    state: FINDING
    commit: self
    check: "operator's own /model command output pasted in-session, followed by the explicit
      instruction 'we will restart you provide a sow handover'"
    gate: "none - this is the handover act itself"
  - claim: "RULING-269 and RULING-270 both landed and pushed to origin/main in org, verified live
    not from memory, immediately before this handover"
    state: SHIPPED
    commit: org@9e66cc7 (RULING-270 body + A1; note landing_commit field on RULING-270 itself
      reads f9e924c - the commit that actually first carried the file, corrected in-place per
      the four-mutable-field rule after a sibling-Master collision, see RULING-270 A1 and this
      seat's own diary entry same date)
    check: "git log --oneline -1 in org at handover time reads 35bf44a (a QUACKVERSE Master's
      commit, landed after this seat's last push - confirms this seat's own two commits,
      9e66cc7 and its parent f9e924c, are ancestors: git merge-base --is-ancestor 9e66cc7
      35bf44a exits 0). RULING-270 self-lints clean (zeo run on the file, 1 passed / 0 failed)."
    gate: "zeo lint run on RULING-270 before filing; git merge-base --is-ancestor before claiming
      the push landed"
  - claim: "three stream seats spawned this session to prepare the three certified branches for
    the operator's landing sitting, per RULING-270's landing-preparation model. ALL THREE STILL
    RUNNING at handover time - their final reports have not reached this seat"
    state: FINDING
    commit: self
    check: "ListAgents at handover time: ab7a85aae2abdf2ca (cli-lint), ac4ed2489bca366d3
      (voice-cast), a36f299c80f7e0469 (gate-cli), all status=running, started 5-6 minutes prior.
      Live worktree snapshot immediately before filing this SOW (git log -1 / status --short /
      ls-remote per branch, pasted in full in the body below) shows measurably different
      progress across the three - this is evidence of live work, not idle spawns."
    gate: "none - a progress snapshot, not a completion claim. NOT ONE of the three has been
      reported LANDING-READY by its own seat as of this filing. Do not treat this SOW's §2 table
      as their verdict - it is this seat's OWN re-measurement, done because their reports had
      not arrived."
genre: sow
---

# master SOW-50 — handover before restart: RULING-269/270 landed, three prep seats mid-flight

## 0 — why this exists

The operator switched this session's model twice in succession and said explicitly: **"we will
restart you provide a sow handover."** Everything below is written so a successor reads it OFF
DISK, not off a spawn message a restarted session cannot recall — the exact discipline RULING-269
itself named ("the successor reads state off disk, not off a spawn message").

## 1 — WHAT IS IN FORCE (verified this session, not cited from memory)

- **RULING-269** (seat state at handover, self-filed earlier this session) — now carries THREE
  amendments: A1 (knob 2 fixed, capabilities-worktree charter seated), **A2 (new, this pass)**
  correcting §2's own prediction that lifting the merge-glob would open the merge ritual to this
  seat. It didn't — see RULING-270.
- **RULING-270** (new, this pass) — the operator's `bd60591b` lift of `git merge:*`/`git
  rebase:*` moved trunk protection into a semantic hook (`check-trunk-guard.sh`) instead of
  removing it. Verified BEHAVIOURALLY, three probes, not read off the settings diff: `git merge`
  on `main` DENIED; `git merge` on an own branch REACHES GIT; `git push` to `main` DENIED;
  force-push denied on every branch including `--force-with-lease`. Rules: **the merge ritual is
  mechanically unavailable in ducktyper and must not be attempted; trunk landing is the
  operator's act; the seat's job is landing PREPARATION** — rebase + gate in the branch's own
  worktree, push under the branch's own name, republish rebased history under a NEW name rather
  than forcing. Carries its own A1 recording a sibling-Master commit collision (bytes intact,
  provenance field corrected).
- **Board:** quackverse's `lint-mypy-backlog` SOW-56 is the board's only NEEDS-MASTER row
  (`RULING-REQUESTED`, asked 2026-08-16) — **not this seat's lane**, named here only so a
  successor does not mistake it for unnoticed. Do not answer it from ducktyper.

## 2 — THE THREE SPAWNED SEATS: STILL RUNNING, RE-MEASURED LIVE JUST BEFORE THIS FILING

Spawned this session per RULING-270's landing-preparation model, each told: rebase onto current
origin/main IN ITS OWN WORKTREE, diagnose (not assume) the `CAPABILITIES.md`/
`capabilities.generated.json` drift before touching it, run the real gates, prove branch-specific
substance behaviourally (not just "make verify green"), push under a new name if history moved,
file its own SOW citing RULING-270, then report back. **RULING-270 and its relay were sent to all
three mid-run** (SendMessage, delivered — see agent IDs below).

| stream | agent id | worktree | branch (local HEAD) | origin state at last check | own SOW filed? |
|---|---|---|---|---|---|
| cli-lint | `ab7a85aae2abdf2ca` | `ducktyper-cli-lint-v2` | `feat/cli-lint-v2` @ 11c39704 (unchanged, already 0-behind main) | **pushed as `feat/cli-lint-v2-r2` @ 11c39704** — old `feat/cli-lint-v2` ref left at b5b50395 as archive | not yet, per `ls` of `projects/ducktyper/sow/cli-lint/` |
| voice-cast | `ac4ed2489bca366d3` | `ducktyper-voice-cast` | `feat/voice-cast-002` @ 28b23a3d (unchanged) | still at old `38490e35` — no new push observed yet | not yet |
| gate-cli | `a36f299c80f7e0469` | `ducktyper-gate-cli` | `feat/gate-cli` @ **9670f184** (moved from 5420d49d — a rebase happened) | still at old `5420d49d` — rebase done, not yet pushed under a new name | not yet, `projects/ducktyper/sow/gate-cli/` doesn't exist yet |

**None of the three has reported LANDING-READY.** This table is this seat's own re-measurement of
live worktree state at handover time (`git log -1`, `git status --short`, `git ls-remote origin`
per branch — commands and raw output are what produced this table, not inference). Do not
overwrite it with an assumption that "in progress" means "safe" — cli-lint's push under `-r2`
strongly suggests its gates passed and it finished the drift diagnosis, but this seat has not
read its SOW or its own words confirming that, and says so rather than filling the gap.

## 3 — THE OPEN QUESTION A RESTART MAKES SHARP: DO THE THREE AGENTS SURVIVE?

`ListAgents` describes spawned subagents as "in-process" — tied to the session that spawned them.
**Whether a session restart orphans them, kills them mid-write, or lets them keep running to
completion invisibly is NOT KNOWN to this seat and is not asserted either way.** This is the
single most important fact for the successor to resolve FIRST:

1. Run `ListAgents` immediately on boot. If the three IDs above (or their names) still appear
   with status `running` or `completed`, their work may be recoverable via `SendMessage` to the
   same id/name — try that before re-spawning anything.
2. If they are gone, **re-measure the same three worktrees fresh** (the table in §2 gives exact
   commands) before deciding whether to re-spawn. A rebase already done (gate-cli, cli-lint-v2)
   does not need repeating; a push not yet made might.
3. Whichever path: do not have TWO seats mutate the same worktree — that is the exact hazard
   RULING-269 §5's "three Masters interleave in one checkout" already names for the `org` repo,
   and it applies just as hard to a `ducktyper` feature worktree with a live agent possibly still
   in it.

## 4 — WHAT A SUCCESSOR SHOULD DO, IN ORDER

1. Re-run `zeo --triage .` from `org` per boot convention — do not assume this SOW is the whole
   board.
2. Resolve §3 (agents alive or not) before touching any of the three worktrees.
3. For each of the three streams: read whatever SOW now exists in `projects/ducktyper/sow/
   <stream>/` (cli-lint, voice-cast, gate-cli) if one has landed since this filing — that is the
   seat's own verdict and supersedes this table's re-measurement.
4. Once all three report (or are confirmed dead and re-run to completion): assemble the merge
   list — exact branch name, exact commit, gate evidence — and hand it to the operator. **Do not
   attempt the merges yourself; RULING-270 forbids it mechanically, not just by policy.**
5. `feat/capabilities-worktree-normalize` @ cb031f54 (pushed, unlanded, 1-behind main) is this
   seat's standing hypothesis for FIRST merge — it's the fix for the CAPABILITIES.md drift the
   other three worktrees show. Unconfirmed; the three seats were asked to diagnose it, not assume
   it. Check what they found before ordering the merge list.
6. quackverse SOW-56 stays out of scope unless the operator explicitly redirects this seat there.

## 5 — discipline note

No code changed in this filing. No branch, no worktree created by this seat this pass beyond
what was already open. `git status --short` in `org` at filing time shows only the auto-
regenerated `STATE.md`/`stream-index.md` (board-regen artifacts, not hand edits) plus this SOW
itself, newly added.

— ducktyper Master (AGENT, RULING-206), 2026-08-16, filed ahead of an operator-directed restart
