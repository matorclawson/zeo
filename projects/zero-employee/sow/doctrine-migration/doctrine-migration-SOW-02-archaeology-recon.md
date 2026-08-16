---
sow: doctrine-migration
project: zero-employee
rev: a
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: doctrine-migration-SOW-01-make-local-doctrine-migration-first-class.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'zeo --skill' projects/zero-employee/sow/doctrine-migration/doctrine-migration-SOW-01-make-local-doctrine-migration-first-class.md → hit at line 156 ('The installed CLI advertises a narrow skill/boot currency grader.'); live re-run today: zeo --skill authoring/sow-authoring-SKILL.md → 'zeo: pass a file/dir to lint, or run `zeo` for orientation / `zeo help` for commands.' — claim independently reproduces"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — doctrine-migration (SOW-01: make local doctrine migration first class)

RULING-241 chain-archaeology program, read-only variant. **This stream is NOT dark and NOT
closed.** `zeo --locate doctrine-migration` (run this session) reports `status:DESIGN`, 1 file,
`YOUR NEXT n: 2 supersedes: 1` — a live DESIGN-MEMO with no successor rev yet. This RECON is a
snapshot of what the chain contains so far; it changes nothing, implies no closure, and files no
stub. `zeo --inbox doctrine-migration` this session: **1 document, all readable, 0 truly open · 0
answered-by-ruling · 0 resolved · 0 by-supersession.** No `learnings/doctrine-migration/` directory
exists (checked, absent — `ls` errors `No such file or directory`).

## Birth order — 1 file, read to EOF this session; count matches disk

`ls projects/zero-employee/sow/doctrine-migration/` returns exactly one file before this RECON:
`doctrine-migration-SOW-01-make-local-doctrine-migration-first-class.md` (250 lines, read in full).
`git log --diff-filter=A --format='%h %ad %s' --date=short` on that path shows a single add: `ad4ef88
2026-08-09 "issue local doctrine migration stream"`. One file, one birth. **N=1.**

Frontmatter (`:1-21`) declares `genre: sow`, `status: DESIGN`, `lifecycle: DESIGN-MEMO`,
`done_when:` (`:11`), `restaufwand: 6` (`:12`), and a `next_three_acts:` list (`:17-20`) — none of
whose three acts show evidence of execution in this dir (no synthetic fixtures, no implementation
files, no second rev exist under `projects/zero-employee/sow/doctrine-migration/`).

**No `ledger:` key anywhere in the frontmatter** — confirmed via `grep -n "ledger:"
doctrine-migration-SOW-01-...md` → zero hits. The canonical schema (CLAUDE.md §14) calls the ledger
"THE KEYSTONE" for a `genre: sow` document; SOW-01 declares `genre: sow` (`:10`) yet carries none.
Every claim in the body (the profrodai reproduction, the five stale files, the skill-grader
fallthrough) is therefore prose-only with no `commit`/`check` binding inside this document.

## 3a — The DoD as first stated, and what the last (only) rev claims

First and only statement of the DoD, `done_when` (`:11`): *"installed zeo can migrate stale locally
authored skill and boot doctrine to current canonical, refuses inherited doctrine into the local
path, and its single-document currency grader works."* Elaborated into ten numbered criteria under
`## Done` (`:231-244`), ending in the product invariant at `:246-249`: *"If ZEO can identify a
governance instrument as stale, it must provide the bounded migration mechanism appropriate to that
instrument's provenance, or state why it cannot safely migrate it."*

There is no later rev to claim anything different — `status: DESIGN` is the chain's only word on its
own state, and nothing in this dir, in `zeo --inbox doctrine-migration`, or on the board shows any of
the ten `## Done` criteria met. `restaufwand: 6` (`:12`) is the sole initial work-remaining estimate;
no rev has revised it. `next_three_acts` (`:17-20`) — reproduce with synthetic fixtures, design and
implement the migration, prove the ten required tests — is stated as the plan, not as work performed.

