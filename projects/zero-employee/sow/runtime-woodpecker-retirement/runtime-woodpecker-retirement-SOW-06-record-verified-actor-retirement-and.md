---
sow: runtime-woodpecker-retirement
n: 6
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator and elders issue703 comment5663500802
---

The Operator confirmed that all other actors had stood down and authorized relocating inactive repositories to /Volumes/AIPEMedia1/code while preserving their structure. Live inspection contradicted the assumed shutdown: the Runtime journal still held 33 PROVIDER_STARTED launches, including live Claude and Codex processes. The supported terminal stop operation retired all 33 with process-incarnation absence GONE. Journal-backed stop already works; this observation does not establish a defect in that implementation. The missing link is between conversational stand-down and verified lifecycle retirement. The previous shutdown action has not yet been identified, so its root cause remains unproven.

One additional Principal Claude process, PID68333, was outside all discovered activation journals. Its executable, parent, working directory and tmux pane PID were verified before closing exactly that pane under explicit Operator shutdown authority. This did not fabricate admission records. Current Codex14597 was preserved. Nine legacy Python MCP subprocesses belonging to this current session were terminated explicitly; their entrypoint has already been replaced by the installed Go binary. A subsequent process inventory is required before claiming no remaining Python. Production Runtime/app services, operator SSH shells, CI services and native proof VM remain preserved. Private retirement audit: woodpecker-retirement-20260914-v1/actor-retirement-reconciliation-v1.jsonl. The first zeoconnect-master retirement is additionally recorded in the canonical activation journal.

Runtime source now contains two locally committed changes: 99433278af932ee458db0764619f7e819645a434 adds independent installed server policy, exact required-leaf validation, bounded server evidence observation into existing signed receipts and re-observation at restricted publication; 9a46af37bb5d0533611ca90d65843de79c3d329f adds explicit external Colima storage admission, volume UUID and capacity checks and a held local-run reservation. These are not yet pushed, installed or proven through a live protected server result. Startup firewall/tunnel/repository-filter enforcement and cross-venue reservations remain unfinished. No full issue703 acceptance case is claimed complete.

Both commits passed full make verify from clean Git bundles inside the isolated external Linux worker with no network, no host mounts, UID65534, 1536MiB memory, 1.5CPU and 256 PIDs. Final 9a46af3 full log SHA256 is d291cdfe963e4369ee209fe80982fbbe190803dd5dfc3daa2c204c8b13bce9e6. The earlier dirty-source full run failed the unchanged source-identity test and is preserved; the clean committed-source run passed without weakening that test. A shell construction attempt failed before tests and is also retained. Native qualification and signed publication remain required.

Repository relocation uses a private versioned Ruby maintenance script, not Python. It copies full checkout contents with native metadata preservation, independently checks file checksums and basic metadata, verifies HEAD, all refs and dirty/untracked status, then installs a compatibility symlink and repairs linked-worktree registration. The original copy is removed only after both old and new paths prove identical Git state. Existing directories, open handles, Git locks and concurrent source changes cause refusal. Two pilots completed before the bulk run. Bulk session25397 is still running against 81 initially eligible checkouts; seven additional checkouts had completed at the latest observation and no held entries were reported. Exact totals and final checks remain outstanding. Midflight org, Runtime and zeoconnect groups are excluded. Current SSD availability has increased to approximately81.6GiB but must be remeasured against the CI floor before starting an internal qualification worker.

Next actions are to finish relocation and verify its journals, reconcile any remaining unmanaged shells without disrupting operator terminals, establish a verified stand-down contract, qualify and publish the Runtime changes through the existing supported signed path, and continue elders comment5663500802 on issue703: actual PR base/head governance and invalid-document negative, complete startup admission, actual signed server result and all required failure/refusal cases. Inference693 remains parked. No additional credential request is presently necessary.
