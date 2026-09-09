---
sow: tmux-seat-identity-runtime
n: 9
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 to provide one downloadable Markdown review
  file in issue 602
---

# Single downloadable review file

Created 2026-09-07. Continues SOW-08. Full restoration remains HELD.

The Operator cannot manually forward the multipart issue packet. A single flat
Markdown export now contains the current issue body and all 20 comments verbatim,
including the two external design reviews and every implementation/evidence part.
The export is 594205 bytes and 13870 lines. SHA-256:
ac9b1322e6828e58ac1092f0ecfd34a2d6e9a992185dbf4342b48406f7065ba6.

File: projects/zero-employee/review-packets/issue-602-aae7fb0-v1/zeo-runtime-issue-602-complete-review-v1.md.
Its sibling single-file-export-verification-v1.json records inclusion verification.
All 15 previously published packet comments still match their recorded hashes;
the exported issue body and every current comment are included without elision.
The introduction explains historical ordering and that all required source and
evidence are contained in the one file.

Publish the file on this principal branch and add an immutable GitHub download
link to issue 602. This uses a repository-hosted Markdown file linked from the
comment; the available GitHub CLI has no issue-file attachment upload operation.
The Operator can download it with existing repository access and forward the file
to reviewers who do not have that access. No public mirror or release is required.

No runtime code or acceptance claim changed. Resume the implementation review and
remaining restoration work recorded in SOW-06 through SOW-08 after this packaging
request. The original multipart packet remains available as the audit record.
