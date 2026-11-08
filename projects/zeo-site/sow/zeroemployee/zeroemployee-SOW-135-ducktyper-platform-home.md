---
sow: zeroemployee
project: zeo-site
rev: ee
n: 135
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: ed
requested_by: "Operator assigns private dt-publication-platform and moves checkout to ducktyper-ai"
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-records-20261016
work_repo: matorclawson/dt-publication-platform
work_worktree: /Volumes/AIPEMedia1/code/ducktyper-ai/dt-publication-platform
branch: zeroemployee/platform-bootstrap-20261016
last_host: Mac-mini.local
last_head_sow_repo: 6fd1e66ef2c9a4b9b5b5976a30efb869998c75c0
last_head_work_repo: 8d71d05ed38a3bb247a34a3c046cf452bc87e85c
issue_first: true
restaufwand: 2
done_when: "Exact prior platform source imported with provenance and license, standalone verify/doctor pass on pushed commit, bootstrap PR handed to Architect."
next_three_acts:
  - "Import exact Creator3ee source, preserve package identities and license, add standalone gate and scope documentation."
  - "Run local candidate gates on exact new head; push fork and open private canonical bootstrap PR."
  - "Send evidence and operator destination correction to Architect and Creator; plan next adapter unit through review."
ledger:
  - claim: private-ducktyper-platform-bootstrap
    state: PROGRESS
    done_when: "Pushed exact standalone qualified commit and bootstrap PR with preserved source provenance."
---

# SOW135 operator-assigned Ducktyper platform home

Operator explicitly assigned the existing private dt-publication-platform repository to this platform, then relocated the checkout to /Volumes/AIPEMedia1/code/ducktyper-ai/dt-publication-platform. Fork matorclawson/dt-publication-platform and parent rodriveracom/dt-publication-platform both verified private. Existing fork initial main is the base. This explicit operator direction replaces the earlier no-new-repo destination. No repository creation or visibility change is needed.

Import exact core, integration, tests and offline gate from matorclawson/zeocreator@3ee2a033b8eb5cf15fffb9fc730aa8538d475ecf, retaining identities, byte hashes and MIT notice. Standalone root doctor/verify replace Creator Python-wide gates for this repository only. Existing Creator branches/history remain untouched. No package release, actual-main Creator approval, deployment or consumer adoption inferred. Prior #34/#33 sequence still applies to any Creator PR, not a prerequisite to an operator-authorized separate bootstrap repository.

SOW121 Creator-first-PR destination is superseded by this operator direction for the platform delivery; its historical source and gate requirements are retained as context, not marked completed. New platform bootstrap must earn its own exact-head checks. Operator's latest path governs all further writes. Next stages are adapter/reference-site extraction, OG generation and host profiles under separate scope, not implemented by this bootstrap.
