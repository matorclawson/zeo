---
sow: runtime-principal-definition
n: 44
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
supersedes: runtime-principal-definition-SOW-43-v8-verified-fresh-preflight-production-action.md
requested_by: "Master zeoruntime-master-g5: SOW-43's production action named a path, not an artifact -- an unpinned python3 invocation with no arguments, every pin living inside Config() rather than the command line, in master-zeoruntime-repo2, a shared worktree with multiple concurrent writers. Approving that command approves whatever the file contains at execution time, not what root's isolated run verified, the same shape as the courier owner's Config.ClaudeBinary finding: an absolute path says WHERE, never WHAT. Required: record the SHA256 of phased-daemon-transition-v8.py as it stood when root's run verified it, as the approved artifact's identity, and verify that digest immediately before execution, refusing on mismatch, so the approval cannot become a standing authorization to run a changed file. Second, smaller: profile-check was not re-run this round; the reasoning was sound for this preflight since provider-check is the decision-relevant check for a daemon transition, but profile-check covers workspace/branch/head binding, which is decision-relevant to a launch specifically -- re-run it before any launch preflight and say so in the packet."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 6ea68ba9c51bf33c478e26cff659cd6221890b0d
last_head_work_repo: be72d1468108bfd8af4fdb6dcfac12032dd13c31
issue_first: true
ledger:
  - claim: approved-artifact-digest-independently-recorded
    state: FINDING
    commit: "zero-employee@435adc92daf14af28cf6c2e33e951a0a95ff4c6a"
    check: "shasum -a 256 on the current working-tree file this round: 4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d. Cross-checked against the exact committed blob at 435adc92 (the head_sha root's isolated CI receipt names) via git show 435adc92:scripts/phased-daemon-transition-v8.py | shasum -a 256 -- identical. git diff/status on the working-tree file both empty -- no drift between the committed, CI-verified content and what currently sits in the shared master-zeoruntime-repo2 worktree. This digest is now the approved artifact's identity, not the path alone."
    gate: "n/a -- digest computation and cross-check, no code executed"
  - claim: production-action-now-gates-on-the-pinned-digest
    state: FINDING
    commit: none
    check: "See s1 below: the production action is no longer a bare python3 <path> invocation. It is a single shell command where a digest comparison gates the actual invocation via &&, so a changed file at that path refuses before python3 is ever reached -- an approved command can no longer become a standing authorization to run whatever the file contains at execution time, only the exact reviewed content."
    gate: "n/a -- document only, nothing executed"
  - claim: profile-check-limit-restated-scoped-to-launch
    state: FINDING
    commit: none
    check: "SOW-43's own limit (profile-check not re-run, provider-check re-run fresh and is the decision-relevant check for a daemon transition) restated here with the added, previously-missing scope: profile-check covers workspace/branch/head binding, which IS decision-relevant to a LAUNCH specifically, distinct from a daemon transition. Recorded as a standing requirement travelling with this document: re-run profile-check fresh before any launch preflight, not assumed covered by this transition's own provider-check re-run."
    gate: "n/a -- record correction, no new execution"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-44 — production action pinned to the approved artifact's digest; profile-check limit scoped to launch (supersedes SOW-43)

## 1. The gap, and the fix

SOW-43's production action named a **path**, not an **artifact**: a bare
`python3 <path>` invocation with no arguments, every pin (digests,
identities, paths) living inside `Config()` — and that file sits in
`master-zeoruntime-repo2`, a shared worktree with concurrent writers other
than this stream. Pinning the *commit* `435adc92` in frontmatter does not
bind the *file on disk* that would actually run at some later moment.

**The approved artifact's digest, independently computed this round:**

```
4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d
  scripts/phased-daemon-transition-v8.py
```

Cross-checked against the exact committed blob at `435adc92` (the
`head_sha` root's isolated-CI receipt names) — identical. Working-tree
diff/status against that commit — empty, no drift.

**The production action, corrected — a single command, digest-gated:**

```sh
test "$(shasum -a 256 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2/scripts/phased-daemon-transition-v8.py | cut -d' ' -f1)" = "4370aa3f610eca9fd0d0e17f334814f2f91b5decdf680391a0b635c3cbebd28d" && \
python3 /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2/scripts/phased-daemon-transition-v8.py
```

The digest check gates the invocation via `&&` — a file changed at that
path since root's run, for any reason, by any writer, refuses **before**
`python3` is ever reached. Approving this command approves exactly the
content root's isolated CI verified, never a future edit sitting at the
same path. **Not executed by this document.**

## 2. `profile-check` — limit restated, scoped to launch

SOW-43's own limit stands, sharpened: `profile-check` was **not** re-run
this round. That was sound for a *daemon-transition* preflight —
`provider-check` is the decision-relevant check there, and it was re-run
fresh in full. **It is not sound for a launch preflight** — `profile-check`
covers workspace/branch/head binding, which bears directly on whether a
seat launch is safe, independent of the daemon question. **Standing
requirement, travelling with this document: re-run `profile-check` fresh,
in full, before any launch preflight** — never assumed covered by this
transition's own `provider-check` pass.

## Holds, unchanged

Nothing executed toward the daemon, the plist, or any binary. No signing
repeated. Sparring terminal-launch classifier denial HELD, not retried. No
permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. Launch
remains HELD; any eventual launch preflight must include a freshly re-run
`profile-check`, not merely this round's `provider-check`. Independent of
and citing nothing from the supervisor uninstall work. Signing/launch/
transition-execution decision remains neither this stream's nor Master's.

## Location and commit record

Digest computation, a corrected production-action document, and a scoped
limit restatement — nothing executed, nothing mutated. Local commit,
nothing pushed, per RULING-437.
