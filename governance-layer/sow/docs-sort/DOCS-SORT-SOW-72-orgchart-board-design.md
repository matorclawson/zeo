---
sow: docs-sort
project: governance-layer
rev: 72
n: 72
schema_rev: 13
created: 2026-07-18
updated: 2026-07-18
supersedes: 71
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 2a22ba0
last_head_work_repo: 5a08b61
issue_first: true
resolved_by: "ruling: RULING-020"
ledger:
  - claim: requested_by-gate-shipped-layer-1-of-the-A1-charter
    state: SHIPPED
    commit: sow-lint@5a08b61
    check: "sow-lint 0.6.0 installed. check_requested_by: a CONFORMANT requested_by (exact repo-root paths, comma-separated when plural - Master RULING-016 A1) is judged; a clean path whose basename resolves against no SOW stem is a requested_by-ghost (the RULING-014 chimera class); prose/mixed/operator forms are requested_by-legacy (routed to the closure-map, NEVER accused); operator-directive is silent. Live corpus: ghost=0 legacy=7 ok=12 - my first cut false-fired on RULING-007/008 because a naive comma-split shattered parentheticals into phantom stems (DS5-DIAG-226/228); rewritten to fail closed toward legacy not ghost. 102 tests green. This is layer 1 of the two-layer fix; layer 2 (skill) and layer 3 (closure-map) follow."
  - claim: per-stream-board-is-blocked-on-frontmatter-backfill
    state: FINDING
    commit: 2a22ba0
    check: "arch-sep holds 46 files; only 26 carry frontmatter (DS5-RECON-233). A per-stream board today would show a stream HALF its own scope - 20 invisible files, the exact blindness this design fixes. The 20 dark files are early -Rev1 decision docs and skeletons: pre-schema, the same corpus RULING-017 chartered for archaeology. The per-stream VIEW and the frontmatter BACKFILL are therefore one program, not two - the view lies by omission until the backfill runs. Live status vocabulary in the 26 readable files is rich enough to classify (RULING-REQUESTED x9, HANDOVER x6, SHIPPED x4, FINDING x3, PROGRESS x2, SUPERSEDED, DRAFT), so the classifier is a FILTER over existing board_rows, not new machinery."
---

# DOCS-SORT SOW-72 - RULING-REQUEST: the org-chart board (project ownership, per-role zoom, a generated ID scheme) + two governance forks

A design memo requiring Master s ruling AND Sparring s co-sign - it is a schema change touching
every project, every role s boot sequence, and the board itself. The operator asked for it; the
arch-sep 46-file case (DS5-RECON-233) proves why. Layer 1 of the separate requested_by charter
already shipped (ledger 1). Author: DOCS-SORT-5. NONE of this is self-authorized - it is proposed.

## A. THE PROBLEM, IN ONE SENTENCE
The board has ONE zoom level (all projects, flat), so the operator and Sparring are served but a
Master sees other projects it does not own, and a little Claude cannot see its own scope - arch-sep
is heads-down across 46 files with no view of which shipped, which await a ruling, which are open
work it could pick up. Everyone needs their OWN view of the same derived board.

## B. THE ID SCHEME (the spine - everything else rides on it)
Today "Master Claude" and "arch-sep" are names by convention; there is no unique, referenceable
identity. PROPOSED: at boot, each Claude calls a mint-id function and receives a short unique id:
  - Master:  master-<3char>   e.g. master-a3f
  - stream:  <stream>-<3char> e.g. arch-sep-7c2   (MNEMONIC-STABLE: keeps the human-readable
    stream name + a short base32 suffix, NOT an opaque little-9f3x)
MY LEAN, posed as a FORK: mnemonic-stable over purely-random. A purely-hashed id makes the board
unreadable to the ONE role that spans everything - the operator. You lose ~0 tokens keeping the
name; you lose the whole board s human-readability dropping it. 3 base32 chars = 32768 values,
collision-safe at fleet scale; the mint function rejects a collision and re-rolls.
The id is CLAIMED at boot (see C) and referenced thereafter: a SOW carries its stream-id, a ruling
names the master-id that filed it. Communication stops saying "the Master" and says "master-a3f".

## C. OWNERSHIP IS CLAIMED AT BOOT, DERIVED ON THE BOARD (never a maintained roster)
One file per project: <project>/PROJECT.md with { project, master-id, claimed-date, host }. A
Master s FIRST BOOT ACT claims its project - writes or updates PROJECT.md. The board reads it. This
is the SOW-22 principle again: ownership derives from the claim-ACT that already happens at boot,
never from a field someone must remember to maintain (which would rot - the kanban-card failure).
A re-claim by a new Master overwrites the master-id and bumps claimed-date - the handover IS the
claim. This directly answers Master s own finding #7: quackverse s durability audit was "owed by
nobody"; now it is owed by whoever last claimed quackverse, visibly, on the board.

## D. THE BOARD GETS THREE ZOOM LEVELS (same derived STATE, filtered by identity)
1. **sow-lint --board --all** -> OPERATOR + SPARRING view. Every project, plus an ORG-CHART header:
     quackverse -> master-b91 (claimed 2026-07-18, host RodStorage) -> [3 streams]
     ducktyper  -> master-a3f (claimed 2026-07-18, host ENG-UK-0006) -> [arch-sep-7c2, docs-sort-...]
   Sparring oversees multiple Masters; this is its native view.
2. **sow-lint --board <project>** -> a MASTER s view. Only its streams, open questions, rulings.
   Other projects appear as ONE line each ("quackverse - exists, owned by master-b91") - a Master
   KNOWS other projects exist but stays in its lane; it never sees another project s stream detail
   or its project-scope rulings.
