---
sow: unit-12-m10-correction
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
created: 2026-08-31
updated: 2026-08-31
status: HANDOVER
lifecycle: HANDOVER
genre: sow
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-12/m10-correction
incarnation: 4aeff735
last_head_work_repo: 2a0c0f0a564b5e3e74333078970a920c70c030e0
requested_by: "Master spawn message on stream unit-12-m10-correction, citing Sparring's finding (independently reproduced by Master) that verify_proof_pack.py's NOT_RUN-means-PASS lie-detector only fired inside provider_status rows -- a real honesty gap against governing ruling Holding 2. Spawn message quoted the Principal's exact, narrow correction contract verbatim; this SOW implements it unmodified."
done_when: "uv lock --check clean; make verify green (377 passed, 9 deselected -- 19 more than the 358 the implementation head reported, all new); verify_curriculum.py twice consecutive -> 13 chapters/13 exercises/all links resolve; verify_source_budget.py -> 27/40|6208/6250|7/30 unchanged; verify_proof_pack.py -> valid; verify_release_candidate.py (uv run --python 3.14) -> all six stages pass; git diff --check clean; git diff --stat against 83c4e5cde052947739986cea16980346c41b988a confined to scripts/proof_pack_schema.py, scripts/verify_proof_pack.py, tests/test_proof_pack.py"
restaufwand: 0
standdown_cause: RELIEVED
standdown_ground: "the spawn message's own explicit non-scope: 'Do not open your own PR' -- work is complete (gate green, all eight matrix bullets personally verified), the only remaining act is Master's own independent re-verification and PR-opening, which this stream is explicitly not authorized to do"
next_three_acts: ["Master independently reads the diff (scripts/proof_pack_schema.py, scripts/verify_proof_pack.py, tests/test_proof_pack.py) against sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0 and re-runs the full gate from a clean checkout", "Master independently reproduces all eight acceptance/falsification matrix bullets from scratch before treating any of them as settled, since Sparring will apply the identical matrix independently too", "Master opens the PR naming this exact head (sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0) -- not opened by this stream"]
ledger:
  - claim: andrea-not-run-means-pass-lie-caught
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "a manifest with andrea_live_evaluation: {status: NOT_RUN, note: 'live evaluation passed anyway'} is REJECTED with a named reason (andrea_live_evaluation.note: prose claims success ('live evaluation passed') alongside a NOT_RUN status -- NOT_RUN does not mean PASS) -- the exact gap Sparring found and Master reproduced, now closed"
    gate: "python scripts/verify_proof_pack.py"
  - claim: andrea-status-domain-closed-and-enforced
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "ANDREA_STATUSES = {NOT_RUN, PASS, FAIL} added to scripts/proof_pack_schema.py; a manifest with andrea_live_evaluation.status = 'BANANA' is REJECTED with 'andrea_live_evaluation.status: unknown value 'BANANA' (must be one of ['FAIL', 'NOT_RUN', 'PASS'])'"
    gate: "python scripts/verify_proof_pack.py"
  - claim: lie-scan-context-derived-structurally-not-caller-injected
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "walk_and_validate_strings's not_run_context parameter is now DERIVED per-dict-node from that node's own recognized status field (NOT_RUN or NOT_RUN_*), not set only by check_provider_status; verified the context propagates to NESTED SIBLING fields of a status-bearing object (andrea_live_evaluation.detail.summary containing success prose, with no status key of its own, is caught) -- point 2 of the correction contract, tested directly, not merely asserted from reading the code"
    gate: "uv run --python 3.14 python -m pytest tests/test_proof_pack.py::test_not_run_context_propagates_to_nested_sibling_fields -v"
  - claim: no-double-walk-one-diagnostic-per-violation
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "check_provider_status no longer calls walk_and_validate_strings per provider row; the single whole-manifest walk in check_top_level_shapes now covers shape/secret/lie-detection for every status-bearing object once. The diff stays within point 4's 'subordinate, must not broaden the diff' constraint: net change to verify_proof_pack.py is +80/-14 lines, entirely the schema-first redesign, no unrelated cleanup"
    gate: "git diff --stat 83c4e5cde052947739986cea16980346c41b988a -- scripts/verify_proof_pack.py"
  - claim: no-broad-entropy-heuristic-reintroduced
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "scan_free_text, CREDENTIAL_ASSIGNMENT_RE, and BEARER_TOKEN_RE are byte-identical to the pre-correction implementation; KNOWN_SHAPE_FIELDS (commit SHA, digest, semver, path) untouched. Confirmed directly: a manifest with source_commit = 'a'*40, release_candidate_commit = 'b'*40, artifact_digests.wheel_sha256 = 'c'*64 (all real-shaped hex, none of them containing a NAME=value or Bearer pattern) PASSES -- the exact regression this SOW's own verifier contract broke on twice before, per the Principal's own falsification bullet"
    gate: "uv run --python 3.14 python -m pytest tests/test_proof_pack.py::test_real_hex_commit_and_digest_values_pass -v"
  - claim: durable-regression-coverage-added
    state: SHIPPED
    commit: sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0
    check: "tests/test_proof_pack.py created (new file, no prior proof-pack test coverage existed anywhere in the repo -- confirmed by grep before writing), following the project's own existing subprocess-driven verifier-test convention (tests/test_verifier_scripts.py, tests/test_verification_scripts.py). 19 tests, all passing, exercising every one of the acceptance/falsification matrix's 8 bullets plus every pre-existing mutation this correction must not regress"
    gate: "uv run --python 3.14 python -m pytest tests/test_proof_pack.py -v"
