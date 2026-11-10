---
sow: zeoconnect-integrations
project: zeoconnect
rev: ac
n: 29
schema_rev: 17
created: 2026-10-19
updated: 2026-10-19
supersedes: ab
requested_by: Operator recovery and merged Gmail source handoff
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/hubspot-recovery-fixtures
branch: zeoconnect-integrations/hubspot-recovery-fixtures-20261018
last_host: Mac-mini.local
last_head_sow_repo: 3109975440cb6b4c1fc4f60e55d470bce90b9b89
last_head_work_repo: 7559ecbdc6501ac0418dddc63579d37df1456ac2
issue_first: true
restaufwand: 4
standdown_cause: GATE-CLOSED
standdown_ground: HubSpot qualified on merged Gmail main, awaiting explicit Architect PR slot; required contract1.4.2 absent in this merged-source snapshot and owner sequencing requested.
next_three_acts:
  - Obtain explicit Architect HubSpot slot now167 merged, then open concrete tests-only PR and add numbered changelog.
  - Requalify final committed PR head and send Council actual PR evidence, without treating owner acceptance as Council approval.
  - Resolve verified merged-source contract1.4.2 gap through owner/Architect and obtain caller inventory/adoption/B3 proof before rollout.
ledger:
  - claim: gmail-source-merged-hubspot-current-main-qualified
    state: HELD
    commit: 7559ecbdc6501ac0418dddc63579d37df1456ac2
    check: "HubSpot7559ecb exact-head make verify exit0:2546passed546venue-skips91.50percent coverage;format/lint,mypy294files,Go vet/race,deploy self-test pass. Two-file patch byte-identical to owner-accepted source,main1200a4f remote matches,fork push/readback7559ecb verified after gate;source clean,original package restored."
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: Gmail merged; HubSpot next source preparation

Parent programme ACTIVE. Repeated recovery continued at safe checkpoint.
Two unread messages reconciled; all three trees clean at entry. No source
finding or unrelated change. Fresh fetch found PR167 merged, so tests-only
HubSpot preparation proceeds rather than an unchanged waiting report.
Structured Architect status integrations-hubspot-after167-slot-executing sent
before merge action; explicit next source-slot decision requested.

## Source acceptance and merge evidence

GitHub readback: [PR167](https://github.com/rodriveracom/zeoconnect/pull/167)
MERGED at1200a4f2945f1c91548cbf60171b4f42a3338a8f,18Oct2026 23:28:56Z,
qualified PR head73246a44. Main merge is source evidence only, not deployment,
service health, ingestion-job success or caller adoption. This seat did not merge.

Owner msg-zeoconnect-20261018T231928Z-f26b1d independently ran git patch-id
against bd53541: Gmail4a5bce455130 and HubSpot9cd4f1908890 equal earlier
qualified/accepted patches, exact six and two files respectively, no extra path.
Owner says its check is not Council new-head verdict. Ledger ans_ede5c7518fdb265c
confirms updated references routed once,msg-zeo-ledger-zl-route-four-2320; no new
round. No acknowledgment loops for these information/route messages.

## HubSpot preparation on merged source

Clean merge7559ecbdc6501ac0418dddc63579d37df1456ac2 from44e1ca3 incorporates
main1200a4f with Gmail source and tests; standalone
sow: ZEOCONNECT-INTEGRATIONS-SOW-1. HubSpot two-test-file PR patch is BYTE
IDENTICAL to accepted e077a15 and qualified44e1ca3 patch. No test/runtime edit,
no rebase, no owner-area contributed change. Original Gmail checkout73246a4
preserved as merged historical head; no attempt to revive its closed PR.

HubSpot7559ecb exact-head make verify exit0:2546passed546venue-skips91.50percent coverage;format/lint,mypy294files,Go vet/race,deploy self-test pass. Two-file patch byte-identical to owner-accepted source,main1200a4f remote matches,fork push/readback7559ecb verified after gate;source clean,original package restored.

Earlier HubSpot mutation evidence remains at e077a15 (two HubSpot-specific
assertion kills), not relabelled as rerun here. Current full suite runs the
combined merged Gmail and HubSpot fixtures; no provider/production request.
Python remote TCP/DNS denied,loopback/Unix allowed,UV_OFFLINE1,no .env/.env.deploy,
locked ZeoWork dependency environment; original Gmail package restored afterward.
Not OS-wide isolation. No live provider/expiry/venue proof, grant/control change.

Metadata correction: SOW28 summarized the Gmail mypy file count as292; its
archived authoritative log says293. The gate/test/coverage results are unchanged.
Current combined HubSpot gate checks294 files, as its log states.

## Actual contract source gap, not a rollout inference

At main1200a4f, contract/broker-contract-v1.md still declares version1.4.1.
Full document scan finds no1.4.2,no gmail_retry_after_long,no
gmail_continuation_invalid. Contract tree contains no companion1.4.2 file.
Source hash/version/pattern results and file list archived with header. This
independently confirms the required1.4.2 registry is absent in this source
snapshot; it is not a production inspection.

Council binding condition was1.4.2 with/before167. Last owner-reported593c09c9
remained local/unopened; no final contract reference or later amendment received.
Asked Architect and owner in integrations-167-merged-contract-gap-1200a4f to
supply current ruling/final contract sequence before typed-Gmail rollout.
No source/contract/production repair performed by this seat, no authority
invented. HubSpot tests qualification is independent and continues.

## Concrete next PR and explicit slot

No open integrations PR after167 merge. Already owner-accepted next scope is
test_draft_recovery.py plus test_hubspot_draft_recovery.py, actual-number changelog
after opening. Draft PR title/body and changelog text prepared off-tree; no
guessed PR number, early second PR or Council waiver. Owner explicitly says
Architect assigns slot, so requested that concrete decision now167 has merged.
While awaiting it, all authorized source preparation/checks executed.

Once slot is assigned: open fork-to-gold PR, first line exact sow identifier,
add numbered fragment, commit with sow line, run whole gate at that final head
before pushing new commit, publish final evidence and request Council review
through ledger. Previous owner acceptance and queued bundle are not a verdict
on final PR/head. Existing queue after167 retained, not repeatedly summoned.

Evidence projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/hubspot-after167-7559ecb-v1/
contains source/tree/base/patch equivalence,verified reconciliation bundle,
head-labelled gate,owner patch check,ledger receipt,167 merge readback,contract
scan/header,results and SHA256SUMS. Raw logs preserve tool whitespace.
Selflint before records commit; fork push/readback only after exact-head gate.

Every-calling-grant inventory/adoption/compatibility and same-run visible
STOP/long-wait zeoapp route via Architect(B3/B7/A8) remain rollout conditions.
Existing manualrun policy unchanged; future policy/route decision still needed.
Corrected ops rule remains authoritative: establish actual ingestion-run state
with zeofetch before Broker merge/deploy; timeout investigation only,
Monday12Z decision only,silence not termination. No current run-end/success or
deployment-safety claim. All decisions/ruling requests this checkpoint filed: yes.
