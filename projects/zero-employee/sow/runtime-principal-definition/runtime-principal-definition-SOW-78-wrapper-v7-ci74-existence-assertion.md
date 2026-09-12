---
sow: runtime-principal-definition
n: 78
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision on wrapper v7 is recorded, citable by path. This SOW authorizes no execution by itself."
restaufwand: "Root's isolated-CI run against v7 -- re-exercising CI-74's exact injection scenario (real retirement, then a fresh-process removal of the whole .zeo tree before the AFTER check) to confirm the new existence assertion now refuses it -- is still outstanding, alongside the passing positive/repeat/drift/pre-existing-receipt/symlink/post-success-timeout controls CI-74 confirmed unaffected. The standby-registration wrapper (Packet 2, SOW-77) is untouched by this filing and unaffected -- it has its own, separate AFTER logic that was never subject to this specific gap."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- fixing one assertion CI-74 found missing; not itself resolving Packet 1 or Packet 2"
supersedes: runtime-principal-definition-SOW-77-ruling-b-standby-wrapper-encoded.md
requested_by: "Master zeoruntime-master-g5, relaying CI-74 (executed by the Principal; this stream authored v6 -- attribution kept distinct as instructed): wrapper 77985bd7..., request 4ff7d2b24953aaf350ba8aece34e70dd02fe0e10f1c9abcba0b6b563270156ea, log 54307 bytes sha256 32c927947298a17d001a9c8183037a56be190ae66db45021688302bffcb94171. Mechanism: a real retirement succeeds; a fresh-process probe then removes only the disposable guest corpus/.zeo directory before the AFTER check, injection confirmed reached; the wrapper exits 0, reports COMPLETED, with receipt_dir_exists_after=true and receipt_dir_empty_after=true, while both before and after subtree counts are 0. The whole-subtree diff correctly saw no unexpected new entry -- because there wasn't one, the entire tree was removed -- and a vacuously satisfied 'nothing unexpected appeared' was read as 'expected state is present.' Named as the same shape as CI-72, inverted: there a sibling appeared unnoticed, here the target disappeared unnoticed, both because the check asked whether anything unexpected happened instead of whether the required thing exists with the required type. A preservation check and an existence check are different assertions; the whole-subtree diff proved the first and was standing in for the second. Fix required: an actual expected receipt-directory existence, type, and emptiness assertion as its own assertion, alongside the whole-subtree preservation check, not instead of it and not derived from it -- exists_after and empty_after must be independently computed from the real filesystem state at verification time, not carried forward from a flag set earlier in the run. Preserve unchanged: the passing positive, repeat, drift, pre-existing-receipt, symlink, and post-success-timeout controls -- a one-assertion gap, not a redesign. Scope note restated: a checker blind spot exposed by controlled injection, not evidence production retirement deletes directories -- no live action accepted, no implied production defect in retire_instance. Setup note: CI-73 failed before tests on a shell argument limit from accumulated transfer members, not a product failure; CI-74 removed obsolete transfer members without touching v6 candidate bytes. Separately, for situational awareness only: org PR 676 merged at a16b1b7ba72c6c38ddbc3f22214025ac8b38e82c, remaining the authorized continuation channel; an external Claude candidate seat exists, orientation-only, held on an unrelated provider permission refusal, not a second decider or Master. Source only, local commits, git status --short first. Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 73e76a60a03a5a14a42bf4150500515ced723228
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: independent-existence-type-emptiness-assertion-added-alongside-preservation-check
    state: SHIPPED
    commit: "fc9afee7b6a501d54b79c440b8bc26a42bf129a3"
    check: "Read v6's shipped return dict this round and confirmed the exact defect: `\"receipt_dir_exists_after\": True` was a LITERAL hardcoded value, never read from the filesystem at verification time -- matching CI-74's diagnosis precisely, independently reconfirmed against the actual committed bytes rather than only the report. Traced the mechanism: preimage.zeo_subtree_before is captured pre-ACT (empty, since the leaf does not exist yet); CI-74's injection restores the tree to empty AFTER the ACT succeeds but BEFORE diff_after() runs; enumerate_zeo_subtree() called inside diff_after() therefore also returns empty, making before_zeo == after_zeo == {} and every appeared/disappeared/changed list in the whole-subtree diff correctly empty -- a preservation check comparing two equal, empty snapshots has nothing to report, which is not the same claim as the expected state existing. retire-test1-wrapper-v7.py (1343 lines, sha256 8acec3110ed6bded0db947f4e66398a699029fdabc21b030890c8053664fe5a6) adds a second, independent block in diff_after() -- computed strictly AFTER the whole-subtree preservation check, never substituting for it -- that reads receipt_leaf.is_symlink(), .exists(), .is_dir(), and sorted(p.name for p in receipt_leaf.iterdir()) fresh, every time, refusing on a symlink, on the leaf not existing as a plain directory, or on it being non-empty. The return dict's receipt_dir_exists_after/receipt_dir_is_dir_after/receipt_dir_is_symlink_after/receipt_dir_empty_after fields are now all wired directly to these freshly-computed local variables, never a literal. The whole-subtree preservation check itself (CI-72's fix, SOW-75/76) is untouched, byte-for-byte, confirmed by diff against v6 limited to the one inserted block, the removal of the now-redundant single json-glob receipt_after variable, and the return-dict wiring. python3 -m py_compile and ruff check/format --check exit 0. Not executed by this stream in either mode."
    gate: "direct source read of v6's committed return dict (confirming the literal True) plus v7's finished diff_after() body, a diff between v6 and v7 confined to the described region, and python3 -m py_compile/ruff check/format --check on the finished file, all run this round, no code executed"
  - claim: v6-shipped-docstring-title-self-correction-found-and-fixed
    state: FINDING
    commit: "fc9afee7b6a501d54b79c440b8bc26a42bf129a3"
    check: "While preparing v7 from a copy of the already-committed v6, found that v6's own module docstring still opened with the literal string 'retire-test1-wrapper-v5.py' and an intro paragraph still citing SOW-74 and 'v1 through v4' -- the title/intro bump to v6 was part of an earlier build script that aborted on an unrelated string-match failure before writing anything (this stream's own atomic-write discipline correctly prevented a partial write, but the SECOND, successful script that inserted v6's section 11 never re-applied the title/intro edit, and this was not caught before v6 was committed and shipped to CI). Purely cosmetic -- py_compile and ruff do not parse docstring prose, and no behavioral claim in v6 was affected -- but corrected in v7 rather than carried forward silently a second time, with the self-correction stated in v7's own docstring text."
    gate: "n/a -- a direct read of the already-committed v6 file's first several lines, this round, compared against what this stream's own SOW-75 claimed at the time"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-78 — wrapper v7: an independent existence assertion, plus a self-correction (supersedes SOW-77)