mutation_check_ledger:
  - guarantee: "the Andrea NOT_RUN-means-PASS lie is caught (the SOW's own headline defect)"
    broken: "andrea_live_evaluation replaced with {status: NOT_RUN, note: 'live evaluation passed anyway'} against a copy of the real committed manifest"
    landed: "constructed in-memory via copy.deepcopy of docs/evidence/unit12/proof-pack.json, both via a scratch script run against verify() directly and via tests/test_proof_pack.py::test_andrea_not_run_with_success_prose_is_rejected through the real CLI subprocess path"
    caught: "andrea_live_evaluation.note: prose claims success ('live evaluation passed') alongside a NOT_RUN status -- NOT_RUN does not mean PASS"
    restored: "n/a -- constructed fresh in a temp file per test/scratch run, never written back over the real committed manifest; docs/evidence/unit12/proof-pack.json unmodified, confirmed by git status showing it untouched"
---

# unit-12-m10-correction SOW-01: close the Andrea NOT_RUN-means-PASS lie-detector gap

## What this stream did

Corrected `scripts/verify_proof_pack.py` per the Principal's exact, narrow
correction contract (quoted verbatim in the spawn message; reproduced in
full below for the record since it governs every design choice made here).

### The exact required correction (verbatim, as spawned)

> Use a schema-first, structure-aware algorithm rather than another
> field-specific exception:
>
> 1. Define a closed Andrea status domain in `scripts/proof_pack_schema.py`:
>    `NOT_RUN`, `PASS`, `FAIL`. Reject any other value with a path-specific
>    named reason.
> 2. During recursive validation, derive lie-scan context from each object's
>    own recognized `status` value. For any object whose validated status is
>    `NOT_RUN` or begins with `NOT_RUN_`, propagate NOT_RUN context across
>    that object's accompanying prose and nested sibling fields. Do not
>    depend on the caller remembering to inject a provider-only flag.
> 3. Preserve field-schema-aware validation: fixed-shape SHAs/digests and
>    paths remain outside the free-text secret scanner; the change must not
>    restore a broad entropy heuristic.
> 4. Avoid double-walking provider rows if practical, so each violation has
>    one stable named diagnostic. This cosmetic cleanup is subordinate to
>    the two required correctness changes and must not broaden the diff.
> 5. Add durable regression coverage for the invariant, not only an
>    ephemeral review mutation.

### What landed, mapped to each point

