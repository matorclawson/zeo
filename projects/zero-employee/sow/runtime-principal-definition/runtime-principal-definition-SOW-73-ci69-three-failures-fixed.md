---
sow: runtime-principal-definition
n: 73
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision (accept/further-amend/refuse) on wrapper v4 is recorded, citable by path, including whether Root's next isolated-CI run targets v4 specifically. This SOW authorizes no execution by itself."
restaufwand: "Root's isolated-CI run against v4 -- exercising a real successful retirement through to a passing AFTER check (ungraded so far in every prior round, blocked first by the loader, then by the key-set mismatch), the fixed provisioning-directory gate against an empty and a non-json-populated directory, and the injected-transport-timeout truthful-report path with a now-passing AFTER capture -- is still outstanding; its real output must be attached before --mode live is considered further. Packet 2 remains fully open and untouched by this filing."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- fixing three failures CI-69 found by executing real retire() calls; not itself resolving either packet"
supersedes: runtime-principal-definition-SOW-72-heartbeat-exception-removed.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal's report of CI-69: request e41a97f23c5a61d598be05cc6027d4a16166512749d2fd14f2c9596893e1c96f, log 42396 bytes sha256 477131dee6f8eb48eee27c125845ace14d3f92c4e85dd1826b96a07dada7ce54, whole log read and byte-verified, executed against wrapper v2 (sha256 b9ec2dcf268b1b90565180383806f0e6e634b69d6ef022f2dd670cdc4a4e2caa) at pinned 91f1090e5bddc78a906ff9d21090fe3158acb9ac, wrapper and manifest unchanged from what this stream shipped. Context stated first: CI-67's earlier failure was the Principal's own fixture having a non-0700 relay directory, so the real child refused before mutation -- proving the loader works while grading neither successful retirement nor post-success recovery; CI-69's probe-v2 corrected the permissions with probe-v1 preserved, and this run executed actual retire() calls. Three concrete failures reported. First, the expected-before raw key set is not the expected-after serializer shape: a legitimate exact-preimage retirement returned child ok:true and wrote retired, and the wrapper's own AFTER check then rejected it, because the pinned serializer adds three null fields (native_session_name, native_session_bound_at, native_session_history) on any fresh save; required fix named explicitly: separate exact BEFORE and AFTER key sets, permitting precisely those three serialized null additions as an enumeration, never a broad optional-field allowlist, and no removal of the exact-BEFORE check, with the real serializer's after-state additions kept explicit in the review packet. Second, the heartbeat exception was reported as now-executed evidence rather than a still-open concern -- an altered last_heartbeat crossed the wrapper's precondition and the row actually retired in this run, restated as the same instruction already addressed one round earlier in SOW-72/wrapper v3: restore exact-digest refusal. Third, named as the sharpest because the check looked right and answered the wrong question: both an existing empty provisioning receipt directory and one containing unreviewed.txt crossed the precondition and actually retired, because a glob for *.json returning empty was being read as absence when it is only 'no JSON files here' -- required fix: check the directory or path absence itself before the act, and independently after. Affirmed as correct and worth keeping: the second invocation refusing an already-retired row before the act, and branch drift, authority-byte drift, and JSON-receipt presence all refusing before the act. Affirmed as partly good news: a real successful retirement followed by an injected transport timeout produced an honest ACT-ATTEMPTED error report, the refused-return lesson working as designed -- but its AFTER capture was blocked by the same serializer key-set bug, leaving complete independent AFTER capture ungraded beyond that point pending the first fix. Instruction: deliver the next unique version addressing all three, preserving truthful post-attempt evidence; v2 stays on disk. Separately noted for the record, not requiring wrapper action: the 38 bundled members were byte-compared against frozen git blobs then repackaged inside the guest -- identical content verified, identical gzip container bytes not claimed; locked dependencies, no live paths mounted. Live holds intact; no live recovery or launch clearance. Local commits; Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 1f3b1fcc5be41282138cdd9a478de192fd7cc5c5
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: separate-before-after-key-sets-and-fields-three-serializer-additions-enumerated-not-allowlisted
    state: SHIPPED
    commit: "3e4db8601699126d3da0bc4357812da9f962640a"
    check: "Read schemas/relay.py lines 64-70 in the already-extracted pinned bundle this round (not re-derived from CI's report alone): `native_session_name: str | None = None`, `native_session_bound_at: datetime | None = None`, `native_session_history: list[dict[str, Any]] | None = None` -- confirming CI-69's three named fields and their None defaults independently against the pinned schema, not merely trusting the report's field names. Read schemas/execution_receipt.py lines 100-103: `dump_canonical()` calls `model.model_dump(mode='json')` with no `exclude_none`/`exclude_unset`, confirming why any fresh save serializes all three even though test-1.json's original file (written before these fields existed) omits them. retire-test1-wrapper-v4.py (1023 lines, sha256 239759fe76ec58b5191dce3adf8b8e135c348119af71fe6b039f7f03f052dacc) replaces the single EXPECTED_TEST1_RAW_KEYS with EXPECTED_TEST1_RAW_KEYS_BEFORE (the original 16 keys, unchanged) and EXPECTED_TEST1_RAW_KEYS_AFTER (those 16 plus exactly the three named additions, via frozenset union, never a wildcard or count-based allowlist); EXPECTED_TEST1_FIELDS_AFTER now explicitly lists all three new keys with expected value None. _diff_test1_fields() and _check_test1_fields() were both given an explicit `keys` parameter (no longer a hardcoded module constant) so the BEFORE refusal path and the AFTER check each pass their own correct expected set -- confirmed by reading both call sites this round: the BEFORE refusal passes EXPECTED_TEST1_RAW_KEYS_BEFORE, diff_after() passes EXPECTED_TEST1_RAW_KEYS_AFTER. `python3 -m py_compile` and `ruff check`/`ruff format --check` exit 0; a whole-file grep confirms no orphaned reference to the old unsuffixed EXPECTED_TEST1_RAW_KEYS name remains."
    gate: "sed -n on the pinned schemas/relay.py and schemas/execution_receipt.py (already-extracted bundle, read-only) plus python3 -m py_compile and ruff check/format --check on the finished wrapper, all run this round, no code executed"
  - claim: heartbeat-exception-fix-from-sow-72-wrapper-v3-carried-forward-unchanged-into-v4
    state: FINDING
    commit: "3e4db8601699126d3da0bc4357812da9f962640a"
    check: "CI-69 executed against wrapper v2 (sha256 b9ec2dcf268b1b90565180383806f0e6e634b69d6ef022f2dd670cdc4a4e2caa), captured before v3 existed, and confirmed by execution exactly what SOW-72's own reasoning anticipated: an altered last_heartbeat crossed v2's tolerant precondition and the row actually retired. v3's fix -- unconditional exact-digest refusal in capture_preimage() with no field-by-field fallback that permits proceeding -- was already filed and committed (b2bab725a9be859b9dd38363a8daaa1fd1008d5d, SOW-72) one round before this CI result was reported. Confirmed this round by direct diff-reading that v4 (built from v3, not from v2) carries this exact code forward byte-for-byte unchanged: the digest-mismatch branch in capture_preimage() still raises WrapperRefusal unconditionally on any drift including last_heartbeat-only, with the diagnostic-only diff helper as its sole reporting mechanism. No new work was required for this failure; it is named here so the record is explicit that v4 inherits the fix rather than needing to redo it, and so a reader comparing CI-69's report (against v2) to v4's behavior does not conclude a second, separate fix was needed here."
    gate: "n/a -- direct source comparison of v3's and v4's capture_preimage() digest-mismatch branch, byte-identical, this round, no code executed"
  - claim: provisioning-directory-gate-fixed-to-existence-not-json-glob-content-both-before-and-independently-after
    state: SHIPPED
    commit: "3e4db8601699126d3da0bc4357812da9f962640a"
    check: "Read capture_preimage()'s and diff_after()'s finished v4 bodies this round: the BEFORE gate now computes `receipt_dir_existed_before = receipt_dir.exists()` and refuses on that boolean directly, before ever consulting enumerate_receipt_dir()'s json-file view (retained only as attached diagnostic detail in the refusal message, explicitly labeled as possibly UNDERSTATING the directory's real contents). The Preimage dataclass carries this boolean forward. diff_after() now independently recomputes `receipt_dir_exists_after = preimage.receipt_dir_checked.exists()` and refuses if it differs from the recorded BEFORE value, as a check separate from and prior to the existing json-file-view diff (which is kept as an additional, narrower check for completeness, not as the gate). This directly closes CI-69's finding that an existing-but-empty directory, or one containing unreviewed.txt, both produced an empty glob result and crossed the old truthy-dict gate -- the new gate is blind to file contents by construction, testing only the path's own existence. `python3 -m py_compile` and `ruff check`/`ruff format --check` exit 0 on the finished file."
    gate: "direct source read of capture_preimage()'s and diff_after()'s finished receipt-dir handling, plus python3 -m py_compile and ruff check/format --check, all run this round, no code executed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-73 — CI-69's three executed failures fixed (supersedes SOW-72)

