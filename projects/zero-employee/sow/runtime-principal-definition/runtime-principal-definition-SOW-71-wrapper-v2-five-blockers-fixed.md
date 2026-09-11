---
sow: runtime-principal-definition
n: 71
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision (accept/further-amend/refuse) on wrapper v2 is recorded, citable by path, including whether Root's next isolated-CI run against v2 is authorized under the standing verification authorization. This SOW authorizes no execution by itself."
restaufwand: "Root's isolated-CI run against v2 -- exercising the loader, the mandatory-precondition refusals, the double-run refusal, and (in fixture mode) a real ACT against a disposable replica -- is still outstanding; its real output must be attached before --mode live is considered further. Packet 2 remains fully open and untouched by this filing."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- fixing five source blockers CI found in v1; not itself resolving either packet"
supersedes: runtime-principal-definition-SOW-70-runnable-wrapper-authored-containment-corrected.md
requested_by: "Master zeoruntime-master-g5, relaying two Principal dispatches in sequence. First, CI-65 executed v1 (snapshot sha256 c528b8850d893dcb1561186363cd5bb6ab7f9828a75b5b7fbb28f72175583064) and failed at relay.py:26 with ModuleNotFoundError: zero_employee_PINNED_91f1090.schemas -- the real relay and provisioning modules imported successfully from the immutable source using locked dependencies in the same run, isolating the defect to the wrapper's own empty synthetic package, not the source or the worker; blockers 2-5 were unreached and explicitly ungraded by that run. Separately, CI-64 found the wrapper's git-invoking helper stripped the worker's HOME and lost its safe.directory configuration, dying on git dubious-ownership before ever reaching the loader; resolved on the CI side by assigning the disposable checkout to the worker's own uid/gid, never by relaxing git checks or modifying host ownership -- named as a constraint on the fix, not a workaround to copy. Second dispatch, the source-level review requiring: complete pinned imports with the whole package and its import graph, provenance-verified, no ambient fallback; a fixture source-location contract locating the bundle inside an isolated worker without a host git path; the corpus-candidate selection logic replaced with a single reviewed constant, since both host candidates already exist and the exactly-one-must-exist check would refuse the known live state; the live branch's stub behavior (always returning REFUSED-NO-LIVE-ACT-THIS-ROUND) replaced with the actual finite gated operation, still requiring the same explicit acknowledgment flag and granting no clearance by existing; the exact reviewed test-1 preimage restored as the primary check with any loosening returned explicitly rather than folded in as a broad semantic subset, generalizing the reasoning that test-1's own unattributed authorship means its own heartbeat cannot be assumed legitimate the way a live, attributed instance's can; every AFTER check comparing all target fields, not only status, plus a provisioning-receipt AFTER snapshot alongside the existing BEFORE one; the unreachable allow-rerun override deleted rather than repaired; and truthful report and after-state evidence on every post-attempt path, including one that fails after the act has already been attempted, since a nonzero child status must never be labelled a specific failure shape unless independently confirmed, and missing or malformed child output is unknown rather than success. New uniquely named version required, v1 staying on disk. No host candidate tests, no live retirement, no change to the contaminated authority ledger. Packet 2 stays held. Local commits; Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 5a2376258dea472014a74d1aeaf70049628cf00b
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: complete-pinned-import-graph-shipped-as-verified-tarball-no-git-at-runtime
    state: SHIPPED
    commit: "f5e613045308d8b48a6ca61614ff3dc0f1228e03"
    check: "Enumerated every .py file under src/zero_employee/ at the pinned commit via git ls-tree (38 files, listed in full this round), extracted each via git cat-file blob, computed sha256 per file, and wrote a manifest (retire-test1-source-manifest-v1.json, pinned_commit field cross-checked equal to 91f1090e...) plus a tarball (retire-test1-source-bundle-v1.tar.gz, sha256 5effaff31c77bc5f6b0c241385435382c77f1d98a7e82f775d076d6737411cba, 38 members verified via tar tzf to exactly match the manifest's file set). Cross-checked this round that the manifest's own relay.py and provisioning.py entries (6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66 and fd7ced994ab541c2a4a81a048a8a5b7e98e36412b07c68bcf98c525348bff826) are byte-identical to the two ad hoc digests SOW-70 recorded independently -- the whole-package extraction reproduces the same two files' content exactly, not a different pin. wrapper v2's extract_and_verify_bundle() opens the tarball, verifies every member against the manifest (refusing on any digest mismatch, any manifest entry the tarball lacks, or any tarball member the manifest does not list), and load_pinned_modules() imports the extracted tree as ONE real Python package (sys.path insertion + importlib.import_module, not per-file spec_from_file_location under an empty __path__), then walks every loaded submodule in sys.modules under that package name and refuses if any module's own __file__ resolves outside the extracted package root -- the provenance check CI's finding showed was missing. Ground-truthed against the pinned blob this round: relay.py's own import lines (26-27, `from .schemas.execution_receipt import dump_canonical` and `from .schemas.relay import RelayMessage, SeatInstance, SeatKind, WriteAuthority`) are relative imports into a schemas/ subpackage that IS now part of the shipped bundle (schemas/__init__.py, schemas/relay.py, schemas/execution_receipt.py, and five sibling schema files all present in the 38-file manifest)."
    gate: "git ls-tree + git cat-file blob (38 invocations) + tar tzf member-set comparison + a manifest-vs-independent-digest cross-check, all run this round; python3 -m py_compile and ruff check/format on the wrapper itself, exit 0"
  - claim: git-invocation-removed-from-wrapper-runtime-path-act-child-env-now-copy-then-override
    state: FINDING
    commit: "f5e613045308d8b48a6ca61614ff3dc0f1228e03"
    check: "Read back the finished v2 source: no `import subprocess` call targets `git` anywhere in the file (grep for the literal 'git' as a subprocess argument finds none) -- the pinned source is read from the sibling tarball via Python's own tarfile module, never via a git subprocess, so the CI-64 HOME/safe.directory failure mode cannot recur in this wrapper's own extraction path by construction, not by remembering to add HOME to an allowlist. run_act()'s child environment is built via `os.environ.copy()` then a single `child_env['ZEO_RELAY_ROOT'] = str(relay_root_env_value)` override -- confirmed by reading the function this round -- rather than a hand-assembled dict of a few chosen keys, so whatever the child legitimately needs from the ambient environment (HOME, LANG, PATH, USER, locale, etc.) survives, while the one deliberate override still always wins over any ambient ZEO_RELAY_ROOT."
    gate: "n/a -- direct source read of run_act() and a whole-file grep for subprocess git invocations, this round, no code executed"
  - claim: exact-preimage-restored-primary-with-one-named-reported-exception-not-a-broad-semantic-subset
    state: FINDING
    commit: "f5e613045308d8b48a6ca61614ff3dc0f1228e03"
    check: "Re-read live test-1.json and principal-authority.json fresh this round via cat + shasum: both byte-identical to every prior round's capture (sha256 c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11 and 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db respectively) -- test-1's own last_heartbeat has not moved since the very first capture, empirically supporting rather than merely theorizing that its motion cannot be assumed legitimate. capture_preimage() in v2 checks the exact sha256 first; only on mismatch does it fall to _check_test1_fields() against EXPECTED_TEST1_FIELDS_BEFORE, a frozen dict of every field in the file EXCEPT last_heartbeat (all 16 raw keys read directly off the live file's own bytes this round, not inferred from the SeatInstance schema, which declares additional optional fields such as native_session_name that this particular row does not actually serialize), refusing on any field difference and additionally refusing if the row's key SET itself does not exactly match the reviewed 16 keys. diff_after() applies the identical field-by-field discipline to the AFTER state (EXPECTED_TEST1_FIELDS_AFTER, the same dict with status flipped to 'retired'), plus an explicit last_heartbeat-advanced check comparing parsed ISO timestamps, plus a provisioning-receipt-directory AFTER enumeration compared against the BEFORE enumeration (previously only checked for BEFORE absence, never re-checked after the call)."
    gate: "cat + shasum -a 256 on both live files, this round; direct source read of capture_preimage(), _check_test1_fields(), and diff_after(), this round, no code executed"
  - claim: unreachable-allow-rerun-deleted-live-corpus-is-a-single-constant-live-mode-is-the-real-operation
    state: FINDING
    commit: "f5e613045308d8b48a6ca61614ff3dc0f1228e03"
    check: "Grepped v2's full source for 'allow-rerun'/'allow_rerun': zero occurrences -- the flag and its dead branch are gone, not merely made reachable; a second retirement now refuses unconditionally on the raw status=='retired' check inside capture_preimage(), checked first, before the exact-preimage comparison, so the refusal message is truthful ('already retired') rather than a generic field-mismatch message. LIVE_PROVISIONING_CORPUS is now `LIVE_MANAGED_RELAY_ROOT.parent`, a single Path constant with no runtime existence-counting logic, and the OTHER host candidate this stream found in an earlier round (workspaces/master-zeoruntime-repo1's own .zeo/provisioning/receipts/, holding only a dryrun-principal receipt) is named in a source comment as explicitly excluded, not silently dropped. main()'s fixture and live branches now both proceed through the identical extract -> load -> capture_preimage -> run_act -> classify -> diff_after sequence -- confirmed by reading main() in full this round -- differing only in where relay_root/provisioning_corpus/relay_root_env_value come from and in diff_after()'s mode-conditional volatile-allowlist; there is no longer an early return before the ACT for live mode, only the pre-existing --i-understand-this-writes-live-state gate checked at the top of the function, which grants no clearance by its own presence."
    gate: "grep -c for allow-rerun/allow_rerun (0 occurrences) plus a direct source read of capture_preimage()'s ordering and main()'s full control flow, this round, no code executed"
  - claim: every-post-attempt-path-writes-a-truthful-report-result-derived-from-classification-plus-independent-after-confirmation
    state: FINDING
    commit: "f5e613045308d8b48a6ca61614ff3dc0f1228e03"
    check: "Read main()'s exception handling in full this round: a broad `except Exception` now wraps the whole extract-load-preimage-act-diff sequence (previously only WrapperRefusal was caught), tracked by an `act_attempted` flag set immediately after capture_preimage() succeeds and before run_act() is called. On any exception in that broad handler, if act_attempted is True, the handler makes a SEPARATE, independently-guarded best-effort call to diff_after() (its own try/except so a second failure there does not also skip report-writing) and labels the result ACT-ATTEMPTED-THEN-ERROR-SEE-AFTER-DIFF-FOR-GROUND-TRUTH or, if that second attempt also fails, ACT-ATTEMPTED-THEN-ERROR-AFTER-DIFF-ALSO-FAILED-TRUE-STATE-UNKNOWN-MANUAL-INSPECTION-REQUIRED; if act_attempted is False the label is ABORTED-BEFORE-ACT. `_write_report()` is called on every one of these paths, never skipped. On the clean path, `report['result']` is now assigned by cross-referencing classify_act_result()'s classification field WITH diff_after()'s own success/failure, not from the child's returncode alone: clean-success plus a passing AFTER diff yields COMPLETED; the provisioning-teardown-failed shape plus a passing AFTER diff (independently proving the row did change) yields COMPLETED-WITH-STAGE2-FAILURE; the same shape with a FAILING after-diff yields INCONSISTENT-STATE-CLASSIFICATION-DISAGREES-WITH-AFTER-DIFF-MANUAL-REVIEW-REQUIRED rather than silently picking one account over the other; an unrecognized child-output shape whose AFTER diff nonetheless shows status=='retired' yields COMPLETED-BUT-UNRECOGNIZED-CHILD-OUTPUT-SHAPE-VERIFY-MANUALLY, never a bare COMPLETED. classify_act_result() itself only returns clean-success when returncode==0 AND the parsed JSON's ok field is literally True -- a returncode of 0 with empty or malformed stdout falls through to unrecognized-failure-shape, so missing/malformed output was already, and remains, treated as unknown rather than success."
    gate: "n/a -- direct source read of main()'s full exception-handling block and classify_act_result(), this round, no code executed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-71 — wrapper v2: complete import graph, no runtime git, exact preimage restored, live mode is real (supersedes SOW-70)

