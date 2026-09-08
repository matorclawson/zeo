---
sow: always-on-book-recon
n: 26
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator review issue comments directive
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HANDOVER

The operator directed this principal to read the latest issue 603 comments. Comment 5577529515 was proved byte-identical to original contract review 5570906451, SHA-256 7bc87d3a53916306616cf33fc48a2a2123c8bb5cf1339bd90ad0c1b05da7ebda. Comment 5577535652 links a 20786-byte attachment; unauthenticated HTTP and the web reader returned 404, but authenticated gh api retrieved the full Markdown. It was read completely. Its SHA-256 is f5efae7cb5f352a53cfe39deedb6204b2f4d81b1f7847e526a5c3cba4a20e661 and its full text is contained twice in original comment 5570991100. Both reports explicitly assess base a68da4b, not the merged implementation. No inference about why the same reports were returned is needed.

Source recon verified clean branch and origin/main 6d9d8e77999feda8ee8297b15de6a7f8a22db61b, with no tree diff from tested 4f95e2184a79e0fd751b2e0e81395900eaeefff7. The existing source session branch was fast-forwarded to that merged base. No runtime or manuscript file was modified. Current code was inspected for shared expiry CAS, pending-transaction refusal, bounded provider HTTP, effect identity and dispatch authorization, new scheduler occurrence/coalescing, Telegram commit/cursor, immutable tool map, context digests, explicit MCP environment and account recovery.

Fresh focused verification: tests/test_always_on_review_regressions.py, test_assistant_durability.py, test_assistant_boundaries.py, test_assistant_shutdown.py and test_provider_openai_compatible.py passed 42 tests with one explicitly live provider case deselected, in 15.38s. The agent loop, assistant evaluation, assistant improvement and account recovery files then passed 41 tests in 18.72s. Total 83 passing cases; no new complete 702-test gate or live handset/container run is claimed. Logs are /tmp/sap3-repeated-review-regressions-v1.log and /tmp/sap3-repeated-review-extended-v1.log, hash-bound in the disposition JSON.

The disposition deliberately does not blanket-close the reports. F1 and F2 are repaired in the old as well as current shared paths. F3 remains a limitation of retained automation.run_due: callback before claim, one-interval advance, success-only condition state. The new always-on book uses assistant_work.schedule/tick and durable work, which the fresh tests exercise. F4's stable identity and retained exposure are implemented, but the high-level order path conservatively records UNKNOWN on transport errors and does not certify byte-level NOT_SENT. F12's new path uses finite epoch values and explicitly fixed UTC intervals; no global timestamp retrofit of old APIs is claimed. These choices/limits must stay visible to reviewers. Repeated historical comments are neither new defects nor independent acceptance of current bytes.

The operator's single-flat-Markdown delivery requirement is preserved. New projects/sovereign-agent/reviews/always-on-agent-elders-review-2026-09-08-v2.md contains the complete prior brief plus dispositions for C1–C9/F1–F13, exact new test results, and nine complete current function definitions copied by AST line bounds from merged source. The JSON disposition receipt pins each excerpt, report identity, test logs and file hash. The brief is 46127 bytes, SHA-256 39c18aa1051102320cc6676830184df2531a4ce1db0acf7485fb23590d481069. The old v1 file/Gist remain unchanged.

A new single-file unlisted Gist is https://gist.github.com/profrod-principal/b178458b9bdf508c8e78d2874c1c0e5b. Its immutable raw download is https://gist.githubusercontent.com/profrod-principal/b178458b9bdf508c8e78d2874c1c0e5b/raw/f8a1303bb84cdde1f021df002fc7c556c833d641/always-on-agent-elders-review-2026-09-08-v2.md. An unauthenticated HTTPS GET returned 200 and matched local bytes exactly. The companion download-v2 JSON records this. A new issue 603 comment was posted from /tmp/sap3-returned-review-issue-comment-v1.md containing this actual download link, the repeated-review proof, 83-test result, retained limitations, and the request that elders identify the current commit before reviewing. Collect its returned URL from session 75495 / issue API for the final response.

Publication stays within existing profrod-site at https://www.profrod.ai/book. No separate renderer, site, domain or book deployment was created. The file is solely the external review brief. Live Telegram handset acceptance and independent manuscript/render review remain pending. No new runtime/book implementation changes follow solely from duplicate old findings; the next implementation work should follow a current falsifiable defect or justified editorial change.

GitHub reported org PR 624 OPEN at the start and again during this turn, head 22a591e56813ba7d99844790543d20b2e5fdf27c, despite the operator's general merge notice. This does not block reading reviews or delivering the file. The new receipt is appended to the existing principal branch; do not falsely claim that PR's merge or alter protected-trunk policy. No subagents were used. This handoff records the completed comment analysis and current review delivery.
