---
sow: runtime-unattended-bridge
n: 41
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 40
resolved_by: "ruling: RULING-442"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master's sequence of corrections this round: (1) SOW-40's own commit message claimed root's tests 'pass' before any independent execution had run -- a result claim only root's execution can make, corrected forward, never rewritten; (2) SOW-40 itself stated the two root artifacts as simultaneously included-in-commit/staged-not-committed and proven/pending -- an internal contradiction requiring a truthful append-only correction; (3) root ultimately transferred its own exact tests into the isolated worker's own /tmp, settling the artifact question without any formatting exception or committed tests/ dependency, superseding this stream's own two intermediate rulings on the question; (4) CI-38 PASSED at 5f2621e (request f5c570db, log SHA ba2c2be9..., 1320 Python plus the full Go gate); (5) the proposed automatic-rebind reconciler's discovery step was found CIRCULAR (NativeSessionNameCorrelationKey requires a nonempty native_session_name to build its own correlation key, which is exactly the value a fresh promotion just cleared) and commissioned for a corrected, evidence-first redesign; (6) the public CLI dispatcher itself remains untested by every test written so far, all of which call Python API functions directly, never cli.main."
binds: [operator-runtime-restoration]
done_when: "the corrected reconciler design is built (source and isolated tests only) and proven against every named counterexample, and the CLI dispatcher gains behavioural coverage through cli.main itself -- neither is true yet; this rev is the corrected record and the corrected design only"
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c1a808d5
last_head_work_repo: 5f2621e7ad79f7fc54215caa4bda8bbe620fcece
ledger:
  - claim: sow-40s-contradictory-record-corrected-forward-not-rewritten-ci-38-result-filed
    state: SHIPPED
    commit: "zero-employee@5f2621e7ad79f7fc54215caa4bda8bbe620fcece"
    check: "THE ACTUAL PIN: commit 5f2621e7ad79f7fc54215caa4bda8bbe620fcece contains EXACTLY src/zero_employee/relay.py and tests/test_rebind_decider_native_session.py -- confirmed by the commit's own recorded stat ('2 files changed') and by this stream's own explicit-pathspec commit command, never the two root artifacts. THE ACTUAL PROOF STATE, stated once, correctly: this stream's own commit message asserting root's tests 'pass' was PREMATURE when written (no execution had occurred); root's own CI-38 (request f5c570db…, completed 22:49:13.194078Z, exit 0, full log 54317 bytes SHA256 ba2c2be9b238fba481f1ca598dadb8a8ee24c3d8b05c2f6f8fd4f9ef9bd99957, read in full) subsequently ran make verify against this EXACT pin and PASSED -- 1320 Python with one known sibling-repo structural skip, the complete Go gate, native discovery revalidation, provider isolation, focused lifecycle 31, and UNCHANGED: root public lifecycle 8, returning-owner 2, transition entrypoint 4. Both statements are true, in this order: premature when written, true now. THE ARTIFACT QUESTION, settled by root's own action, superseding this stream's two intermediate rulings (SOW-40's 'do not commit at all' and this round's own earlier 'add a labelled formatted copy if useful'): root transferred its own exact original tests into the isolated worker's own /tmp directly -- no formatting exception was needed, no committed tests/ dependency was created. This stream's own worktree carries neither test_principal_lifecycle_review_v2.py nor test_principal_returning_binding_v1.py -- both were unstaged and removed from the shared work_repo entirely this round (confirmed via git status --short and git log -1 -- <path>, both empty for these two files, meaning they were never committed and are no longer staged)."
    gate: "git log -1 --format=%H -- tests/test_principal_lifecycle_review_v2.py tests/test_principal_returning_binding_v1.py -> empty (never committed); git status --short -- tests/ -> neither file present; git show 5f2621e7... --stat -> exactly relay.py and test_rebind_decider_native_session.py"
  - claim: four-things-ci-38-does-not-prove-held-in-the-record-explicitly
    state: FINDING
    commit: "none — a scope boundary, not a code change"
    check: "Per Master's own instruction, held explicitly, not implied: (1) CI-38 is NOT CLI-dispatch proof -- every test that ran, root's and this stream's own, calls Python API functions (bootstrap_principal_authority/promote_principal_authority/rebind_decider_native_session) directly, never cli.main; the omitted-prior-name, explicit-prior-name, and malformed-generation cases through the actual dispatcher remain untested, named as this rev's own restaufwand item 1. (2) CI-38 is NOT controller-wired recovery -- the automatic reconciler is commissioned and unbuilt, restaufwand item 2. (3) CI-38 is NOT deployment. (4) CI-38 is NOT runtime seats awake. The whole, sufficient claim CI-38 supports is one sentence: the public lifecycle API behaves correctly at commit 5f2621e. Nothing beyond that sentence is claimed here."
    gate: "none — a stated scope boundary"
  - claim: reconciler-discovery-circularity-found-by-master-corrected-design-proposed-not-built
    state: FINDING
    commit: "none — a design correction, no code written against it"
    check: "SOW-40's own proposed reconciler design was CIRCULAR, confirmed by direct read of the cited source: native_target_resolver.go's NativeSessionNameCorrelationKey (lines ~147-160) builds its own correlation key FROM native_session_name, and ResolveNativeTarget (~line 312 in that file's own numbering at the time) calls that key BEFORE discoverPeers -- so the exact identity a fresh promotion just cleared is the one input the proposed discovery step needed to find it. The corrected shape, per Master's direct instruction, is recorded in this SOW's own body Sec C: start from the controller's OWN independently-evidenced assignment/provisioning receipt (the new runtime instance, its actual terminal/native session, PID and birth, the relevant binding revision -- all already recorded by whatever provisioned the seat, never re-derived from a live scan), use BOUNDED live discovery only to VERIFY that already-named peer (never to originate its identity), and revalidate binding and generation fresh immediately before the compare-and-swap AND again immediately before delivery. Reconciliation runs on startup AND on every due retry, not only on a decider/generation change (a failed discovery when that pair stays unchanged must not strand the seat forever). A CAS race means refresh-and-reconcile; a provider or permission refusal is a held exception, never retried by provider. The shared discovery/courier budget applies before each attempt of either kind. No human CLI step; no uncontrolled polling."
    gate: "none — design correction, not implementation; the corrected design is the input to a build not started this round"
