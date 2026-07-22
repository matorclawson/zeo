---
sow: archive-arch
project: governance-layer
rev: 9
n: 9
schema_rev: 14
seat: AUTHOR
created: 2026-07-21
updated: 2026-07-21
supersedes: 8
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: c77110a
last_head_work_repo: c77110a
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-08-migration-sequencing-escalation.md
ledger:
  - claim: sow08-escalation-filed-durable-and-master-answered
    state: FINDING
    commit: c77110a
    check: "git merge-base --is-ancestor c77110a origin/main -> rc=0 (AA-AUTH2-09, confirmed on origin). SOW-08 filed the AUTHOR-seat escalation (gate-closed status, operator priority recorded, migration architecture grounded, two sequencing forks); RULING-042 answered it - D.2 ruled restructure-first, engine stated unbuilt-because-DS-6-unspawned, churn finding disposed into gates. Falsifiable: git fetch then re-run the ancestor check; read RULING-042 to EOF."
  - claim: ruling-042-RECEIVED-this-sow-is-the-receipt
    state: FINDING
    commit: c77110a
    check: "none - RULING-042 s5 names 'the archive-arch AUTHOR's first batch SOW cites it at step (4)' as its receipt; this HANDOVER cites RULING-042 as its governing sequence (body sB, sD) ahead of that batch, completing the 040/041 receipts per 041 A1 and opening the 042 reception. Falsifiable: re-read RULING-042 s5; confirm this SOW cites 042."
  - claim: session-paid-lesson-banked-as-count-not-craft
    state: FINDING
    commit: 28be20d
    check: "git merge-base --is-ancestor 28be20d origin/main -> rc=0 (AA-AUTH2-13). The 2026-07-21 archive-arch diary entry records the git-log grep-present-vs-event gotcha as a 5th sighting of the content-address-presence-not-content rule (s15) - a COUNT validating existing doctrine, not new craft prose (zero-growth bar, learnings skill). Committed under a foreign sweep commit 28be20d, disk==HEAD, durable. Falsifiable: git show 28be20d:governance-layer/learnings/archive-arch/2026-07-21-archive-arch.md."
---
# ARCHIVE-ARCH SOW-09 - HANDOVER: the AUTHOR seat pauses GATED, RULING-042 received, the successor spawn carried inline

> **Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** `HANDOVER` (lifecycle `HANDOVER`)
> **Seat: AUTHOR** (charter A1, second author, session-resume). A session-pause HANDOVER - the seat
> does NOT stand down; the schema-14 RUN remains this seat's chartered work, gated behind the
> RULING-042 s2 sequence. This closes the session state in ONE filed artifact and carries the
> successor spawn inline in the tail (s H) so it cannot be lost in chat or a task dir - the
> BOOT-MASTER s0 failure that voided a prior boot doc, and the channel-discipline the seat owes.

A session HANDOVER, not a seat closeout - distinct from SOW-02/-03 (the prior AUTHOR stand-down).
This supersedes SOW-08 as the chain's current head; it does NOT relitigate it. SOW-08's escalation
stays filed as the record of the ask; RULING-042 answered it; this SOW records the session close and
is the AUTHOR's reception of RULING-042 (its first citation - the receipt RULING-042 s5 names,
brought forward from the step-4 batch SOW to here so the loop closes at the session boundary rather
than waiting on a gate that has not opened).

## A. What this session did (end to end)
Resumed the AUTHOR seat per RULING-040 s1's resume clause. Read the RULING-026 s2 migration gate
content-addressed (never from the spawn's remembered SHA) and found it CLOSED three ways: the log
grep returned only false-positives, RULING-041 s4 states the backfill unlanded, RULING-026 s4 names
it queue-item-1 chartered to GOVERNANCE Master + DS-6. Took the ruled gate-closed branch: filed
SOW-08 (`c77110a`) - the escalation carrying the operator's priority directive (schema-14 migration
+ org/projects/ restructure), the migration architecture grounded at RULING-023's bytes (the
ollama/gemma4 gate-after-generator engine, the write-rules, the transactional discipline), and two
sequencing forks. Self-linted (1 passed), committed by explicit path, durable on origin. Banked one
paid lesson as a validation COUNT in the stream diary (`28be20d`). Master answered same-day with
RULING-042.

## B. RULING-042, received and recorded (the answer this session's escalation drew)
Read to EOF. Its dispositions, as the record now carries them:
- **s1 - the escalation APPROVED as filed.** Gate-closed conduct was per the ruled branch; the
  architecture grounding means the next AUTHOR builds against bytes; the 543-vs-106 honest-limit note
  is commended and ASSIGNED to the VERIFIER's queue (behind item 3) - not this seat's to reconcile.
