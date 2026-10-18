---
sow: zeo-rt
rev: a
n: 173
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-172-distributed-host-delivery-and-observation-contract.md
requested_by: "operator directive 2026-10-11: Architect and Messenger are busy; RT must handle distributed-host recovery directly."
status: BLOCKED
lifecycle: HANDOVER
issue_first: false
restaufwand: 2
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Apply the prepared client-only ENG-UK repair in the actual rodbot UID503 account when owner-account execution is available; retain its diagnostics and backups."
  - "Measure actual automatic wake and stable-ID read/ack/response across both hosts; keep manual retrieval and client installation separate from that proof."
  - "Obtain review of qualified source PR244 and records PR833; apply and freshly qualify the prepared two-host partition/rejoin/predecessor regression after this frozen head."
done_when: "Actual ENG-UK client and actor wake -> bounded PASS; stable-ID two-host exchange -> read/ack/response PASS; runtime multi-host failure controls -> exact-head PASS; no readiness claim from connectivity or a watcher PID alone."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: 6dbab9150b70ba354f1241153ad08138ac159573
last_head_work_repo: ce1f2815ca7690e458f10efa1cae98226b023b3a
ledger:
  - claim: published-qualified-read-only-liveness-candidate
    state: SHIPPED
    commit: ce1f2815ca7690e458f10efa1cae98226b023b3a
    check: "ENG-UK TestLive -race -> PASS; make verify RELEASE_BASE=origin/main -> PASS; signed request975a7265 -> PASSED exit0 at exact ce1f/base0d402d72; existing qualified publisher -> PUBLISHED ce1f. Candidate branch only, not merged or installed."
---

# ZEO-RT-SOW-173: direct shared restoration and qualified candidate

The Operator superseded SOW172's dependence on the busy Architect/Messenger seats and directed RT to handle shared restoration itself. RT acted on the shared installed configuration without taking ownership of either seat's source checkout. The concrete repairs below are operational recovery facts, not a deployed Runtime or a completed distributed-ready claim. The remaining external obstruction is authenticated execution in ENG-UK's actual actor-owner account.

## Shared faults found and repaired

RT inspected only the named server node map and bounded completed-request metadata. The registered zeomessenger seat was absent from mac-mini's allowlist and had 37 notify refusals403 after03:00Z. At03:58:01.893624Z RT added only that existing seat to its current node, preserving a verified preimage and comparing the live bytes before atomic replacement. Before SHA256 a08b984840b5fd1725d3c337ff1adc605f4add85256f7b9a852e246db1d2fffa; after be148088b4ffac2118f1df5a44097887f900f00477693551467f678bb0cc7371. The daemon did not restart. An authenticated RT request subsequently succeeded and the daemon validates the node map on each request. Its /v1/version nodes digest is captured at startup and remains the old value; do not cite that value as the repaired file's current digest. Actual Messenger actor notification after the repair is still unmeasured.

Architect reply ans_8e0a438f0a200efe identified that DuckTyper's actor runs on matormini through the local CLI, rather than on the ENG-UK node still present in the allowlist. RT independently read only current Codex thread metadata: non-archived user thread01a101c7-a342-7001-9465-c67760e0c933 at /Volumes/AIPEMedia1/code/ducktyper-recovery-20261003. At04:05:07.192760Z RT moved the existing DuckTyper permission from ENG-UK to mac-mini, retaining exactly one node per seat. The new node-map SHA256 is d3d7c5131af6a270fa27ab91ac6c6d49ad49c20ebe408da7572d04ddb0437d37. Pomar and Pomar-CC remain on ENG-UK; no new identity or lease was invented.

The shared Codex wake map also omitted DuckTyper. RT appended only its verified current directory to the four existing entries, with verified preimage backup, unique-seat/directory and current-user-thread checks. Before SHA256 f29964346b741849b159f0c5ac87eb926e27ee3f2ca1341f744ce933b27d3aa4; after 6583194b66c29e975caff688605f56868b3a80e094734298c729b74b5c75f460. The installed helper SHA2563f11901b52640bbabbd3178303c419b11de9ec77be3f620b0116e9a139869967 does not support the newer -validate flag: its refusal is retained as a limitation, not a claimed validator pass. A metadata-only descendant check showed its four waiting shell/sleep helpers, with no in-flight Codex queue child at that observation. RT used supported launchctl kickstart to reload only the existing common mail-wake helper at04:06:48Z. It stopped and restarted successfully as PID50865; filtered log metadata names all five mapped seats including DuckTyper. The mailbox daemon remains PID13739. No actor session, worktree, provider operation or credential changed. A watcher PID/configuration readback does not prove delivery: rt-duck-restored-wake-measurement-20261011-v1 asks the actual actor to distinguish automatic notification from manual retrieval.

All node/wake preimages and receipts remain local under distributed-hosts-20261011 beneath the recovery root. Sensitive account settings, raw mail and credentials were not uploaded. Log metadata does not establish useful actor progress.

