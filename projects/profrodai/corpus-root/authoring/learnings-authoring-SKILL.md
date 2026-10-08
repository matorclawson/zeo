---
name: learnings-authoring
description: "Use this skill whenever you file a diary entry in learnings/<stream>/ - the little Claude paid-lesson diary. Triggers: a rule cost you a block (a mangled paste, a wrong-repo run, an instrument that lied), a closeout that banks what the session taught, or a doctrine-candidate you want counted toward a future fold. Do NOT use for SOWs (sow-authoring-SKILL.md - they carry a ledger and claims), rulings (ruling-authoring-SKILL.md - they bind), or charters (they assign). A learnings entry TEACHES and binds nothing."
---
<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document is RE-DERIVED, not authored and not hand-copied, from the UPSTREAM corpus
sovereignagents/org: upstream bytes + a fixed transform list (pr-resync). Re-running the
derivation yields the same bytes, so this copy cannot drift by hand.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001, and a
    cross-corpus citation is written `<org-repo>@<path>` (profrodai/RULING-013).
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...) are
    UPSTREAM records. They do not exist here.
 3. Local worktree paths, the sow_repo/corpus example values, and the layout references
    are rewritten by the transform. Everything else is verbatim upstream.
DIVERGENCE (profrodai/RULING-002): project trees live under `projects/<project>/` - NOT at
the repo root as the upstream corpus still does.
RE-SYNC DUTY (profrodai/RULING-001 §6): when upstream doctrine moves, re-run the derivation
in ONE commit. UPSTREAM-SHA below is the check - hash the upstream file; a mismatch means
the re-sync is due.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-08-01
UPSTREAM-SHA: 7b8720fcec92d27a11c73aa1a5294b0a82346edf562719691ff6ca5e4003cc98
═══ END INHERITED BANNER ═══ -->



# Authoring a learnings/ diary entry

