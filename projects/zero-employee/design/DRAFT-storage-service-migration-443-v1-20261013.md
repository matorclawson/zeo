# SOW443: two services and per-seat storage, preparation v1

This is a review packet, not permission to execute. The operator must say “move it” after the completed migration paste has been reviewed. No migration, service stop, environment change or additional deletion has run. The read-only preflight in `evidence/zeo-rt/sow443-20261013/preflight-review.sh` intentionally returns NOT_READY; it is not the final migration paste.

Architect ans_2302ad6d24123ae6 narrows the earlier archive request. The operator deleted the old media copy, Colima VM, DuckTyper migration and Go migration roots, and old release-test scratch. Keep their deletion as an owner report. Runtime independently measured Data 43%, 262817384 KiB available, and ZeoWork 1220122816 KiB available. No further deletion is needed in this packet.

## Actual bindings and choice

Migrate the two live roots unless Pomar provides an admitted replacement and retirement contract. “Stopped VM” or “old directory” is not a retirement receipt. Runtime has not proved replacement for either service.

| Service | Current binding | Proposed destination |
| --- | --- | --- |
| org.zeroemployee.zeo.ci.worker.ducktyper.20260919 | `~/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1`, plan ducktyper-worker-20260919-v3 | `/Volumes/ZeoWork/runtime/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1` |
| org.zeroemployee.zeo.ci.deploy.watch.20260923 | `~/.local/share/zeo/self-deploy-20260923/deploy.json`, interval300 | `/Volumes/ZeoWork/runtime/self-deploy-20260923/deploy.json` |

Both LaunchAgents execute their current slot binaries under `~/.local/share/zeo/bin/slots/`. Those executables and existing small launchd log paths stay in this scope's binding inventory; moving the state roots does not silently move executables or logs. Existing evidence records an external-volume launchd log-open failure, so log relocation requires its own tested contract.

At 22:32:07Z, independent read-only metadata pins were:

- Deploy LaunchAgent sha256 `142e6ca0c75cd69aa4b5cb638c99716d92dc5a217ab790489076104335098286`.
- Worker LaunchAgent sha256 `ec1891f70b4fccf779e93bd2264e19fc03eeee2d6cc52f45e6eadc226afaf8a3`.
- Deploy config sha256 `1b01e2af4ab6c757c12fb52686fe1ce4225449f3030531ab9a5be15710d09013`.

The deploy config reads the worker heartbeat from the old woodpecker root. These roots form one migration transaction. It also names `trigger.build_root=/Users/rodbot/.local/share/zeo/go-only-migration-20260911`, which the Architect reports deleted. Other job/slot/source-mirror references point outside the two roots. A global string replacement or two independent plist edits would not close this dependency graph.

## Required migration transaction

1. Before creating any destination, prove the mounted filesystem is `/Volumes/ZeoWork`, APFS VolumeUUID `72DAFAEF-44C0-4F2B-ADA9-E69A82CBCE10`, expected writable device and enough free space. Refuse a same-named directory on the boot filesystem. Acquire one transaction lock on the admitted volume and pin the two plist/config hashes. A changed binding stops the transaction before any service action.
2. Use the owner-supported admission hold/drain for these exact services, then prove no running worker job and no deploy transaction. Do not equate a last BLOCKED observation or a stopped parent PID with drained descendants. Save original plists, loaded states, immutable binary identity and source manifests before operator-owned stopping. No runtime-user root action, arbitrary PID kill or generic bootout as an idle predicate.
3. Copy each quiescent tree to a unique staging destination with macOS metadata preservation. Preserve regular file bytes, permissions, owners where authorized, symlink targets, hardlink relationships, ACLs, resource forks and extended attributes. Enumerate with a binary-safe manifest; never print file contents, keys or tokens. Hash every regular file and verify metadata/links independently. Compare the source inventory again after the copy to detect a concurrent writer. Refuse unsupported special files or an incomplete dependency closure.
4. Apply only reviewed field changes: worker runtime-root; deploy config path, state_root, bin_root and the DuckTyper heartbeat path; plus the producer-approved replacement build_root. Enumerate persisted absolute paths inside worker plans/journals before declaring them relocatable. Historical evidence is not rewritten to fabricate a new runtime location. Retain external job/slot references exactly unless a separately reviewed owner input changes them.
5. Recheck mount UUID, copy durability and full manifest equality before activation. Install the reviewed LaunchAgents atomically in their existing user domain, preserving prior loaded/disabled state. Require actual ready/heartbeat/config-binding receipts from both services and a bounded no-work health check. Failure before readiness restores the original plists and source bindings through the owner-supported recovery; partial recovery reports INCOMPLETE, never success.
6. Retain originals through the proof. Original removal is a separate explicitly scoped phase within the final operator-approved transaction, only after all bytes/metadata and service readiness are verified. With current free space there is no urgency to delete originals to make the migration fit. USB loss or an unverifiable copy keeps originals and stops; never automatically creates replacement boot directories. Produce one terminal result line with Data free-space before/after, transaction id and migration/recovery state.

