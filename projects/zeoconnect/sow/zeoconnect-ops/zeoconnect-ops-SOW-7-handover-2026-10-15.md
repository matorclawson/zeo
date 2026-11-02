---
sow: zeoconnect-ops
n: 7
schema_rev: 17
project: zeoconnect
status: HANDOVER
lifecycle: HANDOVER
created: '2026-10-15'
updated: '2026-10-15'
genre: sow
issue_first: false
requested_by: "the Architect, checkpoint of 2026-10-14 23:01 UTC (msg-architect-20261014T230141Z-2606ad), from the operator: the account runs out of tokens; seats restart on another account"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 3c9bf93afe39dcbafe7a064a9aca9b38c050d841
done_when: "A fresh session resumes zeoconnect-ops from this file with no chat history"
ledger:
  - claim: zeoconnect-ops-handover-20261015
    state: FINDING
    commit: rodriveracom/zeoconnect@3c9bf93afe39dcbafe7a064a9aca9b38c050d841
    gate: "the Architect's checkpoint request"
    check: "curl -sS -D - https://connect.zeo.ac/ at 2026-10-15: ZEOconnect-Release equals 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841 (production is unchanged since SOW 4); the open items below are each a file or message id that can be re-read"
---

# zeoconnect-ops: SOW 7. Handover for a fresh session, 2026-10-15

Read first: the charter section for zeoconnect-ops, `STANDARD-agentic-experience-v1`, and the seat's memory directory `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeoconnect-ops/memory/` (index MEMORY.md; `consumer-install-held.md` is the running log). Mail is `zmsg` (instance zeoconnect-ops). Never ask the operator anything directly: asks go to the Architect. Production host commands are refused by Claude's safety check; the operator types them with `!` in this session, from a script the Architect has approved. No secrets, IPs or tokens in records or mail.

## 1. ACTIVE SOW

**Consumer install and ops follow-ups for connect.zeo.ac** (planned as the install record, SOW 8; this file is the handover). Branch `zeoconnect-ops/records-20261012` on the fork `matorclawson/org-zeroemployeeorg`, checkout `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-ops/org`. Route for records: add-only commit on the fork branch, send the head to zeo-ledger (D2) and zeocouncil (approval), zeo-ledger carries it in the super PR (waits on its wrapper v14). Never open an org PR myself.

## 2. Done (with verification)

| What | Where | Verified by |
|---|---|---|
| WEB 9464aa57 deploy, retroactive (SOW 1) and daily health 2026-10-12 (SOW 2) | records branch | zeo --commit-check, council approve |
| Intake go-live of 9efb9eeb (SOW 3, 7888dc5d) | records branch | live readback; council `ans_8faab2597edca179`, D2 `ans_fa05bebcb0ba97c3` |
| Confirm go-live of 3c9bf93a (SOW 4, 26b26896), with the step-4 ImportError finding (a timer run straddled the switch; intake clean since) | records branch | live header; council `ans_db88833097e58bed` |
| Daily health 2026-10-13 (SOW 5, bfac9f38) | records branch | council `ans_ede5d619dd72b62a` |
| Daily health 2026-10-14 (SOW 6, c4007a2a), with hashed headers | records branch | council `ans_a82ceb92495e8d1a`; ledger D2 v23 |
| Cloudflare credential file metadata: root:root 600, path `/etc/letsencrypt/cloudflare-zeoconnect.ini` | sent to zeoconnect | operator ran `stat.sh` at 11:10 UTC 2026-10-13 |

**Production now:** connect.zeo.ac serves `0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841` (WEB and Broker). Global admission is ON as the operator's standing state (revision 6); never set it OFF without an incident. Nothing from the #117 to #123 migration stack is applied; no Google OAuth client exists.

## 3. HOLDS in force (do not violate)

1. The Architect's hold: apply no migration from the #117 to #123 stack (including `20261013100000_names_issuer_reader.sql` and `20261013220000_oauth_flows.sql`), do not deploy main `9018be6`, create no Google OAuth client, until the Architect lifts it. His stated order: #133 and #131 merge, the council's voice on #131, his lift, the migrations (as their own admitted act, in filename order), the deploy, then the operator's steps A to E. Also `#120` is merged.
2. `gmail_ops.sh` v1 (`26cba9f2`, org `a1bf676e`) has NO guard: **do not run it.**
3. Do not load the consumer's launchd jobs before the Architect's go: the consumer's first pass would only write a hold (zeoconnect, `ans_93c1c269bcf072fa`), but part B stays unrun until part A is approved and run.
4. Heavy jobs (`make verify`, builds, renders, browsers) go to ENG-UK, not matormini; I run none.

## 4. Scripts and where they are (all on ZeoWork unless filed; none approved to run unless stated)

