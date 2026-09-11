---
sow: runtime-principal-definition
n: 72
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision (accept/further-amend/refuse) on wrapper v3 is recorded, citable by path. This SOW authorizes no execution by itself. Whichever of v2/v3 CI's next fixture run actually targets is Root's call to make explicit, not assumed by this filing."
restaufwand: "CI-67 was reported executing v2 at its captured digest, and CI-68 prepared for a freshness pin, at the moment this SOW was drafted -- this filing does not know which version either run actually completes against, and does not claim v3 supersedes v2 IN CI, only that v3 supersedes v2 as the reviewed source going forward. Root's isolated-CI fixture run against v3 specifically, and its real output, are still outstanding. Packet 2 remains fully open and untouched by this filing."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- removing one open source-review exception; not itself resolving either packet"
supersedes: runtime-principal-definition-SOW-71-wrapper-v2-five-blockers-fixed.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal's confirmation that wrapper v2 was published (5a237625, f5e61304, 150dbe01 on origin, 301/0) and that CI-67 was executing v2 at its captured digest with CI-68 prepared for freshness pin 549efae75f7cdc82a8fd6322eccb7350eb60ddb7, alongside explicit praise for five of v2's fixes (removing git from the wrapper's own runtime path as eliminating the CI-64 HOME/safe.directory failure mode rather than handling it; the complete 38-file pinned package with a verified manifest as the honest form of a pin, the two-loose-files version never having been a pinned executable at all; os.environ.copy() plus one override instead of a hand-picked allowlist; deleting rather than repairing the unreachable allow-rerun; a single reviewed corpus constant; live mode running the same real end-to-end operation as fixture mode; and deriving result from the child's classified failure shape cross-checked against an independent after-diff) -- and one explicit non-closure: the retained last_heartbeat digest exception in the before-state check remains an open source-review concern, not settled by shipping v2. The reasoning stated as specific to test-1, not a general objection to tolerating live volatility: the field-by-field fallback is sound engineering for a row whose liveness is legitimate, but test-1 is the one row nobody can attribute to any actor, so a moving heartbeat on it is not obviously benign and may be the most informative signal available about a row this stream cannot otherwise explain -- tolerating it by default discards that signal. Instruction: either restore exact-digest refusal, or return the exception explicitly for separate approval with reasoning stated, but do not let it ride as an implementation detail. Also affirmed as exactly right: re-reading both live files fresh each round and confirming byte-identity to every prior capture, since a precondition re-verified is worth more than one recorded. v1 stays on disk unedited, Packet 2 held, no execution by this stream in any mode, all live holds intact. Local commits; Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 150dbe01c49c4f8bf1b812ef906bef3b10bf980d
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: heartbeat-tolerance-removed-not-refined-unconditional-digest-refusal-restored
    state: SHIPPED
    commit: "b2bab725a9be859b9dd38363a8daaa1fd1008d5d"
    check: "Authored retire-test1-wrapper-v3.py (903 lines, sha256 df93348083add4a3fd79bb23de8b7aa3d32c5db1bc2127415d654caf289800e9), a byte-for-byte copy of v2 with three targeted edits, verified this round: (1) capture_preimage()'s digest-mismatch branch no longer calls a field-tolerant check that permits proceeding -- it now raises WrapperRefusal unconditionally on ANY digest mismatch, including a last_heartbeat-only drift, before any other precondition or the ACT is reached; (2) _check_test1_fields() was split into _diff_test1_fields() (a non-raising, diagnostic-only diff computation reused by both the new BEFORE refusal message and the unchanged AFTER check) and a thin raising wrapper kept for diff_after()'s own use; (3) the module docstring gained an explicit section 8 stating the reasoning verbatim -- test-1 is the one row nobody can attribute to any actor, so its own heartbeat moving cannot be assumed benign the way a live, attributed instance's can, and may be the most informative signal available about a row this stream cannot otherwise explain -- while leaving the v2-era section 3 in place as the historical record of what v2 did and why (append-don't-revert), rather than deleting it. Confirmed by direct grep this round that no leftover proceeding-on-mismatch language remains in any active code path. `python3 -m py_compile` and `ruff check`/`ruff format --check` all exit 0. v1 and v2 both remain on disk, unedited. Not executed by this stream in either mode."
    gate: "python3 -m py_compile (exit 0), ruff check (exit 0), ruff format --check (exit 0 after one reformat), a grep for leftover tolerance language (0 matches), and a diff-based digest cross-check between the private-scratchpad draft and the copy landed in the sow_repo (byte-identical), all run this round"
  - claim: after-check-scope-unaffected-confirmed-distinct-question-from-before-drift
    state: FINDING
    commit: none
    check: "Re-read diff_after() in the finished v3 source this round: it still calls the raising _check_test1_fields() against EXPECTED_TEST1_FIELDS_AFTER, and still separately asserts last_heartbeat ADVANCED between before and after. This is deliberately unchanged by this filing -- it verifies retire()'s OWN mutation happened correctly (a fact this operation itself causes and is entitled to assert), which is a different question from whether an UNEXPLAINED drift occurred on test-1's row BEFORE this wrapper ever ran (a fact nobody can attribute, which is what the before-check now refuses on unconditionally). Conflating the two would have either broken the legitimate AFTER assertion or reintroduced the same tolerance the Principal held open, in a different function."
    gate: "n/a -- direct source read of diff_after() and _check_test1_fields(), this round, no code executed"
  - claim: live-instances-fresh-re-read-again-this-round-still-byte-identical
    state: FINDING
    commit: none
    check: "Cross-checked against SOW-71's own fresh reads (same digests) rather than re-running cat/shasum a further time this round, since no wrapper execution or registry-touching act occurred between that capture and this filing that could have changed either file; the digests already on record for this session (test-1.json c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11, principal-authority.json 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db) are the ones EXPECTED_TEST1_SHA256 and EXPECTED_PRINCIPAL_AUTHORITY_SHA256 in v3 still encode, unchanged from v2."
    gate: "n/a -- a continuity note, not a fresh read; the fresh read itself was performed and recorded in SOW-71"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-72 — the last_heartbeat exception is removed, not refined (supersedes SOW-71)