## Persistent per-seat defaults

Messenger ans_cf0b4faf6863a864 measured one zeo2 tmux server, login-zsh panes and manually started agents. No installed seven-variable policy writer exists. The tmux global environment and zsh startup affect future processes only. Neither is an admitted agent launcher, and no existing agent acquires a new environment retroactively.

The implementation belongs at the actual agent launcher, with an explicit stable seat identity and a persisted closed policy. Runtime's current `internal/tooling/seats.go` ProcessEnv copies ambient environment; `internal/sessiontools/launch.go` supplies it to the provisioned child. A future reviewed launcher change must overwrite all seven defaults before exec and use per-seat destinations below. It must be invoked by the real Claude/Codex startup route before adoption can be claimed.

| Variable | Destination relative to `/Volumes/ZeoWork/seats/<validated-seat>/` |
| --- | --- |
| TMPDIR | `tmp/` |
| GOCACHE | `cache/go-build` |
| GOMODCACHE | `cache/go-mod` |
| UV_CACHE_DIR | `cache/uv` |
| HF_HOME | `cache/huggingface` |
| npm_config_cache | `cache/npm` |
| XDG_CACHE_HOME | `cache/xdg` |

Seat components must come from the admitted seat mapping, never an unchecked path or mail string. Create private directories only after volume identity verification; refuse symlink escapes. Store the policy and launcher binding persistently, rather than asking each agent to export variables. Restart agents through their proper handover route, one at a time after committed checkpoints; no unsolicited session killing. Messenger's own LaunchDaemons need a distinct producer change if included later; this packet does not edit them.

USB policy: fail closed. Admission verifies the UUID/mount before each managed launch and heavy job. On volume loss, the owning supervisor suspends new admissions and reports volume-unavailable through its admitted observation interface. Existing process handling needs an explicit drain/recovery contract; launcher defaults alone cannot guarantee every already-running subprocess stops writing or avoids a library-specific fallback. No automatic AIPEMedia1 or internal-disk fallback is proposed. There is no mount/remount or disk repair in this scope.

## Exact remaining inputs

- Architect owns disposition/replacement of the missing deploy build_root; ask `rt443-live-deploy-deleted-build-root-20261013-v1`.
- Pomar/Pomar-CC own evidence of replacement, provider/launcher bindings and the exact idle/drain/recovery contract; ask `rt443-service-replacement-and-launch-binding-20261013-v1`. Until received, migrate is the chosen direction, not an executable migration approval.
- Architect owns scope of the new heavy-work volume rule on ENG. ENG has no `/Volumes/ZeoWork`; its previously admitted root is `/Users/zeobuild/zeo-work` on ENGData. Ask `rt433-eng-work-volume-rule-clarification-20261013-v1`. No new heavy candidate gate has run while this is unresolved.

The final single operator paste can be completed after those inputs; it needs independent review and own native fixture qualification for missing volume, changed binding, live job, copy mismatch, path rewrite, restart failure, rollback failure and source preservation. The supplied preflight is authored but NOT_RUN; it makes no installed, runtime or migration-success claim.
