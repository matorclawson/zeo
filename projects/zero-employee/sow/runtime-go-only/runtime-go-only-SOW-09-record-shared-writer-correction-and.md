---
sow: runtime-go-only
n: 9
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-11 implement elders acceptance under Judge
  Dredd authority
supersedes: 8
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — Go integration advancing; final retirement and deployment not accepted

## Source and review continuation

Product branch master/runtime-go-only-20260911 in /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911 is committed through 251f7ee. Org implementation checkpoint PR690 is open: https://github.com/rodriveracom/org-zeroemployeeorg/pull/690 . It follows accepted proposal PR689 and elders issue688. Judge Dredd implementation authority continues. No product push or live transition has occurred.

The Go command graph now includes workspace, legacy flag ordering, runtime diagnostics, app transaction checks and MCP execution through the shared relay. Console aliases zeo/sow-lint/zeo-runtime now point to one Go executable instead of adding a separate interpreter directory to PATH. Go bootstrap provisions supplied digest-bound binaries and an immutable guest cleanup helper. Existing signed plans retain their exact wire bytes through optional omitted helper fields; new cleanup requires the helper pins. Makefile and workflows are wired to Go verification and artifact qualification. Signing/package work and companion release coverage are still being completed.

## Isolated receipts and fixes

Request 6f57810508c758bf449082510fe790b2a668757e7c5ffe97e70f871a2f1cb290 at 515b41e FAILED: a new cutover snapshot branch had an incorrect return shape, the bridge read-view test still invoked a virtual-environment CLI, and the missing-instance diagnostic differed. Repairs were committed; the test now invokes the real compiled Go relay without weakening its strict-authority assertions.

Request 95023d7d2bb238bf94cf5e4764aa9615b13d571b1d8d3ceeaac3be9fea81fa62 at e2bf558af42979da701ac2441f27c4ceaeac2c7b FAILED with one remaining test failure: localci retirement accepted a symlinked helper. Every other printed Go package passed, including cmd/zeo, authoring, corpusmutation, bootstraptools, workspace, repository checks and runtimecutover. Root cause was shell set-e exemption for a nonfinal failing condition in an AND list. Commit251f7ee separates the checks; the existing failing assertion is retained. Rerun required. New hook contract tests and the real Go replacement canary are also committed after that tested source and are unqualified until rerun.

The actual relay.Store cutover rehearsal now covers completed and pending work, an effect whose completion was lost, offline recovery, preserved original message bytes and repeated recovery without extra effects. Signed operator approval binds the exact plan, runtime and action to a separately provisioned trust anchor. This package pass is not actual native process or deployment qualification. A separate worker is reviewing the recovery source; no independent elders acceptance is invented.

## Shared writer finding

Reading internal/service/project_relay.go found an independent instance-file writer guarded only by projectRelayMu, while internal/relay uses principal.lock across processes. This could overwrite concurrent CLI changes and retained metadata. A dedicated correction is underway: shared relay snapshot and short compare-and-swap transaction, exact instance/authority preimages, no lock held across external observations, and refusal of owner/binding changes. Cross-process proof is required. This is within the accepted single-owner contract, not an additional controller.

## Archive preparation and installed consumers

Local staging is /Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-staging/python-history.git. Its sole source branch python-final-20260911 is a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8, preserving all748 commits and1265 tip paths, including predecessor additions. Full git fsck --strict and git bundle verify pass. Bundle python-history-a3ce04bf.bundle SHA256 is 7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b. No filtered history, untracked host state or credentials are added. Credential-content inspection of reachable history is being implemented and must run before transfer. The destination remains inaccessible/nonexistent for profrod-principal; Operator's archive repository access request remains pending. No Python source files have been deleted.

Actual shell aliases /Users/rodbot/.local/bin/zeo and sow-lint still point into /Users/rodbot/.local/share/uv/tools/zero-employee/bin/. The operating installation separately contains runtime-operating-20260909/python/bin/zeo (SHA256 935b0f98ad10f2e6cf479898450996aadc2013c14e75634527ac33cc751f8dec). The installed operating Go controller zeo-35b7d99 has SHA256 c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48. Its launch agent org.zeroemployee.zeo.operating.plist has SHA256 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5. Additional production/canary/canary2 launch-agent definitions exist and need disposition; their presence does not prove they are running. No live consumer has been changed.

## Remaining completion gates

Finish shared-writer and independent review findings, complete file/test/consumer disposition, run full isolated formatting/vet/race and behavior gates on final source, qualify actual artifacts and native/recipient behavior, inspect and independently verify the private archive destination, migrate installed consumers under rehearsed custody, remove retired source/packaging/snippets, and require the no-Python gate without exceptions. Preserve signed historical receipt bytes. Product publication remains through the trusted receipt gate. Original staffing obligations and five actual operating days remain separate.