## ENG-UK measured boundary and prepared repair

ENG-UK UID504 reaches both Messenger DNS and tailnet HTTP, and the public /v1/client returns200 in0.010778seconds. Its exact client SHA256 is a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68. The node map authorises the existing Pomar/Pomar-CC seats. RT's own seat is correctly refused from that node. No foreign seat header was asserted to manufacture a success.

The completed-request TSV shows Pomar last completed/CLI-exit0 at2026-10-10T23:00:09Z and Pomar-CC at17:58:51Z. DuckTyper's historical ENG-UK request is01:30:39Z; that actor is now measured on matormini. These are completed-request observations only: they cannot prove absence of in-flight attempts or that an actor is dead. The first local summary improperly called child exit3 a success; server-completed-requests-v2.json additively corrects it and distinguishes HTTP refusal codes from child exit codes. Only exit0 is labelled CLI-exit0; neither proves automatic wake.

RT attempted existing known-hosts SSH as rodbot and riverar: both authentication attempts were refused. The verified zeobuild account UID504 cannot stat /Users/rodbot/.local/bin/zmsg or zmail, and sudo -n -l requires a password. RT did not read SSH keys, credential stores, keychains, TCC databases or environment secrets, and did not bypass those boundaries. Busy peers have not become a substitute for actual owner-account access.

A concrete no-sudo, exact-pin client repair is prepared and copied to /Users/Shared/zeo-rt-eng-uk-client-repair-20261011-v1/repair.py on ENG-UK. SHA2567719419cb7926afa4b6451667e0000fe3c083e06f551dddf06ae05ad90c39867. The adjacent zmsg-remote.pinned file is the existing published client at the digest above. The script reports host/user/UID/UTC and refuses anything except ENG-UK-0006 / rodbot UID503. It fetches only the public client with bounded DNS fallback and verifies exact bytes, checks installed jq, preserves any existing client files and aliases privately in the existing owner log area, invokes the existing client's guarded installer, compares aliases before replacement, and replaces aliases without writing through a pinned deployment symlink. It rolls back its own alias changes on failure. No mailbox read/ack/send, watcher launch, actor resume, elevated permission, provider operation or credential access is performed. The repair is authorised; execution as the actual account is inaccessible through RT's current transport. Local syntax checking passed and a remote UID504 execution refused before changes, proving that boundary. This is a prepared installation, not an executed repair or a diagnosed client mismatch.

The smallest required external act is to execute the hash-checked prepared repair in the existing ENG-UK rodbot session. This is a repair operation with built-in diagnostics, not another manual inventory assignment. Until that result and actual wake/round-trip receipts arrive, ENG-UK recovery remains BLOCKED on account execution and unproved delivery. No request for a new broad permission is being made.

## Runtime candidate actually qualified and published

Exact head ce1f2815ca7690e458f10efa1cae98226b023b3a on verified base0d402d723854ff19e87a30fe6d58c6a5d41511b4 passed focused TestLive race tests and full make verify under original ENG-UK lock holder66772. Native completion04:02:13.469Z. Focused log SHA256 f5a237d9890d1f649155dfddc5298d1ca36d0adc389d0d4539f8b4f5fb159f47; full log82e23fd5bcabc74df499a6ff41435bba59619b96f4a6819f92bf493921fe4904. Both were copied and checked against the completion manifest.

Existing signed qualification request975a7265aaa2dfcbb5526374e2b880c57bd96d67b10cb6d2b1e0c595fc6b40b6 passed exit0, remote child04:02:19.676450Z to04:02:39.974944Z, verified receipt04:02:40.244037Z. Signed log SHA2565301b93691139a16475997439b60b0332076afd0638445c29740a159412065c1,13018bytes, matched the receipt. Original coordinator and native wrapper both exited0; the log explicitly records terminal reconciliation and normal holder66772 release, resultok, held23minutes. No substitute wrapper or claim of an early release is used.

The existing qualified publisher revalidated exact head/base and returned PUBLISHED ce1f. Source PR244 is open at https://github.com/rodriveracom/zero-employee/pull/244. It is a read-only typed live chart and metadata-only local observer; missing remote bindings/coverage remain unknown. No deployed authenticated cross-seat exporter or durable decision ladder is claimed. Earlier head84a0e7e5's signed failure remains historical; no scanner, allowlist, release check or receipt was weakened.

A focused additive multi-host test patch is prepared under distributed-hosts-20261011/multi-host-navigation-prepared-v1.patch; git apply --check passed against ce1f, but it is not applied, executed or qualified. It exercises local-host isolation during missing/unreachable/expired remote observations, predecessor rejection, reconnect retaining original urgent-ask age, and order-independent snapshots. It will receive a fresh qualification when included in a changed head. SOW172's actual two-host exchange, authenticated observation integration and separate responsiveness/material-progress requirements remain current. Structured ledger authoring remains a separately filed follow-up from SOW170. No forgotten archive work or deployment claim is closed by this recovery.