1. **Closed Andrea status domain.** `ANDREA_STATUSES = frozenset({"NOT_RUN",
   "PASS", "FAIL"})` added to `scripts/proof_pack_schema.py`, alongside a
   `KNOWN_STATUS_VALUES = PROVIDER_STATUSES | ANDREA_STATUSES` union. A new
   `check_andrea_status()` in the verifier rejects any value outside the
   domain with a path-specific reason
   (`andrea_live_evaluation.status: unknown value 'BANANA' (must be one of
   ['FAIL', 'NOT_RUN', 'PASS'])`), mirroring `check_provider_status`'s own
   pattern exactly.
2. **Structurally derived lie-scan context.** `walk_and_validate_strings`
   used to take `not_run_context: bool` as a parameter only
   `check_provider_status` ever set `True`. It now derives context itself:
   at each dict node, `context = not_run_context or
   _is_not_run_status(node.get("status"))` -- true when the node's own
   `status` key is a *recognized* value (checked against
   `KNOWN_STATUS_VALUES`, so an unrecognized value never silently widens
   context) equal to `"NOT_RUN"` or starting with `"NOT_RUN_"`. That context
   is passed to every child, so nested sibling fields of a NOT_RUN object
   are covered even without their own `status` key -- tested directly via
   `test_not_run_context_propagates_to_nested_sibling_fields`, not merely
   asserted from reading the code. This works identically for
   `provider_status.<provider>` and `andrea_live_evaluation` today, and for
   any future status-bearing object with no code change.
3. **No broad entropy heuristic.** `scan_free_text`,
   `CREDENTIAL_ASSIGNMENT_RE`, `BEARER_TOKEN_RE`, and `KNOWN_SHAPE_FIELDS`
   are byte-identical to the pre-correction file. Verified directly: a
   manifest with real 40-hex `source_commit`/`release_candidate_commit` and
   a real 64-hex `wheel_sha256` still passes -- the exact regression named
   in the matrix as having broken this verifier's contract twice before.
4. **No double-walk.** `check_provider_status` no longer calls
   `walk_and_validate_strings` per provider row (it previously did, once
   with `not_run_context` set correctly for lie-detection and, via the
   separate top-level walk in `check_top_level_shapes`, once more without
   it -- so shape/secret scanning was already double-walking provider rows
   before this fix, just not lie-detection). The single whole-manifest walk
   now covers everything once, for one stable named diagnostic per
   violation. This was subordinate to points 1-2 and did not broaden the
   diff: net change to `verify_proof_pack.py` is +80/-14 lines, entirely the
   schema-first redesign.
5. **Durable regression coverage.** `tests/test_proof_pack.py` is new (no
   prior proof-pack test file existed anywhere in the repo -- confirmed by
   `grep -rln "proof_pack\|proof-pack" --include="*.py" .` before writing
   any test code). 19 tests, following this project's own existing
   subprocess-driven verifier-test convention
   (`tests/test_verifier_scripts.py`, `tests/test_verification_scripts.py`
   both call the script via `subprocess.run([sys.executable, script, ...])`
   and assert on exit code + stdout, not by importing the module directly --
   no precedent anywhere in this codebase imports a `scripts/*.py` module
   straight into a test).

## The eight acceptance/falsification matrix bullets -- personally constructed and confirmed, not assumed

Each scenario below was constructed as a real JSON manifest (a
`copy.deepcopy` of the actual committed
`docs/evidence/unit12/proof-pack.json`, mutated, written to a temp file, run
through the real `scripts/verify_proof_pack.py` CLI as a subprocess) and its
exit code plus stdout checked directly. All eight are also pinned as
`tests/test_proof_pack.py` cases so a future change cannot silently regress
any of them.

1. **Andrea `NOT_RUN` + success prose -> reject.** Set
   `andrea_live_evaluation = {"status": "NOT_RUN", "note": "live evaluation
   passed anyway"}`. **Result: REJECTED** --
   `andrea_live_evaluation.note: prose claims success ('live evaluation
   passed') alongside a NOT_RUN status -- NOT_RUN does not mean PASS`. This
   is the exact gap Sparring found and Master reproduced; it is now caught.
