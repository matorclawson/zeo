---
sow: zeroemployee
project: zeo-site
rev: db
n: 106
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: da
requested_by: "Operator standard publication platform priority"
status: SHIPPED
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-records-20261016
work_repo: matorclawson/zeo-site
work_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-extraction-20261016
branch: zeroemployee/og-quality-extraction-20261016
last_host: Mac-mini.local
last_head_sow_repo: 132f061dc
last_head_work_repo: 1d4dc4a86ae35980815036fe2772094e07c4a660
issue_first: true
restaufwand: 0
next_three_acts:
  - "Send exact proposed source and evidence to the two source owners for bounded adapter-policy review."
  - "Route new records directly to Council for exact review before any Ledger carry; keep prior33d8 reviewed branch frozen."
  - "Continue independent platform backlog; official integration repository/release and installed-consumer acceptance remain separate."
ledger:
  - claim: reusable-og-artifact-integrity-source-proposal-delivered
    state: SHIPPED
    commit: 1d4dc4a86ae35980815036fe2772094e07c4a660
    check: "18 behavior tests PASS; 12 actual images fully decoded; 18 native negative controls rejected; original make verify PASS with23 homepage controls. Source pushed to own fork, clean."
---

# SOW106 SOW105 bounded extraction complete

SOW105 definition of done achieved as a private source proposal, not the entire platform. Pure audit with caller-owned origins, format, decoded dimensions, byte budget and optional pixel uniqueness; missing/extra/duplicate inventory, expected byte integrity and failed-decode checks. No I/O or policy defaults in the pure API. Trusted adapter responsibility is documented. New gates are additive to existing make verify, including syntax checking of the native qualification script.

Read-only harness records exact ProfRod f055393a0eb903fbbffb4d696fcced53d1b7ea9a and Rasa2a40fab7a9ece0f3318b38e793c3e8fd3311b2b8. Six actual committed image paths/site match their expected hashes and fully decode through existing installed Sharp; all1200x630 WebP. ProfRod expectations are Git-blob SHA256, not renderer freshness. Rasa expectations come from committed manifest webpHash; inputHash is not recomputed. Per site nine native failure controls: missing/extra, foreign origin, one-byte budget, duplicate observation, changed real byte, truncated real image, decoded wrong dimensions and decoded wrong format. Synthetic controls stay in memory; original site content and assets unchanged. Qualification sample permits aliases and uses explicit1MiB budget; no owner production policy implied.

Source 1d4dc4a86ae35980815036fe2772094e07c4a660 is committed and pushed to matorclawson/zeo-site branch zeroemployee/og-quality-extraction-20261016, clean. This branch starts from existing private preparation98f82459; no mixed gold PR opened. No canonical package/repository creation, dependency installation, Astro integration, release, installed consumer, provider action or broadcast change. Source owner freshness, catalog uniqueness, compiled HTML, endpoint and full-site gates remain mandatory. Reviewed records branch remains33d8ff1a unchanged. New records/evidence on separate branch for exact Council review and later Ledger carry only.

Evidence: projects/zeo-site/evidence/zeroemployee/og-quality-extraction-20261016-v1, local SHA256SUMS checked; result.json, actual qualification.json decoder versions/heads/observations and original make-verify.log. No unclaimed full-site results. Remaining framework work belongs to later SOWs; this completed slice has zero remaining units.
