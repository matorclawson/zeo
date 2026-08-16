---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 54
n: 59
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 58
status: HANDOVER
resolved_by: "ruling: RULING-276"
lifecycle: HANDOVER
issue_first: true
standdown_cause: RELIEVED
standdown_ground: "BOOT-SUBAGENT.md s4 is explicit and binding: 'YOU DO NOT: push
  a trunk, merge, rebase a shared base, or force-push anything. Those are Master's
  (RULING-007).' RULING-276's own task framing anticipated this ('if you're a
  stream seat without standing trunk-landing authority per your own boot doctrine,
  land your branch in a fully gated, landing-ready state... and report back rather
  than merging main yourself -- defer the actual merge/push to Master'). This
  stream's own scope (2A+2B, 8 findings) is fully executed, gated, and pushed --
  nothing left for this seat to do on it. Standing down clean, not blocked."
next_three_acts: ["Master (or a seat with standing trunk-landing authority) merges
  quackverse-lint-mypy-backlog/round26-strict (HEAD 7e4248a1) into main --no-ff,
  gates all four a second time on main post-merge per RULING-275 s3's still-binding
  manual-verification condition, then pushes", "tag and push
  archive/integrated/quackverse-lint-mypy-backlog-round26-strict at the branch tip
  once merged, remove its worktree, leave the local branch ref alone unless
  independently confirmed via merge-base --is-ancestor first, same convention as
  round 25's own landing (SOW-58)", "a follow-up recon picks the next round from
  the still-open backlog: 1B (join_path duck-typed coercion, needs a live
  trial-and-revert first per RULING-274 s2/SOW-56 s7) or fresh clustering on
  whatever remains after round 26 lands (expect ~190, not yet re-derived past this
  session)"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round26-strict
branch: quackverse-lint-mypy-backlog/round26-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7e4248a1
done_when: |
  N/A -- status: HANDOVER, standdown_cause: RELIEVED. This stream's own scope
  (RULING-276's chartered 2A+2B, 8 findings across 4 files) is done_when-satisfied
  at this filing: both fixes applied, verified against live source before AND
  after editing, all four gates green on the branch, branch pushed, rebased onto
  current origin/main (unmoved at 5ab37264, no rebase needed). The chain's own
  eventual target (0 mypy-strict errors) is not this SOW's done_when -- round 26
  is one more step, per RULING-276 s5.
restaufwand: |
  0 remaining on round 26's own chartered scope (2A+2B) -- both idioms applied at
  all 8 sites, gated, pushed, landing-ready. What remains for the CHAIN: the merge
  itself (a Master-level act per BOOT-SUBAGENT.md s4, not this seat's), then 1B
  (2 findings, needs a live trial-and-revert first) and whatever fresh recon
  surfaces past 190. quackverse main is still at 198 until the merge lands --
  this branch does not change main's own count until merged.
ledger:
  - claim: ground-truth-reverified-live-not-trusted-from-ruling-text
    state: FINDING
    commit: 5ab37264
    gate: "zeo --locate / --inbox run first from org; ps aux and git status
      --short checked in both org and quackverse for sibling-seat safety; git
      fetch origin, git rev-parse HEAD vs origin/main compared for exact
      equality both directions via git merge-base --is-ancestor; fresh make
      typecheck before any edit"
    check: "ps aux: 4 concurrent zeo-master processes confirmed running, none
      touching this worktree. org git status --short: sibling-seat
      uncommitted STATE.md/stream-index.md present -- filenames only, never
      read for content, never staged, never touched. quackverse main worktree
      git status --short: clean. git fetch origin: no drift. git rev-parse
      HEAD and origin/main both resolve to
      5ab3726492857847b75ba1c4881eb166fab1793d, exact match both directions --
      matches RULING-276 s0's own cited landing commit exactly. Fresh make
      typecheck on main: 198 errors / 73 files, byte-identical to RULING-276's
      own citation."
  - claim: all-8-chartered-sites-reverified-live-line-numbers-unchanged-no-drift
    state: FINDING
    commit: 5ab37264
    gate: "direct read of all 8 target sites in current source before editing
      -- quack-core/tests/test_http/test_auth.py:27,41,57,73,89 and the three
      protocols.py/api.py TypeVar declarations -- plus a live grep of the
      fresh make typecheck log confirming each finding's exact line and
      message"
    check: "grep of /tmp/baseline_typecheck.log confirmed all 8 findings at
      the exact lines RULING-276 s1 cites, no drift: test_auth.py:27,41,57,73,
      89 all 'Argument 1 to require_bearer has incompatible type MockRequest;
      expected Request[State] [arg-type]'; mail/protocols.py:31,
      drive/protocols.py:40, mail/utils/api.py:25 all 'Invariant type variable
      R used in protocol where covariant one is expected [misc]'. Read all 5
      MockRequest classes and require_bearer's full body (adapters/http/
      auth.py:18-42) directly -- confirmed it reads only
      request.headers.get('Authorization'). Read all 3 XRequest Protocol
      classes and grepped every downstream GmailRequest[/DriveRequest[/
      APIRequest[ usage across google/mail/ and google/drive/ -- confirmed R
      used only in return position, no contravariant usage anywhere, matching
      SOW-56 s3/s4's own trace exactly."
  - claim: adjacent-finding-surprise-checked-before-finalizing-scope-none-found-fixable-by-this-scope
    state: FINDING
    commit: 5ab37264
    gate: "grepped the baseline typecheck log for any other finding
      referencing DriveRequest/GmailRequest/APIRequest or MockRequest/Request
      near the 8 target sites, per RULING-276 s1's explicit instruction to
      check for an adjacent-finding surprise before finalizing scope"
    check: "Found 3 unrelated findings in
      tests/test_integrations/google/drive/test_protocols.py:109,131,137 --
      'Incompatible types in assignment' on a `result` variable reused across
      calls returning DriveRequest[bytes], DriveRequest[None], and
      DrivePermissionsResource against a variable inferred as
      DriveRequest[dict[str, object]] from its first assignment. Read the
      file directly (lines 1-145): this is a variable-reuse type-narrowing
      issue -- mypy infers `result`'s type from its FIRST assignment and
      flags later reassignments to STRUCTURALLE DIFFERENT type arguments
      (bytes vs dict[str, object] vs a wholly different class) as
      incompatible. Adding covariant=True to R does not make DriveRequest
      [bytes] assignable to a variable inferred as DriveRequest[dict[str,
      object]] -- variance governs subtyping between DIFFERENT Protocol
      instantiations under a shared supertype relationship, not
      reassignment across structurally unrelated type arguments with no
      subtype relationship at all. Confirmed empirically: post-fix
      typecheck run shows all 3 of these findings UNCHANGED (still present,
      still 3, same lines) -- not cleared as a side effect, not made worse.
      Correctly left untouched, outside RULING-276's 8-site scope."
  - claim: 2a-mockrequest-cast-shipped-uniform-idiom-matching-established-test-suite-style
    state: SHIPPED
    commit: 7e4248a1
    gate: "make typecheck on branch quackverse-lint-mypy-backlog/round26-strict,
      full depth"
    check: "grep -n 'cast(' across quack-core/tests/ confirmed cast(Type, value)
      (unquoted target, from typing import cast) is this test suite's own
      established idiom (test_http_adapter.py:122, test_auth.py under
      google/mail/operations:78, drive/mocks/requests.py:108, etc) -- matched
      that exact style rather than a string-literal cast or type:ignore.
      Wrapped all 5 call sites'  request  argument:
      require_bearer(cast(Request[Any], request), cfg) at
      test_http/test_auth.py:30,44,60,76,92 (post-edit line numbers, +3 for
      the new import lines). make typecheck: all 5 arg-type findings at
      test_auth.py cleared, confirmed by diffing baseline vs post-fix error
      logs (comm -23/-13, exact set difference) -- zero remaining, zero new."
  - claim: 2b-protocol-covariant-r-shipped-uniform-annotation-change-zero-runtime-effect
    state: SHIPPED
    commit: 7e4248a1
    gate: "make typecheck on branch quackverse-lint-mypy-backlog/round26-strict,
      full depth"
    check: "Added covariant=True to R = TypeVar('R') at
      mail/protocols.py:15, drive/protocols.py:15, mail/utils/api.py:20 --
      one flag each, matching RULING-276 s1/SOW-56 s4's traced-safe
      recommendation exactly (R used only in return position at all 3 sites,
      confirmed by reading every downstream usage before editing, not after).
      make typecheck: all 3 misc findings at mail/protocols.py:31,
      drive/protocols.py:40, mail/utils/api.py:25 cleared, confirmed by the
      same baseline-vs-post-fix diff. Zero runtime effect -- TypeVar variance
      is erased at runtime, confirmed by construction (no behavioral test
      exercises the Protocol classes themselves, execute() is never called
      on the Protocol; make test-fast/test both green post-fix, see below)."
  - claim: exact-positive-two-way-diff-8-cleared-0-new-198-to-190
    state: SHIPPED
    commit: 7e4248a1
    gate: "make typecheck run twice -- once on main (5ab37264) before any
      edit, once on the branch (7e4248a1) after both fixes -- full error
      logs saved and diffed line-by-line with comm -23/comm -13"
    check: "baseline: 198 errors / 73 files (byte-identical to RULING-276
      s0's citation). post-fix: 190 errors / 69 files. comm -23 (cleared):
      exactly the 8 chartered findings -- test_auth.py:27,41,57,73,89 and
      mail/protocols.py:31, drive/protocols.py:40, mail/utils/api.py:25.
      comm -13 (new): EMPTY, zero new findings introduced. Exact match to
      RULING-276's expected delta (198 -> ~190), no incidental clearances,
      no incidental surprises beyond the one adjacent-finding check already
      recorded above (which confirmed nothing else moves)."
  - claim: all-four-gates-green-on-branch-pre-merge
    state: SHIPPED
    commit: 7e4248a1
    gate: "make lint / make typecheck / make test-fast / make test (coverage),
      full depth, all four, run fresh on the branch worktree after both
      fixes were committed"
    check: "make lint: GREEN, 0 errors. make typecheck: 190 errors / 69
      files (down from 198/73). make test-fast: 1981 passed / 4 skipped / 0
      failed -- byte-identical to SOW-58's own main-branch baseline (no
      regression, no new test added since 2A/2B are pure annotation/cast
      changes with zero behavioral delta). make test (coverage): 90.08%,
      floor reached -- identical to SOW-58's own citation, coverage-neutral
      by construction (test file gets a cast wrapping an existing call, no
      new branch; Protocol definitions are not directly covered)."
  - claim: branch-committed-pushed-rebased-onto-current-origin-main-no-merge-attempted
    state: SHIPPED
    commit: 7e4248a1
    gate: "git commit + git push -u origin <branch>; git fetch origin +
      git rev-parse origin/main + git merge-base --is-ancestor origin/main
      HEAD, run AFTER the push to confirm no drift since branching"
    check: "Single commit 7e4248a1 on quackverse-lint-mypy-backlog/round26-strict,
      4 files changed (exactly the 4 target files, confirmed via git status
      --short before staging), 11 insertions / 8 deletions. Pushed to
      origin/quackverse-lint-mypy-backlog/round26-strict (new branch, tracking
      set up). Post-push fetch: origin/main still resolves to 5ab37264 --
      unmoved since this branch was cut from it, git merge-base --is-ancestor
      origin/main HEAD confirms true (no rebase needed, branch already
      contains main's current tip as an ancestor via its single linear
      commit). Per BOOT-SUBAGENT.md s4 ('YOU DO NOT: push a trunk, merge,
      rebase a shared base, or force-push anything -- those are Master's,
      RULING-007') and RULING-276's own task framing anticipating exactly
      this case, the merge into main was NOT attempted by this seat --
      branch is landing-ready and handed off, per this SOW's own
      standdown_ground."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 54 (n:59) — round 26: 2A + 2B shipped to branch, landing-ready, handed off (198 → 190)

**Created:** 2026-08-16 — **Status:** HANDOVER — **Lifecycle:** HANDOVER — **Supersedes:** Rev 53 (n:58, round 25 closeout)

## 0 — charter and scope

Spawned per **RULING-276** (chartering 2A + 2B together, per RULING-274 §2's own
stated preference that these two genuinely-new-but-small idioms be reviewed
together, isolated from the assert-based round 25). Read RULING-276 in full,
plus its predecessor RULING-275 (the trunk-landing mechanics ruling) and the
recon it draws from — SOW-56 §3/§4 (2A/2B's original charter-ready trace) and
SOW-58 (round 25's own closeout, for this chain's landing conventions).

Scope: exactly 8 mypy-strict findings, 4 files —

- **2A** — `MockRequest` cast, 5 findings / 1 file, test-only:
  `quack-core/tests/test_http/test_auth.py:27,41,57,73,89`.
- **2B** — Protocol covariant `R`, 3 findings / 3 files, production:
  `mail/protocols.py:31`, `drive/protocols.py:40`, `mail/utils/api.py:25`.

Not chartered, not touched: Family 1B (`join_path` coercion pair — still needs
a live trial-and-revert first, per RULING-274 §2/SOW-56 §7, unchanged by this
round).

## 1 — ground truth, reverified live before touching anything

`zeo --locate`/`--inbox quackverse-lint-mypy-backlog` run first, from
`/Users/rodbot/code/zeroemployeeorg/org` (the corpus), per boot convention.
Confirmed next `n: 59`, inbox showed 0 open questions, 11 resolved (all cited
by their landing rulings already).

Sibling-seat safety: `ps aux` showed 4 concurrent `zeo-master` processes,
none touching this worktree. `git status --short` in `org`: sibling-seat
uncommitted `STATE.md`/`stream-index.md` — filenames only, never touched.
`git status --short` in the `quackverse` main worktree: clean.

`git fetch origin` in `quackverse`: no drift. `git rev-parse HEAD` and
`origin/main` both resolve to `5ab3726492857847b75ba1c4881eb166fab1793d` —
exact match both directions, matching RULING-276 §0's own cited landing
commit exactly. Fresh `make typecheck` on `main`: **198 errors / 73 files**,
byte-identical to RULING-276's citation.

## 2 — all 8 chartered sites reverified live, no drift, one adjacent-finding check run and cleared

Per RULING-276 §1's explicit instruction ("the executing stream must
re-check each site for an adjacent-finding surprise before finalizing
scope"), read all 8 target sites directly in current source before editing,
and grepped the fresh `make typecheck` log for their exact line numbers and
messages — **zero drift from RULING-276's own citation**, all 8 findings at
the exact lines named.

Read `require_bearer`'s full body (`adapters/http/auth.py:18-42`) directly:
confirmed it accesses only `request.headers.get("Authorization")`. Read all
5 `MockRequest` classes in `test_auth.py` directly: confirmed each is a
structurally identical `class MockRequest: def __init__(self): self.headers:
dict[str, str] = {}`, one per test function.

Read all 3 `XRequest(Protocol[R])` classes and grepped every downstream
`GmailRequest[`/`DriveRequest[`/`APIRequest[` usage across `google/mail/` and
`google/drive/`: confirmed `R` used only in return position everywhere, no
contravariant (parameter) usage anywhere — matching SOW-56 §3/§4's own trace
exactly, independently re-derived rather than trusted from the recon's text
alone.

**Adjacent-finding check, run and cleared**: found 3 unrelated findings at
`tests/test_integrations/google/drive/test_protocols.py:109,131,137` —
`Incompatible types in assignment` on a `result` variable reused across
calls returning `DriveRequest[bytes]`, `DriveRequest[None]`, and
`DrivePermissionsResource`, against a variable mypy infers as
`DriveRequest[dict[str, object]]` from its first assignment. Read the file
directly (lines 1–145): this is a variable-reuse type-narrowing issue, not a
variance issue — `covariant=True` on `R` governs subtyping *between*
different `DriveRequest[X]` instantiations under a shared supertype
relationship, not reassignment of a variable across structurally unrelated
type arguments with no subtype relationship at all (`bytes` is not a subtype
of `dict[str, object]`, so no variance flag changes their relationship).
**Confirmed empirically**, not just reasoned: the post-fix typecheck run
shows all 3 of these findings unchanged — still present, same 3 lines. Not
cleared as a side effect, not made worse. Correctly left untouched, outside
RULING-276's 8-site scope.

No other adjacent-finding surprise found. Scope finalized at exactly 8
sites, matching RULING-276 §1 exactly.

## 3 — fix idioms applied

**2A** — grepped `cast(` across `quack-core/tests/` first, to confirm the
established idiom before picking a form (per the task's own instruction to
match whichever is idiomatic in this codebase's test suite). Found
`cast(Type, value)` — unquoted target type, `from typing import cast` — used
consistently throughout (`test_http_adapter.py:122`, google/mail
`operations/test_auth.py:78`, `drive/mocks/requests.py:108`, and others).
Matched that exact style rather than a string-literal cast or
`# type: ignore`. Added `from typing import Any, cast` and `from fastapi
import Request` to `test_auth.py`'s imports, then wrapped all 5 call sites
uniformly:

```python
require_bearer(cast(Request[Any], request), cfg)
```

**2B** — added `covariant=True` to each file's own `R = TypeVar("R")`
declaration:

- `quack-core/src/quack_core/integrations/google/mail/protocols.py:15`
- `quack-core/src/quack_core/integrations/google/drive/protocols.py:15`
- `quack-core/src/quack_core/integrations/google/mail/utils/api.py:20`

One flag each, zero other changes to those files.

## 4 — result: 198 → 190, exact positive two-way diff

Full `make typecheck` logs saved before (`main` @ `5ab37264`) and after
(branch @ `7e4248a1`), diffed line-by-line with `comm -23`/`comm -13`:

| | count |
|---|---|
| baseline (`main`, pre-fix) | 198 errors / 73 files |
| post-fix (branch) | **190 errors / 69 files** |
| cleared (`comm -23`) | exactly the 8 chartered findings — `test_auth.py:27,41,57,73,89`, `mail/protocols.py:31`, `drive/protocols.py:40`, `mail/utils/api.py:25` |
| new (`comm -13`) | **0** |

Matches RULING-276's expected delta (198 → ~190) exactly, no incidental
clearances, no incidental surprises beyond the one adjacent-finding check
already traced in §2 (which confirmed nothing else moves).

## 5 — all four gates, green on the branch, pre-merge

Run fresh on the branch worktree (`.claude/worktrees/lint-mypy-round26-strict`,
new `.venv` built via `make setup` since this is a fresh worktree) after both
fixes were committed:

| gate | result |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **190 errors / 69 files** |
| `make test-fast` | 1981 passed / 4 skipped / 0 failed — byte-identical to SOW-58's own main-branch baseline |
| `make test` (coverage) | **90.08%**, floor reached — identical to SOW-58's own citation |

No regression, no new test added — both idioms are coverage-neutral by
construction (2A wraps an existing call with a cast, no new branch; 2B is a
pure static-analysis annotation with zero runtime effect, and Protocol
definitions are not directly covered).

## 6 — branch state: committed, pushed, rebased onto current `origin/main`, merge NOT attempted

Single commit `7e4248a1` on `quackverse-lint-mypy-backlog/round26-strict`, 4
files changed (exactly the 4 target files — confirmed via `git status
--short` before staging), 11 insertions / 8 deletions. Pushed to
`origin/quackverse-lint-mypy-backlog/round26-strict` (new branch, tracking
set up, per RULING-007's standing clearance for a stream to push its own
branch at every committed pause).

Post-push fetch confirmed `origin/main` still resolves to `5ab37264` —
unmoved since this branch was cut from it. `git merge-base --is-ancestor
origin/main HEAD` confirms true: no rebase was needed, the branch already
contains `main`'s current tip as an ancestor (a single linear commit on top).

**The merge into `main` was deliberately NOT attempted by this seat.**
`BOOT-SUBAGENT.md` §4 is explicit and binding: *"YOU DO NOT: push a trunk,
merge, rebase a shared base, or force-push anything. Those are Master's
(RULING-007)."* This is a stream seat's own boot doctrine and it governs
regardless of RULING-275's separate finding that `quackverse`'s
trunk-guard *hook* mechanically permits a merge/push for "any seat" under
the manual-gate condition — hook permission and this seat's own chartered
authority are two different questions, and BOOT-SUBAGENT.md answers the
second one directly. RULING-276's own task framing anticipated exactly this
case ("if you're a stream seat without standing trunk-landing authority per
your own boot doctrine, land your branch in a fully gated, landing-ready
state... and report back rather than merging main yourself — defer the
actual merge/push to Master").

The branch is landing-ready: rebased onto current `main`, all four gates
green, pushed, positive two-way diff confirmed. The merge, the post-merge
gate run (RULING-275 §3's still-binding manual-verification condition), and
the push to `origin/main` are the next act, owed to Master or a seat with
standing trunk-landing authority — not this filing.

## 7 — discipline ledger

- `zeo --locate`/`--inbox` run first, from the corpus (`org`), per boot
  convention — corrected an initial wrong-directory attempt (ran from
  `quackverse` first, which has no `claude-md/CLAUDE.md`; re-ran from
  `org` and succeeded).
- Sibling-seat safety: `ps aux` and `git status --short` checked in both
  `org` and `quackverse` before any action, and again before pushing.
- `git stash`: zero uses, not attempted — worktree convention followed
  throughout (`git worktree add`, never stash).
- All 8 target sites read at 100% in live source before editing, not
  assumed from RULING-276's or SOW-56's own text — this is what confirmed
  zero line-number drift and let the adjacent-finding check in §2 be run
  and cleared rather than skipped.
- Full positive two-way diff run (not merely "the count went down by 8") —
  `comm -23`/`comm -13` on complete error logs, confirming the *exact* 8
  findings cleared and *zero* new findings, not inferred from arithmetic
  alone.
- All four gates re-run fresh, full depth, on the branch before claiming
  landing-ready — matches this chain's own 26-round standing practice.
- No merge, no rebase of a shared base, no trunk push attempted — held to
  `BOOT-SUBAGENT.md` §4's binding restriction, stated plainly in §6 above
  rather than smoothed over or silently deferred.
- Channel audit: all decisions and findings this session are filed in this
  SOW, not left in chat. No ruling-request opened this round — RULING-276
  already answers this round's own charter, cited here to close that loop.

## 8 — resume pointer

This stream's own scope (RULING-276's chartered 2A+2B) is complete,
verified, and landing-ready. Standing down clean (`RELIEVED`), not blocked.

**Next act, owed to Master or a seat with standing trunk-landing
authority**: merge `quackverse-lint-mypy-backlog/round26-strict` (HEAD
`7e4248a1`) into `main` `--no-ff`, gate all four a second time on `main`
post-merge (RULING-275 §3's still-binding manual-verification condition —
no automated push-time gate exists in this repo), then push. On landing,
archive-not-delete per this chain's own established convention (tag
`archive/integrated/quackverse-lint-mypy-backlog-round26-strict` at the
branch tip, push the tag, remove the branch's worktree, leave the local
branch ref alone unless independently confirmed fully merged via
`merge-base --is-ancestor` first).

After that lands, `quackverse` main should read **190** mypy-strict errors
(re-verify fresh at that time — do not assume it is still 190 by the time a
continuing session starts, same discipline this chain has held every
round). What remains in the backlog, unchanged by this round: **1B** (the
`join_path` duck-typed-ternary coercion pair, 2 findings / 2 files, still
needs a live trial-and-revert before it is charter-ready, per RULING-274 §2
/ SOW-56 §7), and whatever fresh recon surfaces past 190 once round 26
lands.

— quackverse-lint-mypy-backlog, round 26, 2026-08-16