> **Teaches CLAUDE.md Rev 17 (re-synced 2026-08-02: RULING-099 - the projects/ layout, the org/project ruling scope, and the tool's verbs; prior re-sync 2026-07-22: Rev 16 added the §5 terminal-state rule; prior re-syncs 2026-07-21 Rev 15 instrument-home, 2026-07-18 Rev 14 identity/routing) + RULING-004 (the diary disposition, SOW-54/57/58)** - synced
> 2026-07-17. If canonical is past Rev 13 or RULING-004 is superseded and this line has not
> moved, treat this skill as STALE and re-sync. HARVESTED from the live learnings/README.md
> (ruled 2026-07-14) - where this skill and that README disagree, the README wins; report it.

## What a learnings entry IS (and the three genres it is NOT)
The craft you learned that is NOT already doctrine. It COLLECTS candidates and PROMOTES nothing
on its own - that is what makes it safe: an entry here is not a CLAUDE.md addition. Cross-
reference the sibling genres, never duplicate them:

| genre | job | binds | home |
|---|---|---|---|
| **SOW** | RECORDS work-state, carries a ledger of claims | nothing | `projects/<p>/sow/<stream>/` |
| **RULING** | BINDS a decision | the fleet | `ruling/` (org) · `projects/<p>/ruling/` (project) |
| **CHARTER** | ASSIGNS work, opens a stream | top-down | `projects/<p>/sow/<stream>/` |
| **LEARNINGS** | **TEACHES** craft, carries no claim | **nothing** | `learnings/<stream>/` |

A learnings entry has NO ledger (that is a SOW) and BINDS no one (that is a ruling). If your entry
is making a claim that needs a check, it is a SOW. If it is trying to bind another stream, it is a
ruling-request. Keep it to craft.

## The entry (5 lines of content max, ALL fields required)
Append to `learnings/<your-stream>/<date>-<stream>.md`. That is the whole ritual - one append,
the same cost as saying it in chat. If filing ever costs MORE than typing it in chat, the diary
has failed its friction-parity design requirement (SOW-58 s3b) - say so, do not just skip it.

```yaml
- date: 2026-07-14
  stream: docs-sort
  sow-ref: SOW-53          # or a block-id, or a commit - SOMETHING addressable
  kind: craft              # craft | gotcha | doctrine-candidate  (no taxonomy beyond these three)
  genre: learnings
  lesson: >                # 3 sentences MAX
    Prefer a LOCAL invariant over a GRAPH-integrity invariant when the graph
    has legitimate gaps.
  ground: >                # the incident that taught it - REQUIRED, the field that matters
    SOW-53 chose keying on distinct rev over walking the supersedes chain because
    hud-recovery s intentional rev-b gap would trip a strict walk.
```

**`ground` is the load-bearing field.** An ungrounded lesson is an opinion the distiller cannot
count. Cite a block-id, a file:line, a commit, or one line of what actually happened. A lesson
without its incident is exactly the assertion-without-a-check that the SOW keystone bans one genre
over - the same disease, the diary layer.

## WHY YOUR ENTRY MATTERS: THE TWO DOORS (A.6, binding)
CLAUDE.md admits new doctrine through EXACTLY TWO doors, and this is why a diary entry is worth
the one append:
1. **THE LOUD DOOR** - one paid failure named in a revision header (CLAUDE.md s12). A single
   sharp incident can justify a fold on its own.
2. **THE RECURRENCE DOOR** - a distiller-produced candidate whose lesson appears in 3+ entries
   from 2+ DISTINCT streams, each ground intact. Your entry is one of those three.
**THE DIARY IS NEVER ITSELF A DOOR.** Nothing flows learnings/ -> CLAUDE.md without the distiller
AND one of the two doors. So an entry cannot bloat the fleet-wide doc by existing - it can only
become EVIDENCE that a rule keeps biting, which is what earns that rule a gate instead of a
re-statement. If you catch yourself wanting to write "streams should remember to X", stop: that
is a re-statement. File the incident as ground and let recurrence ask for the GATE.

## PROMOTION PREFERS A MECHANISM, NOT A PARAGRAPH
When a lesson does earn a fold, the fold is a GATE where possible, not new prose (CLAUDE.md s12,
mechanize-then-compress). An adherence failure gets a GATE or a FRICTION-FIX, never a re-statement
(SOW-58 s3, standing principle). Scolding is not on the ladder. The truncation guard became a
safe-write wrapper; the worktree ritual became a make target; this is the shape promotion takes.

## LAYOUT (and the one thing that does NOT move)
`learnings/<stream>/<date>-<stream>.md` - flat, mirroring flat `projects/<p>/sow/<stream>/`.
`learnings/_validation.md` - recurrence COUNTS for rules ALREADY in CLAUDE.md; validation is
recorded as counts, never as longer prose (a heavily-validated rule is the safest to compress
once mechanized - the counts are tomorrow s shrink evidence).
**learnings/ is a GENRE-dir, NOT a project (SOW-59 s5d, ruled).** It does NOT migrate under a
`<project>/` at the repo restructure - a lesson is fleet memory, not one product s record. This
skill lives in `authoring/` (fleet-wide) precisely because it teaches a fleet-wide genre; do not
read its placement as license to move the diary DATA.

## THE CLOSEOUT SELF-AUDIT (mandatory line, SOW-58 s3a)
Every handoff/closeout carries the line:
    Channel audit: all decisions/ruling-requests this session are filed in the SOW chain:
    yes / <list exceptions>
Chat is lower-friction mid-flow; that is WHY the rule gets violated. The audit makes the miss
lint-visible at the moment it is cheapest to fix. A diary entry is not a SOW - but the session
that produced it still owes this line in its closeout.

## Before you file
- **Cheap or worthless.** 5 content lines max. A stream that learned nothing worth banking writes
  nothing - the diary is optional, never a tax, and its value is in the AGGREGATE over sessions.
- **ground is present and addressable** - a block-id, file:line, or commit. No ground, no entry.
- **kind is one of the three** - craft | gotcha | doctrine-candidate. No taxonomy beyond them;
  clustering is the distiller s read-time job, not yours at write-time.
- **It is an APPEND** to your stream s dated file (CLAUDE.md s5, append-only). One file per
  session-entry, uniquely named, never a rewrite.
- **genre: learnings is present.** The discriminator SKIPs it from SOW/ruling grading - but a
  future currency check grades THIS SKILL, so keep the Rev header above current.

LEARNINGS-AUTHORING-SKILL-v1 - harvested from learnings/README.md (ruled SOW-54/57/58) by DOCS-SORT-5, 2026-07-17