**One sub-claim of the DoD independently checked live, this session, matches the doc.** The DoD's
third clause ("its single-document currency grader works") is asserted broken at `:154-165`
("invoking the documented single-file skill grading path fell through to generic CLI help instead of
returning a verdict"). Live re-run today: `zeo --skill authoring/sow-authoring-SKILL.md` →
`zeo: pass a file/dir to lint, or run 'zeo' for orientation / 'zeo help' for commands.` — the
documented `--skill <p>` flag (present in `zeo help --all` output, "Grade a specific skill/boot doc
for currency") still falls through to generic help. The chain's own claim reproduces independently of
the chain.

## 3b — Ideas raised and dropped

**Not applicable — N=1, no later rev exists to check a carry-forward against.** "Dropped" requires an
idea present in one rev and absent from a subsequent one; this chain has exactly one file and no
sibling has ever superseded it (confirmed above). Nothing in SOW-01 can be shown absent from a "next
rev" because no next rev exists yet. All content — the three-migration-systems taxonomy (`:60-88`),
the classification-before-mutation rule (`:89-103`), the ten required-tests list (`:182-196`), the ten
non-goals (`:216-229`) — is still live inside this single, unexecuted rev.

## 3c — Claims asserted without a check

Genre is `sow` but the frontmatter carries no `ledger:` key at all (see above) — every claim below is
a factual assertion stated as ground with no `commit`/`check` binding anywhere in this document.

- `:38` — "The defect was reproduced in `profrodai/org` at canonical Rev 17." No check cited in the
  document. Independently verified this session against the live `/Users/rodbot/code/profrodai/org`
  checkout (outside this corpus, not re-greppable from here): all five files listed at `:51-55`
  (`authoring/article-authoring-SKILL.md`, `authoring/thought-authoring-SKILL.md`,
  `roles/BOOT-PROFROD-MASTER.md`, `roles/BOOT-SPARRING.md`,
  `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`) exist and each declares `Teaches CLAUDE.md Rev 16` in
  its header line, matching the claim at `:49` ("Five intentionally local instruments still declare
  Rev 16"). The reproduction claim holds, but the binding lives outside this document, not inside it.
- `:57-58` — "`zeo --resync-check` classifies those local instruments as `SKIP`. That is correct
  inherited-resync behavior." No command output, no `check:` field, no commit cited in the document
  for this specific classification claim.
- `:158-159` — "invoking the documented single-file skill grading path fell through to generic CLI
  help instead of returning a verdict for the requested document." No check cited in the document;
  independently verified live this session (see 3a above) — still reproduces as of today, canonical
  `main @6d7535a`.
- `:126-139` ("Claimant and gate") — asserts a five-point contract for a model claimant ("the
  claimant never declares its own output current," "ZEO's deterministic governance grader is the exit
  gate") as a design requirement, not a tested behavior — no implementation exists yet in this dir to
  check it against (consistent with 3a: nothing built).

## 3d — Open questions answered in prose

**None found.** `grep -n "?" doctrine-migration-SOW-01-...md` returns zero matches — the document
poses no explicit open questions in its own prose to answer.

## 3e — Blocked / held / deferred to a ruling

**Nothing in the chain is stated as blocked, held, or deferred to a ruling.** `grep -niE
"block|defer|ruling|hold"` on the file matches only two incidental filename tokens
(`authoring/ruling-authoring-SKILL.md` at `:43`, an inherited-instrument list entry; and
`DOCS-SORT-SOW-62-ruling-skill-and-drift.md` at `:178`, a prior-art recon pointer) — neither is a
deferral inside this chain. `zeo --inbox doctrine-migration`'s `0 truly open · 0 answered-by-ruling ·
0 resolved · 0 by-supersession` confirms independently: nothing has ever been submitted to or
answered by a ruling from this stream.
