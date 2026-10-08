---
sow: zeo-sparring
project: zeo
rev: 1
n: 22
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: 21
status: RULING-REQUESTED
lifecycle: ESCALATION
execution_model: RELAY
issue_first: true
done_when: "a ruling or co-sign lands naming this SOW in requested_by, OR a later rev of this chain cites it - the fork below is not this seat's to close alone"
restaufwand: 72
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: main
last_host: matormini-01
last_head_sow_repo: 8518cd8
last_head_work_repo: a961ab4
next_three_acts: ["co-signer rules the tree and the linter scope", "on cut: build tools/zeo-lint.py + Makefile + CLAUDE.md, self-tested against the 30 landed units", "fold the 17 dossiers into sources/ once they leave the old host"]
ledger:
  - claim: charter-for-the-72-landed
    state: SHIPPED
    commit: profrodai/zeo@a961ab4
    check: "none - human reading; no automated gate exists for a syllabus proposal. Landed at theory/ZEO-COURSE-CHARTER-W06-W17.md, 144 lines, sha 552d49d6 VERIFIED AFTER WRITE (the transport correction: downloads land browser-side, execution is host-side, so deliverables are heredocs and the sha gate now proves the PASTE). Answers intake 2026-08-07-course-body-complete in its own terms."
  - claim: repo-restructure-and-linter-proposed-for-cosign
    state: FINDING
    commit: self
    check: "OPERATOR DIRECTION, 2026-08-07, verbatim: 'wouldn't it be better that we gather all raw sources and we structure things within a single repo and we provide a hierarchy? also you need to provide a linter to validate the yaml markdown that claude code will write, it is much better that everything happens in a self contained repo... lets focus on structuring the repo to make it world class for this with all necessary materials, directory hierarchy, what goes where, etc, and that we provide the deterministic tools such that it knows that all is correct'. PROPOSED TREE: sources/ (modules M01-M16, controlling C01-C08, harness H01-H08, external, INDEX.md) = RAW GROUND, never edited by an authoring pass · theory/ = GOVERNANCE (architecture Revs, charter, briefs) · course/W01-W17 + course/library/ = PRODUCT · tools/zeo-lint.py + Makefile = THE GATE · CLAUDE.md at root = the seat's navigation. SEAM: a unit CITES a source, never copies it; a Rev DECIDES, never teaches. LINTER SCOPE, all deterministic, no model: (1) shape 17x6 slots complete (2) filename/frontmatter/path agree (3) frontmatter schema+enums (4) source_brief and sources/ citations resolve (5) internal links resolve (6) exactly one VIDEO-EMBED (7) ROT marker present where a version/product is named (8) duration band by word count (9) the nebius NOT-THIS-COURSE header present (10) coverage report - units/102 and restaufwand MEASURED. make verify runs 1-9, prints 10. It proves STRUCTURE AND CONFORMANCE, NEVER TEACHING QUALITY; unit claims keep filing check: none - human reading."
  - claim: the-fork-this-seat-will-not-close-alone
    state: FINDING
    commit: self
    check: "THREE QUESTIONS FOR THE CO-SIGNER, with this seat's lean stated. (a) INSTRUMENT HOME: the stream-instruments ruling puts proof-instruments at the org repo and NEVER in a work tree, but carves out product tooling as a separate decision. LEAN: zeo-lint is PRODUCT tooling for zeo's own artifacts - it ships in profrodai/zeo/tools/ and gives that repo the make verify it has never had; sow-lint remains the corpus instrument and is untouched. If the co-signer reads it as an instrument, it belongs in org and is invoked reference-at-use instead - their call, and the two shapes are not equivalent. (b) SOURCES IN THE WORK REPO: consolidating dossiers into zeo/sources/ makes the repo self-contained (the operator's stated goal) and DISSOLVES the 11-concept-unit blocker filed at SOW-21 - but it MOVES material that currently lives in profrodai/brand, another tree with its own owner. This seat does not move another tree's files; the co-signer or the operator authorises the relocation, and the old-host commit-and-push is still required first either way. (c) CLAUDE.md AT THE WORK REPO ROOT: correct per the new per-repo config pattern (org@1d29516 distinguishes CORPUS from WORK repos), but it is a doctrine surface in a work tree and this lane will not author one unruled. LEAN: yes, scoped to navigation and the unit spec, citing not restating fleet doctrine."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-22 - the restructure, up for co-sign before it is built

Execution model: RELAY. The operator has directed a self-contained repo with a
deterministic gate; this seat has designed it and will not build it unsigned,
because the tree binds every future seat in this repo and two of its three
questions touch other lanes' ground (the instrument home, brand's files).

Tuesday 2026-08-11 remains unaffected: W01 and W02 are landed and taught from
the pages as they stand. Nothing in this request blocks the class.

Next id: SP-ZEO-94. Channel audit: all decisions and requests this session are
filed in the chain: yes.

- Sparring (zeo lane) - 2026-08-07
