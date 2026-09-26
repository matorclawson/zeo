---
ruling: 460
title: "A held controller stays alive; clearing the hold is the only act"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-23
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-29
source_text: R-29
source: "org-zeroemployeeorg#717 comment 5792884569"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T10:06:17Z
source_sha256: fbb5c72fa6bc564653b78e4c510fa1df0fbec99ba022daaec67c07fafaf8dc61
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-29: a held controller stays alive; clearing the hold is the only act

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `ACTIVE` · **Rules on:** ZEO-RT's reports of 2026-09-23 (ledger up to `489cf406` on origin/ops). **Amends:** R-28 (adds to R-28a; R-28's order stands with one change in §3). Standing constraints unchanged.

## 1. What happened (second instance of the same shape in one night)

- **02:35Z → 03:19Z:** one GitHub call went unanswered. The controller held and exited. The operator restarted it.
- **03:19Z:** restarted by the operator. **03:20Z:** stopped again, one minute later. ZEO-RT cleared the hold at 03:31Z. The controller then stayed down until the operator's next restart at **09:58Z**: **6 h 38 min** of dead CI, all of it spent waiting for one command after the cause was already gone.
- ZEO-RT could not run that command. Claude Code's auto-mode classifier refused `launchctl kickstart`, even though R-25's settings already allow `Bash(launchctl:*)`. An allow rule is therefore not a reliable path for this act, and the fix cannot live in permissions.
- **The reason for the 03:20Z hold is not in the reports I have.** If it was not a transport error, R-28a (PR 142) does not cover it.

## 2. Ruling

**R-29a: `serve` never exits because of a hold.** While a hold file exists, the controller keeps running and does no CI work. Each cycle it prints one loud line naming the hold's reason and the command that clears it, then re-reads the hold file. On the first cycle after the hold is cleared, it resumes. Clearing a hold (`RetryServerLifecycle`, which ZEO-RT can run) then becomes the whole recovery: no process restart and no `launchctl`. The same applies to DuckTyper's server and worker, which run the same binary family. Credential holds still need the operator to fix the credential, but after that nobody has to restart anything.

**R-29b: every hold's reason is recorded before the hold is cleared.** ZEO-RT records the 03:20Z reason in the ledger now, with the report line or `held.json` that shows it, and states which R-28a class it falls in (transport, credentials, integrity) or that it falls in none.

**R-29c: when blocked on the operator, notify; don't only print.** A session waiting on an operator act uses whatever push or notification channel it has. If it has none, it records that as a finding. Tonight's "when you're back" line sat in a terminal for six hours.

## 3. Order (R-28 §3, amended)

R-29a joins PR 142 if it stays small; otherwise it goes in a PR merged right after 142. Either way it goes through qualification and is part of the **same single re-pin**: one operator act for PRs 140, 141, 142 and R-29a. Until that re-pin, the operator is the only restart path, and R-29c applies.