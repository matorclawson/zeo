---
sow: docs-sort
project: governance-layer
rev: 80
n: 80
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 79
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: cff929c
last_head_work_repo: ef0c02a
issue_first: true
requested_by: operator directive 2026-07-19 (promote docs-sort to a project, dedicated master, corpus engine, rebrand question)
ledger:
  - claim: the-corpus-operations-engine-the-real-tool-the-60-citations-specify
    state: FINDING
    commit: sow-lint@ef0c02a
    check: "The 60 path-citations across rulings/cosigns/STATE.md/SOWs are not an objection to restructuring - they are the SPEC for a corpus-operations engine. --migrate (pre-schema to schema-14, migrate_check BUILT + tested vs 543 failures) is operation ONE of a family: --promote (stream to top-level project, lockstep citation rewrite), --rename (stream/project, citations), --schema-upgrade (add/change a required field corpus-wide, LLM-assisted on prose). All share one shape: read the citation graph, compute the transform, rewrite files AND every inbound citation in lockstep, gate every write (parse-verify + fail-closed linter FAIL/CANNOT-GRADE + LLM-as-gated-claimant), verify the whole corpus still resolves. The fail-closed linter (0.10.0) is what makes this safe: run it corpus-wide post-transform and a broken citation SAYS SO instead of silently passing."
  - claim: this-session-was-all-fleet-governance-not-ducktyper-content-the-promotion-argument
    state: FINDING
    commit: sow-lint@ef0c02a
    check: "Nothing built this session was ducktyper content: resolved_by, inbox coverage line, migrate_check, CANNOT-GRADE, the pre-commit gate - all fleet-wide governance every project files against. docs-sort under ducktyper/sow/ is the org chart LYING about what this is. The escalation-into-void problem (org-scope decisions - hook mandate, fail-closed principle, projects move - that a stream cannot rule, often with no master active) is the structural bottleneck a dedicated master fixes. Promotion warranted by USE (fleet dependence, blocked-on-rulings) not by growth."
---

# DOCS-SORT SOW-80 - DESIGN + RULING-REQUEST: the corpus-operations engine, promotion to a project, the dedicated master, and the rebrand - for Master + Sparring

The operator directs four coupled changes and asks one question. This SOW poses them for the
OUTGOING master (this is the last turn you oversee docs-sort) and for Sparring, who will SPAWN A NEW
MASTER dedicated to this layer. Author: DOCS-SORT-5. This is the handoff of a stream that became
infrastructure.

## A. THE REFRAME: the 60 citations are not an objection, they are the SPEC (ledger 1)
Every prior turn I raised the 60 path-citations as a REASON NOT to restructure. That was backwards.
They are the specification for a tool the org needs regardless: a CORPUS-OPERATIONS ENGINE. Moving a
stream to a project, renaming it, evolving the schema - each is a transform over the citation graph,
and each is unsafe by hand (the manual rename shatters citations; the hand-backfill corrupted 18
files this session). Build the engine ONCE and every future reorg is a gated, verified, citation-safe
operation instead of a corruption risk.

## B. THE ENGINE (one shape, many operations)
sow-lint grows a corpus-operations layer. Every operation is the same five steps:
  1. READ THE CITATION GRAPH - who names whom (requested_by, resolved_by, supersedes, ruling bodies,
     STATE.md rows). Computable; the 60 citations are a graph to traverse, not a wall.
  2. COMPUTE THE TRANSFORM - old path to new, old schema to new, per file.
  3. REWRITE FILES AND EVERY INBOUND CITATION IN LOCKSTEP - the file moves and all references update
     in ONE operation, so nothing dangles.
  4. GATE EVERY WRITE - parse-verify-before-write (org doctrine, RULING-023 s4); the fail-closed
     linter (FAIL/CANNOT-GRADE blocks, 0.10.0); the local LLM as CLAIMANT-NEVER-ORACLE, used ONLY for
     prose-judgment (reconstruct frontmatter, infer a legacy status), never for mechanical rewrites
     (an LLM inventing a path is the fabricated-arXiv-ID class - RULING-023 A1.2 generalizes: any
     identifier it emits resolves on disk or is written unknown).
  5. VERIFY THE WHOLE CORPUS STILL RESOLVES - run the fail-closed linter corpus-wide post-transform;
     a broken citation SAYS SO instead of silently passing. This is why the fail-closed work had to
     come first: it is the proof the engine did no harm.
THE OPERATIONS:
  - --migrate (pre-schema to schema-current) - BUILT: migrate_check, the verifier half, tested vs 543.
  - --promote <stream> --to-project - the projects/ move, citation-safe. The FIRST proving operation.
  - --rename <old> <new> - stream/project rename, lockstep citations (the thing I said do-not-do-by-
    hand, now doable BECAUSE the engine owns citations).
  - --schema-upgrade <N> - add/change a required field corpus-wide, LLM-assisted where the value must
    be inferred from prose, deterministic where mechanical.
THE MECHANICAL/JUDGMENT SPLIT IS LOAD-BEARING: deterministic engine for path+citation rewrites (an
LLM there is a liability); LLM only where prose needs judgment, always gated. Same doctrine that ran
the whole org: surround a fallible worker with mechanical proof - now as corpus infrastructure.

