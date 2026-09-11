---
sow: operator-runtime-restoration
n: 18
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator directive 2026-09-09 restore seats and finish App lifecycle
  provisioning and Woodpecker operation
branch: master/zeo-runtime-operating-20260909-r2
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-runtime-operating-20260909-r2
---

# Accepted daemon restored and fresh Woodpecker proofs published

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW17 under the Operator's operating-restoration commission. The actual seats completed commissioned turns, the serving daemon was upgraded to accepted main, and fresh isolated Woodpecker results were signed and published by the v0 GitHub App. Full commission completion remains held on two external interventions: the repository administrator credential for CI cutover, and Operator intervention for Master's provider-classified merge refusal. Neither pending action was skipped, retried through a different identity, or represented as complete.

## Current runtime and actor state

The operating daemon org.zeroemployee.zeo.operating now serves merged Runtime 35b7d99f29d065c33f9df055dfa4d5051e94f57b from /Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99. Binary SHA256 c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48; Go build metadata reports vcs.modified=false. The source worktree is /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-runtime-operating-20260909-r2, branch master/zeo-runtime-operating-20260909-r2, clean at that merged main. Its tree is the already-tested consolidated tree abe5b5fcabcecfd0e9bcadb40e7e2f182da889ef. No new Runtime source patch was made. The main-holding checkout and the Principal's retained operating-recovery checkout were safely fast-forwarded to 35b7d99; original b159412 objects and prior packet/source snapshots remain preserved, not discarded.

The host stopped only the owned operating daemon and verified launchd unloaded it before install/start. Exact parsed-plist comparison permits only ProgramArguments[0] to change from the old binary to the new binary; root, label, PATH and existing provider permission mode are unchanged. Both generation 4 consoles remained VERIFIED_RUNNING, preserving their recorded launch identities and all four clean workspace bindings. The old executable remains available. Twice reopening project zeoruntime returned the same two console IDs and the same four workspace paths/branches/heads; the registry still has exactly zeoruntime-master-g4 and zeoruntime-sparring-g4 active. This is actual idempotent reopening, not just a unit test or file-presence claim.

Console runtime remains 4bacf1a95acc52967dcedd02d7e52a7ae2c64df4 while the serving daemon is 35b7d99, so runtime_upgrade_available=true is truthful. Console rotation is not claimed complete. The existing Master console remains available for the requested Operator intervention. Both provider checks observed a local Claude login without claiming quota or launch; the actual subsequent agent turns and authenticated GitHub reads separately establish current activity. STALE credential observations remain distinct from authentication failure. Console authority remains NONE; scoped workflow authority is separate.

## Real seat work and preserved independent evidence

Master handover 50f96608f6d91c07893a0fe1de6c1651f45fbb01 is projects/zero-employee/review/runtime-master-g4-handover-35b7d99-v1.md, preserved at origin/archive/zeo/runtime-master-handover-20260909-r2. Master verified PR107 and exact main through its own GitHub identity and assigned Git origin. Its attempted git merge --no-ff --no-edit 35b7d99f29d065c33f9df055dfa4d5051e94f57b was refused before Git ran by the Claude Code auto mode classifier with the exact reason “Blocked by classifier.” Master attempted it twice before the host's explicit stop-retry instruction was consumed; that fact is retained, not described as one attempt. Runtime branch master/zeoruntime-repo2 remains clean at b159412. No merge or push followed and no partial merge exists. The grant projection is already present in cmd/zeo/terminal_provider_arguments.go as the scoped git-merge allowed tool; its presence did not prevent the provider refusal. No cause beyond the observed harness denial is asserted.

Sparring independently inspected runbooks v2-v6, the cutover script and merged tree at 1716419fc22113a153d517baf370440443311c40. It found no factual blocker to daemon upgrade, reuse of the owned workspaces or later plain rotation with unchanged grants. Its follow-up policy parity verdict at fcb9f72679c3f8a52f517973d29e4c9a09324d12 independently compared all old/new policy bytes and observed live App checks. Both commits are preserved through origin/archive/zeo/runtime-sparring-handover-20260909-r2. This is scope-bound independent review, not retroactive acceptance of all native PR107 code. PR107 was approved and merged by rodriveracom, not by the App. The prior actual App CERTIFIED receipts for org659 and Runtime105 remain accepted as historical evidence.

## Fresh Woodpecker and App proof

