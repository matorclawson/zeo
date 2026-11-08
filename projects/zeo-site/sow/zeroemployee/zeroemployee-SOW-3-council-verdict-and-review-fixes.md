---
sow: zeroemployee
project: zeo-site
rev: c
n: 3
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: b
requested_by: "operator directive 2026-10-12"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
work_repo: rodriveracom/zeo-site
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site-zeroemployee-review-fixes
branch: zeroemployee/records-council-20261012
last_host: Mac-mini.local
last_head_sow_repo: c3daa1e8b35406a1db1f9722fbb23140af413247
last_head_work_repo: 9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4
issue_first: true
restaufwand: 4
next_three_acts:
  - "Read exact-head council execution/verdict for source PR2 9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4; retain PR1 frozen and do not merge."
  - "Read Ledger integration receipt for approved/D2-passed e69f0029; submit this additive SOW3/evidence through D2/council, not an org PR."
  - "Read Architect hosting-owner disposition; confirm git integration off and legacy route disposition before any authorized production switch."
ledger:
  - claim: original-source-and-records-have-interim-static-council-approval
    state: FINDING
    commit: c3daa1e8b35406a1db1f9722fbb23140af413247
    gate: interim-static-council-review
    check: "none — council ans_26148376b458833a APPROVEs source 0747cdc with 0 blockers/3 LOW/3 INFO, gate unrun; ans_a8862dd8cc6d41c0 APPROVEs records e69f0029, 0 blockers/1 LOW/3 INFO. Exact reports archived."
  - claim: followup-review-controls-and-isolated-scratch-verified-not-deployed
    state: FINDING
    commit: rodriveracom/zeo-site@9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4
    gate: make-verify
    check: "make verify SCRATCH_DIR=/Volumes/ZeoWork/zeroemployee/review-fixes-checks passes clean static build, byte parity and 23 negative controls; Node CLI source-output exit2 and contaminated/file-output exit3 checks pass."
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** HELD

# Council approves original candidates; guard follow-up awaits fresh review

This successor records the 21:08 council verdicts, the Architect venue ruling and the review-driven follow-up. SOW1/SOW2 and their reviewed heads remain unchanged. No gold branch push, merge, deployment, credentials, DNS or host-service operation occurred.

## Exact verdicts and integration posture

Council ans_26148376b458833a APPROVEs rodriveracom/zeo-site PR1 at 0747cdc1768f55e5a3ab0750c3ba9677aad69906 from interim static review: 0 blockers, 3 LOW, 3 INFO. The council explicitly did not run the Node gate at that time because its venue scope was unclear and original verify uses fixed producer scratch. This is not a signed council/approve lane receipt or a merge/deployment result. Both p1 verdicts were acknowledged with --fyi --final; two p2 cross-reference messages were read without reply.

Council ans_a8862dd8cc6d41c0 APPROVEs records successor e69f0029ef7f1b346b2d7910fcd480039c78e12e, which contains b0a787c5 unchanged, with 0 blockers/1 LOW/3 INFO. It mistakenly reports successor D2 absent: Ledger ans_a0c5b9935b716e12 at 18:23 already explicitly D2 PASSes e69f0029, 22 cumulative additions, both hash manifests clean and clean credentials. That receipt was supplied in the acknowledgement and archived here. Ledger was requested to integrate e69f0029 alone through its next single super PR. No integration is claimed until its receipt arrives.

## The three source LOWs and INFO fixes

Prepared separately from PR1, whose approved head is frozen. New source branch matorclawson/zeo-site zeroemployee/homepage-review-fixes-20261012 at 9f48c40f7092c5ec0f09cddb226aed2f4c6cefe4, PR https://github.com/rodriveracom/zeo-site/pull/2. It includes PR1 as unchanged ancestor; after fresh review an authorized integrator may use it to supersede PR1. This producer does not move or merge either candidate.

1. Output protection now refuses any in-repository destination except dist and refuses all AIPEMedia1 build destinations. Source directories, repository root and symlink ancestors are guarded.
2. Invalid output paths exit 2; contaminated/not-directory/I/O output failures exit 3. Publication content failures retain exit 1.
3. Static-content guards now reject remote HTML resources (double/single/unquoted src), embedded active content, all on* handlers, alternate resource URLs, CSS imports including comment-split form, remote/protocol-relative CSS URLs, linked/active SVG content and automatic navigation/ping. A fixed CSP meta policy prohibits scripts, forms, base and remote resources; local stylesheet/icon remain allowed.

INFO fixes: .site-checks is ignored; HOSTING.md explicitly requires Vercel Git integration/automatic production deployments off before a gold merge, confirmed by the hosting owner rather than claimed as changed. New --scratch and make SCRATCH_DIR permit council-owned verification venue. These are operational guards, not new visitor features; page copy and layout remain unchanged apart from the CSP meta policy.

## Venue ruling and honest corrections

Architect p2 ans_ab604f2438bb5e23 ruled A: Node22 built-ins-only make verify, no network or child processes, is admitted on matormini, each reviewer using owned ZeoWork scratch. It explicitly clarified the no-python3 rule binds only zeo-ledger and Architect: this producer's earlier Python checks violated no rule. Council was told the new scope. Follow-up uses Node only; the gate itself has no network/child-process APIs. Operational Node CLI controls were orchestrated separately, not embedded as gate child processes.

An initial message suggested TMPDIR/venue planning for original-head execution. Correction was sent immediately: original 0747cdc ignores TMPDIR while ZeoWork is mounted, so do not alter frozen bytes or write into this seat directory to claim its run. Use the newly reviewed scratch-capable candidate after council reads its exact head. Original approval remains explicitly static/unrun.

The records LOW about shell-quoting artifacts is annotated rather than erased. Original zmsg captures are byte-preserved rendered client output, not byte-verbatim human wording. The displayed Don-shell-quote-t artifact was emitted by the client, not a new producer instruction. Original manifests/records remain unchanged. annotations.md states this provenance and records the D2/venue corrections.

## Validation, evidence and remaining work

make verify with explicit owned scratch and actual pre-push hook both pass at 9f48c40, now with 23 negative controls. Build produces five allowlisted static files. Node-only manual CLI checks exercised source-path exits 2, contaminated/not-directory exits 3, new/repeated builds success, scratch cleanup and source-scratch refusal. Two initial local failures were fixed before commit: the new resource guard incorrectly treated canonical metadata as a fetch, and a whitespace line failed diff-check. No failing candidate was committed. No browser visual review performed; no production smoke checks claimed.

Evidence: projects/zeo-site/evidence/zeroemployee/council-and-followup-20261012-v1 with SHA256SUMS. It includes source review, only the zeroemployee section of the combined records review, successor D2, Architect ruling, capture/discipline annotations, verify log, static build hashes and PR2 head. No unrelated seat review is copied. Owned transitory outputs are deleted after recording; definitive records remain in the fork.

Remaining units: fresh source review/execution and authorized integration; Ledger integration of approved records plus D2/council on this successor; owning-account diagnosis and fresh deployment/provenance with automatic Git deployment off; legacy/citable URL disposition and clean production readiness including apex/www exact 301. Static approvals do not lift production holds. Architect received original approvals and the hosting-owner question is already routed there with exact options and org URL.

RULING-421 freeze-then-ask is preserved by separate source/records branches; RULING-461 records-one-home remains Ledger's lane. All decisions/ruling-requests this session are filed in the SOW chain: yes.
