---
sow: zeo-rt
project: zero-employee
n: 239
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 238
requested_by: "operator directive 2026-10-12: discuss with Architect, workplan and implement all six Grokbot lessons"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeoarchitect
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-durable-continuation-20261012
branch: zeo-rt/durable-continuation-20261012
last_host: matormini
last_head_sow_repo: c1c52f61cc58e7ebc02b7c9691e70f767eaa2e14
last_head_work_repo: 32d56fb5fe316a4719cef414bdfa25b2d9be0b5f
next_three_acts:
  - "Return PR246 and the exact consumer findings to the Architect and owners"
  - "Return the single-session setup review section with explicit missing inputs"
  - "Continue six-outcome source increments and role projections from their reviewed interfaces"
---

# Board watcher review: failed merge notice loses its retry row

Static review of zeoarchitect PR6 exact32d56fb5, superseding c362eb7a. No candidate code ran on matormini. Owner make verify and mutation table are owner evidence only. The main new failure is in internal/monitor/monitor.go: Ready selects only latest queue entries action ready. one first appends queue merged, then calls notifier.Send, then appends notification success. If Send fails, or the notification journal append fails after a successful send, the latest queue is already merged. The next Ready pass excludes it forever, so the new watcher cannot retry the pending original notification. Publishing the updated board does not repair that lost delivery; a separate future full monitor may happen but is not the new watcher's promised recovery.

CHANGES REQUESTED: retain/select merged entries without durable notification success and retry under the original stable message key, including after watcher restart. Do not keep merged PRs visually READY just to retain retry. Add a behavioral two-pass/restart fixture with first Send failure and later success, plus successful send with failed journal append. Exactly one notification occurrence is retained; queue state remains merged. Also low: watcher row signature omits Detail, hiding a changed error reason while status/fault stay equal; log bounded reason changes and recovery without per-tick spam.

The council wording change is consistent with r15 only as working-list display. This journal is not the protected council approval register; no merger input or approval authority is conferred by its board rows. No source clearance is given to this head. Account qualification and the six continuation outcomes remain active; this review identifies the same durable side-effect gap those outcomes must prevent.
