---
sow: compose-fixture-smoke-timeout
project: ducktyper
n: 1
rev: a
schema_rev: 17
incarnation: 20260826-compose-fixture-smoke-timeout
created: 2026-08-26
updated: 2026-08-26
requested_by: "Master PR #82 blocker 2026-08-26"
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-compose-fixture-smoke-timeout-20260826
branch: stream/compose-fixture-smoke-timeout-20260826
done_when: "source-backed caption navigation smoke exits zero without a waitForURL race"
restaufwand: 0
next_three_acts: ["Master reviews commit 9e03dba4", "integrate through PR #82", "re-run composition verify on integration"]
---

# SOW 01 — Atomic source-backed caption navigation

The source-backed smoke clicked a caption-moment button and only then subscribed
to `waitForURL`; fast SPA navigation could finish first and spend the default
60-second timeout. The falsifier was a real Playwright run where both caption
switches completed under the paired listener/click transaction.

`9e03dba4` changes both caption switches to `Promise.all([waitForURL, click])`.
After standard `dt worktree-provision --skip-create --path=...` (env, npm,
media/fonts, Doctor all green), `npx tsx apps/studio-web/scripts/compose-fixture-smoke.mjs`
exited 0 in 14.9 seconds and covered source-backed read-only captions plus the
full fixture matrix. Blind spot: this is the focused smoke, not the full
composition-verify aggregate.
