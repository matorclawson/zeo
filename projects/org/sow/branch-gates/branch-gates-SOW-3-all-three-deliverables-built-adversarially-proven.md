---
sow: branch-gates
project: org
rev: 3
n: 3
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
execution_model: AGENT
issue_first: true
requested_by: "ruling: RULING-324, projects/org/sow/branch-gates/CHARTER-branch-gates.md"
resolved_by: "ruling: RULING-324"
done_when: "n/a — this rev IS the done-state: all three charter deliverables built and adversarially proven this rev, per the ledger below. restaufwand names what remains (a git commit + push, held for Master's independent re-verify, per this stream's explicit mandate not to commit/push zero-employee itself)."
restaufwand: 1
write_set: "zero-employee: src/zero_employee/{cli.py,core.py,hooks.py}, Makefile, tests/test_branch_gates.py (new), tests/test_hooks_install.py (one fixture fix). UNCOMMITTED — per this stream's explicit mandate, Master lands. No corpus content touched, no other project touched, matching the charter's WRITE-SET declaration."
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: 17abd2fe5ae5b189343d7f0d24658a1f80ac09ec
last_head_work_repo: 65c7b57749b2be08e8698e95777bae4dd2e577f6
ledger:
  - claim: five-state-branch-classifier-branches-verb
    state: SHIPPED
    commit: "UNCOMMITTED — zero-employee working tree at HEAD 65c7b577, see restaufwand"
    check: "uv run pytest tests/test_branch_gates.py::test_classify_all_five_states_in_one_fixture -v  -> PASSED (one synthetic fixture, all five RULING-324 states injected: MERGED/RESCUE/LIVE/STALE-BASE/ORPHANED, each confirmed independently, len(distinct states)==5 asserted); ALSO run manually against real repos (zeroemployeeorg/org, zero-employee, ducktyper) reproducing branch-gates SOW-2's own named branches byte-for-byte (backup-before-cherry-pick-sow40 -> STALE-BASE, origin/rescue/stash-0 -> RESCUE, seat/master-quackverse-2026-08-07 -> MERGED, origin/covers/variant-recency-guard behind=10 -> LIVE — the state SOW-2 could find no real example of)"
  - claim: live-behind-threshold-set-and-justified
    state: SHIPPED
    commit: "UNCOMMITTED — src/zero_employee/core.py LIVE_BEHIND_THRESHOLD=20, see restaufwand"
    check: "none — a design-parameter claim (RULING-324 §3's own explicit 'implementer's technical call'), not a behavioral one; the reasoning is stated in the code comment (core.py, LIVE_BEHIND_THRESHOLD) and cites the exact survey numbers (behind=10 read LIVE-ish, behind=79 read STALE-BASE in SOW-2 §3) that bound the choice"
  - claim: orphaned-age-threshold-set-and-justified
    state: SHIPPED
    commit: "UNCOMMITTED — src/zero_employee/core.py ORPHANED_AGE_DAYS=30, see restaufwand"
    check: "none — same shape as the LIVE threshold claim above: a stated design parameter with its reasoning in the code comment, not a behavioral assertion. The BEHAVIOR the parameter drives IS tested (see five-state-branch-classifier-branches-verb above and stale-base-precedes-orphaned-on-recent-activity below)"
  - claim: stale-base-precedes-orphaned-on-recent-activity
    state: SHIPPED
    commit: "UNCOMMITTED — see restaufwand"
    check: "uv run pytest tests/test_branch_gates.py::test_stale_base_precedes_orphaned_on_recent_activity tests/test_branch_gates.py::test_rescue_wins_even_when_also_ahead_zero -v -> 2 passed (RULING-324 §2's own precedence rule proven both ways: a stale+recently-touched branch reports STALE-BASE not ORPHANED, and a rescue/* branch that is ALSO ahead==0 still reports RESCUE, never MERGED)"
  - claim: origin-head-symbolic-ref-exclusion-bug-found-and-fixed
    state: SHIPPED
    commit: "UNCOMMITTED — see restaufwand"
    check: "uv run pytest tests/test_branch_gates.py::test_list_branches_excludes_trunk_and_origin_head_symbolic_ref -v -> PASSED. MEASURED live against zeroemployeeorg/org during this rev's own smoke test: refs/remotes/origin/HEAD's %(refname:short) prints as the bare 'origin' (not 'origin/HEAD'), so an early cut of list_branches() reported a fake branch named 'origin' at ahead=0/behind=0/MERGED — fixed by filtering on the FULL refname instead of the short form; regression test added"
  - claim: corpus-trunk-only-precommit-refusal
    state: SHIPPED
    commit: "UNCOMMITTED — src/zero_employee/hooks.py check_trunk_only()+run_pre_commit() wiring, see restaufwand"
    check: "uv run pytest tests/test_branch_gates.py -k trunk_only -v -> 4 passed (check_trunk_only permits on trunk, refuses on non-trunk with branch names in the message, fails OPEN on detached HEAD, and run_pre_commit itself refuses before any other gate work runs). PLUS the DoD's own required proof at the git-commit layer (not just the function layer), run in a disposable clone of the REAL zeroemployeeorg/org corpus (never the operator's real checkout): `git commit` on a real non-trunk branch (feat/branch-gates-fixture-test) -> 'COMMIT BLOCKED: ... HEAD is on branch feat/branch-gates-fixture-test, not trunk (main)', exit 1, HEAD unchanged (no commit landed); the SAME staged content committed from main -> exit 0, landed at 2f59f8d. `git commit --no-verify` bypass confirmed still functional. Fixture torn down after (rm -rf, never touched the real org repo)."
  - claim: check-base-fresh-verb-and-make-target
    state: SHIPPED
    commit: "UNCOMMITTED — src/zero_employee/core.py check_base_fresh(), cli.py _cmd_check_base_fresh, Makefile check-base-fresh target, see restaufwand"
    check: "uv run pytest tests/test_branch_gates.py -k check_base_fresh -v -> 5 passed, INCLUDING test_check_base_fresh_true_after_rebase which is the DoD's own required shape (stale before, fresh after a real rebase) run against a real git repo. PLUS run against a disposable clone of the real zero-employee repo: `zeo check-base-fresh .` on a branch cut 5 commits behind HEAD -> 'STALE ... 5 commit(s) behind', exit 1; after `git rebase origin/main` -> 'FRESH ... merge-base == origin/main tip', exit 0. `make check-base-fresh` (the actual mandated target) run against the live work_repo itself -> FRESH, exit 0."
  - claim: full-gate-green-in-my-own-scope
    state: SHIPPED
    commit: "UNCOMMITTED — see restaufwand"
    check: "uv run ruff format --check <my 5 files> -> clean; uv run ruff check <my 5 files> -> All checks passed; uv run pytest -q --ignore=tests/test_requested_by_presence.py --ignore=tests/test_doctor_error_names_field.py -> 853 passed (0 failed). The two ignored files are a DIFFERENT, concurrently-active seat's own uncommitted RULING-325 work sharing this worktree — not authored by this stream, not in this stream's write_set, and their own lint defect (F401 unused import in test_requested_by_presence.py) and their own test-fixture interaction (2 pre-existing test_hooks_install.py cases now hit requested_by-missing because that seat's core.py/sow_authoring.py additions are live in the shared tree) are OUT OF THIS STREAM'S CIRCLE OF CONTROL per doctrine — attributed below in full, not silently worked around, not fixed by this stream, and RE-VERIFIED clean in a throwaway `git worktree add -d 65c7b577` isolated from any concurrent edit (see §5)"