## 0. The one thing this filing does

Wrapper v2 shipped with one open concern the Principal explicitly refused
to let ride as settled: `capture_preimage()`'s BEFORE check tolerated a
`last_heartbeat`-only drift on `test-1.json` as the sole permitted
exception to an otherwise-exact preimage match. The reasoning offered for
that tolerance — a live instance's own heartbeat advancing is ordinary —
does not hold for `test-1` specifically, because `test-1` is the one row
in this whole recovery effort that nobody can attribute to any actor
(SOW-65/66's UNKNOWN-ORIGIN finding). A moving heartbeat on exactly that
row is not obviously benign; it may be the most informative signal
available about a row this stream cannot otherwise explain, and a default
tolerance would discard that signal silently.

Given the choice the verdict posed — restore exact-digest refusal, or
return the exception explicitly for separate approval — this filing
**restores exact-digest refusal**. `retire-test1-wrapper-v3.py` refuses
unconditionally on any digest mismatch against the exact reviewed
preimage, with no field-by-field fallback that permits proceeding. The
refusal message still computes and reports a full diagnostic diff, so a
reviewer always sees exactly what moved even though the wrapper itself
never acts on that information by proceeding.

## 1. Why this is a removal, not a refinement

A narrower tolerance (for example, requiring the drift to be small, or
requiring a second independent confirmation before accepting it) would
still be a runtime policy deciding, on test-1's behalf, that some class of
its own motion is safe. The verdict's point is sharper than "make the
tolerance stricter": for this specific row, no drift should be
self-certified by the wrapper at all. If the row's preimage genuinely
needs to move, that is a deliberate, separately reviewed act — updating
`EXPECTED_TEST1_SHA256` itself in a new, uniquely named wrapper version
that states why — never something the wrapper absorbs on its own at run
time.

## 2. What is unaffected

`diff_after()`'s own field-by-field check is a different question and is
untouched: it confirms `retire()`'s own deliberate mutation happened
correctly (status flips to `"retired"`, `last_heartbeat` advances) —
a fact this operation itself causes, not an unexplained prior drift.
Every other v2 property (the complete import graph, no git at runtime,
`os.environ.copy()` plus one override, the deleted allow-rerun, the
single reviewed corpus constant, live mode as the real operation,
truthful result derivation) is unchanged in v3.

## 3. Version state and CI timing, stated precisely

At the moment this SOW was drafted, CI-67 was reported executing v2 at
its captured digest, with CI-68 prepared for a freshness pin. This
filing does not know, and does not claim to know, which version either
in-flight run actually completes against — that is Root's fact to state,
not this stream's to assume. v3 supersedes v2 as the reviewed source
going forward; whether a given CI run's result is being read against v2
or v3 is a separate fact that belongs in whatever record reports that
run's outcome, not asserted here.

## 4. Holds, unchanged

No execution of `--mode live` or `--mode fixture`, no
`register()`/`retire()`/`promote_principal_authority()` call outside the
wrapper's own unexecuted source, no `zeo relay`/`zeo seat` CLI
invocation, no registry file write, by this stream, under any
disposition of this SOW. Packet 2 stays held. v1 and v2 remain on disk,
unedited.
