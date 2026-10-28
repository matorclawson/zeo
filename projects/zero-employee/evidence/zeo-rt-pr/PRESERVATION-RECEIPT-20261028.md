# zeo-rt-pr preservation and detachment receipt

sow: zeo-rt-pr-SOW-02 / operator evacuation correction

Cutoff 2026-10-28T18:44:48.188132+00:00. Seat zeo-rt-pr; OpenAI Codex native01a14a9c-58b9-7083-b791-edf1ea90c644. This is the ONE receipt requested by msg-architect-architect_receipts_correction_1842-zeo-rt-pr, replacing earlier no-ack instruction.

## Data preservation

CS destination root: /Volumes/ZeoWorkCS/zeo-rt-pr/. Independent physical development-drive recovery root: /Volumes/AIPEMedia1/code/zeo-rt-pr/recovery-20261028/.

Read and applied operator placement plan: CS and oldZeoWork02 share a physical container, so CS alone is not an independent hardware recovery boundary. Copied selected recovery records/source to AIPE:1150files227103086B, each SHA checked, plus five early-source backup files. Full independent-copy manifest: AIPE root/PRESERVATION-RECEIPT.json; early-source identities at records/wipe-preservation-20261028/early-source-backups/RECEIPT.json in both roots. No caches/dependency trees/services/mailbox/credentials copied. This is recovery DATA, not an adopted live worktree or tested remote disaster recovery.

