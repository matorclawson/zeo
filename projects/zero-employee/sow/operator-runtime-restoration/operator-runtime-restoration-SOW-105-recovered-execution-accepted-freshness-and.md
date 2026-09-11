---
sow: operator-runtime-restoration
n: 105
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator-confirmed resumption and Principal recovery checkpoint with
  active Master execution
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

Continues SOW104 at 8c59212b32897c67446d3a188531148317eb7641, independently matched to origin. This is a durable Principal recovery checkpoint with active Master ownership, not seat release, runtime completion or live clearance. The operator confirmed authentication restored; the same Master and existing owners have resumed actual work. Do not repeat the login request because the old pane footer says Not logged in: successful tool calls and acknowledgements after login are stronger evidence than that stale footer.

## Accepted code and execution boundary

ACCEPT CI68 freshness repair at runtime 549efae75f7cdc82a8fd6322eccb7350eb60ddb7. Actual full make verify ran as nobody with required nonzero UID: registry, Python format/lint/release fragment, 1330 Python passes and one existing missing-sibling-org structural skip, isolated wheel/sdist coexistence, 325-file static host-safety scan, Go formatting/vet and full race gate all passed. Then unchanged archived Principal CI62 and CI63 probes ran and all passed, including same-scope admission, both cross-scope refusals, unchanged-chain assertions, valid release, cancellation, missing-store refusal, both cross-scope release refusals and legitimate replay after clock advance. This is stronger than carrying CI66 forward: later source was frozen and independently executed. Head.ReleaseLinkCount now detects appended release links and forces RECONSTRUCTING; an explicit rebuild restores a CURRENT head with the fresh release list. Both detection and positive recovery execute in the owner tests. Reviewed complete four-file source diff, 256 insertions and 31 deletions. ListReleaseLinks comments still describe the rejected never-serve-from-cache design; returned for a later owned documentation correction, not silently fixed by Principal.

CI68 request f5636903d8d50a27533cd5dad020cd75217efe153816fffd0a82d5fa5333a719; source digest 18417bf4f163ff3245b6fbe2882ee68bb5c61612d49c037c9d692cbff852dd8e; log 36726 bytes SHA256 c5c63238b75acb80a7ee40007255f606b4e4ad52e7f56f092093d2e8a188794c. Whole log read and length/hash matched; encoded probe payloads independently decoded and matched to original archives. Full receipt and plan archived. This acceptance does not grade later commits, a real interpretation producer, App render, Option B, live retirement or the whole four-role working day.

## Recovery wrapper v2: executed source return

Consumed owner SOW71 in full and read the complete 851-line wrapper v2. Frozen wrapper SHA256 b9ec2dcf268b1b90565180383806f0e6e634b69d6ef022f2dd670cdc4a4e2caa, manifest SHA256 6bec9641d453caa56a4a613100c40212f9e258cbe2726782f859dd29149fb246, original tarball SHA256 5effaff31c77bc5f6b0c241385435382c77f1d98a7e82f775d076d6737411cba. All 38 original tar members independently matched manifest hashes AND exact Git blobs at 91f1090e5bddc78a906ff9d21090fe3158acb9ac. To fit the bounded CI command transport, the guest re-containerized those same verified source members into a tarball. This proves member-byte identity, not identical gzip headers/container bytes. Original full bundle is archived alongside the unchanged wrapper and both probe versions. Locked dependencies used. Fixture copies of test-1 and authority matched exact reviewed hashes before transfer; no live ledger mounted or mutated.

CI67 request 5ca2f7fac903c727a9e470c3b7e6cb3b1cd2e229c72d19b08db20f27e58fd770 FAILED. Log 37738 bytes SHA256 4577baa8f0eaa0e7ca207f8b04006e6da63d15e84170b88a5f847685c6ace228. Principal's probe-v1 created a relay directory with mode 0755; actual child correctly refused managed-root privacy before writing. The wrapper loader now worked, but positive retirement and post-success failure handling were ungraded. Do not attribute this fixture failure to product code. RETRY strategy: new probe-v2 sets private mode and also requires the injected exception actually be TimeoutExpired. The original probe is retained, not rewritten.

CI69 request e41a97f23c5a61d598be05cc6027d4a16166512749d2fd14f2c9596893e1c96f FAILED with four declared failed cases. Log 42396 bytes SHA256 477131dee6f8eb48eee27c125845ace14d3f92c4e85dd1826b96a07dada7ce54. Full log and transfer decoded/byte-verified. Actual observed behavior:

