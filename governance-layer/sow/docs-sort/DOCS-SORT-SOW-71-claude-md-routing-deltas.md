---
sow: docs-sort
project: governance-layer
rev: 71
n: 71
schema_rev: 13
created: 2026-07-17
updated: 2026-07-17
supersedes: 70
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 9bfe36d
last_head_work_repo: 9bfe36d
issue_first: true
resolved_by: "ruling: RULING-020"
ledger:
  - claim: learnings-skill-shipped-third-genre-now-gated
    state: SHIPPED
    commit: 9bfe36d
    check: "sow-lint <any-sow> NO flag -> GOVERNANCE block prints SIX docs current at Rev 13: three authoring skills (sow, ruling, learnings) + three boot docs (master, sparring, little-claude). learnings was the one governance genre with genre: learnings -> SKIP and no currency grade; harvested from the ruled README (SOW-54/57/58) into authoring/, README reduced to a pointer. Verified: count == 6."
  - claim: three-CLAUDE-md-deltas-proposed-not-applied
    state: FINDING
    commit: 9bfe36d
    check: "grep of canonical claude-md/CLAUDE.md (DS5-RECON-211/212) confirms all three are ABSENT: (1) no line states the stream is named for its task and little-Claude is the tier not the name - yet every stream in the corpus is task-named (docs-sort, speechbubble, arch-sep, sfx-vault); (2) no mention of roles/ or which boot doc a reader owns; (3) no routing table role->boot, genre->skill. A booting Claude reconstructs all three. This SOW PROPOSES the delta; it does not touch canonical - a CLAUDE.md fold is Master s ruling + Sparring s zero-growth co-sign (s12), never a stream s edit."
---

# DOCS-SORT SOW-71 - RULING-REQUEST: three CLAUDE.md deltas (identity, roles pointer, routing)

The learnings skill shipped (ledger 1, SHIPPED). This SOW ASKS Master to fold three small deltas
into canonical CLAUDE.md; it does not touch canonical. Each carries its paid failure so it clears
the s12 bar. All three are POINTERS, not restatements - the point is to name what exists, not to
copy it. Proposed prose below is verbatim-liftable if ruled yes. Author: DOCS-SORT-5.

## DELTA 1 - THE IDENTITY LINE (paid: the naming convention every stream follows is stated nowhere)
PROBLEM: every stream in the corpus is named for its TASK - docs-sort, speechbubble, arch-sep,
sfx-vault - and we address them that way. But no doc says so. A Claude is never told "you are
<task> Claude"; it could introduce itself as "Little Claude" and be wrong about its own identity.
PROPOSED, into s1 the Message-1 handshake (one line):
    > You are <TASK> Claude - named for your stream (docs-sort, speechbubble, sfx-vault, ...).
    > "Little Claude" is your TIER (the executing layer), never your name. State your stream id.
Also one line into roles/BOOT-LITTLE-CLAUDE.md s0. Cost: ~2 lines. Door: LOUD (a booting Master
this session had to be told; the convention was invisible to it).

## DELTA 2 - THE ROLES POINTER (paid: a Master burned two blocks not knowing roles/ existed)
PROBLEM: roles/ is a live gated tier (SOW-70) but CLAUDE.md never mentions it. A reader does not
learn that a boot doc for its role exists, or that it should read it first.
PROPOSED, into s0 or s1 (two lines):
    > roles/ (fleet-wide, beside authoring/ and claude-md/) holds one boot doc per role:
    > BOOT-MASTER, BOOT-SPARRING, BOOT-LITTLE-CLAUDE. Read the one for YOUR role first - it is yours.
Cost: ~2 lines. Door: LOUD (the 2026-07-17 Master boot, two blocks spent).

## DELTA 3 - THE ROUTING TABLE (paid: a booting Claude reconstructs role->doc and genre->skill)
PROBLEM: the skills and boots exist as a SET, but nothing says WHEN each fires. A Claude filing a
ruling has to know ruling-authoring-SKILL exists; a Sparring booting has to find BOOT-SPARRING.
There is no single table. PROPOSED, a short block (pointers only, s5 or a new s5a):
    > WHO YOU ARE -> READ FIRST:  Master -> roles/BOOT-MASTER.md . Sparring -> roles/BOOT-SPARRING.md .
    >   stream -> roles/BOOT-LITTLE-CLAUDE.md (+ this CLAUDE.md, your doctrine).
    > WHAT YOU FILE -> READ FIRST:  a SOW -> authoring/sow-authoring-SKILL.md . a RULING ->
    >   authoring/ruling-authoring-SKILL.md . a diary entry -> authoring/learnings-authoring-SKILL.md.
    > All are graded current by sow-lint with no flag; a STALE one is a visible signal.
Cost: ~6 lines. Door: LOUD (every role boot this session needed this map and none had it).

## WHY THIS IS A RULING-REQUEST, NOT AN EDIT
CLAUDE.md is prepended to every session of every Claude - its length is a per-turn tax on the
whole fleet (s12). A fold enters through a NAMED PAID FAILURE (the loud door) or the Sparring
zero-growth bar, and it is Master s ruling to make. A stream editing canonical directly is exactly
the autonomy this org does not grant. I harvested the boot docs rather than inventing them for the
same reason: the doc that governs everyone is the one where a stream least gets to self-authorize.
Total proposed growth: ~10 lines, all pointers, each mechanically enabling later compression (once
the routing is known, scattered skill-mentions in s5/s14 can shrink to reference it).

## THE FORK FOR MASTER
Fold all three (they share one paid incident - this session s role bootstrap), fold a subset, or
REINFORCE-none if you judge the boot docs already carry it. My lean: all three, because the paid
failure is real and named, and because a routing table is the one thing that makes the roles/ tier
and the authoring/ skills DISCOVERABLE rather than merely present. Sparring s zero-growth co-sign
governs the growth; I state the cost honestly at ~10 pointer-lines.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-71 (RULING-REQUESTED / ESCALATION). learnings-authoring-SKILL SHIPPED (9bfe36d); six
governance docs now gated. Three CLAUDE.md deltas PROPOSED, not applied - identity line, roles
pointer, routing table, ~10 pointer-lines total, each paid failure named, verbatim-liftable prose
in the body. AWAITING Master s fold ruling + Sparring s zero-growth co-sign. Not mine to apply.
NEXT (chartered, RULING-017, unchanged): 200-file project: backfill FIRST; lineage splitter as a
named script; sow-lint --archive; then the requested_by WARN (SOW-68 D.1). WITH MASTER/SPARRING:
this fold; co-sign frontmatter; the org-scope home for ruling/.
Chain 30->71 contiguous, dated, every rev self-linted.

DS5-SOW-71-CLAUDE-MD-DELTAS-FILE-83