---

# SOW — runtime-unattended-bridge · Rev 41 · the corrected record: CI-38 passed; the reconciler design is fixed, not yet built

## A. Say both, in order

**This stream's own commit message calling root's tests "passing" at `5f2621e` was premature when written.** No execution had occurred; only a hand-trace against the implementation had. **Root's own CI-38 has since run and passed at that exact pin.** Both are true, and the order matters -- the first sentence describes a mistake in what this stream was entitled to claim at the time it wrote it; the second describes what is actually established now, by the only process entitled to establish it.

## B. The artifact question -- settled, not by either of this stream's own rulings

Root transferred its own exact, byte-identical test files into the isolated worker's own `/tmp` directly. No repository-hook formatting exception was needed. No committed `tests/` dependency on root's own evidence was created. This stream's own two intermediate proposals (commit them unchanged and accept the hook conflict; commit a labelled reformatted copy alongside the untouched originals) are both superseded by a simpler fact: **root's own tests never needed to live in this stream's tree at all.** Both files have been removed from the shared `work_repo` working tree this round -- confirmed never committed, confirmed no longer staged.

## C. The reconciler, redesigned (Master's correction, applied)

**The circularity, exactly as found:** `NativeSessionNameCorrelationKey` needs a nonempty `native_session_name` to build the very key `ResolveNativeTarget` then uses to search live peers -- and a fresh promotion (Amendment 6's own clearing policy) leaves that field `None` on purpose. The proposal in SOW-40 asked live discovery to find an identity using the identity it does not yet have.

**The corrected shape:**

1. **Evidence first.** Whatever provisions a runtime instance for a newly-promoted decider already knows, and already records, the concrete facts needed: the instance id, the actual terminal/native session it was given, that process's PID and birth, and the authority-record revision (generation) this assignment is for. This is a **provisioning receipt** -- independently evidenced, not derived from a live scan, not guessed from a seat-name heuristic.
2. **Discovery verifies, never originates.** The reconciler's own bounded, budgeted `ListAgents` call is used ONLY to confirm the receipt's named peer is actually live and uniquely matches (uniqueness required; exact-instance correlation required; a duplicate name, a reused terminal, or a receipt naming the wrong owning instance are all refused, never guessed past).
3. **Revalidate twice, fresh, not once.** Binding (`decider_native_session_name`) and authority generation are re-read immediately before the compare-and-swap rebind call, AND again immediately before the courier delivers through it -- the SAME "effect-time, not registration-time" discipline this stream's own courier work already proved out for capability and incarnation.
4. **Reconcile on startup and on every due retry, not only on change.** Watching only `decider_instance_id`/generation for a CHANGE strands a failed discovery forever once that pair stops moving -- the fix is to re-attempt reconciliation on a bounded schedule regardless, so a transient discovery failure self-heals on the next due attempt instead of waiting for an authority event that may never come.
5. **Failure taxonomy, explicit:** a CAS race (Guard A or B refuses) means refresh state and reconcile again, cheaply -- it is not an error. A provider or permission refusal is a **held exception** -- surfaced, not silently retried against the same provider, since retrying a refusal is exactly the blind-retry-against-a-denial pattern this whole engagement's own doctrine forbids elsewhere.
6. **The shared budget** (whatever bounds this process's own discovery/courier spend) is checked before EACH discovery attempt and before EACH courier call, not once per reconciliation pass.
7. **No human CLI step. No uncontrolled polling.** Both explicitly named as prohibited solutions; the bounded-retry-on-a-schedule shape in point 4 is the answer to both.

**Required counterexamples for the eventual build**, named now so the design is falsifiable before code exists: an initially-null binding with a legitimate independent receipt reaching the real watcher delivery seam through the public CLI rebind; discovery unavailable on the first poll, present on the next, same generation throughout; a controller restart during a pending rebind; a simultaneous promotion; duplicate names / a reused terminal / a receipt naming the wrong owner, all refused; a stale executor that cannot bind a successor; and an already-correct binding that costs no repeated expensive discovery.

**Not built this round.** This is the corrected design only, per Master's own "fix that first" -- the actual Go source and its isolated tests are restaufwand item 2, unstarted.

## D. Restaufwand

1. **CLI-dispatch behavioural coverage**, through `cli.main` itself, not the Python API functions every existing test (root's and this stream's own) calls: omitted `--expect-prior-name`, an explicit one, and a malformed `--expect-generation`. Not started this round.
2. **The reconciler itself**, built against the corrected design in Sec C, proven against every counterexample named there. Not started this round.

## Resume pointer

Build restaufwand item 1 first (small, contained, immediately valuable) if a future round has bounded capacity; item 2 (the reconciler) is the larger, multi-session build the corrected design in Sec C exists to make tractable rather than re-litigated from scratch.

**Channel audit:** all decisions, findings, and this self-correction are filed in this SOW chain — yes, this rev.
