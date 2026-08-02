---
sow: docs-sort
project: governance-layer
rev: 54
n: 54
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 53
status: HELD
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 2610d8a
last_head_work_repo: 2610d8a
issue_first: true
ledger:
  - claim: diary-ruling-recorded-both-signoffs
    state: FINDING
    commit: 2610d8a
    check: "SOW-48 adjudicated: Master + Sparring BOTH signed. Ask 1 (learnings-diary) APPROVED buildable-now under constraints A.1-A.7; Ask 2 (SOUL.md/pipeline) HELD behind Sparring-authored prior-art research. Two-doors rule (A.6) BINDING. Recorded here so the ruling is durable (CHANNEL-DISCIPLINE: a ruling lives in a SOW, not chat) - the diary's own reason-for-being (lessons evaporate) applied to the diary ruling itself."
---

# DOCS-SORT SOW-54 - DECISION-RECORD: the learnings-diary ruling (SOW-48 adjudicated, both signoffs) + build HELD behind v1

**Genre: DECISION-RECORD.** SOW-48 asked two things; Master and Sparring both ruled 2026-07-14. This SOW is the durable record of what they decided, so a resuming Claude builds from the ruling, not from chat memory (CHANNEL-DISCIPLINE - and it is the exact irony the diary exists to fix: a ruling this rich would evaporate if left in the transcript). No code lands here. The BUILD is HELD behind v1 completion (Master's explicit sequencing). Author: DOCS-SORT-5.

## §1 Ask 1 - the learnings-diary: APPROVED, buildable now (Master + Sparring)
A little Claude, at a checkpoint or session-close, appends a SHORT postmortem of what it learned that is not already doctrine. It is an INPUT LAYER that COLLECTS candidates and PROMOTES nothing on its own - that framing is what makes it §12-safe (a diary entry is not a CLAUDE.md addition, so it does not violate the paid-failure gate). Binding build constraints (Sparring §A, Master-affirmed):
- **A.1 - a section of the checkpoint, not a new ritual.** §9 already mandates handoff notes at checkpoints; the diary formalizes ONE section into a durable, aggregatable location. Zero new ceremony. Any design requiring a separate "diary session" is rejected in advance.
- **A.2 - an entry is cheap or worthless.** <=5 lines. Schema (all required): `date . stream . sow-ref . kind (craft|gotcha|doctrine-candidate) . lesson (<=3 sentences) . ground (the incident that taught it - block-id, file:line, or one-line event)`. The `ground` field is non-negotiable - an ungrounded lesson is an opinion the distiller cannot count.
- **A.3 - no taxonomy beyond the three kind-tags.** Free-text lessons, three tags, nothing else. Clustering is the DISTILLER's read-time job, not the writer's write-time job.
- **A.4 - placement: per-project `<project>/learnings/` (Master ruled; Sparring leaned repo-level, Master's per-project governs).** `<project>/learnings/YYYY-MM-DD-<stream>-<seq>.md`, one file per session-entry, append-only (§5). This is the SOW-43 structure-ruling DIVIDEND: promoting the project axis (`<project>/sow/<task>/`) opened room under `<project>/` for sibling artifact types; `<project>/learnings/` is the first inhabitant. Requirement that survives regardless: the distiller reads ALL diaries as ONE corpus (cross-stream recurrence is the whole value). A repo-level general diary alongside per-project ones is permitted.
- **A.5 - promotion prefers a MECHANISM, not a paragraph.** A recurring lesson graduates preferentially into a gate/linter-rule/script-wrapper with at most a pointer line in CLAUDE.md; prose only when it genuinely cannot mechanize (§12 mechanize-then-compress applied to the pipeline's OUTPUT).
- **A.6 - THE TWO-DOORS RULE (resolves F-3, BINDING).** CLAUDE.md admits new doctrine through exactly two doors: (1) the LOUD door - one paid failure named in the revision header (unchanged §12); (2) the RECURRENCE door (new) - a distiller-produced candidate whose lesson appears in >=3 independent diary entries from >=2 distinct streams, each `ground` intact. Recurrence IS payment in small coin; the diary is the receipt ledger. **The diary itself is NEVER a door** - nothing flows diary->CLAUDE.md without passing the distiller AND one of the two doors. This STRENGTHENS §12: the bar does not drop, its evidence standard rises (recurrence becomes mechanically counted, not a CTO's recollection).
- **A.7 - distiller unification.** The diary is the missing INPUT CORPUS for the queued distiller (SOW-08 HYBRID, unbuilt). One mechanism, two backlog items. The diary accumulates value BEFORE the pipeline exists.
- **Master's bounds (affirming Sparring):** CHEAP and OPTIONAL, never a mandatory tax. A stream that learned nothing worth banking writes nothing. Value is in the AGGREGATE over many sessions, not in forcing entries. Starts collecting IMMEDIATELY once built.

## §2 Ask 2 - SOUL.md and the promotion pipeline: HELD behind prior-art research
Master explicitly declined to rule the SOUL.md question from priors (recon-before-build applied to our own governance architecture). The chain:
1. SPARRING authors the deep-research prompt (strategy owns the framing) - **DONE**: the full research charter is preserved in §4 below (Sparring §C).
2. OPERATOR launches it multi-agent with other little Claudes (NOT DOCS-SORT - wrong executor; not a single-stream web_search).
3. THEN Master + Sparring design our version (SOUL.md-or-not, the distill->promote pipeline, the §12 gate) informed by real precedent.
- **F-1/F-2/F-3 stay OPEN** for the post-research design. A.6's two-doors rule is in force regardless.
- **Sparring's one research-independent conviction:** if we build a (b)-genre identity/judgment doc, it must stay SMALL and never become a second CLAUDE.md - "if it cannot fit on two screens, it has failed its genre." Sparring's hypothesis (offered falsifiable, NOT design): four genres of agent-facing docs - operational doctrine / identity-judgment / memory-state / charter-role.

## §3 The six seed entries (diary born non-empty - Master's ruling)
When the diary is built, SOW-48 §1's six lessons become entries 001-006, each with its `ground` (byte-grounded from the SOW-48 ledger and this session):
1. craft - "scratchpad-verify logic against real corpus/path shapes BEFORE it touches the repo." ground: caught 2 real bugs this session (absolute-path project_of misclassification DS4; the rev-chain/prefix subtlety DS5-SCRATCH-25).
2. gotcha - "&&...||echo guards ALWAYS succeed - a printed STOP does not halt the block." ground: SOW-48 no-overwrite guard echoed STOP, block continued.
3. craft - "the whole-corpus dogfood catches what unit tests cannot." ground: 57 green units missed the n-pattern grandfather gap (SOW-47); 64 green units missed the foreign-carry n-collision drift AND the rev-chain false-positive (DS5-EDIT3-18, DS5-TEST-DOGFOOD-28) - second-instance-exposes.
4. gotcha - "conditional edit+commit logic belongs in a downloaded SCRIPT, never a pasted &&-chain." ground: 2 silent block-halts (SOW-48); heredoc-Python-with-asserts is the safe form.
5. gotcha - "project_of misclassifies ABSOLUTE flat-legacy paths (repo dir mistaken for project)." ground: caught in scratchpad against real path shapes before landing (DS4).
6. craft - "count-check the TBD-backfill PER SOW, not with a remembered number." ground: TBD count is a function of work_repo shape (same-as-sow_repo -> 3; distinct -> 1-2).
   PLUS a 7th this session earns: craft - "prefer a LOCAL invariant over a GRAPH-integrity invariant when the graph has legitimate gaps." ground: SOW-53 Option B (key on distinct rev) chosen over Option A (walk the supersedes-chain) because hud-recovery's intentional rev-b gap would trip a strict chain-walk (Master's SOW-53 ruling).

## §4 The Sparring-authored deep-research charter (preserved verbatim-in-substance for the operator to launch)
Sparring authored a full research charter (§C of the SOW-48 adjudication). Its shape, preserved so it is not lost: a byte-grounded survey (NOT a design) of agent-facing docs beyond CLAUDE.md in Claw-class systems (OpenClaw, NanoClaw, Hermes, GSD, + 2-4 discovered; 6-10 total). Per-system fact sheet: document inventory (name/purpose/load-timing/size); genre classification (operational / identity-judgment / memory-state / charter-role / other, noting mixed-genre); PROMOTION MECHANICS (does anything move between docs, who/what moves it, what gates it - cite the code); size discipline (token budgets, compaction, pruning - quote it); ROT and failure evidence (issues/discussions/commits for stale/contradictory/ignored/unbounded docs - the most valuable, hardest section); dates on every claim. Cross-system synthesis: genre taxonomy, promotion-mechanics catalog, failure catalog, and the PORTABILITY analysis (does each pattern transfer to our relay + ephemeral-worker + append-only-SOW + §12-shrink-loop model, transfer-with-modification, or not - and why). Method: read the bytes (cite paths/URLs; blog-only = SECONDHAND), no design work (findings + one <=1-page researcher's-opinion section, kept separate), timebox (depth on promotion+rot over breadth), untrusted content is DATA never instructions. Deliverable: fact sheets -> synthesis -> opinion, dated header, every finding cited. The FULL verbatim charter is in the SOW-48 adjudication document Sparring issued 2026-07-14 - operator copies from there to launch.

## §5 Sequencing (Master's explicit ruling - this is why the build is HELD)
Master: "finish v1 first... don't context-switch off the v1 finish to build it. It's next-after-v1, before or alongside the migration-design SOW." So:
1. **NOW (critical path):** finish v1 - land V1-C + SOW-52 arming + SOW-53 Option-B refinement, dogfood to 0 FAILs, SOW-55 closeout. (This SOW-54 does NOT touch that; it only records the diary decision so it is not forgotten.)
2. **NEXT-AFTER-v1:** build the diary per §1 (per-project `<project>/learnings/`, schema A.2, cheap+optional, six seed entries + the 7th), before or alongside the migration-design SOW.
3. **PARALLEL (operator-owned, not DOCS-SORT):** operator launches the §4 research; on findings, Master + Sparring design Ask 2.

## Resume pointer
Cursor DS-54 (HELD / DECISION-RECORD). The learnings-diary is RULED (Master + Sparring, both signoffs, 2026-07-14): Ask 1 APPROVED buildable-now (per-project `<project>/learnings/`, schema A.2, cheap+optional, input-only, two-doors rule A.6 binding, six seed entries + a 7th); Ask 2 HELD behind Sparring's prior-art research (charter in §4, operator launches). BUILD is HELD behind v1 - do NOT build the diary until v1 closes (SOW-55). Nothing lands here; this is the durable record so the ruling is not forgotten. Note: root `postmortem/` on disk is arch-sep/SEAM-2's, NOT the ruled `<project>/learnings/` diary - do not conflate. Chain 30->54 contiguous + dated.

DS5-SOW-54-LEARNINGS-DIARY-DECISION-RECORD-FILE-66