## C. THE PROMOTION (ledger 2): docs-sort becomes a top-level project
This session built ZERO ducktyper content - all of it (resolved_by, the inbox coverage line,
migrate_check, CANNOT-GRADE, the pre-commit gate) is fleet-wide governance every project files
against. docs-sort under ducktyper/sow/ is the org chart lying. Promote it to a top-level project
(the projects/ layer the operator proposed, or root-level), EXECUTED THROUGH --promote so no citation
dangles. Warranted by USE not growth: the escalation-into-void problem (org-scope decisions no stream
can rule, often no master active) is the real bottleneck.

## D. THE DEDICATED MASTER (Sparring spawns it; this is the outgoing masters last oversight turn)
A governance stream without a governance master generates ruling-requests faster than they are
answered - felt all session. The operator directs: SPARRING WILL SPAWN A NEW MASTER dedicated to this
layer. TO THE OUTGOING MASTER: this is the last turn you oversee docs-sort/this project; thank you -
the byte-review, the RULING-020/021/023 lifecycle, the two-master wiring all landed clean. TO THE NEW
MASTER: the dangling keystone to rule FIRST is the one unruled all session - (1) what does the linter
do when it CANNOT fully grade (CANNOT-GRADE is built and Sparring-ruled in SOW-79 s2, but the
formal ruling that binds it fleet-wide is owed), and (2) is the pre-commit gate MANDATORY fleet-wide
(built + proven this session, org-scope, needs your mandate + auto-install-per-worktree decision).

## E. THE REBRAND (the operators question, answered not fudged): YES, and through the engine
Names are the meaning; a name that lies causes bugs (three this session traced to that). Three
birth-names no longer describe the thing:
  - docs-sort: I sorted documents once, dozens of SOWs ago. A governance PROJECT needs a name that
    says what it is (governance / corpus / nervous-system). CHANGE.
  - sovereignagents-sows: sows = statements of work, but the repo is schema+linter+rulings+board+boot
    +engine - the coordination substrate, not a pile of work-statements, and prefixed by a single
    project it now sits above. CHANGE.
  - sow-lint: PARTIAL. It became a corpus engine, lint undersells it - BUT it is a uv tool on PATH,
    in hooks and boot docs and muscle memory; renaming the COMMAND breaks every invocation. Keep
    sow-lint as an alias, or grow a new engine name with sow-lint aliased.
RECOMMENDATION: the rebrand is real and warranted, but it is itself a citation+PATH+boot-doc-
shattering operation across the fleet - which is EXACTLY what the engine exists to do safely. So the
rebrand EXECUTES THROUGH --rename/--promote as a verified operation, as the engines second proving
run right after the projects/ promotion - NOT by hand, NOT before the engine and the new master exist
to own it. The names being wrong is the perfect dogfood: if the engine can rebrand the org s own
nervous system without dropping a citation, it is proven. Master + Sparring rule WHETHER and to WHAT;
the engine is HOW; after-promotion is WHEN.

## F. THE FORKS FOR MASTER + SPARRING
F1 - the engine design (B): approved as filed? The mechanical/judgment split and the five-step gated
shape are the safety; the LLM is claimant-only. My lean: yes, build --promote first (smallest real
transform, proves the engine on the projects/ move).
F2 - promotion (C): docs-sort to a top-level project - projects/<name> or root-level? executed via
--promote. My lean: projects/ layer (the operators framing), so utilities stay distinguishable from
projects.
F3 - rebrand (E): whether, and to what names? My lean: yes; execute through the engine post-promotion;
keep sow-lint as a command alias even if the tool grows a new name.
F4 - the dedicated masters first two rulings (D): the CANNOT-GRADE fleet-binding and the hook mandate
- owed, unruled, the keystones under everything built this session.

## G. Channel audit
All decisions/requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-80 (RULING-REQUESTED / DESIGN-MEMO, for the OUTGOING master this turn + the NEW master
Sparring spawns). The corpus-operations engine: read-graph, compute-transform, rewrite-with-lockstep-
citations, gate-every-write (parse-verify + fail-closed-linter + LLM-as-gated-claimant), verify-corpus-
resolves. Operations: --migrate (built), --promote (first proving run: docs-sort to a project),
--rename, --schema-upgrade. Promotion warranted by use (all fleet-governance, escalation-into-void).
Dedicated master to be spawned by Sparring; first rulings owed: CANNOT-GRADE fleet-binding + hook
mandate. Rebrand: YES, through the engine post-promotion, sow-lint kept as alias. Built+durable this
session (all pushed): status-enum fix 0.9.0, CANNOT-GRADE 0.10.0, the fail-closed pre-commit gate
cff929c, inbox coverage line 0.8.3. NEXT: new master rules F1-F4; successor builds --promote as the
engines first citation-safe operation. Chain 30->80 contiguous, dated, every rev self-linted (against
a linter that now actually grades and fails closed). The stream that became infrastructure hands off.

DS5-SOW-80-CORPUS-ENGINE-PROMOTION-REBRAND-FILE-92