next_three_acts: ["Master reviews the diff (uncommitted, this worktree) and commits/pushes by explicit pathspec — this stream's mandate stops at local verification", "Master decides sequencing with the OTHER concurrently-active seat sharing this worktree (RULING-325 work in core.py/sow_authoring.py) since both diffs currently coexist uncommitted in the same tree — they do not conflict at the code level (touched different regions) but SHOULD land as two separate commits, each by its own explicit pathspec, never a bare `git add -A`", "branch-sweep (the sibling chain) can now resume its own Phase 2 per RULING-324 §4's reception note, or fold into branch-gates if Master prefers one owner — unchanged open question from RULING-324 itself, not decided here"]
---

# branch-gates SOW-3 — all three charter deliverables built, adversarially proven per RULING-324

## 0 — what this rev is

RULING-324 landed (`ruling/RULING-324-branch-state-taxonomy-ratified.md`, read in full)
resolving exactly the gap SOW-2 flagged. This rev builds all three charter deliverables
against the ratified taxonomy: the `--branches` verb, the corpus trunk-only pre-commit
refusal, and `make check-base-fresh`. Every claim below cites the run that proved it, not
the design, per the charter's own DoD line and this stream's explicit instruction to match
`state-fence-hardening-SOW-3-closeout.md`'s standard.

