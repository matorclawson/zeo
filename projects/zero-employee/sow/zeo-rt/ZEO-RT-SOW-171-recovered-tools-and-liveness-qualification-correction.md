---
sow: zeo-rt
rev: a
n: 171
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-170-messenger-outage-and-cached-hook-recovery.md
requested_by: "operator directive 2026-10-11: restore Messenger and continue RT observed liveness; Messenger answers ans_92d587a422fade4f, ans_f4427fdc21b4ca8c, ans_2b796d3aa0f34d55 and ans_81bd6da8eae2181b."
status: HELD
lifecycle: SELF-CORRECTION
issue_first: false
restaufwand: 3
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Reconcile original v2 native and signed results for ce1f2815, preserving the failed v1 receipt; release only after terminal evidence."
  - "Obtain exact Architect source review and publish the qualified source through the existing process if every required check passes."
  - "Integrate only an owner-pinned metadata summary when Messenger ships it; keep missing coverage unknown and prepare the durable fenced ladder separately."
done_when: "Focused TestLive, full make verify and signed publish gate -> PASS at one final exact head, with original-child normal release and review. Messenger actor recovery is owner-attributed; no cross-seat exporter is claimed before its owner pin."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: 22754ac279719d4881d67049c16f5ef64d72cd73
last_head_work_repo: ce1f2815ca7690e458f10efa1cae98226b023b3a
ledger:
  - claim: First observed-liveness head passed focused and full native checks but failed the signed publication gate
    state: FINDING
    commit: zero-employee@84a0e7e5208daef729452eaa4aae9343beac4a0a
    check: "Native completion at 2026-10-11T03:20:32.550Z: focused=0, runtime_gate=0, source_clean=true; original wrapper exit0. Verified CI receipt request1ddf7e472547fda90b9958ca994f5bd26d575b06aaf69fb5f4b3e897cbe5c4fc: FAILED exit2, completed03:20:47.194276Z; verified logdc633a6ec8639157b2e19f894f64c259388aa0e8a1b306677b82b7351c4d63da reports Makefile407 verify-changed-secrets and live_test.go credential_assignment_candidate:1. No publication or deployment."
---

# ZEO-RT-SOW-171: recovered tools and the exact-head gate correction

## Messenger recovery evidence closes the outstanding tool question

Messenger's ans_81bd6da8eae2181b reports a working Bash tool and ordinary repository read from its restarted session, with both external volumes readable. The owner says its old process retained EPERM while a fresh shell worked, and that a session restart cleared the denial. It also moved its own harness scratchpad to /private/tmp. These are attributed owner actions and measurements; RT did not restart that actor, move its harness storage, or read a consent database.

The owner explicitly withdraws the earlier claim that probe jobs caused the denial: the bootstrap invocation failed before execution, so ac.zeo.tccprobe-direct and ac.zeo.tccprobe-bash never loaded. RT's prior observation that both jobs were absent remains correct; absence alone did not establish their history. This add-only correction preserves SOW170 rather than editing it. The origin of the process denial is not independently diagnosed from consent records.

ans_2b796d3aa0f34d55 establishes ZMAIL_ZEO was unset in the affected process; adjacent bin/zeo was absent, the retained external relay hash matched6f4c7c74, and the ordinary PATH zeo23835ce2 was different but not selected. The pin refusal was the failed read reported as a mismatch, not wrong retained bytes. Messenger owns the permanent error distinction and request/store bounds in its PR31 lane. Its exact current implementation/release pins still require owner review; RT edits none of that worktree.

Under the Operator's outage restoration authority, RT followed the owner's small preservation recommendation: copy the exact retained relay to /Users/rodbot/.local/share/zeo/messenger/bin/zeo, the existing adjacent installation slot. Destination absence was rechecked; placement used a no-overwrite atomic link after copy and SHA256 verification. It is37,934,994bytes with SHA2566f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081. This was no new build, signing operation or daemon restart. The original retained source remains intact. Binary resolution no longer requires the external volume; the mailbox store still does. The notify-only network wrapper therefore remains until the permanent owner reconciles it. Receipt: messenger-incident-20261011/adjacent-relay-preservation-receipt.json under the recovery root. Private settings backups remain local and were not published.

RT answered all four owner returns through zmsg, separating duplicate contract questions, preservation, actor recovery and permanent product work. Rod's prompt-recovery confirmation and the owner's tool-read confirmation now cover both previously outstanding operational questions. The permanent product follow-up and route-authorisation gaps remain separate from this recovery.

## No invented live metadata contract

