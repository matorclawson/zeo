---
sow: runtime-principal-definition
n: 61
schema_rev: 17
project: zero-employee
genre: sow
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
restaufwand: "Root re-runs isolated CI against harness v4 (expected 35/35). No execution requested or performed by this stream. Registry-contamination recovery (SOW-60) still awaits a ruling, unaffected by this handover. No further simulator redesign is in scope, per explicit instruction; a new finding from v4's own run is a report, not a v5 this stream would start unprompted."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a handover record, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-60-principal-registry-contamination-recovery-proposal.md
requested_by: "Master zeoruntime-master-g5, relaying CI-44's result on harness-v3 (e54594131e227a0999ecbefd53835b695889ac08): 33 pass, 2 error, both now correctly reaching transition logic (v3's own lifecycle fix confirmed working) but erroring in the harness's own spy -- run_transition_and_capture_phases captured every tempfile.mkdtemp call, so v12's signature-verification tempdir (created and rmtree'd during Phase 0) silently overwrote the captured run_dir, and phases.jsonl was read from an already-deleted directory. Named the pattern explicitly: an undiscriminating instrument silently kept the last value and the harness believed it -- no error at capture time, only downstream as a missing file. Bounded fix specified exhaustively: (1) capture ONLY the mkdtemp call whose prefix is zeo-daemon-transition-; (2) assert exactly one such capture per run, converting a future silent overwrite into a loud failure; (3) ignore the signature-verification tempdir; (4) keep all 33 passing assertions unchanged; (5) new file harness-v4, append not revert; (6) production v12 unchanged, not one line. Explicitly out of scope: no further simulator redesign -- a v4 finding is a report, not a self-started v5. Context: CI-41 already passed seven independent entrypoint cases with v12 source unchanged, including correct original restoration, healthy transition, failed readiness, and uncertain registration after actual disappearance -- the fixtures have been wrong three times running while production was right. Live hold now also includes authority custody; the registry-contamination instruction (SOW-60) stands in full, unaffected. Source only, commit locally, do not push."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 6e64a0444dc133dfd07c63a0990be3d8dad65121
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: v12-and-v3-reconfirmed-unchanged-before-v4-work
    state: FINDING
    commit: "zero-employee@e54594131e227a0999ecbefd53835b695889ac08"
    check: "shasum -a 256, private preparation area, before any v4 edit: phased-daemon-transition-v12.py -> 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3 (unchanged since SOW-56); phased-daemon-transition-v12-harness-test-v3.py -> ed805ebb263b32aabd1c45ddf019212b5cf8cc49f0321470012cfca08c650277 (unchanged since SOW-59). Neither was edited to produce v4; v4 was created by `cp` of v3, then one targeted function replaced."
    gate: "shasum -a 256, run this round on both files -- identical to their prior handover values"
  - claim: defect-root-caused-against-v12s-own-two-mkdtemp-call-sites
    state: FINDING
    commit: none
    check: "grep for tempfile.mkdtemp in v12.py, this round: line 764, cert_dir = Path(tempfile.mkdtemp(prefix='zeo-signature-verify-')) inside verify_signed_binary (called from Phase 0, and rmtree'd at the end of that function once verification passes); line 918, run_dir = Path(tempfile.mkdtemp(prefix='zeo-daemon-transition-')) at the top of run_transition, created BEFORE Phase 0 runs and never removed by the module itself. v3's spy patched tempfile.mkdtemp globally and stored captured['run_dir'] = d unconditionally on every call -- since verify_signed_binary's call happens chronologically AFTER run_transition's own, the dict key was overwritten with the (soon-to-be-deleted) cert_dir path, and the subsequent phases.jsonl read targeted a directory verify_signed_binary had already shutil.rmtree'd. Confirmed by direct read of both call sites and of shutil.rmtree(cert_dir, ...) at the end of verify_signed_binary -- not inferred from the error text alone."
    gate: "n/a -- direct source read of both call sites and the cleanup line, no code executed"
  - claim: bounded-fix-applied-exactly-as-specified-nothing-more
    state: FINDING
    commit: none
    check: "run_transition_and_capture_phases rewritten to: (1) filter on kw.get('prefix') == 'zeo-daemon-transition-' before appending to a list (never a dict key overwrite); (2) assert len(captured) == 1 immediately after the call, with a message naming the actual count and explicitly refusing to silently take captured[-1] on any other count; (3) every other mkdtemp call (including the signature-verification tempdir) is invoked via the same real_mkdtemp passthrough and simply not recorded, never blocked or altered. `diff` against v3, this round: the change is scoped to EXACTLY this one function's body and its own docstring plus the module-level docstring's header -- byte-identical otherwise, confirmed directly, not assumed. All 33 previously-passing unit-level test classes and both end-to-end test classes are untouched."
    gate: "diff phased-daemon-transition-v12-harness-test-v3.py phased-daemon-transition-v12-harness-test-v4.py, run this round -- confirms the scoped diff directly"
  - claim: handed-over-with-a-freshly-independently-verified-fixed-content-pin
    state: SHIPPED
    commit: "zero-employee@45907869d55dddf2028cd0f7274a18115079c475"
    check: "Commit identity re-derived by a single, fresh `git log -1 --format=%H` immediately after the commit, cross-checked by `wc -c` (40) and `git show --stat` (confirms scripts/phased-daemon-transition-v12-harness-test-v4.py, 1107 insertions) before being cited anywhere. Shared work_worktree confirmed clear of this stream's own untracked drafts immediately before the copy; sha256 re-verified identical to the private-area source after copy (72e7f34594fade149cb879987788e00244ed1cc12b44e852902a01d4a6f8dbe0); `uv run ruff format --check .` / `uv run ruff check .` both re-confirmed clean across the whole shared tree post-copy; committed by EXPLICIT PATHSPEC, confirmed by the commit's own '1 file changed' summary."
    gate: "shasum -a 256 (private area vs shared worktree, post-copy), git log -1 --format=%H (fresh, single command), wc -c, git show --stat, diff v3-vs-v4 -- all run fresh this round"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-principal-definition SOW-61 — harness v4, the bounded spy fix, exactly as specified (supersedes SOW-60)