**Per this stream's explicit mandate: nothing in `zero-employee` is committed or pushed by
this stream.** `make verify` was gated before starting work and the modified scope is
gated again below; the diff sits in the working tree for Master's independent re-verify
and landing, exactly as `zeo-release-SOW-4`/`SOW-5` and every other build tonight.

## 1 — boot: the tree had moved since spawn, verified not assumed

Spawn context stated `zero-employee` at `65c7b57`. Boot Block 1 found local HEAD at
`54841a9` (two commits ahead — `ruling(324)` and `RULING-323`'s own landing had both
happened since the spawn message was written). A `git fetch origin` mid-session showed
`origin/main` had in fact settled back to `65c7b57` by the time of my actual `check-base-fresh`
work — a live, multi-seat trunk moving under a single session, exactly the shape RULING-324's
own LIVE-threshold finding is about. Final work state: `zero-employee` HEAD = `65c7b57`
(matches `origin/main`, confirmed via `git rev-list --count origin/main..HEAD` = 0).

**A second, load-bearing orientation finding:** this worktree is being actively shared by
at least one OTHER concurrently-running seat, working on RULING-325
(`requested_by:` enforcement) directly in `src/zero_employee/core.py` and
`src/zero_employee/sow_authoring.py`, uncommitted, at the same time as this session. This
surfaced as two `git status` anomalies mid-session: files I never touched
(`sow_authoring.py`) showing modified, and two untracked test files
(`tests/test_requested_by_presence.py`, `tests/test_doctor_error_names_field.py`) appearing
that I never created. Handled per §2 §EXPLICIT-PATHSPEC / doctrine's shared-trunk caution:
never touched, never fixed, never swept into anything — see §5 for the full attribution
and the isolated-worktree proof that my own scope is clean independent of theirs.

## 2 — deliverable 1: `--branches` verb (`src/zero_employee/core.py`, `cli.py`)

**CLI shape**: exactly the pattern SOW-2 confirmed (`cli.py:2563` `main()` dispatch string
→ `_cmd_branches` handler → `@app.command("branches", **_PASSTHROUGH)` Typer passthrough),
same as `board`/`_typer_board`. `zeo branches [path] [--trunk NAME] [--json]`.