2. **Andrea unknown status (`BANANA`) -> reject.** Set
   `andrea_live_evaluation.status = "BANANA"`. **Result: REJECTED** --
   `andrea_live_evaluation.status: unknown value 'BANANA' (must be one of
   ['FAIL', 'NOT_RUN', 'PASS'])`.
3. **Provider `NOT_RUN_UNAUTHENTICATED` + success prose -> still reject.**
   Appended `" Actually the live evaluation passed."` to
   `provider_status.claude.reason` (already `NOT_RUN_UNAUTHENTICATED` in the
   real manifest). **Result: REJECTED** --
   `provider_status.claude.reason: prose claims success ('live evaluation
   passed') alongside a NOT_RUN status -- NOT_RUN does not mean PASS`. This
   already worked before the fix and still does -- no regression.
4. **Current honest partial manifest (real committed
   `docs/evidence/unit12/proof-pack.json`, unmodified) -> still passes.**
   **Result: PASSED** -- `proof pack valid: required fields present,
   provider statuses honest, digests match, no evidence-path escape, no
   secret-shaped content.`
5. **Valid manifest with real 40-hex commit values and 64-hex digests ->
   still passes.** Set `source_commit = "a"*40`,
   `release_candidate_commit = "b"*40`,
   `artifact_digests.wheel_sha256 = "c"*64` (all real-shaped hex, matching
   `COMMIT_SHA_RE`/`SHA256_DIGEST_RE`, containing no `NAME=value` or
   `Bearer` pattern). **Result: PASSED.** This is the exact case the SOW
   names as having broken this verifier's contract twice before; it did not
   regress here.
6. **Andrea `NOT_RUN` with truthful pre-check-only prose -> passes.** Set
   `andrea_live_evaluation = {"status": "NOT_RUN", "reason": "The
   machine-checkable pre-check passed; the human live evaluation itself has
   not run.", "pre_check_passed": true}`. **Result: PASSED.** None of the
   five `SUCCESS_CLAIM_SNIPPETS` (`live_pass`, `passed live`, `live
   evaluation passed`, `successfully completed a live`, `verified live`)
   appear in that prose -- the lie-detector correctly distinguishes "the
   pre-check passed" from "the live evaluation passed."
7. **Andrea `PASS` with evidence-consistent success prose -> passes.** Set
   `andrea_live_evaluation = {"status": "PASS", "reason": "The Andrea live
   evaluation session ran against docs/andrea-chapters-0-12-evaluation.md
   and the human evaluator passed every chapter checkpoint.",
   "pre_check_passed": true}`. **Result: PASSED.** `PASS` is not a
   NOT_RUN-family status, so no lie-scan context is derived for this
   object's subtree -- confirming the fix does not become so broad it
   penalizes a genuinely-passed evaluation for using the word "passed."
8. **Existing mutations retain their current, already-correct rejection
   behavior -- all confirmed, none regressed:**
   - credential-assignment leak (`ANTHROPIC_API_KEY=sk-ant-oat01-...`) ->
     REJECTED, `contains an unredacted credential assignment
     (ANTHROPIC_API_KEY=...)`
   - Bearer-token leak (`Bearer abcdEFGH12345678`) -> REJECTED, `contains a
     literal Bearer-token shape`
   - digest mismatch (`evidence_files[0].sha256` set to all zeros) ->
     REJECTED, `does not match the file's actual digest`
   - path-escape (`evidence_files[0].path = "../../etc/passwd"`) ->
     REJECTED, `escapes docs/evidence/unit12/`
   - missing field (`non_claims` deleted) -> REJECTED, `missing required
     field: non_claims`
   - unknown provider status (`provider_status.claude.status = "BANANA"`)
     -> REJECTED, `provider_status.claude.status: unknown value 'BANANA'`
   - unbacked `LIVE_PASS` (`status = "LIVE_PASS"`,
     `evidence_path = "does_not_exist.txt"`) -> REJECTED, `status is
     LIVE_PASS but evidence_path 'does_not_exist.txt' does not exist -- an
     unbacked LIVE_PASS claim`

