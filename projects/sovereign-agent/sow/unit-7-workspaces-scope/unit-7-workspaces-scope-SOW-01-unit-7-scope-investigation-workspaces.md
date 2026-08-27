---
sow: unit-7-workspaces-scope
n: 1
schema_rev: 17
project: sovereign-agent
incarnation: 6db74563
status: FINDING
lifecycle: RECON
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: A Master ruling either adopts, amends, or rejects the proposed Unit
  7 contract in .unit7/SCOPE-PROPOSAL.md, and in particular resolves open
  question 1 (does Unit 7 mean workspace lifecycle, per book/ch03, or does it
  mean the proactive-wake milestone the SPARRING handover SOW describes,
  which book/ch00 attributes to Unit 9)
restaufwand: 1
standdown_cause: GATE-CLOSED
standdown_ground: This is a scope investigation only; the task explicitly
  forbids production code and branch creation, so the deliverable is this
  proposal plus the open question requiring a ruling before any Unit 7
  implementation stream can begin
next_three_acts:
  - Master reads open question 1 and rules whether Unit 7 = workspace
    lifecycle (this proposal) or Unit 7 = proactive wake (SPARRING handover's
    description), reconciling against book/ch00_first_shift/README.md:116
    ("Pulse ... arrives in Unit 9")
  - If workspace lifecycle is confirmed, a fresh implementation stream is
    opened against the contract in section 3 of the proposal, sized against
    the 17-module / 2304-line / 23-export headroom recorded here
  - If proactive wake is confirmed instead, this proposal is filed as
    SUPERSEDED and the workspace-lifecycle gap (seams a-d below) is
    re-filed as a narrower, later-numbered unit
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: "operator directive 2026-08-27 (Unit 7 scope investigation, stream unit-7/workspaces-scope)"
branch: main
last_head_sow_repo: 534529d0
last_head_work_repo: bc05fd80708372816789128a749da0e9be55758b
issue_first: true
ledger:
  - claim: units-0-6-contract-verified-green-at-bc05fd80
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "cd sovereign-agent && make verify -> 191 passed, 9 deselected;
      modules=23/40 nonblank_lines=3696/6000 root_exports=7/30; doctor
      reports scripted/claude/codex/cursor available; demo store ACCEPTED.
      Matches every number docs/units-0-6-contract.md states for this
      target, reproduced independently rather than copied."
  - claim: unit-7-undefined-in-1x-contract
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "grep -n 'Unit 7' docs/units-0-6-contract.md -> exactly one line
      (140): 'Units 0-6 are ACCEPTED. Unit 7 is authorized.' No definition
      anywhere in that file."
  - claim: workspace-lifecycle-is-the-only-grounded-1x-lead-for-unit-7
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "book/ch03_actor_is_not_a_model/README.md:89 — 'Stronger
      workspace lifecycle policies arrive in Unit 7.' — the only in-tree
      1.x sentence describing what Unit 7 is. Every other 'Unit 7' hit in
      the tree (grep -rn 'Unit ?7' across *.py/*.md/*.toml/*.txt, caches
      excluded) belongs to the 0.x doc set (docs/v0.3-unit7-*.md,
      v0.4-unit7-*.md, v0.5-unit7-*.md, v0.7-unit7-*.md, and cross-refs in
      docs/v0.3-unit3/5/6-*.md, docs/API.md, CHANGELOG.md, .audit/00-BASIS.md)."
  - claim: workspace-policy-field-declared-and-never-consumed
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "src/sovereign_agent/models.py:120 declares
      'workspace_policy: str = \"temporary_directory\"' on Actor. grep -rn
      'workspace_policy' src/ tests/ book/ docs/ -> exactly one hit, the
      declaration itself. Nothing reads it, nothing tests it, no workspace
      is ever actually reclaimed (grep -rn
      'rmtree|shutil|cleanup|tempfile|TemporaryDirectory'
      src/sovereign_agent/*.py src/reference_organizations/store/*.py has
      zero cleanup-shaped hits)."
  - claim: workspace-boundary-is-prose-not-mechanism-for-two-of-four-providers
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "src/sovereign_agent/execution.py:70-73 puts the entire
      boundary into one instruction string inside the assignment envelope
      ('Do not read or write outside this disposable workspace'). Read
      against every adapter's build_invocation: providers/codex.py:105
      passes --sandbox workspace-write (OS-level); providers/cursor.py:82
      passes --workspace <path> only when probed (book's own words: 'not a
      sandbox', ch03 README.md:83-84); providers/claude.py and
      providers/scripted.py set only cwd=request.workspace, with no
      sandbox flag anywhere in this tree."
  - claim: deliverable-path-join-has-no-traversal-check
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "src/sovereign_agent/organization.py:743-751
      (_require_deliverables) does (output / deliverable).is_file() where
      deliverable comes from StatementOfWork.deliverables, typed
      list[str] with no path-safety constraint (models.py:98). TEXTUAL
      finding — absence of a check, not a demonstrated exploit; no
      traversal was executed."
  - claim: sparring-handover-unit7-description-conflicts-with-book-unit9-claim
    state: FINDING
    commit: bc05fd80708372816789128a749da0e9be55758b
    check: "org/projects/sovereign-agent/sow/v1-educational-reboot/v1-educational-reboot-SOW-01-sparring-handover-units-0-6.md
      describes Unit 7 as 'sale -> inventory signal -> deterministic wake
      gate -> pulse -> replenishment created without a human prompt' (a
      corpus-side SOW, org@534529d0). sovereign-agent's own shipped 1.x
      book text, book/ch00_first_shift/README.md:115-117, states in-tree
      today: 'That capacity ... is called Pulse, and it does not exist
      yet. It arrives in Unit 9.' The two documents disagree about which
      unit owns proactive waking; this SOW did not resolve the conflict
      and built its proposal around the book's claim — see open question 1."
---

# SOW-01: Unit 7 scope investigation — workspaces

Scope investigation only, per the operator's brief for stream
`unit-7/workspaces-scope` (the tool normalized this to chain dir
`unit-7-workspaces-scope`; noted below under Discrepancies). No production
code was written, no branch was created, and nothing outside
`sovereign-agent/.unit7/` was modified in the work repo. `.unit7/` is
locally excluded there (`.git/info/exclude`), matching the established
convention already in place for `.unit65/` and `.audit/` in that repo — so
the durable copy of the findings is this SOW, not an uncommitted file in the
work tree.

## Why this SOW exists

`docs/units-0-6-contract.md` says "Unit 7 is authorized" and never defines
it. The referenced 1.x design memo is not in this repository. Every
`docs/v0.*-unit7-*.md` file is 0.x-era and out of scope for 1.x — the task
brief was explicit about this, and I verified it independently (see ledger).
Inventing Unit 7's requirements from the two-word phrase in the mission
brief would reintroduce exactly the defect this project has spent Units 0-6
removing (an acceptance record — or in this case a scope proposal — pointing
at something not checkable in the tree). This SOW investigates what the
codebase actually implies and proposes a contract, with every claim traced
to a citation.

## Baseline

Reproduced independently at `bc05fd80` (`main`, matches the operator's
stated authorized state):

```
$ make verify
...
191 passed, 9 deselected in 20.46s
modules=23/40 nonblank_lines=3696/6000 root_exports=7/30
...
Ready for the offline curriculum. Live providers are optional.
outcome ACCEPTED
```

Matches every number `docs/units-0-6-contract.md` claims. BEHAVIOURAL,
reproduced by me.

## What is actually known about Unit 7 (with citations)

- `docs/units-0-6-contract.md:140` — the only sentence naming Unit 7 in the
  1.x contract: "Units 0-6 are ACCEPTED. Unit 7 is authorized." No
  definition anywhere else in that file.
- `book/ch03_actor_is_not_a_model/README.md:89` — the only in-tree 1.x
  sentence describing what Unit 7 *is*: "Stronger workspace lifecycle
  policies arrive in Unit 7," immediately following an "Isolation warning"
  (README.md:83-86) that `--workspace` selects a directory, is not a
  sandbox, and Chapter 3 relies on "a disposable Sovereign Agent run
  workspace, not an invented provider security guarantee." This matches the
  stream name and is the lead this proposal follows.
- Everything else matching "Unit 7" in the tree is 0.x numbering:
  `docs/v0.3-unit7-governed-execution.md`, `docs/v0.4-unit7-plugins.md`,
  `docs/v0.5-unit7-compat.md`, `docs/v0.7-unit7-secrets.md`, and cross-refs
  in `docs/v0.3-unit3-worker-lifecycle.md:44`,
  `docs/v0.3-unit5-repository.md:43,45`,
  `docs/v0.3-unit6-registry-relay.md:34`, `docs/API.md:120`,
  `CHANGELOG.md:191,195`, `.audit/00-BASIS.md:18`. None describe the 1.x
  line and none were used as a source of requirements here.
- **Not known, stated explicitly rather than filled:** no in-tree design
  memo, no per-unit requirement document, and no acceptance-criteria draft
  for 1.x Unit 7 exists anywhere in this repository.

## The seam: where current code already does workspace-ish work

Four places, all falling short of what a "workspace lifecycle policy" needs
to guarantee:

**(a) Allocation with no lifecycle.**
`src/sovereign_agent/organization.py:245-247` creates
`self.root / ".sovereign" / "runs" / assignment.workspace_id` per assignment
and never removes it — a repo-wide grep for
`rmtree|shutil|cleanup|tempfile|TemporaryDirectory` across
`src/sovereign_agent/*.py` and `src/reference_organizations/store/*.py`
returns no cleanup-shaped hits.

**(b) A declared policy field nothing reads.**
`src/sovereign_agent/models.py:120`:
`workspace_policy: str = "temporary_directory"` on `Actor`. Grep for
`workspace_policy` across `src/`, `tests/`, `book/`, `docs/` returns exactly
one line — the declaration. Nothing branches on it, nothing tests it. This
is the clearest textual sign the model layer anticipated a workspace
lifecycle policy that was never implemented.

**(c) The boundary is a sentence, not a mechanism, for two of four
providers.**
`src/sovereign_agent/execution.py:70-73` puts the entire workspace boundary
into one prose string inside the assignment envelope. Reading every
adapter's `build_invocation`: `providers/codex.py:105` passes `--sandbox
workspace-write` (OS-level); `providers/cursor.py:82` passes `--workspace
<path>` only when probed, and even then "is not a sandbox" per the book's
own words; `providers/claude.py` and `providers/scripted.py` set only
`cwd=request.workspace` with no sandbox flag in this tree at all.

**(d) Deliverable path joins are not traversal-checked.**
`src/sovereign_agent/organization.py:743-751` (`_require_deliverables`)
does `(output / deliverable).is_file()` where `deliverable` comes from
`StatementOfWork.deliverables`, typed `list[str]` (`models.py:98`) with no
constraint against `..` segments or absolute paths. TEXTUAL — absence of a
check, not a demonstrated exploit.

## Proposed Unit 7 contract (in the style of docs/units-0-6-contract.md)

1. **A workspace has a defined lifetime tied to its assignment's terminal
   state** — reclaimable once `COMPLETED`/`FAILED`/`BLOCKED` is reached, on
   a schedule the organization controls. Resolves (a).
2. **`Actor.workspace_policy` must be either enforced or removed** — a field
   naming a policy nothing consults is the exact name/value-mismatch defect
   class Units 0-6 spent its review chain removing. Resolves (b).
3. **The declared workspace boundary must be provable, not just asserted** —
   for providers with no OS-level containment (Claude Code, `scripted`
   today), the organization must be able to *detect after the fact* that
   files outside the assigned workspace were touched, phrased as
   "detected," not "prevented" where prevention isn't provable — mirroring
   how `docs/rulings/2026-08-26-deferral-unit4-fencing.md` refuses to
   overstate its own mailbox property. Resolves (c).
4. **Deliverable and workspace-relative paths must be validated against
   traversal before any filesystem join** — fail-closed via a `Refusal`,
   using resolved-path containment (`Path.resolve()` under the root), not a
   string-prefix check. Resolves (d).
5. **Every property holds identically across all four providers** using the
   existing deterministic fixture/fake-executable pattern from Unit 6 — no
   new credential dependency, no relaxation of
   `docs/rulings/2026-08-26-deferral-unit6-smokes.md`'s "default CI needs no
   credential" rule.

## Explicit non-scope

- **Unit 8** (supervisor, multi-process fencing, hard-kill recovery) — none
  of the above needs more than one process per actor or a fencing token;
  reclaim in property 1 runs in the same single process already writing
  receipts synchronously in `run_assignment`. Surviving the acting process's
  own hard kill stays Unit 8 territory per
  `docs/units-0-6-contract.md:83-84`.
- **Unit 9** (Pulse / proactive waking) —
  `book/ch00_first_shift/README.md:115-117` states in-tree, today, that
  Pulse "does not exist yet. It arrives in Unit 9." Nothing here simulates a
  `pulse.*` event or unprompted assignment creation.
- **Unit 12** (credentialed provider smokes) — nothing here claims or
  requires live-provider evidence; property 5 re-affirms the existing
  fixture/fake-executable pattern.

## How it would be checked

Deterministic commands in the style `docs/units-0-6-contract.md` already
uses, none requiring a credential — full command list with fault-injection
and mutation-check variants for all five properties is in
`.unit7/SCOPE-PROPOSAL.md` section 5 (local, excluded file; reproducible
from this SOW's citations without it). Summary: baseline suite + budget
script must stay green; a new `tests/test_workspace_lifecycle.py` would
cover reclaim-on-terminal-state (plus a fault-injection variant proving a
non-terminal assignment's workspace survives), workspace_policy branching
(or its removal), detection of an out-of-workspace write (mutation-checked
against a legitimate in-workspace write), and traversal refusal (mutation-
checked against a legitimate nested deliverable path) — run across all four
providers with no live credential in the environment.

## Budget impact

At `bc05fd80`: `modules=23/40 nonblank_lines=3696/6000 root_exports=7/30`
(method: `scripts/verify_source_budget.py`, read in full — `rglob` module
count, `.strip()` nonblank lines, literal `__all__` for exports).
Headroom: 17 modules, 2304 nonblank lines, 23 root exports. Comparable
existing modules (`checks.py`, 238 lines, three domain checks plus a
dispatcher) suggest a workspace-lifecycle module plus small additions to
`execution.py`/`organization.py` would consume a small single-digit
fraction of headroom on every axis — not sized further, since sizing an
unbuilt implementation would itself be an unverified count.

## Open questions for the Master (required section, not empty)

1. **Highest-consequence: does "Unit 7" mean workspace lifecycle (this
   proposal, grounded in `book/ch03...README.md:89`) or does it mean the
   proactive-wake milestone?** The SPARRING handover SOW
   (`org/projects/sovereign-agent/sow/v1-educational-reboot/...-SOW-01-...md`,
   filed the same day as this stream) describes Unit 7 as "sale -> inventory
   signal -> deterministic wake gate -> pulse -> replenishment created
   without a human prompt" — but the shipped 1.x book
   (`book/ch00_first_shift/README.md:116`) says Pulse "arrives in Unit 9."
   I built this proposal on the book's claim, since it is shipped 1.x
   content rather than one seat's handover note, and flagged the handover's
   description as unresolved rather than silently adopting or discarding
   either. If Unit 7 is actually the proactive-wake milestone, this entire
   proposal targets the wrong unit and needs to be re-filed against
   whichever unit number Pulse gains once this is ruled.
2. **Scope width** — is Unit 7 meant to be narrowly workspace-lifecycle (as
   proposed) or a larger governed-execution-hardening pass that would also
   grow property 3 into something bigger than a detection mechanism?
2b. **Whether resolving `workspace_policy` (enforce vs. delete) is Unit 7's
   decision or a prerequisite ruling** — no prior ruling on that field was
   found.
3. **Reclaim scheduling** — synchronous at the end of `run_assignment`
   (simplest, single-process) or a sweep pattern (mirroring the mailbox
   `inbox()` sweep from Unit 4, per
   `docs/rulings/2026-08-26-deferral-unit4-fencing.md`)? Nothing in-tree
   specifies this.
4. **Reclaim vs. audit retention** — does "reclaim" mean deleting the whole
   workspace directory including `receipt.json` and `provider-raw/` logs, or
   preserving those for post-hoc review? `_require_deliverables` and receipt
   persistence both read from the workspace/output tree; an aggressive
   reclaim could break re-verification. Needs a ruling, not a guess.

## Discrepancies from the spawn message

The operator's task named the stream `unit-7/workspaces-scope`.
`zeo --locate unit-7/workspaces-scope` reported no chain dir and could not
create one under that literal string (a `/` is not a valid single
path-segment chain name); `zeo sow new sovereign-agent
unit-7-workspaces-scope` created and the tool now recognizes
`unit-7-workspaces-scope` as this stream's real chain dir. Following
doctrine's own instruction that a spawn message disagreeing with the tool is
wrong, I used the tool's normalized form and record the mismatch here rather
than silently substituting it.

## Channel audit

All decisions/open-questions this session are filed in this SOW chain: yes.
No ruling-request or decision was communicated only in chat.
