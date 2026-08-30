---
sow: unit-11-store-expansion-pilot-start
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: bf560efa
created: 2026-08-30
updated: 2026-08-30
supersedes:
requested_by: "spawn message citing docs/sows/sovereign-agent-v1-unit11-store-expansion-pilot-start.md on sovereign-agent, merged Unit 11 SOW commit 5933eb75edaa4b00bfaaaffaa6d87ccf33f2e389"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-11/store-expansion-pilot-start
last_host: rodbot-desktop
last_head_sow_repo: 2d5aab7f
last_head_work_repo: bf21a66
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "full gate green at sovereign-agent@bf21a66 (uv lock --check; make verify: format/lint/mypy clean, pytest 353 passed/9 deselected, runtime-deps -> pydantic only, budget 27/40|6208/6250|7/30, CLI --help/doctor/demo all pass; verify_curriculum.py run twice consecutively -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve' both times; git diff --check -> exit 0 including staged new files; clean wheel build, installed into an isolated Python 3.14 venv outside the source tree, --help/doctor/demo all run successfully from that installed wheel) -- all commands re-run and read directly this session, not assumed from a prior turn"
next_three_acts: ["Master independently reads the implementation diff and re-runs the full gate from a clean clone, per the governing SOW's own review ritual (it does not substitute Master's own mutation-testing pass for this stream's)", "Master independently reproduces all four mutation checks named below from scratch (cross-SKU contamination, duplicate pilot-start, Chapter 12 real-pilot-identity leak, fabricated pilot.started event) before treating any of them as settled", "Master opens the PR naming this exact head (sovereign-agent@bf21a66) and routes it through Sparring review per the governing SOW's ritual -- not opened by this stream"]
ledger:
  - claim: multi-sku-catalog-additive-no-new-core-primitives
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "seed_catalog/CatalogEntry/DEFAULT_CATALOG added to src/reference_organizations/store/__init__.py; seed() left byte-for-byte unchanged (26 pre-existing call sites depend on its single-SKU-TEA contract); record_sale/store_wake_gate/apply_restock/run_pulse_once required zero code changes -- confirmed by grep and direct read, not assumed"
    gate: "make verify"
  - claim: multi-sku-isolation-matrix-all-six-surfaces-real-tests
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "python -m pytest -q tests/test_store_multi_sku.py -> 12 passed, including test_two_real_connections_racing_two_different_skus_create_two_canonical_sows (real, separate Database/Organization connections racing via threading.Barrier, no mocks)"
    gate: "make verify"
  - claim: pilot-start-mechanism-atomic-idempotent-fail-closed
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "python -m pytest -q tests/test_pilot.py -> 9 passed: fresh start, idempotent same-id replay (incl. across a database reopen), fail-closed refusal on a different active pilot_id, no orphaned row on a refused start, atomic terminal persistence, real two-connection concurrency for both the same-identity and different-identity cases, and a fabricated pilot.started event proven to create no real pilots row"
    gate: "make verify"
  - claim: chapters-8-12-land-execute-chain-coherently
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "python scripts/verify_curriculum.py -> 'curriculum sound: 13 chapters, 13 exercises executed, all links resolve', run twice consecutively; every new chapter's solution.py run directly and its real captured output used verbatim in that chapter's own README 'Expected observations' block"
    gate: "make verify"
  - claim: chapter-12-mechanically-cannot-reach-real-pilot
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "new check_pilot_disposable_identity guard in scripts/verify_curriculum.py refuses any Chapter 12 exercise run whose own pilots row lacks the reserved book-ch12-exercise- prefix; mutation-tested directly (see mutation-check ledger entry below)"
    gate: "python scripts/verify_curriculum.py"
  - claim: required-chapters-extended-8-to-13-existing-guards-unweakened
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "scripts/verify_curriculum.py REQUIRED_CHAPTERS/RUNNABLE/RUNNABLE_ARGS grown from 8 to 13 entries, same pattern Unit 10 used growing 4->8; every pre-existing mechanical guarantee (chapter-scoped Pulse guard, instructor-note structure, chapter-sequence coherence, frontmatter absence, import-not-copy, execute-not-merely-import) verified still applying to all 13 chapters by the same passing verify_curriculum.py run"
    gate: "python scripts/verify_curriculum.py"
  - claim: mutation-checks-for-every-new-guarantee-falsified-and-restored
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "four mutation cycles, each: broken, confirmed landed via diff against a pristine backup, confirmed caught, restored to byte-identical (diff exit 0), gate reconfirmed green -- (1) Chapter 12 pilot id changed to a non-reserved value, caught by check_pilot_disposable_identity; (2) store_wake_gate's subject==sku filter dropped (cross-SKU contamination), 6/12 test_store_multi_sku.py tests correctly failed, restored to 12/12; (3) start_pilot's plain INSERT changed to INSERT OR REPLACE (defeats CAS idempotency), 3/8 test_pilot.py tests correctly failed (the pilots table's own append-only trigger from migration 16 additionally caught the attempted replace at the DB boundary), restored to 8/8 (9/9 after the fabrication test was added); (4) a fabricated pilot.started event via direct append_event, bypassing start_pilot entirely, confirmed to create no pilots row -- now pinned as test_a_fabricated_pilot_started_event_creates_no_real_pilots_row"
    gate: "make verify"
  - claim: budget-respected-no-amendment-needed
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "python scripts/verify_source_budget.py -> modules=27/40 nonblank_lines=6208/6250 root_exports=7/30 (before: 27/40|6139/6250|7/30); the entire +69-line delta is migration 16 (pilots, active_pilot, their append-only triggers) in src/sovereign_agent/database.py, the only src/sovereign_agent/ file this unit touches; 42 lines of headroom remain, no amendment requested"
    gate: "python scripts/verify_source_budget.py"
  - claim: real-pilot-organization-never-touched-no-governance-receipt
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "grep -rn 'start_pilot(' src tests book shows exactly two call sites outside tests/test_pilot.py's own disposable fixtures: book/ch12_the_pilot_begins_with_a_receipt/solution.py, both against EXERCISE_PILOT_ID = book-ch12-exercise-pilot; no governance-receipt document was created; docs/v1-unit11-store-expansion-pilot-start.md's own status stays PROPOSED"
    gate: "grep -rn 'start_pilot(' src tests book"
  - claim: full-gate-green-clean-wheel-outside-source
    state: SHIPPED
    commit: sovereign-agent@bf21a66
    check: "uv lock --check; make verify (ruff format/check, mypy, pytest 353 passed/9 deselected, verify_runtime_dependencies -> pydantic, verify_source_budget -> 27/40|6208/6250|7/30, CLI --help/doctor/demo); verify_curriculum.py x2 -> 13 chapters/13 exercises/links resolve; git diff --check -> exit 0; python -m build --wheel, installed into a fresh Python 3.14 venv outside the source tree, --help/doctor/demo all run successfully from that installed wheel's own console script"
    gate: "make verify"
