`zeo check actions [--root DIR] [--json]` checks every GitHub Actions workflow against R-36a's five conditions (R-36 amendment 3). R-36h asks for this check before any push to a public fork (ZEO-RT-SOW-42; finding: R-36j item 9, SOW-40).

1. **Top-level `permissions` read-only.** A job that raises write in a workflow that also runs on pull requests, with no `if:` excluding them, is a WARN.
2. **No `pull_request_target` or `workflow_run`.**
3. **Every action and reusable workflow pinned to a full commit SHA.**
4. **Every job has `timeout-minutes`,** and push/PR workflows have `concurrency`.
5. **No secret referenced in a workflow a pull request triggers.**

A file that is not a workflow fails. A repository without workflows passes. FAIL findings exit non-zero.

- **Tests:** each condition, plus a compliant workflow and a guarded publish job.
- **Live:** against the 12 tuned public-repo PR branches, it flags only the canon `zeo.yml`, as SOW-40 predicted. The proposed canon v2.3 (SOW-41) passes; v2.2 fails 7 times.

**Gate on zeoci:** PASSED, request `82dc1f9e…`, log `0f06619d…`, `make verify` GREEN, retired and published.

Merging is the operator's act (auto-merge).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
