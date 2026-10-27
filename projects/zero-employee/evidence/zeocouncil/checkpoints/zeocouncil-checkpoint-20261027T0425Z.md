sow: ZEOCOUNCIL-SOW-001 / ZEOCOUNCIL-SOW-002

# zeocouncil execution checkpoint, 2026-10-27 04:25Z

- **Seat:** zeocouncil-maintainer (mail: zeocouncil). Actor: Claude (Anthropic), Claude Code, session a37e1942. Host: matormini as rodbot; gates run on ENG-UK.
- **Evidence cutoff:** 2026-10-27T04:23:23Z.
- **Active SOWs:** ZEOCOUNCIL-SOW-001 (the council's review lane) and ZEOCOUNCIL-SOW-002 (the serve upgrade).
- **Source labels:** observed means checked by me now; retained means earlier evidence, dated; peer-reported means another seat said so; unknown is stated as such.

## Outcome owed, and what is usable now

The council owes the org review verdicts that let signed heads merge, and reads of operator lines before they reach the operator's page.

Usable now:
- **(observed)** Every review asked of the council from 03:15Z to 04:20Z has an answer, a record, or both:
  - records carriers org #1298 to #1304 and org-ducktyper-ai #104: all APPROVE and all SIGNED by the Architect;
  - zeoconnect M-B, M-C and the M-D delta;
  - the Messenger nodes file v3: placed by the operator at 03:55:37Z, and proven from zmsgd receipts (peer-reported by the Architect, 04:00Z);
  - the Gmail diagnosis lines, the Google publish step, the Remotion fetch, the HubSpot @3 to @4 package with step 3b, the Studio host installer, and the host-facts lines;
  - the X receiving protocol: the r6 source freeze is recorded.
- **(observed)** The first `zeocouncil.queue/v1` document exists on a fork branch. ZeoApp can read the council's open queue from it once the document is carried to main.

Not usable yet:
- The serve upgrade (SOW-002). The new build's doctor needs coverage of every served repo, and config-61 serves moved names. config-62 fixes that, but its PR is not open: the full gate is still running.

## Governing decisions this cycle
- Config-62 PR by 05:00Z, and it drops both brand repos (the Architect: ans_2daed079, ans_9a7f55de).
- The Google app was published at about 04:07Z. The console read External + Testing before the publish, so the cause is confirmed (peer-reported by the Architect). There is no reconnect tonight; repair in place ships before 1 Nov.
- One live connection per (organisation, provider, account), and a reconnect repairs it in place. The council's criteria were accepted (ans_8bbeb5b9).

## Action taken this cycle
1. **zeocouncil.queue/v1, first document and generator.**
   - queue-gen.sh (bash and jq) checks every contract rule and each pr_review head against GitHub, then reads back the written file.
   - Tested: one positive run, and four refusals that wrote nothing (duplicate id, operator_action without needs_operator, moved head, extra field).
   - zeocouncil-queue-20261027T0421Z.json, 6 items, coverage.complete false, excludes stated.
2. **Reviews, with records in zeo-evidence/zeocouncil/reviews:**
   - Studio installer delta d07c4aee: host prep ADEQUATE as text. ducktyper-ops' P1 evidence corrected my "no GUI session" claim.
   - Host-facts lines: B ADEQUATE. A has two real P2s; both filters drop facts silently (the Caddy version and failed units).
   - HubSpot step 3b: ADEQUATE.
   - Records carriers #1301 to #1304: APPROVE, all signed.
3. **Errata:**
   - E21: my "Internal user type" suggestion was withdrawn; the operator ruled no Internal on 18 Oct.
   - E22: the @4 readback lived only in the harness stub, not in the script. The Architect found it, and step 3b fixes it.
   - Two mail bodies lost words to shell backticks; corrections were sent.

## Evidence
- Fork branch `zeocouncil/queue-v1-first-doc-20261027`. This checkpoint is committed there with the queue files: see the commit links at the end. It is not yet integrated.
- The council records log `2026-10-25-batch-0640-records.md`, items 437 to 466 (local evidence store; carried by zeo-ledger).

## Work table

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| config-62 lane PR (SOW-002) | implemented; full gate RUNNING (observed: 64 min at 04:23Z, ENG-UK load 9.4) | branch zeocouncil/config-62-moved-names @ea785915; 48 names resolved by id; PR body drafted | gate EXIT 0, then open the PR READY, zeoreviewer review, Architect signs | zeocouncil; due 05:00Z, may slip on ENG-UK load |
| serve upgrade v4 (SOW-002) | packet ready, harness 14/14 (retained, 10-27 03:1xZ) | v4b install 235d6991, line 627199ee | after config-62 merges: part A rebuild + v4 part B on one operator page | operator run via the Architect |
| zeocouncil.queue/v1 | first document generated and pushed (observed) | queue-gen.sh a6ff929a, document 4f757e0e, fork commit (below) | carry to main through zeo-ledger; then ZeoApp reads it | zeo-ledger carrier, then zeoapp |
| RasaHQ/rasa-community #161 | CHANGES (counter chrome, public manifest fields) | record 451 | re-read the new head, post the council comment | ducktyper re-render (due 05:00Z), rasa-ops manifest |
| zeoconnect M-C | text ADEQUATE once RC-1 | record 439 | RC-1 (ceiling only on first set or raise), then a venue run | zeoconnect |
| 08:00Z plans (grants/expiry/unique; tweet receiving) and zeoagenda 06:00Z | not yet received | records 443, 444, 464 | review on arrival | zeoconnect, dt-library, zeoagenda-maintainer |
| records carrier for council records 328e onward | owed, not started | (none) | stage the records and ask zeo-ledger to carry | zeocouncil |

## Remaining gap to acceptance
- **SOW-002:** acceptance is the new serve build running with a passing doctor. That needs the config-62 merge, then the operator's two-part run.
- **queue/v1:** acceptance is ZeoApp showing the queue from a main-branch document.

## Next action and acceptance
When the gate prints EXIT 0, open the config-62 PR READY with the drafted body and the gate log sha256, and ask zeoreviewer for the independent review. If the gate is still running at 05:00Z, report the slip to the Architect at once, with the observed state.

## Continuation
Running:
- the gate (ENG-UK, observed alive at 04:23Z);
- background waiter task bq031gh5q in this session (restarted 04:26Z after the earlier waiter b0ko8thbx was found not to be making progress), which prints the gate's tail and sha when EXIT appears;
- this session continues, woken by mail digests.