---

# SOW — Unit 11: Store expansion, Chapters 8-12, pilot-start mechanism — Rev A (implementation complete, handed to Master)

## Mission and scope, as chartered

Spawned by Master with stream id `unit-11` (see "First-act correction"
below for why this chain files under `unit-11-store-expansion-pilot-start`
instead), branch `unit-11/store-expansion-pilot-start`, forked from
`sovereign-agent@main` at the exact merged Unit 11 SOW commit
`5933eb75edaa4b00bfaaaffaa6d87ccf33f2e389` (confirmed: `git log --oneline
-3` on that branch shows this exact commit as `HEAD`, matching the spawn
message precisely). Governing document read in full before writing any
code: `docs/sows/sovereign-agent-v1-unit11-store-expansion-pilot-start.md`
on that branch, incorporating the Principal's Unit 11 scope ruling
(`docs/rulings/2026-08-30-unit11-scope.md`) in full.

Full mission: expand the Sovereign Store's single-SKU walking skeleton into
a genuine multi-product catalog, prove the existing `inventory.changed ->
wake gate -> Pulse -> replenishment` pipeline generalizes with **zero new
signal kinds, effect kinds, governance concepts, or core
`src/sovereign_agent/` primitives** beyond what multi-SKU support genuinely
required, land five new curriculum chapters (8-12) teaching that
expansion, and build — but never invoke against the real named pilot
organization — an atomic, idempotent pilot-start mechanism. The real
pilot-start act, its governance receipt, and this document's own
`ACCEPTED` flip are explicitly outside this implementation's own
acceptance scope, reserved for a later, separately-authorized step.

## First-act correction: the corpus had no `unit-11` chain, and the org corpus was on the wrong branch