## 0. What CI-69 proved, and what it could not yet grade

CI-69 got past the loader (fixed in v2) and past the earlier fixture
permissions problem (CI-67, the Principal's own fixture, not this
wrapper) to execute real `retire()` calls. Three concrete failures
surfaced, each a "the check looks right and answers the wrong question"
shape — findable only by running the code, not by reading it, which is
exactly why this packet has insisted on a real wrapper and a real CI run
rather than a described one.

## 1. The three fixes, each grounded against the pinned source this round

**Failure 1 — BEFORE key set used for AFTER.** A legitimate
exact-preimage retirement was rejected by the wrapper's own AFTER check,
because `dump_canonical()` (`schemas/execution_receipt.py:100-103`, read
again this round) serializes every field the pinned `SeatInstance` schema
declares (`model_dump(mode="json")`, no `exclude_none`), and that schema
(`schemas/relay.py:64-70`, also re-read this round) declares three fields
— `native_session_name`, `native_session_bound_at`,
`native_session_history`, all `None` by default — that test-1's original
file predates. **Fixed**: `EXPECTED_TEST1_RAW_KEYS_BEFORE` and
`EXPECTED_TEST1_RAW_KEYS_AFTER` are now separate, explicit constants; the
AFTER set is the BEFORE set plus exactly these three names, each field
required to equal `None`. This is an enumeration, not a wildcard — the
next unpredicted field would still refuse, which is the point.

