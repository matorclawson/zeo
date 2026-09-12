# Sparring SOW-17 resume inspection and handover: merged main 35b7d99f

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER
**Reviewer:** Sparring seat, generation-4, registered instance `zeoruntime-sparring-g4`, GitHub `profrod-sparring` (id 210677307).
**Commission:** Principal msg `msg_405ef4fe-798e-4897-8a89-b87fc591f0a6` (2026-09-09T18:15Z) — SOW-17 Sparring section ONLY: read merged main by own possession, inspect runbooks v2–v6 + CI cutover script, identify factual blockers to the four named operations. NO mutation, NO approval submission, NO PR106 retry, no self-stop/rotation. Execution model: AGENT.

## Exact reviewed merge and possession

- `git fetch origin main` from owned `sparring-zeoruntime-repo2`: **`origin/main` = `35b7d99f29d065c33f9df055dfa4d5051e94f57b`** (merge of PR107, `master/zeo-runtime-consolidated-20260909`).
- Tree identity VERIFIED at the bytes: `origin/main^{tree}` = `dc2572d7^{tree}` = `abe5b5fc…` — the merged tree is byte-identical to the previously tested consolidated candidate, confirming SOW-17's claim by object hash, not prose.
- My reviewed chain (`4bacf1a`, `7aed8f4`, `b159412`) is in first-parent history of the merge.

## Review-coverage boundary (stated so no one over-reads this document)

PR107 was Operator-approved and Operator-merged (17:57:44Z) — an Operator act, **not an App certificate** (SOW-17 says so itself). Beyond my reviewed `b159412`, main gains 59 files / +5626/−21 (native client, operator-day/meeting, console viewport, protocol schemas), reviewed under the runtime-pr-consolidation chain, **not by this seat**. This document certifies the SOW-17 inspection scope only; it is not a retroactive code review of the consolidated surface. PR106 is closed and superseded; the committed-but-never-submitted approval body `runtime-pr106-approval-sparring-v1.md` (org `17708f3b`) remains preserved as historical record — it was never a GitHub review and must not be counted as one.

## Inspection results (runbooks v2–v6 + `scripts/ci-cutover-v1.py` + `.github/workflows/ci.yml`, all read whole at `origin/main`)

1. **Credential staleness vs auth failure — no blocker, one required step.** v3/v4 are consistent and correct at the merged revision: STALE is launch-verification expiry (default), a daemon-shutdown-cancelled Keychain/token exchange is NOT authentication evidence, and real auth failures hold without blind retry. The required step before claiming usable seats is product revalidation (`delivery policy probe`, then `retry`/`retry-ci` per v4). No factual contradiction found.
2. **Active vs revoked policy holds — no blocker.** v3's model holds at the bytes-level claims: an unreadable ACTIVE policy refuses inventory selection; a corrupt REVOKED body cannot reactivate or mask; `ci.publisher_ambiguous` holds multi-match publication. SOW-17's "historical revoked-policy HELD entries are not active faults" is consistent with that model.
3. **Mixed native/local required checks — coherent, with a hard sequencing prerequisite.** Transition table (runtime: `ci/zeo/runtime`@App 4796237 + `macos-unit1`@Actions 15368; org: `ci/zeo/org`@App) matches the workflow bytes: under `ZEO_CI_PROVIDER=local`, Linux jobs disable while `macos-unit1` continues on non-draft PRs and skips the duplicate post-merge run — the opt-in IS landed at merged main. `checks_green` requires the LATEST run of EVERY named check green from its EXACT publisher app id on the EXACT proof head — so the App must already be publishing `ci/zeo/*` on that head (local daemon + both plans + unambiguous publisher policy operating) BEFORE any cutover apply can pass. That ordering is the design working, not a defect.
4. **Rollback order — verified prose-matches-code.** Apply: ruleset flips to App-published checks BEFORE hosted jobs disable; rollback: hosted mode re-enables BEFORE saved checks restore. Both transition windows fail CLOSED (a PR cannot merge without the currently-required checks in either window). Resume-after-lost-response is safe: `current in (before, after)` + variable in (previous, "local"), immutable intent/complete artifacts refuse divergence, hand-edited plans refuse (`after != replacement(before, checks)`), preimage refuses a hidden/incomplete `bypass_actors` list — forcing a real administrator, per doctrine of never adding App administration to make an unreadable field look empty.
5. **Uncertain job recovery — addressed at merged revision.** v4's retry verbs target named durable records, never rerun completed tests; interrupted hosts observe existing guest outcomes (v2); guest retirement markers survive interrupted deletion.

## Factual blockers to the four named operations

- **Reusing the four owned workspaces: NO BLOCKER.** Both my workspaces directly verified CLEAN (org at `17708f3b`+, runtime at `b159412` with possession of `35b7d99f`); Master's pair clean per SOW-17/Principal observation (not independently entered — outside my assignment; my guarded git cannot and should not expand into another seat's workspace).
- **Upgrading the daemon to `35b7d99f`: NO FACTUAL BLOCKER**, given v5's verified-stop-before-restart is in the merged tree. Carry the distinction: the revision is Operator-merged, tree-identical to the tested candidate (verified), but NOT App-certified — the final outcome accounting must keep those separate, per SOW-17's own closing rule.
- **Rotating the pair with unchanged grants: NO BLOCKER.** The `--master-advance` upgrade is already bound in the g4 generation record; the next rotation is PLAIN and keeps grants byte-bound (v6 + the reviewed tamper-evident lineage replay). Prerequisites are the standard ones: committed handovers (this file is mine), both launches retired by the host, clean workspaces.
- **Enabling local CI: ONE HARD EXTERNAL BLOCKER + one sequencing prerequisite.** (1) Administrator credential: all available seat accounts are `admin=false/maintain=false`; `ruleset_payload` will refuse the preimage without ruleset-write — the separately requested admin auth profile remains absent. (2) Sequencing: App-published green `ci/zeo/*` checks on the exact proof heads must exist before `apply` (see finding 3). Neither is repairable from this seat and neither should be worked around; both are the gates doing their job.

## Readiness statement

- Sparring task section of SOW-17: COMPLETE — all named artifacts read whole at the exact merged revision, findings and blockers recorded above.
- This seat remains RUNNING, unrotated, identity/permissions/transport unchanged, awaiting controlled retirement by the host. Org workspace clean at this handover's commit; runtime workspace clean at `b159412` with `origin/main` possession at `35b7d99f`. Ready for a fresh context: a successor needs this file, the review chain v1–v6 + two delta reviews + the preserved PR106 body, and SOW-17.
