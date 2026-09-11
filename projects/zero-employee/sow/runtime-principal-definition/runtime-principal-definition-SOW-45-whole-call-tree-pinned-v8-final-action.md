---
sow: runtime-principal-definition
n: 45
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-44-production-action-digest-pinned.md
requested_by: "Master zeoruntime-master-g5, two messages resolving to one final shape. First: run root's pristine candidate-435adc9 copy rather than the shared worktree path (detection via digest plus isolation via a pristine copy, not one instead of the other), pin the interpreter to /usr/bin/python3 as static compatibility evidence only, and make the readback child's own execution PATH explicit rather than environment-resolved -- this stream began authoring a v9 script edit toward the third point. Second, a correction arrived before that commit's siblings could be assembled: do not grow scope into a new transition revision for a resolved PATH choice -- v8 is independently proven at a digest root and Master have both verified, and a v9 discards that proof for a fresh verification cycle an environment variable settles instead. Use PATH=/usr/bin:/bin:/usr/sbin:/sbin in the invocation itself, which resolves v8's existing bare python3 child to /usr/bin/python3 deterministically; root read the readback's own dependencies in full and confirmed standard-library only. Pin both the pristine v8 script's digest and the readback child's digest in the packet -- pinning the parent while the child floats was the exact gap being closed."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 0817e0f4374004a387661ffd97dcad4eb2fddedc
last_head_work_repo: ddccacd2ae9cf4fc1917edb7c3fbe2b0837cdd70
issue_first: true
ledger:
  - claim: v9-authored-then-superseded-by-a-path-only-fix-not-used
    state: FINDING
    commit: "zero-employee@ddccacd2ae9cf4fc1917edb7c3fbe2b0837cdd70"
    check: "phased-daemon-transition-v9.py and its harness were authored and committed (fixing the same bare-python3 call via a new Config.python3_bin field) before Master's correction landed: the fix belongs at the invocation, not in a script edit, since v8 is already independently proven at a digest root by both this stream and Master, and a v9 would discard that proof for a fresh verification cycle a PATH environment variable settles instead. v9 is NOT reverted or deleted -- append-only, its bytes stand as a historical, unused artifact -- but it is explicitly not the artifact in this packet's production action. v8 remains that artifact, unchanged, with the fix applied at invocation time."
    gate: "n/a -- record of a corrected course, not a claim this artifact is used"
  - claim: whole-call-tree-pinned-parent-child-and-interpreter
    state: FINDING
    commit: "zero-employee@435adc92daf14af28cf6c2e33e951a0a95ff4c6a"
    check: "Pristine v8 script, re-hashed fresh this round at its isolated location (.../candidate-435adc9/scripts/phased-daemon-transition-v8.py): 4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d, exact match, both to this stream's own prior computation and to Master's independently-stated verification. Readback child, re-hashed fresh: 5a1a446cff629d75d77579b5f5b02819c14ac5ba0394590f5502863fed61f02e, exact match. See s1 below for the final assembled command: both digests gate the invocation via &&, the interpreter is named explicitly (/usr/bin/python3, never a bare python3), and PATH is set explicitly to system directories only (/usr/bin:/bin:/usr/sbin:/sbin) so the readback child's own bare python3 argv element resolves deterministically to the pinned interpreter rather than whatever the caller's ambient environment happens to provide. Parent script, child script, and interpreter are all pinned; nothing in the call tree is resolved by an unpinned environment choice."
    gate: "n/a -- document only, nothing executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-45 — the whole call tree pinned; v8 is the final artifact, not v9 (supersedes SOW-44)

## 1. A corrected course, recorded honestly

This stream began authoring `phased-daemon-transition-v9.py` toward the
third refinement (the readback child's bare `"python3"`), and it is
committed — `zero-employee@ddccacd`. **A correction arrived before its
production action could be assembled: that fix belongs at the invocation,
not in a script edit.** `v8` is already independently proven at a digest
root by both this stream and Master; a `v9` would discard that proof for a
fresh verification cycle that a `PATH` environment variable settles
instead. `v9`'s bytes are not reverted — append-only — but they stand as an
authored-and-superseded artifact, **not used in this packet.** `v8` is the
artifact.

## 2. The whole call tree, pinned — the final production action

Two digests, re-verified fresh this round, both exact matches:

```
pristine v8 script:  4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d
readback child:      5a1a446cff629d75d77579b5f5b02819c14ac5ba0394590f5502863fed61f02e
```

Root read the readback child's own dependencies in full (standard library
only — `argparse`, `datetime`, `hashlib`, `json`, `os`, `pathlib`,
`socket`, `stat`, `struct`, `uuid`; no further subprocess calls, no further
unpinned children) — this stream independently confirmed the same by
reading the file directly. There is nothing further down the tree to pin.

**The assembled command — pristine copy, both digests gated, explicit
interpreter, explicit `PATH` for the child's own resolution:**

```sh
test "$(shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-435adc9/scripts/phased-daemon-transition-v8.py | cut -d' ' -f1)" = "4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d" && \
test "$(shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/coordinator-status-readback-v1.py | cut -d' ' -f1)" = "5a1a446cff629d75d77579b5f5b02819c14ac5ba0394590f5502863fed61f02e" && \
PATH=/usr/bin:/bin:/usr/sbin:/sbin /usr/bin/python3 /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-435adc9/scripts/phased-daemon-transition-v8.py
```

- **Isolation, not only detection:** targets root's pristine
  `candidate-435adc9` checkout, not the shared, multi-writer
  `master-zeoruntime-repo2` worktree.
- **Both digests gate the invocation** via `&&` — a changed parent OR a
  changed child refuses before `python3` is ever reached.
- **The outer interpreter is named explicitly**, `/usr/bin/python3`
  (3.9.6), never a bare `python3`.
- **`PATH` is set explicitly** to system directories only. This is what
  actually closes the third gap **without editing the script**: v8's own
  Phase 5 call still reads `"python3"` from its own argv list, resolved by
  the shell's `PATH` at the moment the OS looks it up — with `PATH`
  restricted to `/usr/bin:/bin:/usr/sbin:/sbin`, that lookup can only ever
  resolve to `/usr/bin/python3`, deterministically, for this invocation.

Parent script, child script, and interpreter are all pinned. Nothing in
the call tree is resolved by an unpinned environment choice. **Not
executed by this document.**

## 3. `profile-check` — standing requirement, unchanged

Carried forward exactly as stated in SOW-44: sound for this daemon-
transition preflight, where `provider-check` is decision-relevant and was
re-run fresh; **not** sound for a launch preflight, where `profile-check`'s
workspace/branch/head binding is independently decision-relevant.
Re-run it fresh before any launch preflight — never assumed covered by
this round's `provider-check` pass.

## Holds, unchanged

Nothing executed toward the daemon, the plist, or any binary. No signing
repeated — the existing signed output remains proven and unchanged.
Sparring terminal-launch classifier denial HELD, not retried. No
permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. Launch
remains HELD; any eventual launch preflight requires a freshly re-run
`profile-check`. Independent of and citing nothing from the supervisor
work. Signing/launch/transition-execution decision remains neither this
stream's nor Master's.

## Location and commit record

`v9` committed (not reverted, not used) at
`zero-employee@ddccacd2ae9cf4fc1917edb7c3fbe2b0837cdd70`. The final
production action uses `v8` at `zero-employee@435adc92`, unchanged. This
SOW committed locally to the sow_repo, not pushed, per RULING-437. Nothing
executed against real state.
