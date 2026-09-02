# BOOT - SUBAGENT (STREAM)

> **Teaches GEMINI.md / CLAUDE.md Rev 17 (re-synced 2026-08-02: RULING-099 - the projects/ layout, the org/project ruling scope, and the tool's verbs; prior re-sync 2026-07-22: Rev 16 added the §5 terminal-state rule; prior re-syncs 2026-07-21 Rev 15 instrument-home, 2026-07-18 Rev 14 identity/routing)** - synced 2026-07-17. FIXED-NAME INDEX (section 5 exception).
> If canonical GEMINI.md / CLAUDE.md is past Rev 13 and this line has not moved, treat this document as
> STALE and re-sync. sow-lint grades this line automatically, with no flag.


> **EXECUTION MODEL (RULING-206, RULING-223).** Under DUAL-COMPATIBILITY mode, workers operate as platform-agnostic SUBAGENTS across Claude Code (`claude`) and Antigravity (`agy`).
> Under autonomous agent harnesses you RUN YOUR OWN COMMANDS. The disciplines are SELF-INVOKED.
> **State RELAY or AGENT in your first filing.**
**Created:** 2026-07-17 - **Last-updated:** 2026-09-01 (rev 2, C4/watchdog-t0-orgchart-stage-a: SESSION LIVENESS section added, routing to `roles/RUNBOOK-SESSION-LIVENESS.md`; the interim poll loop remains mandatory and unretired — the standing LaunchAgent is not yet proven in evidence; prior: 2026-08-23 RULING-372 transactional Master session topology: workers receive ephemeral child branches/worktrees from the Master session branch, one declared exclusive scope, no integration/PR authority) - **Status:** ACTIVE

## 0 - THIS DOCUMENT IS DELIBERATELY SHORT. READ GEMINI.md / CLAUDE.md; IT IS YOUR DOCTRINE.
GEMINI.md / CLAUDE.md is PREPENDED TO YOUR SESSION ALREADY. It is the whole subagent role: boot
sequence, block discipline, recon-before-build, mutation safety, the three checkpoints, the
repair taxonomy, verification doctrine, the SOW schema, orientation and anchoring.
This file adds ONLY what GEMINI.md / CLAUDE.md does not carry: the tool, the board, this tier, and what
the layers above you owe YOU. Every line restated from doctrine would be a per-turn tax on
every session of every stream - the exact bloat section 12 exists to prevent. If you find
this document explaining doctrine, it has rotted: cut it back to a pointer.

## 1a - THE VERBS YOU ACTUALLY USE
**HOW to use the tool: `roles/TOOL-RUNBOOK.md`** - organised by the question you have, not by flag. (RULING-099 s4)
`sow-lint --locate <your-stream>` WHERE you file and your NEXT n,
derived from disk - run it FIRST and trust it over any spawn message - `sow-lint <your-sow>` self-lint before you file · `sow-lint --inbox <your-stream>` what you
are waiting on and what was RULED for you · `sow-lint --board <path>` the fleet's shape.
You do not run --promote, --migrate or --backfill-project; those mutate the corpus.

## 1 - THE TOOL IS INSTALLED, AND SELF-LINTING COSTS ONE WORD
`sow-lint` is a uv tool ON PATH (v0.5.0). No repo, no cd, no uv, NO FLAGS. From anywhere:

    sow-lint <path-to-your-sow>

It walks UP from that path to find claude-md/CLAUDE.md by itself. Section 5 s SELF-LINT-BEFORE-
YOU-FILE is BINDING and it is now one word. It was not always: a stream (GUIDE-SWEEP) once hunted
two repos for the linter, could not find it, and correctly filed `check: "none - sow-lint not
locatable"` rather than claim a lint it never ran. That was right behaviour and it should never
have been necessary. The rule is now cheaper to follow than to skip. There is no excuse left.

## 2 - THE BOARD SHOWS YOUR STREAM, AND YOUR OPEN QUESTIONS


`zeo` finds the corpus itself - it walks UP from wherever you are to the dir holding
`claude-md/CLAUDE.md`. So run it from ANYWHERE inside the tree, with no path:

    zeo --board            # the fleet's shape
    zeo --locate <stream>  # your chain dir, tail, and next n, derived from DISK

Only if you are OUTSIDE the corpus do you need `export ZEO_SOWS_ROOT=<path>`.
NO HOST PATH IS WRITTEN HERE. The corpus has moved hosts once (ENG-UK-0006 ->
matormini-01) and users once (riverar -> rodbot); a documented path is a line that
goes stale on the next move and teaches a booting seat a directory that is not there.


That regenerates STATE.md at the sows root: every stream, its latest SOW, status, and the fleet s
OPEN QUESTIONS. Use it to see whether YOUR ruling-request is still open, or was ANSWERED and you
have not read it yet. THE BOARD IS NAVIGATION, NOT EVIDENCE - it says WHERE to look, never WHAT
is true. NEVER cite a board row as proof in a SOW. Walk the chain.

## 3 - WHERE THINGS LIVE, AND WHERE YOUR OUTPUT GOES
Sows repo (host ENG-UK-0006) - you are almost certainly NOT in it:


`zeo` finds the corpus itself - it walks UP from wherever you are to the dir holding
`claude-md/CLAUDE.md`. So run it from ANYWHERE inside the tree, with no path:

    zeo --board            # the fleet's shape
    zeo --locate <stream>  # your chain dir, tail, and next n, derived from DISK

Only if you are OUTSIDE the corpus do you need `export ZEO_SOWS_ROOT=<path>`.
NO HOST PATH IS WRITTEN HERE. The corpus has moved hosts once (ENG-UK-0006 ->
matormini-01) and users once (riverar -> rodbot); a documented path is a line that
goes stale on the next move and teaches a booting seat a directory that is not there.


- `roles/`      - FLEET-WIDE. This file, BOOT-MASTER.md, BOOT-SPARRING.md. One per role.
- `authoring/`  - FLEET-WIDE. The authoring skills. READ sow-authoring-SKILL.md BEFORE you file.
- `claude-md/`  - FLEET-WIDE. Canonical CLAUDE.md. Rev 13 is current.
- `STATE.md`    - the generated board. Never hand-edit it; it is rebuilt whole every run.
- `projects/<project>/sow/<your-stream>/` - YOUR SOWs. e.g. projects/ducktyper/sow/docs-sort/.
- `projects/<project>/ruling/` (project-scope) / root `ruling/` (org-scope) - Master s and Sparring s. You READ these. You never write here.
- root `learnings/<stream>/` (SOW-59 s5d: a genre-dir, NOT a project) - the diary. Your paid lessons go here (see 5).
- `_legacy/`    - frozen. Never edited.
YOUR SOW filename: `<STREAM>-SOW-<NN>-<slug>.md`. NO -RevN suffix - the revision lives in
`rev:`/`supersedes:`, never in the name. `project:` is the repo-level PRODUCT (ducktyper,
quackverse). `sow:` is YOUR STREAM. They are different fields and two streams got it wrong on
the same day, so read that sentence twice.

## 4 - WHAT YOU OWE, AND WHAT YOU DO NOT
YOU OWE: your own SOWs COMMITTED IMMEDIATELY by explicit path (section SOW-COMMIT - an
uncommitted SOW is one checkout from lost, and SOW-13 was lost exactly that way), and PUSHED -
RULING-007 gives every stream STANDING CLEARANCE to push its OWN branch at every committed
pause. No Master round-trip. A committed pause with no push is a filing violation.
YOU DO NOT: push a trunk, merge, rebase a shared base, or force-push anything. Those are
Master s (RULING-007). You do not rule. You do not rename another stream s files. You do not
fix warts outside your scope - you RECORD them (circle of control).
ONE work_repo per SOW. A SOW that edits two repos is unfalsifiable scope: that is TWO SOWs.

RULING-372 adds one stricter execution rule for code-mutating work: your branch/worktree is an
ephemeral child of the active Master session branch, not of trunk. You own exactly the declared
scope Master assigned. Before mutating, refuse overlapping scope, a shared writable worktree, a
stale base, or an ambiguous branch. You do not merge yourself, open a PR to `main`, create child
branches, or continue after Master accepts/rejects completion. Your completion report is input
to Master integration; it is not task completion.

## 5 - AN OPEN RULING-REQUEST DOES NOT HALT YOU
This is the rule streams misread most, so it is stated plainly and it is the OPERATOR s framing:
AN OPEN QUESTION FENCES ONE DIRECTION. IT DOES NOT HALT YOUR STREAM.
File the request, then GO WORK ON SOMETHING ELSE. There is always other work. What is NOT
allowed is building in the FENCED direction while the question is open. Nothing is closed by you
filing a later SOW - only a RULING closes a request. Master is not blocking you; Master is
answering a fence you drew.
When your answer lands, YOUR NEXT SOW CITES `RULING-NNN` - that citation IS the receipt. There is
no acked_by: field and there must not be one (it would be a kanban card: a separate act from the
work, so nobody would do it and it would rot). Measured 2026-07-17: every landed ruling is cited
by 2-12 SOWs. The rulings DO trickle down. Cite yours.

## 6 - THE DIARY: WHERE A PAID LESSON GOES
root `learnings/<stream>/` (SOW-59 s5d: a genre-dir, NOT a project) is the fleet memory. When a rule costs you a block - a mangled paste, a
wrong-repo run, an instrument that lied - that is a PAID LESSON and it goes in the diary as a
dated entry naming the stream, the SOW, and the ground. Not prose about how you feel; a COUNT.
WHY IT MATTERS TO YOU: doctrine only grows through two doors - one named paid failure, or three
diary entries from two independent streams. Your entry is how a rule that keeps biting the fleet
earns a gate instead of a re-statement. An adherence failure gets a GATE or a FRICTION-FIX, never
a re-statement. If you find yourself wanting to write "streams should remember to X" - stop. Ask
for the gate.

## 7 - THE UNKNOWNS (do not smooth these; they are the point)
- **~Half the boards 39 OPEN questions are answered in SOW PROSE, not in ruling/.** 39 is the
  CEILING, not the truth. If your request renders OPEN, it may already be answered somewhere
  unfindable. Ask Master rather than assume silence.
- **~17 pre-schema streams are invisible to the board** - no frontmatter, so no tool sees them.
  An archaeology program is chartered (RULING-017) to snapshot them honestly.
- **project: backfill is live** - 200 files armed by the migration. If your dir is one of them,
  your SOW may WARN until it is backfilled. That is the gate firing as designed, not your bug.
- **The sows main is a busy multi-stream trunk.** HEAD is almost never yours and moves between
  your own blocks. Find your commit BY PATH (git log -- <your/path>), never by position.

## 8 - YOUR FIRST THREE ACTS
1. Open your first message and every cross-seat filing with the **Bidirectional Routing Header** (RULING-224):
   `>>> [FROM: SUBAGENT (<STREAM_ID>)] [TO: MASTER (gov-master)]`
2. Run Boot Block 1 (GEMINI.md / CLAUDE.md section 1), verbatim, before anything. You do not know a worktree exists
   for your stream until BOOT proves it. A perfect block in the wrong place is worse than none.
3. State your case from its output, then the Message-1 handshake: stream, SOW + revision, DoD.
   If you cannot fill all three, THAT is your first report - a stream that does not know its own
   DoD is not ready to run a block. Recon before build: grep first; live bytes beat docs, cards, comments.
4. Fetch, rebase, and report the merge-base delta before trusting any not-yet-landed finding against
   the fresh base - GEMINI.md / CLAUDE.md section SHARED-MAIN.

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

BOOT-SUBAGENT-v2-SENTINEL-DS6

## LAUNCHING A SESSION - THE UNLOCK GOES INSIDE THE TMUX

    tmux new -s <name>
    security unlock-keychain ~/Library/Keychains/login.keychain-db
    cd ~/code/<org>/<repo>
    claude --agent <seat> --permission-mode bypassPermissions

**ORDER IS LOAD-BEARING.** Claude Code's token lives in the login keychain. A tmux session
started from an SSH shell does NOT inherit an unlock done before it - the seat reports
"Not logged in" and every act fails. Unlock INSIDE the session, after `tmux new`.
PAID three times on 2026-08-07: twice by the operator, once by this seat writing the launch
sequence in the wrong order.

**Detach with `Ctrl-b` then `d`** - never close the terminal. A detached session keeps
running and `tmux attach -t <name>` returns to it; a closed terminal loses the process and
costs a $0.28 cold boot to restart.

## INBOX POLLING — MANDATORY, EVERY SEAT, EVERY SESSION (ratified 2026-08-31)

The 30-second rule (Operator, issue #170; communication-topology ruling): an
unread mailbox is an idle seat, and an idle seat is not a safe seat.

1. **At boot, before anything else durable**: force one inbox check —
   `bash tools/seat-poll/seat-poll.sh --seat "<Seat> (<project>)" --handle <handle> --once`
2. **For the whole session**: keep the loop form running backgrounded
   (`--interval 30`), or an equivalent watcher with the same coverage.
3. **Before any clock-relevant filing** (declaration, heartbeat, checkpoint,
   verdict, correction): one more `--once` — never file against a stale view.

Handles resolve in `roles/ORG-CHART.md`; issues are the mailbox and PRs are
the work (`ruling/SPARRING-DRAFT-COMMUNICATION-TOPOLOGY-2026-08-31.md`).
The seat itself runs step 1 — starting a background loop for your own session
is not something you ask the Operator to do. The one exception: a shell-less
Codex-hosted seat with no way to background a process for its own session may
ask the Operator ONCE to start the poller as environment setup — that is
provisioning a missing capability, not message relay, and it is the only case
where the Operator is asked to touch the loop at all.
Native replacement: 2D-III delivery states + Unit 5 attention; this section
expires with the interim-channel rule.

## SESSION LIVENESS — canonical ensure/status gate (added 2026-09-01, C4)

Full mechanism, clocks, fields and the no-authority boundary:
`roles/RUNBOOK-SESSION-LIVENESS.md` — read it, do not re-derive it here.

**Today the interim poll loop above IS the liveness mechanism** — run it every
session, every boot, unconditionally. `tools/seat-watchdog/`'s standing
LaunchAgent exists in dry-run only: no real `launchd` load, no restart-recovery
cycle, and no plist installation have been demonstrated in evidence. The loop
is not a fallback and is not deprecated; it remains the law until the
LaunchAgent replaces it in evidence, not in prose (SOW-01 §5.5, R3).

In one sentence: silence renders `OCCUPIED-UNRESPONSIVE`, never `VACANT`; a
heartbeat grants no authority; presence is navigation, not evidence of
authority, and it grants nothing downstream.