## 0. What CI found in v1, and what changed

Root ran v1 in isolated CI twice (CI-64, CI-65). Two defects surfaced,
one of them exactly where this stream had already reasoned a fix was
needed (the import graph) but had not yet built:

- **CI-65** executed v1 and hit `ModuleNotFoundError:
  zero_employee_PINNED_91f1090.schemas` inside `relay.py`'s own import
  line. The same run's positive control -- real `relay`/`provisioning`
  importing successfully from the immutable source under locked
  dependencies -- proved the source and the worker were both sound; the
  defect was v1's own empty synthetic package. Blockers 2-5 were never
  reached by that run and are explicitly ungraded, not passed.
- **CI-64** found v1's `_git()` helper built a subprocess environment
  from three hand-picked keys, omitting `HOME`; git then lost the
  worker's `safe.directory` configuration and refused on dubious
  ownership before the loader was ever reached. CI's own resolution
  (assigning the disposable checkout to the worker's uid/gid, never
  relaxing git checks) is named as a constraint: this wrapper must not
  depend on someone loosening something around it.

v2 (`retire-test1-wrapper-v2.py`, alongside
`retire-test1-source-bundle-v1.tar.gz` and
`retire-test1-source-manifest-v1.json`, all three in
`projects/zero-employee/review-packets/runtime-principal-definition-test1-retirement-v1/`)
fixes both, plus the three source-review blockers raised alongside them.
**v1 stays on disk, unedited** — this is a new, uniquely named version,
not an in-place fix.