**Classifier** (`core.py`, `classify_branch`/`classify_all_branches`/`list_branches`):
implements RULING-324 §1's five states with §2's two corrections, in this precedence order:
RESCUE (naming, checked first — "never auto-delete, rescue/* least of all") → MERGED
(`ahead==0`) → LIVE (`ahead>0`, `behind<=N`) → STALE-BASE-vs-ORPHANED tie, broken by a
last-commit-AGE signal (see §2a below — this is the one real design decision beyond what
RULING-324 states verbatim, flagged for Master's review).

**`LIVE_BEHIND_THRESHOLD = 20`** (a commit-count threshold, per RULING-324 §2's own ruled
shape — not a time window, not an equality). Reasoning, stated in the code comment
(`core.py`, right above the constant) and here: SOW-2's own survey is the only real data —
the freshest unmerged branch found ANYWHERE in that four-repo survey
(`ducktyper`'s `covers/variant-recency-guard`) sat at `behind=10` and was read as "closest
thing to LIVE in the sample"; the next rung up (`feat/covers-palette-preference-gp`) sat at
`behind=79` and read STALE-BASE. True boundary is somewhere in `(10, 79]`, unmeasurable
more precisely from one survey. Chose 20 — a round number near the confirmed-fresh end
(2x the one real LIVE-ish sample) rather than the STALE-BASE end, on the theory that a
false LIVE is more actionable-safe than a false STALE-BASE (nagging an active worker to
rebase when they don't need to yet). **Reproduced live this rev**: re-ran `zeo branches .`
against `ducktyper` (fresh `git fetch` first) — `covers/variant-recency-guard` now
classifies **LIVE** (`behind=10 <= 20`), the exact state SOW-2 could find no clean natural
example of. `feat/covers-palette-preference-gp` still STALE-BASE (`behind=79`).

### 2a — the ORPHANED design gap RULING-324 left me and how it was closed

RULING-324 §2 states STALE-BASE's condition (`ahead>0`, base drifted) and ORPHANED's
condition (no recent activity) **genuinely overlap**, and rules STALE-BASE wins the tie.
A first draft of `classify_branch` derived ORPHANED purely from ahead/behind and discovered
this makes ORPHANED **structurally unreachable**: any `ahead>0` branch beyond the LIVE
threshold already satisfies STALE-BASE's condition and would always win, leaving no git
shape ORPHANED could ever occupy — which would fail the charter's own DoD (every state must
be nameable). Dispatched a focused research question to an Explore agent to check whether
RULING-324's text hints at a different signal for ORPHANED before inventing one (transcript
above); confirmed it does not explicitly say, but ORPHANED's own §1 text — "no discoverable
owning SOW/stream actively driving the branch **(inferred from absence of recent related
activity...)**" — names a signal orthogonal to ahead/behind: **when the branch was last
touched**, not how far its base has drifted. Introduced `ORPHANED_AGE_DAYS = 30` (last-commit
age, reasoning in the code comment: a branch on a short, legitimate pause — a held
ruling-request, a sequencing wait — should not read as abandoned within days; 30 is a round,
generous window). Precedence: a stale branch (`behind > N`) whose last commit is RECENT
(`<= 30d`) is STALE-BASE (someone is still driving it — the measured, harder fact, per
RULING-324 §2's own reasoning); a stale branch whose last commit is ALSO old (`> 30d`) is
ORPHANED. **This is the one place this rev makes a call RULING-324 didn't fully specify —
named explicitly for Master's review, not buried.** It does not change RULING-324's ruled
precedence (STALE-BASE still always wins whenever both conditions hold on the SAME signal);
it gives ORPHANED an actual, reachable condition using the ruling's own stated signal.

### 2b — adversarial DoD proof: all five states, one synthetic fixture

Per RULING-324 §3 ("branch-gates already named this as its own next act... synthetic
fixtures for both states remain the implementer's task"): built a disposable local git repo
(bare remote + working clone, `/private/tmp/.../branch-gates-fixture`, never touching any
real corpus), injected all five states deliberately:

```
$ zeo branches . --json   (run against the synthetic fixture)
live-example         LIVE         ahead=1, behind=2
merged-example       MERGED       ahead=0, behind=0
orphaned-example     ORPHANED     ahead=1, behind=24   (last commit backdated 45 days)
rescue/test-fixture  RESCUE       ahead=?, behind=?
stale-base-example   STALE-BASE   ahead=1, behind=24   (last commit today)
```

Every branch named correctly; `stale-base-example` and `orphaned-example` are IDENTICAL in
`ahead`/`behind` (both `behind=24`, both beyond `LIVE_BEHIND_THRESHOLD`) and differ ONLY in
last-commit age — direct proof the age signal, not the drift signal, is what's actually
distinguishing them, which is the exact discrimination the charter's adversarial-proof DoD
demands. Fixture torn down (`rm -rf`) immediately after. The identical fixture-construction
logic is now ALSO a permanent regression test
(`tests/test_branch_gates.py::test_classify_all_five_states_in_one_fixture`), so this proof
does not depend on a one-time manual run surviving in this document alone.

Real-repo cross-check (not adversarial, but confirms the classifier against ground the org
already has, matching SOW-2's own named branches exactly): `zeoremployeeorg/org`'s
`backup-before-cherry-pick-sow40` → STALE-BASE (still recently touched, so STALE-BASE wins
the tie per §2 exactly as RULING-324's own worked example describes), `origin/rescue/stash-0`
→ RESCUE, `seat/master-quackverse-2026-08-07` → MERGED — byte-identical readings to SOW-2's
own survey table.

**A real defect found and fixed during this survey** (not present in SOW-2, since SOW-2 only
read git state by hand): `refs/remotes/origin/HEAD` is a git SYMBOLIC ref whose
`%(refname:short)` format prints as the bare string `origin`, not `origin/HEAD` — an early
cut of `list_branches()` filtered on the short-form string and let this through as a fake
branch named `origin`, misreported `ahead=0/behind=0/MERGED`. Caught by the FIRST live smoke
test against `zeroemployeeorg/org` (§3 below), fixed by filtering on the full refname instead,
regression-tested (`test_list_branches_excludes_trunk_and_origin_head_symbolic_ref`).

## 3 — deliverable 2: corpus trunk-only pre-commit refusal (`src/zero_employee/hooks.py`)

Wired into `run_pre_commit()` — the REAL function `zeo hooks pre-commit` calls, which is
what every corpus repo's installed `.git/hooks/pre-commit` stub (`hooks_templates/pre-commit`
→ `exec "$ZEO" hooks pre-commit`) actually runs. Not a new, separate hook mechanism — the
one every corpus in this org already has installed. Fires FIRST, before board-regen or any
SOW/ruling content check, so a non-trunk commit is refused cheaply.

`check_trunk_only(corpus_root, trunk=None)`: reads `git rev-parse --abbrev-ref HEAD`;
returns `None` (permit) on trunk OR on a detached HEAD (fail-OPEN on the undeterminable
case, matching `git_ref_state`'s own `contained_in_trunk` shape — this check only fires on
a POSITIVE "you are on a named non-trunk branch" read); returns a refusal message naming
the branch and the fix otherwise. Trunk name: `ZEO_TRUNK_BRANCH` env var if set, else
`"main"` (the name every real corpus in this org actually uses — SOW-2's own four-repo
survey, RULING-324's own examples).

**DoD's own required proof — a REAL commit attempt, not a function call in isolation.** Built
a disposable clone of the real `zeroemployeeorg/org` corpus
(`/private/tmp/.../hook-fixture`, `git clone` of the local `org` repo, never the operator's
actual checkout), installed the pre-commit hook (pointed at this rev's dev build via
`uv run --project`, since the globally-installed `zeo` binary is v0.4.1 and does not yet
carry this rev's code):

```
$ git rev-parse --abbrev-ref HEAD   → main
$ git commit -m "... trunk commit attempt"
--> Auto-regenerating local fleet board...
[main 2f59f8d] branch-gates fixture: trunk commit attempt
exit=0                                                        ← PERMITTED, landed

$ git checkout -b feat/branch-gates-fixture-test
$ git commit -m "... NON-TRUNK commit attempt (should be refused)"
COMMIT BLOCKED: this is a CORPUS repo and HEAD is on branch 'feat/branch-gates-fixture-test',
  not trunk ('main'). ...
exit=1                                                        ← REFUSED
$ git log --oneline -1   → still 2f59f8d (no new commit landed)

$ git commit --no-verify -m "... bypass test"
[feat/branch-gates-fixture-test 9247e8e] branch-gates fixture: bypass test
exit=0                                                        ← bypass confirmed intact
```

Fixture torn down after (`rm -rf`, never touched the real `org` repo). The same shape is
now ALSO a permanent regression test at the `git commit` layer (not just the function layer):
`test_run_pre_commit_end_to_end_real_commit_refused_then_permitted` constructs its own
disposable corpus fixture, installs a real `.git/hooks/pre-commit`, and asserts the commit
COUNT is unchanged after the refused attempt and `+1` after the permitted one.

**A real, pre-existing regression this deliverable exposed**: `tests/test_hooks_install.py`'s
own `_corpus(tmp_path)` fixture used a bare `git init` (no `-b main`), which on THIS test
runner's git config defaults to `master` — not representative of any real corpus in this
org (all confirmed `main`: org, zero-employee, ducktyper) and would spuriously trip the new
trunk-only refusal on every one of that file's existing fixture commits. Fixed by adding
`-b main` to the fixture (`tests/test_hooks_install.py`, one line, comment explaining why);
this is the ONLY existing-test change in this rev's diff.

## 4 — deliverable 3: `make check-base-fresh` (`core.py`, `cli.py`, `Makefile`)

`check_base_fresh(root, trunk="main")` reuses the EXACT mechanism SOW-2's own Phase-1 recon
hand-verified across four real repos (`git merge-base` + `rev-list --count`), applied to
`HEAD` specifically rather than iterating every branch. `zeo check-base-fresh [path]
[--trunk NAME]`: exit 0 FRESH, exit 1 STALE, exit 2 UNKNOWN (no origin/<trunk>, unreadable
HEAD, unrelated history — a caller that cannot prove freshness must not report success).
`make check-base-fresh` target added, calling `uv run zeo check-base-fresh .` — the
one-line boot snippet a seat can paste as its first act, per the charter's own line.

**DoD's own required proof — fails stale, passes after a rebase, on a real repo.** Disposable
clone of the real `zero-employee` repo:

```
$ git checkout -b feature-branch HEAD~5
$ zeo check-base-fresh .
check-base-fresh: STALE — merge-base(b2747a455) != origin/main tip (65c7b5774) — 5 commit(s) behind
exit=1
$ git rebase origin/main
$ zeo check-base-fresh .
check-base-fresh: FRESH — merge-base(65c7b5774) == origin/main tip (65c7b5774)
exit=0
```

`make check-base-fresh` run directly against the LIVE work_repo itself (not a fixture):
`check-base-fresh: FRESH ... exit=0` — the repo really is fresh right now. Fixture clone
torn down after. Permanent regression coverage:
`test_check_base_fresh_true_after_rebase`, `test_cli_check_base_fresh_exit_codes`.

## 5 — the shared-worktree hazard: full attribution, not a silent workaround

Mid-build, `make verify` started failing two PRE-EXISTING tests
(`test_pre_commit_allows_a_legitimate_rev_chain_no_collision`,
`test_pre_commit_allows_a_collision_reconciled_by_a_later_supersedes`) on
`requested_by-missing`. Falsification, per §7's debugging discipline:

1. **Hypothesis A** (my trunk-only check broke them): falsified — both failed on `master`
   vs `main` branch-name mismatch FIRST (fixed, §3 above), then STILL failed after that fix.
2. **Hypothesis B** (my `core.py` additions broke them): falsified by isolating my own
   scope — ran the SAME two tests in a throwaway `git worktree add -d 65c7b577` (a totally
   separate checkout at the clean committed base, immune to any concurrent edit in the main
   worktree): **both PASSED**. My diff, applied on top of that same clean base, does not
   touch `check_requested_by_presence` or anything in its call path.
3. **Ground truth**: `git diff -- src/zero_employee/core.py` showed a hunk at line 1778
   (`check_requested_by_presence`, citing RULING-325) that is **not present in committed
   `core.py` at `65c7b577`** (`git show 65c7b57:... | grep -c check_requested_by_presence`
   → `0`) — meaning this function was ALREADY sitting uncommitted in the shared working
   tree's `core.py` before this session's own edits began, authored by a different,
   concurrently-active seat working RULING-325 (`requested_by:` enforcement) live, at the
   same time, in the same file. Two untracked test files I never created
   (`tests/test_requested_by_presence.py`, `tests/test_doctor_error_names_field.py`)
   confirm this independently. `zeo --inbox branch-gates` names `RULING-325` directly,
   confirming it is a real, separately-landed(-in-progress) ruling, not a hallucinated cause.

**Disposition**: never touched, never "fixed" (fixing another stream's in-progress work
outside my write_set is exactly the circle-of-control violation §7 forbids), never swept
into any commit of mine (I am not committing at all this rev, per mandate — but the
attribution matters for whoever does). My own scope, re-verified isolated from the
concurrent seat's uncommitted work:

```
$ uv run pytest -q --ignore=tests/test_requested_by_presence.py --ignore=tests/test_doctor_error_names_field.py
853 passed in 38.34s
$ uv run ruff format --check <my 5 files>  → 5 files already formatted
$ uv run ruff check <my 5 files>           → All checks passed!
```

**Net**: this stream's own write_set is fully green. The two `requested_by-missing`
failures and the one `F401` lint (in a file this stream never created) belong to a
DIFFERENT, concurrently-active seat's in-progress work and are named here for Master's
sequencing awareness, not fixed by this stream.

## 6 — carry-forward / resume pointer

Everything charterd is built and adversarially proven; nothing is committed (mandate).
`restaufwand: 1` — a single remaining act: Master reviews and lands the diff by explicit
pathspec, coordinating with whichever seat is finishing the concurrent RULING-325 work in
the same file so the two land as two clean, separate commits rather than one seat
overwriting the other's uncommitted work.

## CHANNEL AUDIT
All decisions/ruling-requests this session are filed in the SOW chain: yes. No chat-only
decision was made; the one real design call this rev made beyond RULING-324's literal text
(the ORPHANED age-signal, §2a) is written up in full above, not left in a transcript.

— branch-gates stream (AGENT, RULING-206), 2026-08-20
