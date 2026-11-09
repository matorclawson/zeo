---
sow: zeoconnect-ui
project: zeoconnect
n: 1
rev: a
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: FINDING
lifecycle: RECON
requested_by: 'operator directive 2026-10-17, read CHARTER-zeoconnect-ui-v1.md and begin ZEOCONNECT-UI-SOW-1 step 1'
incarnation: 5e9fe564
supersedes: null
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/ux-audit-20261017
records_branch: records/zeoconnect-ui
last_host: Mac-mini.local
last_head_sow_repo: 6f478cef797ae818f02a71d7e8a08a625cfdcad1
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
restaufwand: 2
next_three_acts:
  - 'zmsg Architect the completed audit record and exact records head'
  - 'zmsg Ledger the head for D2 and council records review; wait for records lane admission'
  - 'Prepare step 2 design SOW against merged main and maintainer pending branches; propose before product code'
ledger:
  - claim: merged-main-local-owner-ux-audit
    state: FINDING
    commit: 6f478cef797ae818f02a71d7e8a08a625cfdcad1
    gate: 'read-only local UX audit, no product submission'
    check: 'python3 projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/check_evidence.py; 87 captures, exact preview, 228 focused tests; screenshots reviewed for the reported findings'
---

# zeoconnect-ui: SOW 1, step 1 local UX audit

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** FINDING  
**Execution:** AGENT · **Active charter:** ZEOCONNECT-UI-SOW-1, CHARTER-zeoconnect-ui-v1.md, read in full.

Fetched upstream before work, then branched from upstream/main at `31499d357047ae07a46fafdbe8c3ffd224ef4b2c`. Mail identity confirmed as zeoconnect-ui. This seat is the UI stream, not the Architect. Product source remains unchanged; no production access, deployment, migration or product push/PR.

The [audit report](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/AUDIT-v1.md) contains 13 findings, reproductions, source locations, working flows and pending-owner-work attribution. The [screenshot index](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/SCREENSHOTS.md) links 87 screenshots from the actual local WEB app. SQLite, synthetic identities and MockTransport replace remote dependencies. Google and key-intake asynchronous outcomes are explicitly injected. No provider acceptance, custody, PostgreSQL RLS or live dispatch claim is made. Early harness corrections and the one failed synthetic DNS navigation are disclosed in the audit's method section.

Verified: 205 existing focused browser-flow tests plus 23 setup-page tests pass; rendered approval preview matches the supplied text including whitespace; approve/refuse and connection disconnection complete locally; no JavaScript errors or horizontal overflow occur in the captured desktop and 390-pixel phone views. Every non-banking catalogue setup page was visited. The packet checker passes; SHA256SUMS covers 185 evidence files. Largest screenshot is below 153 KB; every evidence file is below Ledger's 1 MB limit. The product's full make verify gate was not run because no product code is changed or pushed.

The audit's immediate findings include stale application choices after changing organisation during pairing, absent organisation context on the account landing page and task states, member connection/application dead ends, an absent approval queue and ambiguous decision-revisit states. HubSpot/Kit key creation still takes the person to provider consoles. Several other missing charter flows are already queued by the maintainer: organisation creation, members, invocation records, and operation choices/reauth (#150). The audit does not duplicate those branches or claim to review their unmerged behaviour.

Coordination references: maintainer `ans_fbd79ef04207a441`, UI reply `ans_5ba36e98dc1b7ea2`; integrations `ans_83412d3d4bf7ae8b` and `msg-zeoconnect-integrations-integrations-sow1-ui-audit-ack-20261017`. An audit-progress message was sent to architect as `msg-zeoconnect-ui-zeoconnect-ui-audit-progress-20261017`.

Records publication follows Ledger's `ans_f9538f1154eac180`: commit on records/zeoconnect-ui, exact head for D2, council records verdict, then Ledger's one records super PR. Ledger says its zeoconnect-ui lane awaits Architect approval. This holds records integration only; the audit is complete and reviewable locally. No direct push to gold is made. The records branch is in the shared org Git repository, so Ledger can inspect the exact local head.

Next is step (2), a design SOW to council through the Architect/Ledger, followed by small implementation slices under maintainer sequencing. The remaining-work integer counts those two charter phases, not two code tasks. Before implementation, fetch again, reconcile the maintainer's queued flows, submit the required proposal and obtain the council/owner decisions for identity, credentials and organisation boundaries. Do not modify browser.py or base.html while their shared sequencing is unresolved.

All decisions/ruling-requests this session are filed in the SOW chain: yes. This is a finding record, not a claim that the complete UI charter has shipped.