## 0. What this closes

CI-44 confirmed v3's own fix worked -- both new lifecycle cases now
correctly reach the transition logic they were built to exercise -- but
both errored in a THIRD-order fixture defect: the verification helper's
own spy, not the `FakeHostState` simulator v3 fixed. Root-caused against
`phased-daemon-transition-v12.py`'s own two `tempfile.mkdtemp` call
sites (lines 764 and 918, read directly this round) rather than inferred
from the error text: `verify_signed_binary`'s certificate tempdir is
created and `rmtree`'d entirely within Phase 0, chronologically after
`run_transition`'s own run_dir is created but before either test's abort
-- an unfiltered spy captured whichever call happened last and stored it
under one dict key, so the daemon-transition `run_dir` was silently
overwritten and the harness went looking for `phases.jsonl` inside an
already-deleted directory.

## 1. The fix, exactly the six points, nothing else

1. The spy now filters on `kw.get("prefix") == "zeo-daemon-transition-"`
   before recording anything.
2. `assert len(captured) == 1` fires immediately after the call --
   explicitly refusing to fall back to `captured[-1]` on any other count,
   so a future collision (or a future silent non-capture) fails loudly
   instead of guessing.
3. Every other `mkdtemp` call, including the signature-verification
   tempdir, runs through the same real passthrough and is simply never
   recorded -- not blocked, not altered.
4. `diff` against v3 confirms the change is scoped to exactly this one
   function's body plus its own and the module's docstrings -- nothing
   else moved.
5. `phased-daemon-transition-v12-harness-test-v4.py` is a new,
   append-only file; v3 stays on disk, unedited, with CI-44's own result
   attached to it.
6. `phased-daemon-transition-v12.py` is unchanged -- digest re-confirmed
   identical to every prior handover before this work began.

## 2. The pin

```
phased-daemon-transition-v12.py                       sha256 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3  (unchanged, 1207 lines)
phased-daemon-transition-v12-harness-test-v3.py       sha256 ed805ebb263b32aabd1c45ddf019212b5cf8cc49f0321470012cfca08c650277  (unchanged, 1079 lines -- CI-44: 33 pass, 2 error in the spy, kept, append-only)
phased-daemon-transition-v12-harness-test-v4.py       sha256 72e7f34594fade149cb879987788e00244ed1cc12b44e852902a01d4a6f8dbe0  (1107 lines -- this handover; not yet run by root)
work_repo commit: zero-employee@45907869d55dddf2028cd0f7274a18115079c475
```

Committed by explicit pathspec, locally only, not pushed. Neither v4 nor
any other harness revision has been executed by this stream --
`py_compile` only. No `pytest`, no `go test`, no behavioral execution of
any kind performed on this host, per the standing instruction. No further
simulator redesign attempted or proposed -- out of scope by explicit
instruction; a new v4 finding, if any, is a report, not a self-started
v5. Registry-contamination recovery (SOW-60) stands, unaffected, awaiting
a ruling; live operational hold, including authority custody, unchanged.