3. **sow-lint --board --stream <id>** -> a LITTLE CLAUDE s view. Its own files, CLASSIFIED:
     SHIPPED | OPEN | RULING-REQUESTED | ANSWERED-unread | SUPERSEDED | in-progress.
   arch-sep would see: "4 shipped, 9 awaiting a ruling, N answered-you-havent-read, M open." A
   heads-down stream becomes scope-AWARE: it can raise a stalled item with its Master, or pull the
   next unresolved chunk proactively instead of waiting to be told.
DEFAULT (no scope arg): REQUIRE the scope. Nobody should accidentally get the old flat all-projects
view - a Master defaulting to --all is the scope leak this design exists to close.

## E. THE ORG-SCOPE SEAM, RESOLVED (the open question I have flagged in all three boot docs)
The three-zoom board FORCES a decision the fleet has deferred: a ruling is either ORG-scope (binds
every project) or PROJECT-scope (binds one). Today RULING-016 is scope: org but lives in
ducktyper/ruling/ - so the --project board cannot tell which of ducktyper s rulings also bind
quackverse. PROPOSED: scope: is already a field (org | program | stream). The board renders a
Master its OWN project-scope rulings PLUS all org-scope rulings, and NEVER another project s
project-scope rulings. This also finally answers WHERE an org ruling lives: an org-scope act needs
an org home. FORK for Master/Sparring: (a) a top-level ruling/ beside roles/ and authoring/ for
org-scope, project dirs for project-scope; or (b) keep all in <project>/ruling/ and let the board
filter on scope:. My lean: (a) - an org ruling under one project s dir is the seam that made this
ambiguous; a fleet-wide act belongs in the fleet-wide tier, next to the other three.

## F. TWO GOVERNANCE FORKS THE OPERATOR ADDED (Master #2 and #4 - rulings about rulings)
These are NOT mine to wire; they are posed for Master + Sparring adjudication and folded here so
the whole governance surface is decided in one round rather than three.
**F1 (Master #4) - the least-verified layer. Make Sparring co-sign a BLOCKING gate for org-scope
rulings.** Master byte-reviews streams; Master itself gets only Sparring s co-sign, asynchronously
and in practice optionally (014 s co-sign has been open since filing). Two Masters in a row logged
5-7 self-falsifications - the layer is real-fallible and under-checked. PROPOSED: an org-scope
ruling is NOT IN FORCE until cosigned OR the Master explicitly records a waiver (dated, reasoned).
This is what landing_required: was groping toward (BOOT-SPARRING s4 drift 3). The linter enforces
it: status ACTIVE + scope org + no co-sign + no waiver = FAIL. FORK: blocking, or advisory-with-a-
visible-UNCOSIGNED-board-flag? My lean: blocking for org-scope only (project-scope rulings stay
Master-final) - the blast radius of an org ruling justifies the second signature; a project ruling
does not, or the fleet deadlocks on Sparring availability.
**F2 (Master #2) - cold Masters adjudicate on inherited context.** Every Master boots cold and
rules on 100-line SOWs written by a dead session; it works ONLY because streams write extraordinary
SOWs - a norm, not a mechanism. A thin escalation would get a cold ruling on garbage. PROPOSED,
two parts: (a) an escalation SOW (status: RULING-REQUESTED) MUST carry a lintable
"cold-reader-context" section - the fork as posed, the bytes it turns on, the lean - or it fails
the filing lint; and (b) FORMALIZE the operator-ruling-banked-in-a-SOW path: some forks are cheaper
ruled by the operator in-session (the dialogue-font call this session was), and that already-working
pattern should be a named, legal closure, not an informal one. FORK: is (a) a hard filing gate or a
WARN? My lean: WARN first (adherence data before a hard gate - the doctrine s own ladder), harden
to ERROR if the WARN is ignored, exactly as every other gate earned its severity.

## G. SEQUENCING (the dependency that makes or breaks the per-stream view)
The per-stream board (D.3) is BLOCKED on the frontmatter backfill (ledger 2): arch-sep is 26/46
graded, so the view would show a stream HALF its scope - worse than no view. ORDER:
  1. The 200-file project: backfill (already chartered, RULING-017 s3) - unblocks BOTH the archive
     AND the per-stream view. It is the prerequisite, not a parallel track.
  2. The ID scheme + PROJECT.md claim + the mint function (B, C) - the spine.
  3. The three board zoom levels (D) - a filter over existing board_rows (RECON-233 confirms the
     code already groups by stream via _STREAM_BEFORE_SOW).
  4. The scope-model board filter (E) - once org/project scope is ruled.
  5. F1/F2 linter gates - once ruled.
Layers 2-5 are mine to build once ruled; 1 is chartered; the RULINGS in E/F are Master + Sparring.

## H. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-72 (RULING-REQUESTED / DESIGN-MEMO). The org-chart board designed, NOT built. Requires
Master s ruling + Sparring s co-sign (schema change, every project + every boot). SHIPPED this
session: the requested_by gate (sow-lint 0.6.0, ledger 1). PROVEN blocker: per-stream view needs
the backfill first (arch-sep 26/46). SEVEN decisions await: the ID scheme fork (mnemonic vs random,
D-lean mnemonic), the three zoom levels, the PROJECT.md claim model, the org-scope home fork (E,
lean: top-level ruling/), F1 co-sign-blocking fork, F2 cold-reader-context fork, and the sequencing.
Also still open from SOW-71: the three CLAUDE.md deltas (identity line, roles pointer, routing).
NEXT for me (chartered, unblocked): layer 2 of the requested_by fix - fold A1 s forward-binding into
ruling-authoring-SKILL; then the backfill (RULING-017 s3), which unblocks everything in G.
Chain 30->72 contiguous, dated, every rev self-linted.

DS5-SOW-72-ORGCHART-BOARD-FILE-84