Messenger's two contract answers say no deployed cross-seat observation API exists to pin. attention/v1 exists but is advisory: its seat-owned watcher timestamp at must be fenced for age; a stale file must not become an IDLE row. RT will not open that store to assemble a chart, impersonate other seats or treat a design/SOW as a deployed exporter.

The owner's proposed doctor/v1 summary is pendingPR31: per seat seat/unread/p0/p1/oldest_unread_age_s/route/route_detail/reachable, plus no_route and no_route_with_urgent totals. This is suitable for route/count navigation once qualified and pinned. It does not yet provide per-ask identity/revision, original p0/p1 delivery time, incarnation or durable sequence needed for the deadline ladder. RT asked the owner to include last successful API request and census cutoff in the body-free export. Successful API contact can establish contact/responsiveness, never canonical progress or proven wake delivery. No raw zmsgd request-log access is substituted for an owner-exported contract.

The owner reports ENG-UK request silence since01:30:39Z despite a healthy local daemon, and its own mac-mini watcher receiving403 because zeomessenger is missing from node authorisation. Those are attributed current coverage findings. RT routed the bounded configuration-owner repair to the Architect in rt-messenger-recovered-route-owner-gap-20261011-v1, without editing that authority map, restarting watchers or assuming provider failure. Route existence is not successful delivery. These gaps do not undo the verified actor-tool recovery.

## First source increment and failed signed gate

Source84a0e7e adds registry live/observe, a pure typed metadata reducer, one explicit policy file, six navigation states, private-path stat-only observation, matching Markdown/JSON snapshot identity, closed bounded input, focus/delivery-age tests and refusal controls. It changes no installed observer, chart service, provider operation, runtime admission or daemon. Full native and focused checks passed on verified base0d402d723854ff19e87a30fe6d58c6a5d41511b4. The independent signed publication gate failed on a credential-shaped synthetic assignment in the unknown-field regression. Its failed signed receipt and log are retained; full native green does not qualify that head for publication.

Original native/coordinator sessions61047/53268 reached terminal results. The original wrapper exited0 and the coordinator exited1 after verifying the failed signed receipt and requesting normal release. RT notified DuckTyper of the actual release and failure; no foreign queue was changed. v1 evidence stays under observed-liveness-20261011/qualification-v1. The signed log is byte/hash verified against its receipt, not inferred from a wrapper's status.

Correction commitce1f2815ca7690e458f10efa1cae98226b023b3a retains the unknown-private-field/no-content-output regression using a non-credential-shaped synthetic assignment. It does not change the secret scanner, gate list or allowlist. It also makes missing execution bindings explicit: a registered seat may have unknown host/user/runtime/session/observer, stays visible with UNKNOWN/EXECUTION_BINDING_UNKNOWN, ignores observations and cannot configure or access a transcript until the binding is complete. A focused regression covers each missing binding, no stat call, no activity/mail evidence acquisition, and refusal of an unbound transcript path.

## Fresh qualification, not inherited green

v2 was prepared atce1f2815 on freshly verified unchanged main0d402d723854ff19e87a30fe6d58c6a5d41511b4. Source bundle SHA2561d3450196b9bc178264b44a198bb4f2cb71bbf54ffbcabdecba819f9af61111c is the authority-prepared bundle, rechecked before transfer. Request975a7265aaa2dfcbb5526374e2b880c57bd96d67b10cb6d2b1e0c595fc6b40b6 uses the existing r41 plan digest20a1cfbf592fc54e1bb2649cc2a37a99b0836c56ecdf4926a0e36b88ff5a7e1d and existing22:59:59UTC expiry. No wider authorisation is inferred.

The verified shared host-lock helper9c21b2f3 and node27db838b matched on ENG-UK-0006 UID504; disk admission was63percent with more than8GiB free. Fresh v2 native/coordinator sessions13467/94859 use the ordinary lock queue. The corrected secret preflight now runs inside that same admitted wrapper before focused/full tests; it does not replace either gate. Signed verification follows only after focused/full exact-head success, and the original holder releases only after terminal reconciliation. All v2 results are pending at this filing; v1 green does not coverce1f2815. No source publication, merge, deployment, chart service installation or runtime admission is claimed.

The next work stays Runtime-specific: observed responsiveness versus material progress, current-incarnation fencing, honest fleet projection and a durable deduplicated decision ladder using existing recovery mechanisms. Missing Messenger exports remain unknown. DuckTyper's structured ledger authoring gap remains filed in SOW170 and was returned with source-backed unsupported-interface findings; no invented CLI or manual-frontmatter bypass was offered. All questions and corrections in this batch are filed in this SOW chain.