## 1. The six changes, each grounded against live bytes this round

1. **Complete import graph.** All 38 `.py` files under the pinned
   `src/zero_employee/` tree ship as one verified tarball with a per-file
   sha256 manifest, extracted as a real Python package so `relay.py`'s
   relative imports (`.schemas.execution_receipt`, `.schemas.relay`,
   pinned lines 26-27, re-read this round) resolve exactly as in the
   pinned commit. Provenance is checked after import: every loaded
   submodule's own file must resolve under the extracted package root, or
   the wrapper refuses.
2. **No git at wrapper runtime.** The pinned source is read from a
   sibling tarball via `tarfile`, never a `git` subprocess — the
   HOME/`safe.directory` failure mode is structurally impossible now, not
   remembered-around. The bundle and manifest are ordinary sibling files
   next to the script, found by default via the script's own directory —
   the fixture source-location contract CI asked for, with no host git
   path anywhere in the wrapper.
3. **Exact preimage, primary.** The reviewed sha256 digest is checked
   first; a mismatch falls to a field-by-field comparison tolerating only
   `last_heartbeat`, refusing on any other difference, with the exception
   (when it fires) reported explicitly rather than folded silently into a
   wider semantic check. The AFTER state gets the same discipline, plus a
   provisioning-receipt AFTER snapshot alongside the existing BEFORE one.
