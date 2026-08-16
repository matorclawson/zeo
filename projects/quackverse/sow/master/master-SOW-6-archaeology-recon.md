---
sow: master
project: quackverse
rev: a
n: 6
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: master-SOW-2-execution-kanban-rev3.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb
last_head_work_repo: 87703cb
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'contracts/capabilities' projects/quackverse/sow/master/master-SOW-4-master-document-rev1.md → hit at line 177; grep -n 'contracts/capabilities' projects/quackverse/sow/master/master-SOW-5-master-document-rev2.md → absent"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — quackverse/master (Master Architecture Document + Execution Kanban chain)

RULING-241 chain-archaeology program. This stream was DARK (pre-schema, confirmed
`pre-schema quackverse/master (5 files)` via `zeo --triage .` this session). Read all 5 files to
EOF this session — count matches disk. `zeo --inbox master` does not scope by project (it returns
a cross-project aggregate keyed only on the literal stream-id `master`, which collides with the
unrelated `ducktyper/master` chain — its "SOW-45 <- RULING-222" result is ducktyper's, not
quackverse's; recorded here as a tool-scoping gap, not a quackverse finding). No
`learnings/quackverse/` or `learnings/master/` dir scoped to this project exists — the only
`learnings/master/` in the corpus is ducktyper's (sow-refs are `SFX-VAULT-*`), confirmed by
`grep -l quackverse learnings/master/*.md` → only one file, and its body is unrelated SFX-vault
content, not this chain's.

## Birth order (content-based — git birth-commit order lies twice over)

All 5 files were added to git in ONE commit each, but not the commit their content implies:
- `git log --diff-filter=A -- <file>` on the CURRENT paths returns the same commit, `38b100c
  2026-08-09 "migrating sows to latest schema"`, for all five — a bulk rename, not authorship.
- Following the rename (`git show 38b100c --name-status`) to the PRE-migration paths
  (`projects/quackverse/sow/QuackVerse-*.md`) and re-running `git log --diff-filter=A` there:
  four files (Custom-Linter-Strategy, Execution-Kanban, Master-Document-Rev1,
  Master-Document-Rev2) were ALL added in one earlier commit, `10b3292 2026-07-02 "adding sows for
  the quackverse"` — again one commit, not authorship order, for four documents whose own content
  states one supersedes the other (Rev2 line 3: "Supersedes Rev 1"). The fifth,
  Execution-Kanban-Rev3, was added in a distinct commit `3bef605 2026-07-10`.
- True order is established from content only: `master-SOW-5-master-document-rev2.md:3` opens
  "**Revision:** Rev 2. **Supersedes Rev 1**" — so SOW-4 (Rev 1) precedes SOW-5 (Rev 2).
  `master-SOW-5-master-document-rev2.md:163` cites `QuackVerse-Custom-Linter-Strategy.md` as a
  companion handout for its own §V-bis, and `master-SOW-1-custom-linter-strategy.md:3` cites
  "the QuackVerse master document (Rev 2, PART V-bis)" back — a same-era companion pair, SOW-1
  written to accompany/elaborate SOW-5. `master-SOW-3-execution-kanban.md:3` cites "The master
  document (Rev 2)... are the governing artifacts" and `:46` directs building linters "from
  `QuackVerse-Custom-Linter-Strategy.md`" — so SOW-3 postdates both SOW-5 and SOW-1.
  `master-SOW-2-execution-kanban-rev3.md:4` states outright: "**Supersedes:**
  QuackVerse-Execution-Kanban.md (Rev 1). Rev 2 was drafted but never landed (a broken heredoc
  paste wrote nothing); the live board goes Rev 1 -> Rev 3" — confirming SOW-3 is "Rev 1" of the
  kanban and SOW-2 is "Rev 3", with a "Rev 2" that was never filed at all (an admitted gap, not a
  missing file this fact-finder failed to find).

**True birth order:** `master-SOW-4` (Master Doc Rev 1) -> `master-SOW-5` (Master Doc Rev 2) ->
`master-SOW-1` (Custom Linter Strategy) -> `master-SOW-3` (Execution Kanban, "Rev 1") ->
`master-SOW-2` (Execution Kanban Rev 3). The filenames' own numbers (1–5) do not track this order
at all; only the content does.

## 3a — The DoD as first stated, and what the last rev claims

This chain is two governing documents (architecture doctrine) feeding one execution plan
(kanban), not a single build stream, so its DoD is the kanban's, first stated at
`master-SOW-3-execution-kanban.md:98-104` ("GATING & ORDER"): Track C (linters) and Track D (first
HUD) start immediately; Track A (`core/fs` completion) starts once C exists; Track B
(forward-fixes) runs partly parallel; **"QuackResearch Act 2 build does NOT start until A + B are
green."** Each track additionally states its own "Done when" (`master-SOW-3:52` Track C, `:69`
Track A, `:82` Track B, `:94` Track D).

