---
sow: archive-arch
project: governance-layer
rev: 8
n: 8
schema_rev: 14
seat: AUTHOR
created: 2026-07-21
updated: 2026-07-21
supersedes: 7
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 649d91b
last_head_work_repo: 649d91b
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-07-handover.md
ledger:
  - claim: schema14-migrate-run-and-org-projects-restructure-remain-GATED
    state: FINDING
    commit: 649d91b
    check: "off-disk read at 649d91b: git log origin/main | grep -iE 'promote|backfill|migrate.?run' returns only false-positives (project-promotion dc4d23c, resolved_by/genre/DS-5 backfills, charter references) - NO transactional --promote citation-backfill migration-run merge. RULING-041 s4 (2026-07-21, GOVERNANCE Master) states the backfill remains unlanded. RULING-026 s4 names it queue-item-1 chartered to GOVERNANCE Master + DS-6 toolsmith, above everything. Falsifiable: git fetch then re-grep origin/main for the transactional --promote citation-backfill merge; read RULING-026 s2 to EOF."
  - claim: migration-engine-is-chartered-ollama-gate-after-generator-not-novel
    state: FINDING
    commit: 649d91b
    check: "none - RULING-023 s0/s1 + A1.1-A1.4 + A2.1-A2.3 read to EOF (AA-AUTH2-05): gemma4:latest via ollama, present on the runner host, as claimant-never-oracle; body-only emit; migrate_check the sole exit gate; loop cap 5 then human escalation; migrated_by + RECONSTRUCTED-UNVERIFIED provenance; no-unresolvable-identifiers; identity fields at canonical fact-table values. The operator's ollama/local-LLM design IS this chartered mechanism. Falsifiable: re-read RULING-023 to EOF."
  - claim: org-projects-restructure-is-structurally-a-second-citation-backfill
    state: FINDING
    commit: 649d91b
    check: "none - reasoned from RULING-026 s2 (a project-dir move invalidates inbound citation paths - the exact class the docs-sort promotion created) composed with RULING-023 A2.1/A2.2 (the engine emits identity paths from the TOPOLOGY fact table). Therefore migrate-then-restructure forces a second corpus-wide backfill; restructure-then-migrate emits final paths once. Surfaced as a fork for Master with a lean in body sD; not self-decided. Falsifiable: Master rules the ordering, or the premise (a dir-move changes inbound citation paths) is shown false."
---
# ARCHIVE-ARCH SOW-08 - AUTHOR seat resumes: the schema-14 RUN is GATED, the operator has prioritized it, and the sequence needs a Master ruling

