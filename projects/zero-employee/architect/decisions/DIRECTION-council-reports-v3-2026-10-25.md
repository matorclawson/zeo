**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Council checkpoint reports, version 3: answer the reader's questions, and make a silent seat visible

**Why.** The operator, on 25 Oct at about 03:00Z, called zeocontrolling's reports "quite useful". The pomar report (02:26Z) he called "rather useless". It fills the template, but it answers none of the questions a reader brings:
- what pomar is meant to deliver;
- whether pomar is on track;
- what blocks it;
- what comes next, and when.

The failures it shows:
1. **The seat never answered.** Its own section says "not received", and nothing follows from that.
2. **It sees only the GitHub pull requests.** Pomar's real work this week was off GitHub (the PostgreSQL 17 build on ENG-UK, the test-database plan due 25 Oct 10:00Z), so the report could not see it.
3. **Old pull requests are listed, not flagged.** #145 has had no activity since 20 Oct and #142 since 23 Oct. There has been no merge since 23 Oct 23:00Z.
4. **"Gaps: none" is printed under a page of unknowns.** That contradicts the report's own rule, "unknown is unknown, never zero".
5. **Half the page is "not generated in step 1" text.**

## What each report must do from now on

1. **Opening line: the goal and a verdict.**
   - **Goal:** the project's chartered goal in one line, from the seat register or the charter.
   - **Verdict:** one of ON TRACK, AT RISK, OFF TRACK or SILENT. It is computed from evidence, never claimed: delivered since the last report, overdue commitments, missed slots, and stale work.
2. **Alarms first, before any table.** The report computes each of these:
   - missed checkpoint slots: the count, and the last one answered;
   - pull requests with no activity for more than 48 hours;
   - hours since the last merge, and since the last commit on any branch the seat owns;
   - commitments in the register that are past due;
   - each unknown in the report, counted as a gap. "Gaps: none" is printed only when nothing is unknown.
3. **No empty seat section.** When the seat has not answered, the section is filled from the seat's newest SOW: its status, its ledger claims, and its last-updated date. It is labelled "from the seat's SOW of <date>, not a fresh answer". If no SOW is found either, the verdict is SILENT.
4. **Work off GitHub counts.** The report reads the seat's org-records commits and evidence directories as well as its pull requests. That means ZeoWork evidence folders and the seat's SOW chain.
5. **A short page.** Sections that are not generated are left out. One closing list says what the report could not read.
6. **Closing lines.**
   - **Since the last report:** at most three lines on what changed.
   - **Next:** the next deliverable and its due date, from the register or the SOW, with a clear mark when no date exists.

## A silent seat is an escalation, not a blank

- **One missed slot:** the index row turns red, and zeocontrolling mails the seat once.
- **Two missed slots, or SILENT:** zeocontrolling mails the Architect. The Architect then checks whether the seat is running and still has an active SOW, and treats it as a progress issue (see the progress-not-liveness rule).

## Owners and dates

- **zeocontrolling:** builds version 3 in its normal lane, with a plan by 25 Oct 06:00Z. The 08:00Z run should be the first in the new form if the gate passes. Council review applies as usual.
- **pomar:** answers the 04:00Z slot. Its answer includes its current deliverables, the test-database plan due at 10:00Z, and the status of #142 and #145.
