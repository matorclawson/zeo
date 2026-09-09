---
sow: operator-runtime-restoration
n: 4
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator whole operating outcome in Judge Dredd mode
branch: principal/zeo-runtime/operating-recovery-20260909
last_head_work_repo: ea71bdf87897c94a97340eb2837bc3dfe496e600
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907
---

# Managed launch and interrupted CI ground

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER

Continues SOW-03. No elder review or new runtime PR has been requested. Runtime ea71bdf is committed and pushed. Its full Linux make verify passed in the isolated Woodpecker worker as request bb884b42ae2beb664c15edb6b83fdce8cba7adf17d0b2c3acd107abf3579c917. The product App publisher verified and published success for ci/zeo/runtime on that exact head, App4796237. Receipt digest sha256:a396073d3be6c646b824ac84249396e5000bbac4fb0a228abb9ce3cd2088cb59. Hosted checks and protection remain unchanged.

Installed a separate managed daemon org.zeroemployee.zeo.operating at /Users/rodbot/.local/share/zeo/runtime-operating-20260909 using clean ea71bdf, preserving all three previous launchd services. Product project prepare/provision created the zeoruntime host plan, four owned worktrees for Master/Sparring across org/runtime, and deterministic console specifications. Product project start launched both real Claude consoles, with separate verified GitHub identities and PROVIDER_STARTED states. This is console process verification, not organizational admission or provider-turn completion.

A real first prompt to each console failed with Not logged in. Falsified the initial hypothesis that the operator must reauthenticate: the same Claude executable reports loggedIn true under normal host environment and under the bounded environment with USER/LOGNAME set to the actual OS account, but false when both names are omitted. Profile.Environment omitted them. The pending correction derives both from the effective UID via os/user, ignoring ambient USER/LOGNAME and keeping GitHub seat identity separate. A build containing the correction successfully ran the product terminal provider-check against the managed Master spec. No provider token was read into findings, copied, or requested. The earlier failed consoles are still preserved pending verified build deployment and controlled generation rotation.

Pending runtime changes include: append-only project generations requiring both original launch identities retired and clean handover workspaces, reuse of owned allocation receipts with freshly captured committed heads, explicit terminal workspace retirement with remote exact-head archive proof before unforced removal and conditional local ref deletion, operator protocol project operations with operate capability, bounded CI recovery preserving original uncertainty, recovery-specific App publication evidence, sticky CI discovery failures with explicit repair, and a packaged isolated CI bootstrap. Real behavioral tests pass for active/dirty/ignored retirement refusal, interruption after remote preservation/removal/ref deletion, two-seat rotation with handover commits and stable worktree identities, and malformed or missing generation rejection.

A real host CI process was SIGKILLed after guest worker.log appeared. Request eae8a36ee0c99981c5a804f1f8915bd651e2b8aadd1a68242fc9d390fc3159a7 retained its request and intent with no host terminal receipt. Product ci local recover then obtained the independently stored guest outcome, returned a signed PASSED receipt with exit0 and 462 log bytes, and preserved the original intent without rerunning the build. Evidence is under operating-proof-20260909/local-ci/requests and /tmp/zeo-ci-real-recovered-receipt.json. This recovery used the pending implementation build, not a newly committed release yet.

Bootstrap script v1 failed because the pinned uv Python image stores uv at /usr/local/bin/uv, not /uv. Version2 corrects this and completed against the dedicated zeoci VM; default Docker context remained unchanged. Scripts preserve versioned experiment history. Full make verify for recovery/retirement passed in /tmp/zeo-operating-gate-05.log. After OS-account and generation changes, full make verify is running in /tmp/zeo-operating-gate-06.log. Do not label pending code committed before this gate completes.

Removed seven inactive runtime local branches and two inactive org branches only after ancestor and remote preservation checks. Runtime main was fast-forwarded to ced44b7. Proof files runtime-inactive-branch-cleanup-01.json and org-inactive-branch-cleanup-01.json are under operating-proof-20260909. Active app Master and other Principal worktrees remain preserved. The new four managed seat worktrees are intentional owned allocations, not abandoned leftovers.

Remaining required work: commit/deploy verified correction, rotate the two managed consoles without allocating more worktrees, obtain actual provider boot and independent review behavior; finish runtime/app operating projection and CI cost/retention adapters; support mixed check publishers for Linux App plus hosted native during transition; prepare exact protected ruleset cutover and rollback and necessary native isolation installation; establish standing App-reviewed integration and commission bindings. Current Principal and Master GitHub credentials have push but no admin/maintain permissions on both private repositories. Native isolated host account is absent and sudo requires authentication. These are actual deployment constraints, but independent implementation remains and must be completed before a credential checkpoint. No return to elders before the whole operating outcome is ready.