## 0. CI-74's finding, and the mechanism traced precisely

The Principal executed CI-74 (this stream authored v6, kept distinct
per instruction). A real retirement succeeded; a fresh-process probe
then removed the whole disposable guest `.zeo` tree, injection confirmed
reached, before the AFTER check ran. v6's whole-subtree preservation
check (CI-72's own fix) compares a BEFORE snapshot (captured pre-ACT,
empty — the leaf does not exist yet) against an AFTER snapshot (captured
post-injection, also empty, since the injection undid everything the ACT
built). Two equal, empty snapshots produce an empty diff — the
preservation check has nothing to report, correctly. The bug was that
nothing else in v6 independently asked "does the leaf exist right now" —
its report even carried a **literal hardcoded `True`** for
`receipt_dir_exists_after`, confirmed this round by reading v6's actual
committed bytes, not only the report describing them.

## 1. The fix: two assertions for two different claims

`retire-test1-wrapper-v7.py` adds a second, independent block —
computed strictly after, and never substituting for, the whole-subtree
preservation check — that reads `receipt_leaf.is_symlink()`, `.exists()`,
`.is_dir()`, and a fresh `iterdir()` at the exact moment of verification,
every time. Preservation proves nothing unexpected happened; this new
block proves the expected state is actually present. Neither substitutes
for the other. The preservation check itself is untouched.

## 2. A self-correction found along the way

Preparing v7 from v6's own committed file surfaced that v6's shipped
module docstring never actually got its title/intro bumped past v5 — an
earlier build script's atomic-write discipline correctly prevented a
partial write when one string-match failed, but the second, successful
script that landed v6's real content never re-applied that edit, and
this stream did not catch it before v6 shipped. Purely cosmetic, fixed
in v7, stated here rather than left silent.

## 3. Holds, unchanged

No execution, no `register()`/`retire()`/`promote_principal_authority()`,
no `zeo relay`/`zeo seat` invocation, no registry write, by this stream,
under any disposition of this SOW. Packet 2's standby wrapper (SOW-77) is
untouched and unaffected — its own AFTER logic was never subject to this
specific gap.