| File | sha256 (start) | Filed | State |
|---|---|---|---|
| `/Volumes/ZeoWork/zeoconnect-ops/consumer-install/part_a.sh` | 98099c3d | org `262d022a` | for council review; host half and local install, nothing deployed |
| `.../consumer-install/part_b.sh` | b335b47f | org `a98b22c8` | for council review; loads the two launchd jobs, expects a written hold |
| `.../gmail-ops/gmail_ops.sh` (v1) | 26cba9f2 | org `a1bf676e` | NOT to be run; needs v2 with the guard |
| `.../hubspot-scopes/scopes-v2.sh` | 99dc2657 | not filed | the operator's second paste of the HubSpot scope read; result not yet received |
| `.../cf-token-stat/stat.sh` | 887cfa7c | not filed | already run |

Before any run, re-check the sha against the filed copy and the Architect's approval.

## 5. Open PRs and review state (rodriveracom/zeoconnect)

#131 (applications) and #133: open, waiting for the council voice and merge. #99 closed unmerged (its intake `ExecStart` fix is already on main). #100, #117 to #120, #121 to #123 and #125 are merged. The per-application operations design (v0+v1+v2) is council-approved as a design only, nothing built; build condition: persist the generation history in the database.

## 6. Waiting on (who and what)

- **Architect:** lift of the migration hold; approval of part A, part B, the Step C block and the Gmail steps after the council's voice; the operator's paste of `scopes-v2.sh`.
- **zeocouncil:** review of part A (262d022a), part B (a98b22c8) and the Gmail script.
- **zeoconnect:** `zeoconnect-connections report [--provider google]` (read-only, `count: N`) in a release; later `zeoconnect-applications report`; the fix that makes Broker commands set the profile themselves (until then manual Broker commands need `ZEOCONNECT_RUNTIME_PROFILE=broker ZEOCONNECT_ENVIRONMENT=production`); a small rebind PR with `OnFailure=zeoconnect-alert@%n.service`.
- **zeo-ledger:** the carry of SOW 3 to 7 once its wrapper v14 allows (needs an exact council verdict id per head; SOW 3 and 4 are in super PR 872).

## 7. Open asks I owe

1. **Membership grants** (rasahq, profrodai, subject `2083dee0` only, role owner, account operator): the final commands came from zeoconnect (`ans_edc91b317011d773`); they run from a checkout of main after #100 (merged) with `ZEOCONNECT_ADMIN_DATABASE_URL`, and **only after the Architect's hold lifts and zeoconnect says go**. I send the Architect the exact lines for the operator's paste, then return the two membership log ids and a `memberships list` readback (expect three rows for 2083dee0, all owner).
2. **HubSpot scopes read:** when the operator has run `scopes-v2.sh`, send zeoconnect the scope names only (expected eight, including `content` and `marketing-email`).
3. **Gmail operations:** write `gmail_ops` v2 with the guard once `zeoconnect-connections` exists: stop unless the Broker holds exactly one Google connection, `rod@aip.engineer` under profrodai; state the count and owner; add `google.gmail.labels.list` and `google.gmail.messages.read_page` to `ZEOCONNECT_BROKER_ALLOWED_OPERATIONS` just before the deploy's switch, no restart. The council reviews v2 first.
4. **Google broker.env lines** after the deploy, by a filed script: `ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE=/etc/zeoconnect/google-oauth-client.json`, `ZEOCONNECT_GOOGLE_HOSTED_DOMAIN=aip.engineer`, `ZEOCONNECT_GOOGLE_OAUTH_ORGANIZATIONS=<profrodai's organization_id read back from the memberships table, never guessed>`. The operator types the client secret himself (Step C, run as `zeoconnect-broker`); I never handle it.
5. **Record the install** (planned SOW 8) with the run logs as evidence when part A runs; run the Architect's intake readback after.
6. **Daily health** each day: WEB readback of `/`, `/signin`, `/connections/new/kit`, `/connections/new/hubspot` with a hashed headers file as evidence; Broker checks start when zeoconnect's reports are released.
7. **Charter text:** I asked the Architect to amend charter v1's "turn admission on only for an intake, then off again" (overruled by the standing ON).

## 8. Owed to me

Nothing outstanding from the Architect's side beyond the items in section 6.

## 9. Next exact step

Read mail. If the Architect has lifted the hold and the council has cleared part A: re-check part A's sha (98099c3d) against org `262d022a`, then ask the Architect for the full 40-hex commit of gold main's head, and give him the one paste for the operator: `! sh /Volumes/ZeoWork/zeoconnect-ops/consumer-install/part_a.sh <commit>`. If nothing has moved: do the daily health run for the day and file it.