## Full gate, final head (`sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0`)

```
uv lock --check                          -> resolved, 20 packages
make verify                              -> lint/format/mypy clean; 377 passed, 9 deselected
                                             (+19 vs. the pre-correction 358, all new proof-pack tests);
                                             runtime-deps pydantic only; budget 27/40|6208/6250|7/30;
                                             CLI --help/doctor/demo store all pass
verify_curriculum.py (x2 consecutive)    -> curriculum sound: 13 chapters, 13 exercises executed,
                                             all links resolve (both runs)
verify_source_budget.py                  -> 27/40|6208/6250|7/30 (unchanged)
verify_proof_pack.py                     -> proof pack valid
verify_release_candidate.py              -> all 6 stages pass (uv run --python 3.14 invocation)
git diff --check                         -> clean
```

## Scope confinement (explicit, per the SOW's own "do NOT" list)

`git diff --stat 83c4e5cde052947739986cea16980346c41b988a` (base commit) vs.
this stream's head, for the three intended files only:

```
 scripts/proof_pack_schema.py |  15 +++
 scripts/verify_proof_pack.py |  80 +++++++++++---
 tests/test_proof_pack.py     | 253 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 334 insertions(+), 14 deletions(-)
```

Nothing else changed: `src/sovereign_agent/`, the release-candidate gate's
own logic, the Andrea evaluation document, and every other Unit 12
deliverable are untouched. Confirmed by `git status` showing exactly these
three files staged/committed; the working tree also has four pre-existing,
untracked, unrelated local directories (`.comms-protocol/`, `.unit10/`,
`.unit11/`, `.unit12/`, all dated before this session started) that this
stream did not create and did not touch.

## Push-scope guard (RULING-363, applied before pushing this stream's own branch)

`git log --oneline @{u}..HEAD` printed exactly one commit --
`2a0c0f0a564b5e3e74333078970a920c70c030e0`, this stream's own -- before
pushing, per the push-scope guard's imperative to enumerate before any push
to a shared trunk, applied here even though a feature branch push is a
standing durability duty (RULING-007), not a shared-trunk write.

## Explicit stops / things NOT decided unilaterally

- **Did not open a PR** -- explicitly out of scope per the spawn message;
  Master opens the PR after independently reproducing this exact matrix
  from scratch, and Sparring applies the identical matrix independently
  again.
- **Did not touch the release-candidate gate, the Andrea evaluation
  document, the additive corrections, or anything else from the original
  Unit 12 implementation** -- confirmed untouched by the `git diff --stat`
  above.
- **Did not touch `src/sovereign_agent/`** -- confirmed by
  `scripts/verify_source_budget.py` reporting byte-identical figures
  (`27/40|6208/6250|7/30`) before and after.
- **Left the pre-existing double-diagnostic on a single path-escape
  violation as-is** (`evidence_files[0].path` escaping the evidence dir
  currently prints the same reason twice, once from `check_digests` calling
  `check_path_escape` directly and once from the top-level walk validating
  it as a path field). Confirmed this duplication pre-dates this
  correction (present identically on the pre-correction commit, verified by
  stashing this stream's changes and re-running the same mutation). Not
  fixed here: it is a pre-existing, unrelated cosmetic issue outside this
  SOW's narrow scope, and fixing it would broaden the diff against the
  Principal's own point 4 constraint.

## Related

- Governing spawn / correction contract: quoted verbatim above, in full.
- Prior implementation SOW (the chain this correction responds to):
  `unit-12-release-evaluation/unit-12-release-evaluation-SOW-01-proof-pack-andrea-protocol-release.md`
- Base commit this stream branched from and diffs against:
  `sovereign-agent@83c4e5cde052947739986cea16980346c41b988a`
- This stream's final head:
  `sovereign-agent@2a0c0f0a564b5e3e74333078970a920c70c030e0`