Per doctrine ("THE TOOL READS DISK. A SPAWN MESSAGE THAT DISAGREES WITH IT
IS WRONG"), running `sow-lint --locate unit-11` against the ZEO corpus
(`/Users/rodbot/code/zeroemployeeorg/org`, distinct from the sovereign-agent
work repo — confirmed via `.claude/WORK-REPO.md` and `zeo orient --json`'s
own `associated_corpus` field) returned:

```
NO CHAIN DIR named 'unit-11' under any <project>/sow/. A new stream files its first SOW to create one.
```

Independently confirmed by `git ls-tree -d origin/main -- projects/
sovereign-agent/sow/` on the org corpus: the only existing sovereign-agent
chains are `unit-7-workspaces`, `unit-7-workspaces-scope`,
`unit-8-supervisor-fencing-recovery`, and `v1-educational-reboot` — no
`unit-9`, `unit-10`, or `unit-11` chain anywhere, on any branch, local or
remote. This is **not** a discrepancy in the sovereign-agent code repo
itself — that repo's own `main`, the `unit-11/store-expansion-pilot-start`
branch, and the merged Unit 11 SOW at `5933eb75edaa4b00bfaaaffaa6d87ccf33f2e389`
are exactly as the spawn message described, verified directly. The gap is
narrower: the ZEO governance corpus's own SOW-chain history for this
project stops at Unit 8, and my own bare `unit-11` stream id does not match
this corpus's own established naming convention
(`unit-N-<topic>`, e.g. `unit-8-supervisor-fencing-recovery`).

Additionally, the org corpus's own local working tree was checked out to an
unrelated Master branch (`master/ducktyper-d1-evidence-clock-20260829`,
carrying its own uncommitted untracked file from a different stream
entirely) at session start — not a state I should file through or disturb.
I created an isolated `git worktree` off `origin/main` for this filing
(`unit-11-store-expansion-pilot-start/implementation-sow`), leaving the
ducktyper branch's checkout completely untouched.

**Per doctrine, this is a fenced-not-halted situation**: the fenced
direction is "where the SOW chain lives / what chain name to file under,"
not "whether to do the Unit 11 implementation work," which was fully
grounded and verifiable independent of the corpus's own chain-naming
history. I proceeded with implementation on the verified, correct
sovereign-agent branch and am filing this chain now under
`unit-11-store-expansion-pilot-start`, matching this corpus's own
established `unit-N-<topic>` convention, rather than guessing silently or
halting. **Flagging for Master/ruling attention**: confirm whether
`unit-11-store-expansion-pilot-start` is the correct permanent chain name,
or whether a prior `unit-9`/`unit-10` chain was supposed to exist here and
is itself missing from the corpus (their own SOW docs exist and are
ACCEPTED on the sovereign-agent side — `docs/v1-unit9-pulse-proactive-
work.md`, `docs/v1-unit10-curriculum-completion.md` — but I found no
matching `sow/unit-9-*`/`sow/unit-10-*` chain in this governance corpus
either, which may be a pre-existing gap unrelated to my own work here, not
something I introduced).

## What shipped

See the `ledger:` above for the full claim-by-claim breakdown with commits
and checks. In prose:

1. **Multi-SKU catalog, additive.** `seed()` is untouched — every one of
   the ~26 pre-existing call sites across the test suite and curriculum
   depends on its exact single-`SKU-TEA` behavior, and breaking it was
   explicitly out of scope. `seed_catalog` is new, seeding at least two
   independently-tracked SKUs by default (`SKU-TEA`, reorder point 3;
   `SKU-COFFEE`, reorder point 6). `record_sale`, `store_wake_gate`,
   `apply_restock`, and `run_pulse_once` needed zero code changes — every
   one was already SKU-parametric, confirmed by direct read before writing
   any new code.
2. **The multi-SKU isolation matrix**, a binding acceptance requirement
   per the governing SOW, not a nice-to-have. `tests/test_store_multi_sku.py`
   proves all six named surfaces (sales, signal, wake-decision, Pulse-origin,
   assignment/replenishment isolation, replay/restart/concurrency) with real
   tests, extending — not forking — `tests/test_pulse.py`'s own
   single-SKU two-real-connection concurrency precedent to a genuine
   two-different-SKUs race.
3. **Chapters 8-12**, each with `README.md`/`solution.py`/`INSTRUCTOR.md`
   matching the exact contract Unit 10 established. Every chapter's real,
   executed output was captured by running `solution.py` directly before
   writing its README's "Expected observations" block — never guessed.
   Chapter 7's closing gesture now forward-links to Chapter 8; Chapters
   8-11 each carry their own forward link; Chapter 12, now last, carries
   none.
4. **The pilot-start mechanism**
   (`src/reference_organizations/store/pilot.py`'s `start_pilot`, backed by
   `src/sovereign_agent/database.py` migration 16: `pilots`, `active_pilot`).
   One atomic `db.immediate()` transaction writes a structured `pilots` row
   and an append-only `pilot.started` event, or neither. Idempotent replay
   and fail-closed refusal are both plain `INSERT`s racing a
   `UNIQUE`/`PRIMARY KEY` constraint at the SQLite boundary — never a
   preflight `SELECT` — matching `create_pulse_work`'s own
   `pulse_wake_decisions` precedent exactly. **Never invoked against the
   real named pilot organization anywhere in this implementation** — the
   only caller outside `tests/test_pilot.py`'s own disposable fixtures is
   Chapter 12's exercise, against `EXERCISE_PILOT_ID =
   "book-ch12-exercise-pilot"`, mechanically enforced by a new
   `verify_curriculum.py` guard.
5. **Mechanical curriculum guarantees extended to all 13 chapters**,
   unweakened, following Unit 10's own established growth pattern (4→8,
   now 8→13). One new guarantee added
   (`check_pilot_disposable_identity`), and every new guarantee —
   including the two new test suites themselves — was mutation-tested
   before being reported done: broken, confirmed landed via diff, confirmed
   caught, restored byte-identical, gate reconfirmed green. Full detail in
   the ledger's own `mutation-checks-for-every-new-guarantee-falsified-and-
   restored` entry above, and in
   `docs/v1-unit11-store-expansion-pilot-start.md`'s own "Mutation
   checking" section.
6. **Documentation deliverables**: `docs/v1-unit11-store-expansion-pilot-
   start.md` (status `PROPOSED`, contract as testable properties, a
   verified check-command block, budget-impact statement, explicit "what
   this unit did not do" and non-claims sections), `CHANGELOG.md` updated
   in the established per-unit style, `book/README.md`'s chapter index
   updated for Chapters 8-12.

## Explicit non-scope, honored

Per the governing SOW and spawn instruction, this implementation did NOT:
execute the real pilot-start act against the real named pilot organization;
build or file a governance receipt; flip the governing SOW's own status to
`ACCEPTED`; run or claim credentialed provider smokes (9 remain deselected,
confirmed by direct collection); begin the Andrea live evaluation, pilot
completion, proof-pack acceptance, release, or any Unit 12 work; create
Chapters 13+; add any new signal kind, effect kind, governance concept, or
core `src/sovereign_agent/` primitive beyond migration 16's own minimal
schema; weaken any existing fencing, mailbox, workspace, or
Pulse-attribution guarantee from Units 7-9 (confirmed: the full pre-existing
non-live test suite, unmodified in substance, is part of the 353-passed
count); change the runtime dependency surface (still `pydantic` only);
silently exceed or silently compress against the source budget; open or
merge its own PR.

## Nothing stopped on

No budget wall was hit (42 of the granted 111-line headroom remain
unused). No design choice required touching `src/sovereign_agent/` core
primitives beyond migration 16's own minimal, directly-required schema
(`pilots`, `active_pilot` — nothing else in `src/sovereign_agent/` was
touched). No ambiguity in the governing SOW's own required behavior was
found that needed a mid-implementation ruling request — the corpus-chain
gap documented above is the only escalation-shaped finding from this
session, and it fenced only the filing location, not the implementation
itself.

## Resume pointer for Master

Read this file's `ledger:` for the exact claim-by-claim breakdown. The
sovereign-agent branch is `unit-11/store-expansion-pilot-start` at exact
head `bf21a66` (pushed to `origin/unit-11/store-expansion-pilot-start`).
Per the governing SOW's own "Review and merge ritual," Master's next steps
are: independently read the implementation, run the new chapter exercises
and the multi-SKU/pilot-start tests directly, reproduce all four mutation
checks from scratch (do not treat this stream's own claimed mutations as
sufficient — the governing SOW and this project's standing discipline both
require Master's own independent reproduction), then open the PR naming
this exact head and route it through Sparring review. This stream does not
open its own PR, per both the governing SOW and standing project
discipline.