The last rev in this dir, `master-SOW-2-execution-kanban-rev3.md` (`Created: 2026-07-09 ·
Last-updated: 2026-07-09 · Status: ACTIVE`, line 3), claims: (1) Track D is DONE — "comic buffer is
1. Off the active board" (line 7); (2) the base for A/B/C is corrected and CERTIFIED to
`origin/feat/7-quacktools-descriptions @ a0797158` (line 8); (3) three worktrees/branches for A/B/C
are named and ready to cut (lines 28-30). It does **not** claim A, B, or C shipped — the chain's
own last word is "provisioned to start," not "finished."

**External corroboration the plan actually executed** (outside this dir, recorded here per §6a
instrument doctrine rather than assumed): `projects/quackverse/sow/track-a/SOW-TrackA-core-fs-completion-Rev1.md:8`
cites this chain's `master-SOW-2-execution-kanban-rev3.md` (there named
`QuackVerse-Execution-Kanban-Rev3.md`) as governing artifact #7, and its charter-bundle line 6
independently states the same fs-brief-filename correction this chain makes at `master-SOW-2:14`
("governing-doc references to -Rev2 resolve to THIS file") — i.e. a downstream stream's own SOW
confirms it inherited this chain's correction verbatim. `projects/quackverse/sow/track-a/` runs to
at least SOW-39; `projects/quackverse/sow/track-c/`, `fs-test-suite-fix/`, `coverage-90/`,
`lint-mypy-backlog/`, `repo-hygiene/` all exist and post-date this chain. So the plan this chain
authored did launch and ran for weeks — but that fact lives entirely outside `master/`'s own dir;
nothing inside `master/` itself records a track landing.

## 3b — Ideas raised and dropped

**i. `[REV 2 — contracts/capabilities]` — raised Rev 1, never answered anywhere later.**
Raised `master-SOW-4-master-document-rev1.md:177`: "How do `contracts/capabilities` relate to the
entry-point integrations — one mechanism or two? (Recon flagged this as unresolved.)" Rev 2
resolves every one of Rev 1's other six `[REV 2 — CHAD]` open slots via explicit "Chad consensus"
brackets (registries `master-SOW-5:91`, plugin kinds `:57`, runner `:135`, config `:138`,
versioning `:99`) — but this one is absent. Grepped the full chain:
`grep -rn "contracts/capabilities" projects/quackverse/sow/master/*.md` → the ONLY hit is
`master-SOW-4:177` itself. It vanishes at the very next rev (`master-SOW-5`, Rev 2) and stays
absent through `master-SOW-1`, `master-SOW-3`, `master-SOW-2`. No stated reason for the drop —
unlike the other six slots, which are each named and then resolved, this one is simply not
mentioned again.