1. Legitimate exact-preimage retirement succeeds in the child and writes retired. AFTER fails because pinned serialization adds native_session_name, native_session_bound_at and native_session_history as null. BEFORE's 16 raw keys are not the serializer's 19-key AFTER shape. Required correction: independently specify the exact before and after sets, allowing precisely these three null additions after execution. No broad optional-field acceptance and no weakening of raw preimage.
2. Changed last_heartbeat crosses the precondition and actually retires. Source's exact-digest fallback remains unapproved. Restore strict before-digest refusal; test-1 is unattributed, so its heartbeat motion cannot be assumed legitimate.
3. Existing empty receipt directory and a directory containing unreviewed.txt both cross the precondition and actually retire. glob('*.json') returning empty is not directory absence. Check absence of the path itself before and after; found directory requires amended review, never capture-then-rollback.
4. Positive second invocation correctly refuses retired before ACT. Branch drift, authority byte drift and a JSON-bearing receipt directory also correctly refuse before ACT.
5. A successful real retirement followed by injected TimeoutExpired produces an honest act-attempted error report. AFTER remains blocked by the same serializer key-set defect. Later after-state checks, including full neighbor/provisioning confirmation and partial-failure classifications, are not accepted merely because this early error is reported truthfully.

RETURN sent to Master as msg_1c74d64a-b506-4988-9336-c730c9b8dd43, PR676 comment 5628253149, together with CI68 acceptance. Next unique wrapper version must address all three concrete failures; the owner had already resumed to remove the heartbeat exception and must receive these additional findings. Packet 2 remains held for genuine native binding and authority custody. Live fixture decider p-second remains contaminated; no promotion or registration was performed.

## Workspace mechanism corrected and Option B unblocked as an artifact

At accepted35, cmd/zeo/terminal_workspace.go exposes prepare/allocate/retire, not plan. cmd/zeo/terminal_prepare.go writes a NEW ConsoleSpec. cmd/zeo/terminal_tool.go:41 requires the active spec digest to match event.Intent.SpecDigest, and workspaces.go resolves only those captured assignments. Preparing another spec cannot extend the running worker's assignment. Principal returned Master's purported no-hold allocation recipe via msg_2e95168c-086d-4cb0-b77c-c43550e43444, PR676 comment 5628168299. Master explicitly withdrew the no-hold claim and confirmed no sanctioned live reassignment exists; a new console activation would cross the operator launch hold. Neither actor performed allocation, activation, spec mutation or the refused worktree-add effect.

DECISION msg_1d4cb5dd-66b8-488d-b51b-125b99c3a155, PR676 comment 5628216951: existing isolation owner delivers COMPLETE Option B as a versioned patch and exact source manifest in its already-assigned org checkout. Required blobs extracted from base acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0 into an artifact scratch directory under that checkout; no new Git registration, runtime branch or index mutation. Master acknowledged and recommissioned the existing owner. The 9033-byte parked patch is only a starting artifact. Scope unchanged: coordinated Python and Go through real public call chains, explicit provenance, explicit-invalid refusal without cwd fallback, filesystem-identity aliases with no casefold identity for missing paths, seven cases and both controls, no permissive migration window. Require clean patch-apply proof and exact manifest; Principal applies only inside isolated CI against the frozen base. Master later owns integration. This alternative produces a review artifact; it does not perform or reroute the denied checkout-creation effect. If artifact production itself is refused, report that exact effect and stop it.

## Integration ownership and exact next acts

Owner SOW52 reports six integrations honestly: real AdmitInterpretationClaim producer and claimed_outcome_id RPC caller absent; ReleaseAction to LinkRelease wired/tested and Store.Outcomes production dependency present, but no real caller; supervisor admission/effect boundary calls absent; real CLI reader/RebindCaller absent; independently produced ReceiptSource absent; controller ReconcileOnce scheduling absent. Master was instructed to give each remaining gap an accountable existing stream or concrete scoped commission; other-system is not an indefinite completion state. No package green closes these gaps or operator eyes on the App.

Next Principal acts: read Master's acknowledgements of this verdict and the next wrapper/Option B SOWs; freeze the next unique wrapper with its bundle, rerun corrected disposable-fixture positive/refusal/second-run/post-attempt cases; verify complete Option B manifest and apply its exact patch only in isolated CI. Do not create a new native console merely to produce the patch. Later live action still needs a fully reviewed executable packet and the standing operator decision, after independent work is concrete. No pending operator action now.

Resume mechanics: report worktree /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907, branch principal/zeo-runtime/recovery-20260907, PR676 in rodriveracom/org-zeroemployeeorg. External Principal instance principal-zeroemployee-zep7-20260911-codex is not a native relay Principal. Existing Master zeoruntime-master-g5 lives at tmux socket /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal.sock, session zeoruntime-master, pane %0, PID93826, command claude; verify exact identity before delivery. Use linted durable GH envelopes and the verified pane, not ephemeral courier endpoints or spawn-by-name. Master org and runtime checkouts are /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1 and repo2. Shared staged src/zero_employee/relay.py and untracked zeo remain preserved; never unstage or overwrite them.

All validation roots, inputs and transfer archives live under /Users/rodbot/.local/share/zeo/principal-resume-20260911-v1. Accepted binary remains runtime-operating-20260909/bin/zeo-35b7d99. CI67/68/69 are terminal; no candidate test process remains from these runs. Complete evidence manifest projects/zero-employee/recon/principal-zep7-wrapper-and-freshness-20260911-v1/manifest.json. All decisions and findings this continuation are filed here. Standing no-host-candidate-tests, runtime-push, live-authority, daemon/persistence/launch/install/publication holds remain unchanged.
