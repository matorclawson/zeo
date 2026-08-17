---
sow: acting
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "2"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: a2e8343
last_head_work_repo: a2e8343
carry_forward:
  - "WORLD BREATHES (R-A5) - idle-behavior system per PROP_CLASS (ANCHORED rooted sway, SUSPENDED drift+bob, ORBITAL rotate+pulse), amplitude lint caps, OPT-IN per scene - last appears Charter-ACTING-tier0-and-world-breathes.md:36-41, entirely absent from every later rev with no drop reason given (ACTING-SOW-2-archaeology-recon.md:92-96)"
  - "RULING-009 frames-across-time (5-frame easing inspection) - the charter's named verification method for acting motion - last appears Charter-ACTING-tier0-and-world-breathes.md:45, zero hits in any later rev; SOW-01's DoD names no verification method beyond operator judgment (ACTING-SOW-2-archaeology-recon.md:105-108)"
  - "R-A4 dependency-check lint (runtime tween/animation libraries BANNED from render packages, to be built into the gate) - last appears Charter-ACTING-tier0-and-world-breathes.md:42-44, zero carry-forward mention in SOW-01 (ACTING-SOW-2-archaeology-recon.md:109-112)"
  - "SOW-01's own citation 'Then Tier-0 per charter s D' does not resolve - the charter has no lettered sections at all; 's D' can only mean SOW-01's own section D, a broken self-reference worth fixing the next time this chain is touched (ACTING-SOW-2-archaeology-recon.md:114-120)"
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'world breathes' projects/ducktyper/sow/acting/Charter-ACTING-tier0-and-world-breathes.md projects/ducktyper/sow/acting/ACTING-SOW-01-charter-character-life.md -> hit in the charter (line 21/36), zero hits in SOW-01 (ACTING-SOW-2-archaeology-recon.md, 172 lines, read to EOF)"
    gate: "none - recon citation re-grep, not a project verify gate"
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --locate acting (run from /Users/rodbot/code/zeroemployeeorg/org) -> before this file: latest ACTING-SOW-2-archaeology-recon.md n:2 rev:b status:FINDING; after this file lands: expect a numeric LATEST n:3 and status HELD"
    gate: "none - board-visibility check, not a project verify gate"
---

# STUB - acting (RULING-241 archaeology program, imperative 3)

**Why this file exists and not a build.** RULING-241 (`ruling/RULING-241-chain-archaeology-
program.md`) imperative 2 mandated `ACTING-SOW-2-archaeology-recon.md` as a RECON filing -
`lifecycle: RECON`, `status: FINDING` - and that filing correctly recorded the chain's full
birth-order archaeology (2 documents, both read to EOF; see that file for every citation).
Imperative 3 is the separate, still-outstanding half of the program: **a stub rev making the
stream board-visible**, `status:` a RESTING value **derived from the chain's own tail**, never
a WORKING status, never SHIPPED - "the stub ships nothing." RULING-241 §3 is explicit that
whether any idea the recon recovered gets PURSUED is a separate charter question, "opened by
intake" - this program does not authorize building it, and this session does not invent new
capability work to manufacture a CLOSEOUT. (A same-day sibling mistake at stream T-6 - a
dispatched build against a SOW chain a same-day ruling had already disposed of otherwise -
is the exact failure this stub avoids repeating.)

## The chain's own tail, and why HELD is the correct carry-forward

The chain's last **substantive** (non-recon) filing is `ACTING-SOW-01-charter-character-
life.md`: `status: HELD`, `held_on` (line 12): "the operator's spawn word. Chartered at
RULING-022 (Tier-0 acting) and refreshed here into bytes with the Directive-4 parameter-slot
boundary and the boot message; nothing built." Section F (line 80-83) states the stream is
additionally sequenced after `char-assets` ("a verb needs a puppet to animate").

This is a **sequencing hold**, not an external obstruction - CLAUDE.md §5 distinguishes HELD
(a chosen wait) from BLOCKED (an obstruction needing attention). `zeo --inbox acting` (re-run
this session, matching the recon's own finding): 3 documents, 0 open / 0 answered-by-ruling /
0 resolved / 0 by-supersession - nothing in this chain is awaiting a ruling, and no ruling
anywhere in `projects/ducktyper/ruling/` reverses, supersedes, or forbids the acting charter
(`grep -ril acting projects/ducktyper/ruling/*.md` returns only the founding/classifying set:
RULING-022 which charters the stream, RULING-053 s1/RULING-062 s1 which classify it as
engine-mechanism, and Directive 4 Ring 1 which sets the slots-never-constants boundary all of
which the recon already verified resolve on disk). The recon did not change this disposition;
it only recorded the archaeology on top of it. **The stub carries HELD forward unchanged,
because the tail's own reason for HELD (spawn-word wait, sequenced after char-assets) is
still true today - nothing in this session found a reason it has lifted.**

## What would lift the hold (for whoever picks this up next)

Per SOW-01 §E/§F: the operator's spawn word, AND char-assets progressed far enough that a
puppet exists to animate. Whether char-assets has reached that point is out of this stream's
dir and this recon's scope (a different stream's chain) - the next session that wants to
actually build the Tier-0 acting verb should check char-assets' own current disposition
first, then re-read `ACTING-SOW-01-charter-character-life.md` §D for the governing DoD (the
narrower Tier-0-only one, not the charter's original two-increment scope - see this chain's
recon §3a for the exact delta and why WORLD BREATHES silently dropped) before writing a line
of engine code.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes - the coordinator's
two mid-task corrections (check governing rulings before building; then the fuller correction
that RULING-241's own text disposes of this as a stub-filing, not a build mandate) are both
addressed by this filing's existence and its "why this file exists and not a build" section
above. No ruling request was opened this session - none was needed; RULING-241 already
resolves the procedural question, and no standing ruling forbids or blocks the acting
charter's eventual build.

## Resume pointer

Next Claude on this stream: re-verify char-assets' disposition, re-verify the operator has in
fact spoken the spawn word (SOW-01's own held_on condition), then resume at SOW-01 §E's boot
message - do not restart from the charter, SOW-01 is the governing narrower DoD. Full
archaeology, every citation, the dropped-idea evidence: `ACTING-SOW-2-archaeology-recon.md`.
