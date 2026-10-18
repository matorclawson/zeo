---
sow: pomar
project: pomar
n: 25
rev: 1
schema_rev: 17
created: 2026-10-10
updated: 2026-10-10
supersedes: 24
requested_by: "operator directive 2026-10-10: support profrod-site going live; Architect release and Makefile principles"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: 630ce88bb0b8b585acdb06c34b3fac88776455c8
last_head_work_repo: 630ce88bb0b8b585acdb06c34b3fac88776455c8
done_when: "Exact-source signed ProfRod build accepted and owner deployment/health receipt returned; separately published Pomar artifact passes checkout-free install, upgrade and rollback qualification"
restaufwand: 3
next_three_acts:
  - "Follow original profrod-66009dac-1791658842 through ordinary admission and terminal collection; verify external signature, seven execution pins, original paired inputs and served artifact"
  - "Support ProfRod-owned activation and fresh migration/health checks; return actual normal host-resource release to RT"
  - "After the live critical path, qualify current reviewed Pomar source and publish one immutable release through the existing publisher transition; migrate against the shared release design"
abweichung: SCOPE-CHANGED
---

# One Pomar release plan, with ProfRod live first

The operator's direct go-live instruction supersedes SOW37's diagnostic-first sequence. ProfRod launched only original attempt `profrod-66009dac-1791658842`, source/base `66009dace49941c19c8d5f376edec24bfb5c5010`, request SHA256 `e6d74789ede99dc16a007d21d44606165f4a3c131cad8888b9ac6e64114a2d78`. POMAR froze source, actual original input bytes/digests and request before terminal consumption at19:02:24UTC. It is queued behind RT's original holder75994, not yet a qualified build. RT agreed to let this existing queued run proceed before a new descriptor-head gate. No foreign release, second guest, resubmission or permanent service change. Root npm trace remains unreturned; it does not hold this operator-directed original run. Four older failed attempts remain immutable. Signed build acceptance and ProfRod-owned deployment/health acceptance are separate.

## Shared component and artifact

Build on ZEOcore's shared release component, not a new per-seat installer. Exact SHA-verified design inputs: SOW14 revf at `rodriveracom/org-zeroemployeeorg@b9b45392857adab4a3fe699ce3f561ac8a207b65`, path `projects/zeocore/sow/zeocore/ZEOCORE-SOW-14-unified-release-and-deploy-component.md`, SHA256 `60b1b576814b1f561c19bfc62940cee9bf57f8d0ae36e992173aa7e08b0634ec`; command/request proposal SOW15 revc at `f257b2933325b6c7b55842e57b8ebeeaf142757f`, corresponding SOW15 path, SHA256 `d150bd756bf23b07e26e1e90499b323fbc15c38f64c4343b4ea3d13a9774b904`. Neither component nor importer API is shipped. Pin the proposed `zeocore release plan|verify|apply|reconcile|status`, JSON-lines result-last and exits0/2/10/11/12/13/20; adapters implement plan/admit/apply/reconcile/health without loading keys. Install, activate and rollback have separate intents and expected predecessor digests. CI evidence carries no promotion authority.

Pomar distributes versioned Darwin-arm64/macOS26+ executable bundles with `pomar`, Swift host, Linux-arm64 shim and client binaries, README/docs, manifest and SHA256 archive. Existing local `v0.1.0-rc.1` candidate is bound to source `38bbee66e2c53b4def9896f463ddcd742362d9e7`, not current main `d393e3153fbd502bfb8fe0c53608d36059bc7b3f`. It passed its own gate/install fixture; no public binary release exists. Preserve it as a named transition. Fresh changed source gets a new immutable version and its own native gate, toolchain/signing receipt and install qualification; do not transfer old qualification or overwrite a version.

## One command, existing custody and migration

Until the shared component ships, the documented download installer is the named user-tool transition: `sh install.sh <exact-version> <absolute-user-prefix>` downloads exact release assets, checks SHA256 and bundle files, and installs a versioned prefix. The same explicit version command upgrades or selects a retained previous release for rollback. Qualify all three in a fresh prefix, including refusal of changed bytes; independently re-download publication assets. Users need neither source checkout nor compilers nor sudo. Existing root-attended daemon/caller packets remain separate named transitions with preserved predecessor/data/key readbacks; installing the user CLI does not install or upgrade a service.

The publisher keeps its existing owner binding; source authors/builders do not gain promotion credentials. The future shared GitHub-assets and host-actuator adapters replace these transitions only after adoption, implementation and cut qualification. No guessed expiry or outage: the operator disposes transition deadlines. The shared importer is unpinned; retain exact native signed results as evidence, never claim CheckRun, admission or promotion from the receipt alone.

Makefile remains the project entry: `make verify` plus build/install/release targets driving documented CLI verbs with help, structured JSON and fixed exits. Existing shell scripts are named transitions until reviewed Makefile-to-CLI replacement. Migrate peers to pinned installed client versions and documented approved sockets/callers, not repository clones or production data/key access. Inventory actual users and retain their previous versions; qualify remote invocation separately where a peer is not on macOS. Production keeps installed fingerprints independent of development. No service/account/permission alteration is granted by this plan.

Resume evidence is under continuation/tmp/profrod-end-to-end-followthrough-20261010T0243Z/operator-resumed660 and shared-release-plan. Actual deployment result remains open. All decisions/ruling-requests this session are filed in the SOW chain: yes.

Canonical filing25 is derived from local continuation38 at299c87a62; exact original remains preserved in the private records Git recovery chain. New canonical25 does not modify earlier SOWs.