**ii. The Capability-vs-Tool skill document — raised twice, never chartered as work.**
Raised `master-SOW-1-custom-linter-strategy.md:74-85` ("THE JUDGMENT HALF... a skill document a
little Claude consults... Outline for that skill doc (to be written as its own artifact)") and
independently in `master-SOW-5-master-document-rev2.md:149-163` ("What is a linter vs what is a
skill-doc judgment... Detail lives in a separate handout"). Both treat it as a real, named
deliverable. It never appears in the execution plan: `grep -n skill
projects/quackverse/sow/master/master-SOW-3-execution-kanban.md
projects/quackverse/sow/master/master-SOW-2-execution-kanban-rev3.md` → no hits in either. Track
C's directive (`master-SOW-3:42-54`) builds only the Tier-1 linters — the skill doc has no track,
no Claude, no "done when." Last appears (as a plan) at `master-SOW-5:163`; absent from every later
file in the chain.

## 3c — Claims asserted without a check

**i. The fs brief's filename — asserted twice as `-Rev2.md`, corrected on the third rev with no
stated verification method for either version.** `master-SOW-4-master-document-rev1.md:103` and
`master-SOW-5-master-document-rev2.md:117` both cite the binding fs brief as
`quack_core-fs-Vision-Invariants-Brief-Rev2.md` ("architect-confirmed") — asserted, no `ls`/grep
shown. `master-SOW-2-execution-kanban-rev3.md:14` (item 8) reverses it: "stream A's binding brief
is `.../quackresearch/quack_core-fs-Vision-Invariants-Brief.md` (the **un-suffixed** file that
EXISTS); governing-doc references to -Rev2 resolve to it" — i.e. the file two prior revs pointed
to by name does not exist under that name. Neither the original claim nor its correction cites a
runnable check inside this chain; the correction is corroborated only externally
(`projects/quackresearch/sow/research/research-SOW-12-quack_core-fs-vision-invariants-brief.md`
exists un-suffixed; no `-Rev2` file exists anywhere in the corpus — `find . -iname
'*quack_core-fs-Vision-Invariants-Brief*'` returns exactly that one file).

**ii. Track D "DONE" — asserted with no citation.** `master-SOW-2-execution-kanban-rev3.md:7`: "1.
Track D (first HUD by hand) is DONE — comic buffer is 1. Off the active board." No commit, no
artifact path, no render pointer — the chain's only completion claim, and it carries none of the
three things a SHIPPED claim needs (commit, check, or an explicit "none — reason"). This predates
the schema that would have required those fields, but the claim itself is exactly the un-grounded
"done" §14/schema was written to catch.

## 3d — Open questions answered in prose

Rev 1's `PART VII — OPEN SLOTS FOR REV 2` (`master-SOW-4:171-180`) poses seven questions; six are
answered in Rev 2 as explicit "Chad consensus" brackets (the seventh, contracts/capabilities, is
the 3b.i drop):
- `master-SOW-4:174` ("Were two registries deliberate or convergent?") -> answered
  `master-SOW-5:91` ("the two registries... were a conceptually-deliberate split... that was NEVER
  reconciled; drifted into duplication").
- `master-SOW-4:175` ("Did the December design ever distinguish Plugin from Tool?") -> answered
  `master-SOW-5:57` ("plugin kinds — Command/Workflow/Extension/Provider/Configurable — were
  mostly aspirational scaffolding; only Provider... had real traction").
- `master-SOW-4:178` ("Was `quack-runner` meant to be its own package?") -> answered
  `master-SOW-5:135` ("runner = local execution engine... was meant to be its own installable
  package... packaging never finished").
- `master-SOW-4:179` ("config/ kernel boundary") -> answered `master-SOW-5:138` ("kernel stays
  generic... must NOT accumulate per-tool settings; per-tool config lives namespaced under
  `custom[tool_name]`").
- `master-SOW-4:180` ("Was a pip-release/versioning discipline ever intended?") -> answered
  `master-SOW-5:99` ("no formal versioning existed in December — this discipline is net-new and
  authoritative").

## 3e — Blocked / held / deferred to a ruling

Nothing in this chain is deferred to a Master ruling — it is pre-ruling-machinery governance
prose (2026-07-02 to 2026-07-10), and `zeo --inbox master` returns no quackverse-scoped result to
check against (see the tool-scoping note above). One explicit ruling-gate IS named, aimed at a
downstream stream rather than at this chain itself: `master-SOW-2-execution-kanban-rev3.md:11`
(item 5), "Track A ruling gate: stream A must recon EVERY `*Result` type's live shape and get a
Master ruling on whether content-bearing results (`ReadResult`/`DataResult`) keep an inline
payload BEFORE deleting `.data`." Checked whether that ruling landed: `projects/quackverse/ruling/`
contains `RULING-242-...datresult-subscript-bug-confirmed...` and
`RULING-243-...seventh-bug-is-a-stale-branch...`, both about `DataResult`/`.data` defects found
much later (per their own titles, "sixth"/"seventh in the family" of a bug series) — evidence the
inline-payload question was eventually engaged by the ruling track, but neither ruling is the
up-front "keep or drop inline payload before deleting .data" gate this chain asked for; this
fact-finder found no ruling in the corpus resolving that specific up-front question. Recorded as
open per this chain's own bytes; not adjudicated here.

Separately, `master-SOW-2-execution-kanban-rev3.md:39` names a parallel non-blocking dispatch:
"Dispatch `Questions-for-Chad-fs-Refactor-Intent.md` — de-risks Track A's ruling gate; not a hard
block." That file exists, migrated to a sibling project's dir:
`projects/quackresearch/sow/research/research-SOW-3-questions-for-chad-fs-refactor-intent.md`
(confirmed by title match — its own header is "Questions for Chad — `quack_core.fs` refactor
(intent extraction, fs-only)", and its §A.1 asks exactly the `ReadResult`/`DataResult`
inline-payload question the ruling-gate above names) — so the dispatch this chain called for was
in fact authored; whether it was answered is outside this recon's scope (a `quackresearch/research`
question, not this chain's).
