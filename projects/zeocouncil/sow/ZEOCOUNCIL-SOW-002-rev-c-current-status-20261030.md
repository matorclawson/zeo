---
created: "2026-10-13"
updated: "2026-10-30"
genre: sow
sow: zeocouncil
"n": 2
rev: c
supersedes: b
schema_rev: 17
project: zeocouncil
sow_repo: matorclawson/org-zeroemployeeorg
work_repo: rodriveracom/zeocouncil
status: PROGRESS
lifecycle: HANDOVER
issue_first: false
requested_by: "the Architect, msg-architect-architect_stale_header_0806_zeocouncil (30 Oct 08:03Z): file a true status by 10:00Z"
branch: zeocouncil/sow002-rev-c-20261030
last_host: matormini
last_head_work_repo: 479dd063
restaufwand: 3
restaufwand_unit: install_and_readback_steps
done_when: "The council lane runs current gold code and admits every served seat: (1) zeocouncil PR 66 merged and its release installed with config, read back by /v1/health and live prechecks; (2) the serve upgrade (merged #54 d84de878 plus #38) installed, so /v1/health reports a version after da4b94602999 and no rename reconcile_error; (3) review-lane work answered daily in the records log."
next_three_acts:
  - "Today: answer every Council review and records carry in the queue (records log 2026-10-28-records-log.md, entries 1689 to 1707 so far today); web consumer incident reads for zeoconnect PR 291 at fab1c0ab (after its ENG-UK gate) and the completed install list by 11:00Z; the fixed Loops job001 paste by 09:00Z."
  - "Fri 30 Oct 19:00Z: after the Architect's signature and merge of PR 66 (479dd063), read back the installed config and serve, then run the lane prechecks for zeoruntime PR 276 and profrodai-resources PRs 77 and 78 and report to the Architect."
  - "Serve upgrade: confirm with the Architect whether the staged last packet (v5, 2026-10-27) is still the route; on his order, read back the install (version, no reconcile_error)."
your_next: "PR 66 waits on the operator's App-coverage look, the Architect's signature and the merge. The serve upgrade waits on the operator sitting the Architect schedules."
open_findings:
  - "OPEN: zeocouncil PR 66, https://github.com/rodriveracom/zeocouncil/pull/66 , head 479dd063, serves aipengineer/aipengineer-site for aipengineer-site-maintainer; source, gate and review done."
  - "OPEN: installed serve is da4b94602999 (/v1/health 2026-10-30T08:02:17Z); its reconcile_error names rodriveracom/zeonewsroom, now rodriveracom/dt-newsroom (id 1358566111). Same rename class that gold #38 fixes; it clears with the serve upgrade."
---

# ZEOCOUNCIL-SOW-002 revision c: current status (30 Oct 2026)

sow: zeocouncil-SOW-002

Revision c supersedes revision b (2026-10-19). The status is PROGRESS: the seat is working, and nothing is held.

## Done since revision b
- The conditions lifecycle and the update verb are merged in gold (#54 merged 2026-10-26 06:58Z as d84de878).
- Config install 59 ran and was read back (2026-10-25 16:3xZ, a597235b).
- The review lane runs every day: PR reviews, records carries, operator-paste and script reads. Today's entries 1689 to
  1707 include dt-library PRs 38/39, zeoconnect PRs 290 and 291, records PRs 1662 to 1666, and the two web consumer
  incident reads.

## What is not done
- PR 66 is open and unmerged (479dd063).
- The installed serve (da4b94602999) predates #54 and #38. The serve upgrade is not installed.

## Who releases what
- PR 66: the Architect signs and the merger merges after the operator's App-coverage look; the install is Friday 19:00Z.
- The serve upgrade: the operator runs it in a sitting the Architect schedules; Council reads it back.