> **Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR** (charter A1, second author, session-resume per RULING-040 s1's resume clause). This
> SOW continues the ONE archive-arch chain across seats (RULING-041 s3: rev/n advance together, seat
> is the incarnation marker) - rev 8 / n 8 / supersedes 7 / seat AUTHOR. It does NOT reopen the
> numbering question; that is settled.

An ESCALATION, not a work-record: nothing was migrated this session, because the migration RUN is
gated and running it now would violate the charter. The AUTHOR spawn's own instruction for the
gate-closed branch is *report the gate closed, name what it waits on, recommend the spawn order, and
stop - do not manufacture hold-work* (charter s2.1: the census WAS the hold-work, and it is done -
SOW-01/-06). This SOW discharges that instruction and adds what this session newly establishes: the
operator's priority directive, the full migration architecture grounded at the bytes, a real
sequencing fork the read surfaced, and the shared-trunk churn as a documented finding.

## A. What this session established (the gate, read off disk three ways - not from a remembered SHA)
My first substantive act was the gate read, content-addressed, per SHARED-MAIN (never from the spawn
message's remembered 8f98dd0/1e7570c):
1. **The log.** `git log origin/main | grep -iE 'promote|backfill|migrate.?run'` at HEAD 649d91b
   returns only false-positives: dc4d23c (project-promotion of docs-sort), the resolved_by / Q5-genre
   / DS-5 backfills (a different class entirely), and commits that *charter or reference* the citation
   backfill (551dbb5, 0326c08, b947415) without landing it. Grep proves the words present, not the
   event - the presence-vs-behavior trap at the log layer.
2. **My own reception ruling.** RULING-041 s4 (governance-layer/ruling/RULING-041-sow06-byte-review.md,
   dated today) states plainly: the backfill remains unlanded and the verifier's re-verification off
   disk is the right ritual each session.
3. **The gate ruling itself.** RULING-026 s4 (ducktyper/ruling/RULING-026-...) lists the s2 citation
   backfill as queue-item-1, "above everything, because every board render and resolver verdict lies
   until it lands," chartered to the GOVERNANCE Master's queue and the DS-6 toolsmith - not to this
   stream.

**Verdict: the schema-14 `--migrate` RUN is GATED-CLOSED.** Durability confirmed separately: SOW-06's
1e7570c remains an ancestor of origin/main (rc=0, AA-AUTH2-02) - the prior product is safe.

## B. The operator directive, recorded under operator authority
In this session the operator directed, in plain terms: **the priority now is (1) migrating all SOWs to
schema 14, and (2) making every project follow the `org/projects/` structure.** The operator further
directed that the shared-trunk cross-reference-churn problem (5-7 little Claudes racing on one trunk,
referencing commits that moved under them) be **documented and routed to Master for the future, not
solved now.**

This is recorded here as an operator act, the same shape RULING-026 s2 used when the operator executed
the docs-sort promotion by hand before the engine existed: operator authority is the top of the org and
outranks the co-sign; a stream's job is to carry it faithfully into the record and surface the
mechanics, not to relitigate it. Both prioritized items are corpus-wide / topology-scope operations
that sit above a little Claude's self-authorization ceiling (transactional corpus transforms and trunk
moves are Master's and the engine's - RULING-026 s1, RULING-007); the useful move within this seat's
lane is therefore this filed escalation, per the operator's own standing instruction to *raise a SOW so
Master can act*.

## C. The migration architecture, grounded at the bytes (RULING-023 to EOF, AA-AUTH2-05)
The operator's "use ollama and a local LLM to add and update the schema fields" is **already the
chartered mechanism** - grounded here so a reader (and a future incarnation) builds against the bytes,
not against a commit-log paraphrase (the author-against-a-summary failure s3 exists to stop).

**The engine (RULING-023 s0/s1, SOW-77 sA).** `sow-lint --migrate <file>` runs the file's *body* through
a local model - default `gemma4:latest`, confirmed present on the runner host via `ollama list`,
overridable by the `--migrate <tag>` flag - which emits **only frontmatter**. The emitted frontmatter is
concatenated with the untouched body; `migrate_check` gates it; PASS writes (parse-verified), FAIL loops
the gate's complaint back to the model, capped at 5 iterations, then escalates to a human. The model is a
**claimant, never an oracle - the gate is the only exit.** This is the org's founding fallible-generator-
plus-mechanical-proof bet pointed at its own corpus.

**The four binding guardrails (RULING-023 s0, inheriting RULING-017 s4/s5):** body bytes are NEVER
regenerated (the model touches only frontmatter); the loop cap is 5 then human escalation, never a
non-conformant write; `migrated_by:` stamps provenance; reconstructed ledger entries carry the honest
`check: none - reconstructed-unverified` (laundering an unverified reconstruction as certified is
grounds for voiding).

**The sharpenings that bind (A1.1-A2.3):**
- **A1.1** - verification is SAMPLED per stream at rest, MANDATORY at use: any migrated file whose
  frontmatter drives a live decision (a board row consulted for a ruling, an inbox item acted on) is
  fully verified at that moment. Full-corpus verification is explicitly NOT required. This is why the
  AUTHOR/VERIFIER pair exists: the model closes the toil, the verifier closes the trust.
- **A1.2** - NO UNRESOLVABLE IDENTIFIERS, EVER: any commit-shaped or resolver-shaped value the model
  emits either resolves on disk (`cat-file` / file-exists) or is written the explicit `unknown -
  pre-schema prose`. A plausible-but-unverifiable identifier never lands (the fabricated-arXiv-ID class).
- **A1.3** - `migrated_by:` carries model tag + date + sow-lint version (staleness discipline applied to
  the migration itself); RECONSTRUCTED-UNVERIFIED governs all model-authored fields downstream - a
  reconstructed `SHIPPED` never reads as certified.
- **A2.1** - identity-block fields are emitted at CURRENT canonical values from the TOPOLOGY fact table
  (`sow_repo: sovereignagents/org`, correct worktrees/remotes), never copied forward from stale
  originals.
- **A2.2** - `migrate_check` FAILs a schema-era file whose `sow_repo` names a retired repo; the fact
  table is the resolver list. Pre-schema *prose bodies* keep their old-path prose untouched (machine
  surface updates to current truth; history bytes never - TOPOLOGY-02 s3).

**The transactional discipline (RULING-026 s1, binding on every corpus operation):** each batch is
applied on a branch, the corpus-wide fail-closed lint is run against the branch, and it merges only on
green; any red aborts the whole transform untouched. Verification that can refuse, not merely report.

**Two starting states, one engine (this is the shape of "hundreds of SOWs, majority old-schema, not all
with frontmatter"):**
- **Class A - no frontmatter at all** (wholly pre-schema): 16 streams / 106 files, the operative worklist
  from SOW-06 (RULING-041 s1-approved; voice-cast is OUT - it grades). The engine emits a *fresh*
  frontmatter block; every model field is RECONSTRUCTED-UNVERIFIED; reconstructed ledger entries carry
  `check: none - reconstructed-unverified`.
- **Old-schema-present-but-stale** (the balance of the corpus): docs-sort SOW-77 measured **543 of 553
  SOWs** needing migration (migrate_check 0.8.2). Here the engine *updates* fields to schema-14 canonical
  - adding `n:`, `schema_rev:`, `seat:` where the stream is multi-seat, refreshing identity fields per
  A2.1 - and stamps provenance; the body is untouched.
- **Honest limit, owed to the verifier:** the 543 (SOWs) and the 106 (Class-A files) are counts from two
  instruments over two denominators; their exact reconciliation (how many of the 543 are the Class-A
  full-emit subset vs. field-update) is a verifier check, not asserted here. I record both as measured,
  not a clean subset relationship I have not proven at the bytes.

## D. THE SEQUENCE, and the forks only Master can close (escalation: fork + lean, not a decision)
The operator's two priorities share one critical resource - the citation graph - so their order is not
free. Grounded sequence, with the hard constraint visible:

**D.1 - The gate stands first (RULING-026 s4 item-1).** The `--promote` citation backfill must land green
before any schema-14 RUN: migrating a corpus whose inbound citations are known-broken writes
reconstructions against lying resolvers (charter s2, RULING-026 s2). This is GOVERNANCE-Master-and-DS-6
work, transactional per s1. **Not mine, not the operator-priority's to skip** - it is the thing the
priority waits behind.

**D.2 - THE FORK (my lean stated): does `org/projects/` restructure run before or after the schema-14
RUN?** The restructure is structurally a *second* citation-backfill - moving project dirs invalidates
inbound citation paths exactly as the docs-sort promotion did - and the engine emits identity paths *from*
the fact table (A2.1). So:
  - **(a) restructure-first** (my lean): move the project dirs to `org/projects/` as its own topology
    transaction, amending TOPOLOGY.md in the SAME commit (the fact table's maintained-by rule), THEN run
    schema-14 - the engine's A2.1 emission writes final `org/projects/` paths ONCE, and there is a single
    backfill (D.1) rather than two.
  - **(b) migrate-first**: run schema-14 against current paths, then restructure - which forces a whole
    second corpus-wide backfill over the freshly-migrated files.
  My lean is (a) on the one-backfill-not-two ground, *conditional on the restructure being ready*; if the
  restructure is itself blocked, (b) with a scheduled second backfill is the honest fallback. **This is
  Master's ruling** - a topology-and-sequencing call with corpus-wide blast radius. I surface it; I do not
  decide it.

**D.3 - Arm the transactional engine.** Confirm DS-6 has `--migrate` built to the RULING-026 s1
transactional contract (branch to corpus-wide fail-closed lint to merge-on-green). The engine's build is
DS-6's; the RUN is archive-arch's.

**D.4 - Then, and only then, the RUN - archive-arch AUTHOR is the chartered runner (my charter, stated as
my lean for the assignment).** RULING-023 s2/s6 and the charter seat archive-arch to run `--migrate` in
opportunistic batches (never big-bang), priority-ordered per charter s2: peer-Master-flagged decision-
blocking piles first, then largest dark piles by invisible-count, then the remainder; the VERIFIER samples
at the rate the AUTHOR writes (A1.1). Content yields throughout (the one law; EP 01 outranks the archive).

**Recommended spawn order for Master (leans, not directives):** (1) Master + DS-6 land the D.1 backfill;
(2) Master rules the D.2 fork; (3) confirm/arm the D.3 engine; (4) operator re-spawns archive-arch AUTHOR
for the schema-14 batches, VERIFIER following to sample. Until (1)-(3) clear, there is no available RUN
work on this seat's path, and that is correct - an open gate fences one direction, it does not halt the
stream (BOOT-LITTLE-CLAUDE s5).

## E. FINDING - the shared-trunk cross-reference churn (documented, per the operator: not solved here)
**Instance (byte-grounded, this session + a peer's).** A peer stream (voice-cast) narrated stating
git-facts - "ahead by 1", "guide-sweep blocking" - from snapshots that went stale by its next block, the
SHARED-MAIN failure biting directly. This session reproduced the substrate: my own boot showed local HEAD
649d91b (a foreign guide-sweep commit) sitting one commit AHEAD of origin/main 81862fe, unpushed,
with STATE.md and an arch-sep-SOW-45 file dirty from other actors between my blocks - none mine.

**Root (named honestly).** 5-7 streams commit and push on one shared single-checkout trunk between each
other's blocks; a `commit:` / `requested_by:` / `supersedes:` reference captured from one snapshot is stale
by the next command. This is an ADHERENCE gap against doctrine that already exists (SHARED-MAIN: content-
address, never position/memory), which means per the standing META-FINDING (Rev 13) the remedy is a GATE
or a FRICTION-FIX, never a re-statement.

**Ideas for Master's future action (candidates, not a design - the operator asked to document, not solve):**
- **(a) Staged-add discipline as a gate.** A stream only ever `git add`s its own explicit paths, never
  `-A`/`.` on the shared trunk - enforced in the pre-commit hook that already gates three sovereigns.
- **(b) A `sow-ref-check` at self-lint time.** Resolve every `commit:` / `requested_by:` / `supersedes:`
  reference in a SOW against disk (`cat-file` / file-exists) at lint time; a stale reference FAILs the file
  before it lands rather than after. This is the A1.2 no-unresolvable-identifiers rule generalized from the
  migration engine to every SOW write, and it rides the existing hook.
- **(c) feat/ branches per stream** so trunk churn stops landing mid-block (SOW-07 already noted this is a
  one-line change to the commit ritual). The migration engine's own transactional-on-a-branch shape
  (RULING-026 s1) is the pattern generalized.
- **(d) Fold (a)/(b) as DS-6 back-burner items** behind the mandated queue, exactly as RULING-041 s1 parked
  the `--predicate-check` mode.

## F. What is explicitly NOT mine (circle of control)
This SOW does not, and this seat may not, self-authorize: the corpus-wide `--migrate` transform (Master +
engine, transactional); any trunk move including `org/projects/` (Master, RULING-007); building or arming
`--migrate` or the churn gates (DS-6 toolsmith); ruling the D.2 ordering fork. I author batches when armed;
I do not run the transform's merges, move the trunk, or build the tool.

## G. Channel audit, durability, resume pointer
**Channel audit:** all decisions / ruling-requests this session are filed in the SOW chain: yes. The
sequencing forks (D.2) and the churn finding (E) are HERE, in this SOW, not in chat. One craft lesson is
banked separately in learnings/ (the log-grep-present-vs-event trap - the presence-vs-behavior distinction
at the git-log layer; confirm the event at the bytes, never trust the keyword match).

**Durability audit:** authored against local HEAD 649d91b, which is itself one FOREIGN commit (the
guide-sweep, not mine) ahead of origin/main 81862fe, unpushed - a live instance of the finding in E.
My commit lands on top; the push (guarded by `git log @{u}..HEAD`) will carry 649d91b forward in its
range. A resuming Claude re-checks `last_head_sow_repo: 649d91b` is contained in origin/main after this
SOW pushes.

**Resume pointer (one line):** archive-arch AUTHOR paused GATED at a clean boundary - the schema-14 RUN
and the `org/projects/` restructure are both fenced behind D.1 (the RULING-026 s2 citation backfill,
unlanded at 649d91b) and D.2 (the ordering fork, Master's to rule). NEXT: on Master's ruling of D.2 and
the backfill landing green, re-spawn archive-arch AUTHOR for the first `--migrate` batch per charter s2
priority order (gemma4/ollama, transactional, write-rules A1.1-A2.3), flagging batch-ready so the VERIFIER
is spawned to sample. RE-VERIFY THE GATE OFF DISK first - it is the single fact most likely to have moved.

Reception: this SOW cites RULING-040 and RULING-041 (completing the 041 receipt per its A1), RULING-023
(incl. A1/A2 - the engine and write-rules), RULING-026 (incl. s1 transactional + s2 gate), RULING-037
(the queue), and ARCHIVE-ARCH-CHARTER-01 (incl. A1 - the seat and marching order).

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-08-ESCALATION-AA-AUTH2-06
