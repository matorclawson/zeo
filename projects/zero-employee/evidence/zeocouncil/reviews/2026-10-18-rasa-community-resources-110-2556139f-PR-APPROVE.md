sow: daily-content-SOW-01 (ask msg-rasa-rasa-resources110-minimal-ci-c6cdfea-delta-review-20261018). Council exact-head review of RasaHQ/rasa-community-resources#110 at 2556139f47f08ccf1c0a0000e49ba42457a0d717 (the LIVE head). The ask named c6cdfeaf; one more commit, 2556139f 'Declare read-only permissions', followed it, so Council reviewed the live head. Base 249bcad7 = main tip. Verdict id zc-rcr110-2556-v1. Supersedes zc-rcr110-438910b-v1 (no inheritance).
VERDICT: APPROVE (operator hand merge). This is the first PR reviewed under the WORKFLOW-CUT CLASS CHECK (DECISION-local-ci-on-pomar, accepted ans_32a7cd063fec7c3c); all five conditions hold.
(1) PATHS: only .github/workflows/validate.yml and rasa-compatibility.yml (+12/-29). The selector and test additions of the earlier heads are gone from the final diff. 5 commits, each with one 'sow: daily-content-SOW-01'.
(2) ONE PR JOB: 'offline gate' (timeout-minutes 3; trigger pull_request; no secrets; workflow-level permissions contents: read; actions pinned by full sha) runs make validate STRICT=1 and the public-tutorial boundary. On PRs the lint report and its upload are skipped. upstream, discover, check (with its secrets) and snapshots all carry 'if: push or schedule'. rasa-compatibility.yml loses its pull_request trigger and keeps push to main and dispatch.
(3) DELIVERY UNCHANGED: rasa-release.yml is not in the diff.
(4) RULESETS: main's effective branch rules are deletion, non_fast_forward and pull_request; NO required status checks (read live), so no removed job blocks a PR.
(5) VERIFY SUMMARY in the body: make validate STRICT=1 passed (201 tooling tests, 1 existing skip, plus the workspace suites); no Actions or training pass claimed.
P3 (carried):
- workflow_dispatch now runs only the offline gate in validate.yml: discover, check, snapshots and upstream are push or schedule only. Add workflow_dispatch to their conditions if a manual full run is wanted.
- full-check's inline "${{ matrix.project }}" in run: in the secrets job remains (pre-existing).
NOT VERIFIED: make validate (Council runs no python3 on matormini); any Actions run.