4. **Allow-rerun deleted**, not made reachable. A second retirement
   refuses unconditionally, checked first on the raw read, so the message
   is truthful.
5. **Live corpus is one reviewed constant** (`LIVE_MANAGED_RELAY_ROOT.parent`),
   replacing the exactly-one-of-N-candidates check that broke against the
   live host's actual state (both candidates already exist).
6. **Live mode is the real operation.** Fixture and live share one
   extract/load/preimage/act/classify/diff path; live differs only in
   configuration source and in the AFTER diff's volatile-path allowance.
   The `--i-understand-this-writes-live-state` flag is unchanged and
   grants no clearance by existing.

Additionally, every post-attempt path — including an error surfacing
after the ACT was already attempted — now writes a report and makes a
best-effort attempt at the AFTER diff, and the reported `result` is
derived from the child's classified failure shape cross-checked against
an independent AFTER-diff confirmation, never from a bare exit code.

## 2. What this filing does not do

It does not execute v2, in either mode. It does not touch v1. It does
not reopen Packet 2. It does not touch the work_worktree's staged
`relay.py` hunk or the untracked `zeo` entry.

## 3. Holds, unchanged

No execution, no `register()`/`retire()`/`promote_principal_authority()`
call outside the wrapper's own unexecuted source, no `zeo relay`/`zeo
seat` CLI invocation, no registry file write, by this stream, under any
disposition of this SOW. Packet 2 stays held.