Existing plans runtime-linux and org-linux were reused in the dedicated zeoci Linux VM. Runtime request 2e039d2f8a8a13f6e48253a7c9576362d9ef92dd99fe00785d5b29d068ed4393 binds head 35b7d99 and base c0dd4354acb975e72ded1ea6e4135b1df2dd7572. Org request dce6d7d4a61f0322ff6cf8bd9200ff9f940fcf02ccceedc3df80dc6ff7bc75cc binds head 161de43ffbb7289ddf9dd33aafb2cb87b6bba212 and base ef1b52a19b740987dcebfa1f478c6ddecb6aec76. The daemon automatically acquired the Runtime request; the explicit CLI run returned ci.already_running and was not retried. This prevented duplicate execution. The daemon completed Runtime and then org; signed receipt verification passed for both.

Runtime execution duration 134.469855 seconds, completed 2026-09-09T18:19:19.848371Z; org 19.778513 seconds, completed 2026-09-09T18:19:42.434015Z. These are execution observations, not billable minutes or costs. GitHub readback independently confirms App 4796237 published completed/success check 102589975356 named ci/zeo/runtime on exact 35b7d99, and check 102590102539 named ci/zeo/org on exact 161de43f. Hosted macos-unit1 by Actions 15368 is also successful on 35b7d99. The org proof is a published non-main commit, explicitly noted by Sparring; the reviewed cutover script requires exact successful publisher proofs, not main ancestry. Guest retirement remains false inside the 24-hour retention window; it is not misreported as cleanup.

Both current Master policy authentication probes succeeded. After the daemon restart all four active policies are MONITORING, with no active authentication/discovery hold. Historical revoked-policy HELD entries are excluded from active-fault claims. App source/merge transport credentials remain in the Keychain; no OAuth token, private signing key or secret profile was copied into the report.

## CI cutover preparation and what remains

Fresh readiness home: /Users/rodbot/.local/share/zeo/runtime-operating-continuation-20260909-v1/ci-cutover-ready-v2/. Read activation-order-v2.json and all four replacement policies. V1 covered only Master policies; V2 also preserves the two active Principal recovery policies so no active policy retains obsolete hosted-only required checks. Exactly id, required_checks, check_publisher_id and check_publishers change. All identities, author/reviewer scope, paths, original issue/expiry times, ruleset and Keychain references remain identical. New policies were schema-validated in an isolated authority store only. Sparring's fcb9f726 verdict confirms all eight hashes, field parity, mixed publishers and rollback sequence, with no blocker in the prepared set. Nothing was installed into production and no original policy was revoked.

Administrator profile /Users/rodbot/.config/gh-zeo-admin/hosts.yml remains absent. Existing account permissions are admin=false/maintain=false for both repositories. Operator has been asked to authenticate with GH_CONFIG_DIR="$HOME/.config/gh-zeo-admin" gh auth login --hostname github.com --web. After the profile exists, verify its actual authority without printing credentials, then run accepted scripts/ci-cutover-v1.py prepare into fresh private directories using the exact proof heads above, rulesets 21196807/21196718, App check publisher 4796237 and native publisher 15368. Preparation must capture the COMPLETE current ruleset including bypass actors and produce rollback preimages. Never fill a hidden list with an empty list or grant App administration.

Revalidate policy hashes and inventory, stop only the operating daemon, apply/read back both repository transitions, swap all four policies while it remains stopped, probe, restart and verify normal discovery. Rollback restores hosted workflow mode before required checks, then restores original policy fields under fresh IDs because revocation is permanent. Current GitHub Actions selection remains unchanged; no hosted CI cost reduction is claimed yet. The Operator's reported USD 30 in nine days extrapolates to about USD 1216.67 per 365 days at a constant rate; it is not a measured invoice or savings receipt. No server or hardware purchase was made.

The other external intervention is the exact blocked Master merge in its existing console. Do not run it as Principal, alter permission settings, change command shape or retry it after rotation to evade the denial. Only after the actual permitted action succeeds should Master complete its ordinary assigned-branch push and post-merge assertions, then update its handover. For later rotation, retain both handovers, stop/recover both owned console IDs, require retirement and clean workspaces, use plain project rotate with the accepted binary (not --master-advance, which is already bound in generation 4), provision and start the next generation, and prove fresh turns with unchanged grants and allocations. The current held action must remain held unless that Operator intervention occurred.

Evidence home: projects/zero-employee/recon/runtime-operating-continuation-20260909-v1/. Its manifest hashes the complete local/App receipts, original run refusal, logs, before/after daemon definitions, process/workspace observations, exact requests, four current/prepared policies and preserved seat findings. This resting filing is the successor's current operational pointer. The older private completion packet remains historical readiness evidence and must not be relabeled current completion; full final packet publication awaits the remaining interventions.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