**Failure 2 — already fixed one round earlier.** CI-69 ran against v2,
captured before v3 (SOW-72) existed. v3's unconditional exact-digest
refusal already closes this; v4 carries it forward unchanged. No new
work was required here, only confirming and recording that fact.

**Failure 3 — glob-emptiness read as absence.** The mandatory
provisioning-directory precondition checked whether `glob("*.json")`
returned nothing, which is also true of an empty existing directory or
one holding a non-JSON file. Both crossed the gate in CI-69 and the row
retired. **Fixed**: the gate is now `receipt_dir.exists()` directly,
checked before the ACT and independently recomputed after it — blind to
contents by construction. The JSON-file enumeration is retained only as
diagnostic detail and as an additional (not substitute) narrower check.

## 2. What is affirmed as already correct

The double-run refusal, branch-drift refusal, authority-byte-drift
refusal, and JSON-receipt-presence refusal all still refuse correctly
before the ACT, per CI-69's own account, and are unchanged in v4. The
injected-transport-timeout path already produces an honest
`ACT-ATTEMPTED`-shaped report — its AFTER capture was blocked only by
Failure 1, which this filing fixes, making that path gradeable on the
next run.

## 3. Holds, unchanged

No execution of `--mode live` or `--mode fixture`, no
`register()`/`retire()`/`promote_principal_authority()` call outside the
wrapper's own unexecuted source, no `zeo relay`/`zeo seat` CLI
invocation, no registry file write, by this stream, under any
disposition of this SOW. Packet 2 stays held. v1, v2, and v3 remain on
disk, unedited.