| Old path | Class | Destination / verification |
|---|---|---|
| /Volumes/ZeoWork/zeo-rt-pr/CHARTER-zeo-rt-pr-v1.md | rebuildable | Existing CS copy; source charter retained in published records/source context |
| /Volumes/ZeoWork/zeo-rt-pr/zero-employee | only copy (unpushed source, now preserved) | 0ce616d8 in runtime-legacy-v1.bundle, SHA d08eda51c4ea2d3701fff604a9dc7c54aa40de522bb7865620809a13fe624e3e; bundle verified on CS and AIPE |
| /Volumes/ZeoWork/zeo-rt-pr/coverage-guards | only copy (unpushed source, now preserved) | 0d38af4d in same runtime-legacy bundle |
| /Volumes/ZeoWork/zeo-rt-pr/diagnostic-guard | only copy (unpushed source, now preserved) | 03f4076d in same runtime-legacy bundle |
| /Volumes/ZeoWork/zeo-rt-pr/sow02-recheck-mutant | rebuildable | Clean2f7a4e00; git ancestor check EXIT0 under preserved5ea in runtime-source bundle |
| /Volumes/ZeoWork/zeo-rt-pr/sow15-pr1-6298 | only copy (detached history, now preserved) | 6298fd01 in full-history sow15-v1.bundle SHA a77e7167a479717069ff76e89d19c050d8130e5c50b551af919d300d9048c606; CS+AIPE verified |
| /Volumes/ZeoWork/zeo-rt-pr/org-corpus | only copy (unpushed records commits, now preserved) | 12be761d via records-v1 then records-v2; expected heads/hash and prerequisite chain preserved on CS+AIPE |
| /Volumes/ZeoWork/zeo-rt-pr/zbs136-link-entry | rebuildable | Clean de5cd9e9 already verified on fork; historical db644/a348 bundles and patch now CS+AIPE; missing alternate documented, not a new only-copy claim |
| /Volumes/ZeoWork/zeo-rt-pr/receiving/dt-broadcastingstudio.git | rebuildable | Only ref gold/main5ba4e24f, public source; no unique branch |
| /Volumes/ZeoWork/zeo-rt-pr/records | only copy (unfiled evidence, now preserved) | 950 files147417405B selected to /Volumes/ZeoWorkCS/zeo-rt-pr/records and independent AIPE recovery; per-file hash manifests |
| /Volumes/ZeoWork/zeo-rt-pr/class1 original evidence / offline-proxy (125 exact paths in manifest) | only copy (now preserved) | Only-copy original receipt.json/command.log/df-before.txt and3private offline-module inputs:125files263858B on CS+AIPE. Build/module caches are rebuildable/disposable; no running job |
| /Volumes/ZeoWork/zeo-rt-pr/tmp/preparation-staged.go | only copy (untracked source, now preserved) | 5807B SHA2731802ee894c9a44fef623f47f6ef9dd8a903748dcfd5f00b2b6c0f3d578759; CS+AIPE early-source-backups |
| /Volumes/ZeoWork/zeo-rt-pr/tmp/*.bundle (four named files in receipt) | only copy (early source, now preserved) | sow01-preparation-df98b075.bundle, sow01-exact-head-2b1cd439.bundle, sow01-preparation-0ce616d8.bundle, sow01-diagnostic-03f4076d.bundle; full SHA/advertised heads in early-source-backups/RECEIPT.json on CS+AIPE |
| /Volumes/ZeoWork/zeo-rt-pr/tmp/zbs-link-entry-igjhs3lk | disposable | Generated alias/real test fixture, source/tests and original outputs retained; no running test |
| /Volumes/ZeoWork02/rodbot/zeo-rt-pr/foundation19-a696-20261025 | only copy (staged/untracked result, now preserved) | Parenta696/indexa96,19literalpostimages; original100206B patchSHA19342851; current full-index101422B patchSHAcba4c384; CS+AIPE |
| /Volumes/ZeoWork02/rodbot/zeo-rt-pr/pr-ledger-source | only copy (unpushed commit, now preserved) | 366145ae in runtime-source-v1.bundle SHA b217cb379b52ef86fa0838f3e75ac45642d317766a52ac46c2d0fa4d1c3e3732; CS+AIPE |
| /Volumes/ZeoWork02/rodbot/zeo-rt-pr/instruction-amendment | only copy (unpushed commit, now preserved) | a69d16ad in same runtime-source bundle |
| /Volumes/ZeoWork02/rodbot/zeo-rt-pr/instruction-amendment-after-repair | only copy (unpushed commit, now preserved) | 7b350ce5 in same runtime-source bundle |
| /Volumes/ZeoWork02/rodbot/zeo-rt-pr/survey-test-isolation | only copy (unpushed commit, now preserved) | 7aa15c4a in same runtime-source bundle |
| /Volumes/ZeoWork02/rodbot/crash-bundles-20261025/zeo-rt-pr | only copy (prior backups, now duplicated) | Five Git bundles + preserved reports/patches78703627B copied to CS/records/wipe-preservation-20261028/crash-bundles, and AIPE mirrored path; all5 SHA and heads matched original manifest |

Additional class1 build caches are rebuildable/disposable and excluded; exact original-evidence paths are enumerated in CLASS1-ORIGINAL-EVIDENCE-PRESERVED.json.

## Active execution / detach

Configured workspace supplied to this Codex session remains /Volumes/ZeoWork/zeo-rt-pr/zero-employee. Actual new tool commands use explicit /Volumes/ZeoWorkCS/zeo-rt-pr cwd. Thus data preservation is DONE but Runtime session/workspace detachment is NOT PROVEN. Root must move/adopt this same actor/session through supported lifecycle controls to a managed AIPE development workspace; no duplicate actor or manually patched private launcher. Existing CS mirrored worktree metadata is not assumed independently registered or usable after old-root removal.

TMPDIR, GOCACHE, GOMODCACHE, GOPATH, ZEO_SOWS_ROOT and ZMAIL_ROOT are unset in the observed command environment. No owned gate, service, copy job or store is running from the two old volumes. Installed zeo resolves under /Users/rodbot/.local/state/zeo-seat-observer/pins, zmsg under /Users/rodbot/.local/bin and gh under Homebrew. No owned tool binary found running from a wipe target. No secrets moved; shared Git common directory on AIPE belongs to existing multi-seat custody and was neither changed nor pruned.

No session break was observed at18:34Z; this seat had no observed tool/job in flight during that interval. These checks ran after reconnection and DO NOT prove survival with old volumes unmounted. One earlier owned record-copy read stall was stopped by verified ownPID84289/TERM, terminal143; exact stalled file recovered from independent existing backup, and all950record copy then completed. Original failure retained.

## Required remaining acceptance

1. Runtime: detach/move same native actor, workspace/launcher/waker path and actual temporary/corpus references as applicable; preserve identity and pending work.
2. Owning migration lead: quiesce and deliberately unmount old volumes, verify actor resumption plus normal development/ENG CI cycle, reconnect if needed. Not executed by this seat; no new candidate gate authorized by preservation.
3. Operator: explicit GO naming the OLD VOLUME, never shared container containing CS.

No deletion, unmount, wipe, service migration or operator GO claimed. Needed only-copy data identified in this owned scope has recovery copies; the session’s historical configured root remains a specific detach obligation. Foundation19 source qualification/adoption restrictions remain separate.

Canonical prior preservation report on org main: https://github.com/rodriveracom/org-zeroemployeeorg/blob/4d46b481106d2ea42b4c51f9c3b6a0aa7daede44/projects/zero-employee/evidence/zeo-rt-pr/delivery-cycle-20261028-wipe-v1.md . This receipt adds the required per-item classification, AIPE copy and explicit detach/independence gap.