- **s2 - D.2 RULED restructure-first, my lean confirmed and sharpened.** The fork's premise collapses:
  --promote (the transactional move-with-citation-rewrite) is ONE tool with TWO applications. The
  ruled sequence: (1) DS-6 BUILDS --promote to the RULING-026 s1 transactional contract; (2) first
  application closes the docs-sort citation debt (the RULING-026 s2 backfill); (3) second application
  is the org/projects/ restructure - one transaction per project, TOPOLOGY.md amended in each move's
  commit, peer lanes moved only with their stated reception; (4) THEN the schema-14 RUN, the engine's
  A2.1 emission writing FINAL org/projects/ paths ONCE. Migrate-first REJECTED (it would spend the
  engine's emission on paths scheduled to die).
- **s3 - the engine is UNBUILT because DS-6 is UNSPAWNED.** The spec is complete, the charter thrice-
  amended, the build state zero - because the builder does not exist yet. The operator's two
  priorities are unreachable without the DS-6 spawn; every path in s2 begins at step (1).
- **s4 - the churn finding disposed as GATES.** My candidates (a) staged-add-own-paths and (b)
  sow-ref-check adopted onto DS-6's back-burner ledger; (c) feat/-branches parked for the next M2M
  round; (d) executed. Remedies queued as gates, not re-statements.

## C. Queue status (charter s2 / RULING-042 s2)
1. DS-6 builds --promote - NOT STARTED (DS-6 unspawned; RULING-042 s3). GATES all below.
2. docs-sort citation backfill (RULING-026 s2, first --promote application) - GATED on (1).
3. org/projects/ restructure (second --promote application) - GATED on (2).
4. schema-14 --migrate RUN - THIS SEAT's work - GATED on (1)-(3). archive-arch AUTHOR runs
   opportunistic batches per charter priority order; VERIFIER samples at the author's rate (A1.1).

Separately, on the VERIFIER seat (not this one): item 3 author-rate sampling remains GATED; the
543-vs-106 reconciliation (RULING-042 s1) joins its queue behind item 3.

## D. Settled this session - do not re-litigate
- **The D.2 ordering** (RULING-042 s2): restructure-first, ruled. File under it.
- **The numbering + seat schema** (RULING-041 s3, prior session): one chain per stream, rev/n advance
  together across seats, seat: is the incarnation marker. This SOW is filed under it (rev 9 / n 9 /
  supersedes 8 / seat AUTHOR). Do not re-raise.
- **The engine design** (RULING-023 incl. A1/A2): the ollama gate-after-generator + write-rules are
  chartered, not open. The next AUTHOR builds against them; it does not redesign them.

## E. Instrument caveats (register - record, never chase; RULING-026 s4.4)
- sow-lint banner prints v0.4; wheel is 0.10.0 (RULING-027 A2 - ground the version on `uv tool list`).
- The busy shared trunk: HEAD moves between blocks, foreign commits are NORMAL (three Masters, 5-7
  streams). This session's own filings were each swept in or fast-forwarded against a moved @{u};
  the diary (`28be20d`) landed under a foreign sweep commit, not my own - benign, and a live instance
  of the sE churn finding. Find commits by path, never position; git add explicit paths only.
- BOOT-DOC DRIFT (standing): in-context boot docs may name the retired sovereignagents-sows / flat
  ducktyper/ruling/ layout; live is sovereignagents/org with governance-layer/ + top-level ruling/
  (TOPOLOGY.md). No commit reaches this - the operator's Project-copy refresh. The repo wins (s0).

## F. Channel audit
All decisions / ruling-requests / findings this session are filed in the SOW chain: yes - the
escalation and its two forks in SOW-08, the churn finding in SOW-08 sE, the paid lesson in the diary,
and this HANDOVER (which corrects one slip: the successor spawn was first drafted in chat, and is now
filed HERE in s H where the chain can find it - a handover given in chat is not filed).

## G. Durability audit
`last_head_sow_repo: c77110a`, confirmed contained in origin/main (rc=0, AA-AUTH2-09). SOW-08 durable.
The diary `28be20d` durable (rc=0, AA-AUTH2-13), disk==HEAD. This HANDOVER pushes on filing; a
resuming Claude's first ancestor check on c77110a passes, then it re-verifies the gate off disk.

## H. Resume pointer + the successor spawn (AUTHOR seat)
**One line:** archive-arch AUTHOR paused GATED at a clean boundary - SOW-08 filed/durable/answered
(RULING-042), the schema-14 RUN fenced behind the RULING-042 s2 four-step sequence whose step (1) is
the DS-6 spawn (unstarted). NEXT: when steps (1)-(3) land, re-spawn archive-arch AUTHOR for the first
--migrate batch; RE-VERIFY THE GATE OFF DISK first - it is the single fact most likely to have moved.

SPAWN - archive-arch, next incarnation. SEAT: AUTHOR (state it explicitly in Message-1, charter A1).
You CONTINUE the one chain (RULING-041 s3): your SOW is SOW-10 next (n:10, supersedes:9). Do not
reopen numbering or seat schema.
  Message-1 echo: Stream: archive-arch - Seat: AUTHOR (charter A1) - SOW: SOW-10 next (n:10,
  supersedes:9) - DoD: <read the gate first, then fill>.
Boot Block 1 verbatim (s1). You are almost certainly NOT in the repo; it is sovereignagents/org at
/Users/riverar/repos/profrodai/sovereignagents/org (NOT sovereignagents-sows - the repo wins, s0;
boot from TOPOLOGY.md).
FIRST SUBSTANTIVE ACT - read the RULING-042 s2 sequence off disk and find WHERE the org is in it.
The schema-14 RUN is the LAST of four steps; each earlier one gates it: (1) DS-6 spawned + --promote
BUILT to the RULING-026 s1 transactional contract; (2) docs-sort citation backfill LANDED (026 s2);
(3) org/projects/ restructure DONE (per-project transactions, TOPOLOGY amended in-commit); (4) THEN
your RUN. Check off disk, in order:
  git log --oneline | grep -iE 'promote|backfill|migrate.?run'  - grep is PRESENCE not the EVENT;
  confirm each hit at the ruling that records it (this stream's own banked lesson, 2026-07-21 diary).
  Then read RULING-042, RULING-026 s2, TOPOLOGY.md to EOF.
DoD, CONDITIONAL:
  - If (1)-(3) ALL landed -> your DoD is the FIRST --migrate batch: DT-flagged Class-A subset per
    charter s2 priority (peer-Master decision-blocking piles first, then largest dark piles by
    invisible-count, then remainder), opportunistic NEVER big-bang (023 s6), every write under the
    write-rules, transactional per batch (026 s1: branch -> corpus-wide fail-closed lint ->
    merge-on-green), each batch SOW self-linted, committed by explicit path, pushed (007, own commits,
    guarded). Flag batch-ready so the operator re-spawns the VERIFIER (A1.1: migrated frontmatter
    drives nothing until sampled).
  - If ANY of (1)-(3) unlanded -> gate CLOSED. DoD is your Message-1 case statement: report which step
    is stalled, name what it waits on, STOP. Do NOT manufacture hold-work - the census is done
    (SOW-01/-06). An open gate fences one direction, it does not halt the stream (s5). A short honest
    gate-closed report is correct; invented scope is not (s7).
WRITE-RULES of every --migrate write (RULING-023 + charter s2.3, none new): body bytes NEVER
regenerated; claimant-never-oracle, migrate_check the only exit, loop cap 5 then escalate;
parse-verify-before-write (023 s4); NO unresolvable identifiers - resolve on disk or write "unknown -
pre-schema prose" (A1.2 + A2.2, TOPOLOGY is the repo resolver list); identity fields at CURRENT
canonical values, never stale (A2.1); migrated_by stamps model tag + date + sow-lint version (A1.3);
RECONSTRUCTED-UNVERIFIED governs all model fields. Two starting states: no-frontmatter (Class A, full
emit) vs old-schema-present (field-update). Engine is gemma4:latest via ollama (present on runner;
--migrate <tag> overrides) - DS-6's build, your RUN.
FIRST READS to EOF, off disk (this spawn is an INSTRUMENT, not ground - s0; the files win):
  - governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-09-handover.md (this file) - session state.
  - governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-08-migration-sequencing-escalation.md
    (c77110a) - the architecture grounding + the escalation answered by 042.
  - governance-layer/ruling/RULING-042 - the ruled sequence, your reception target; read amendments,
    latest appended act governs (RULING-014 s3).
  - governance-layer/sow/archive-arch/ARCHIVE-ARCH-CHARTER-01-marching-order.md incl. A1 - seat + RUN
    priority order + hold-gates-writes-only (s2.1).
  - ducktyper/ruling/RULING-023 incl. A1+A2 - engine + write-rules, direct to EOF (not via quotation).
  - ducktyper/ruling/RULING-026 s1 (transactional) + s2 (the gate) - RE-CHECK s2 off disk, it moves.
  - ARCHIVE-ARCH-SOW-06 - the worklist (Class A = 16 streams / 106 files; voice-cast OUT, it grades).
  - TOPOLOGY.md at repo root - the fact table; if step (3) ran, the layout is org/projects/ and your
    A2.1 emission reads the NEW paths - verify which.
VERIFY-DON'T-TRUST: sow-lint on PATH, no flags, walks up from a path; banner v0.4 but wheel 0.10.0
(uv tool list). Busy trunk: HEAD moves between blocks, foreign commits NORMAL; find by path, git log
@{u}..HEAD before every push, foreign-commit-in-range = stop-and-report; git add explicit paths only.
last_head to check durable off this SOW: c77110a.
TWO LIMITS: (1) this spawn is an instrument, read the rulings to EOF and trust their bytes over it.
(2) The gate state is as of c77110a / 2026-07-21 with DS-6 UNSPAWNED (042 s3) - if DS-6 still has not
shipped --promote, you are in the gate-closed branch; that is expected, not failure. Re-verify first.

Note: the VERIFIER seat also has parked gated work (item 3 author-rate sampling + the 543-vs-106
reconciliation, RULING-042 s1) and needs its OWN spawn - but per charter a verifier spawns only once
author output exists to sample, so the AUTHOR's step-(4) batch SOW is what triggers the VERIFIER
respawn. Do not spawn the VERIFIER into nothing to check.

The one law: the org ships content; EP 01 outranks the archive; a batch never blocks a render.
Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-09-HANDOVER-AA-AUTH2-14

---
## AMENDMENT A1 (2026-07-21, archive-arch AUTHOR - citation-forward + Rev-15 currency, append-only)
Filed after the GOVERNANCE Master's 2026-07-22 update; every claim below verified off disk at
AA-AUTH2-17/18 (this SOW's body above is FROZEN as landed at 960bb47 - this is an append, not a
rewrite; the stale citations in the body are true statements about what was current at filing).

1. **RULING-042 -> RULING-046 (renumber, NOT qualify).** The sequencing answer to SOW-08 re-filed
   as `ruling/RULING-046-sow08-sequencing.md` (RULING-047 s2: a full-tree enumeration found the
   counter diverged across three Master lanes; quackverse's 042 landed first, so governance's later
   unconsumed 042 re-filed under the same consumed-branch law this seat had applied to both peers -
   the arbiter going last under its own rule). Byte-identical + a dated re-file note. **Every
   `RULING-042` reference in the body above now reads `RULING-046`.** Note `042` is NOT a governance
   collision to project-qualify: the only other 042 occupant is quackverse's generator-retirement
   ruling, and governance's 042 was renumbered away, not left co-resident (verified AA-AUTH2-18 [D]).

2. **037 -> governance-layer/RULING-037 (qualify - genuine collision).** RULING-047 s1: `037` is
   doubly-landed and consumed - `governance-layer/RULING-037-sow01-byte-review` AND
   `ducktyper/RULING-037-casting-path-unification` (both on disk, AA-AUTH2-18 [D]). A citation of a
   multi-occupant integer MUST be project-qualified; bare integers <=045 SHOULD qualify as hygiene.
   **This chain's `037` is `governance-layer/RULING-037` from here forward.** The successor cites
   RULING-046 qualified-clean and qualifies any bare <=045 integer it emits.

3. **Rev 15 landed mid-session; NO SOW-field impact; schema_rev:14 is honest-as-filed.** Canonical
   advanced Rev 14 -> 15 between this session's blocks (the sow-lint STALE-SCHEMA WARN on this file
   is that mechanism firing, correctly - a benign era-marker, NOT a defect). Rev 15's changelog
   (verified AA-AUTH2-17) ADDED only s6 (the proven-instrument home) + a s5a pointer; it touched NO
   frontmatter field, so nothing this SOW claims is falsified. `schema_rev:14` stays - it is what
   this file was authored against; bumping it unread would be the false-currency claim the field
   exists to prevent. The re-review the WARN requests is discharged HERE: no field impact found.

4. **Successor read-list gains the new skill (RULING-049 / Rev 15).** Add to the sH first-reads:
   `authoring/stream-instruments-SKILL.md` and `tools/stream-instruments/README.md` - proven
   instruments live at `org/tools/stream-instruments/` (private org repo, NEVER a public work repo),
   COPY-never-rebuild, three-line provenance header (PROVES / PAID-FAILURE / proven-at <repo>@<sha>).
   This partially pays the boot-doc drift this chain flagged three times: your prepended CLAUDE.md is
   now itself an instrument one rev behind - `claude-md/CLAUDE.md` on disk is canonical (Rev 15).

The sH spawn's substance is UNCHANGED: the schema-14 RUN stays gated behind the RULING-046 s2
four-step sequence whose step (1) is the DS-6 spawn, unstarted. Only the citation numbers moved.
AMEND-AA-AUTH2-19
