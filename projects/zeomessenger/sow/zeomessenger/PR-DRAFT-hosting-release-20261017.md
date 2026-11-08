# PR DRAFT (not opened): hosting release branch `zeomessenger/hosting-release-20261017`

sow: ZEO-RT-SOW-707

Status: DRAFT. Opened only when the Architect sequences it (open ready PRs on gold: #44, #45; the registry PR lands first). Head `af30df2` on `matorclawson/zeomessenger`, base gold `main` `df6bc764`, 46 commits (5 merges), 45 files (+3639/-55). Fork to gold; never pushed to gold.

## What it is

The Messenger half of ZEO-RT-SOW-707 / ZEOMESSENGER-SOW-26 (move the Messenger to `zeo-internal-production-01`, every merge deploys itself, no manual deploys). Everything an operator step needs, in one gated branch. The operator-step scripts themselves are in the records packets (`hosting-packet-*-v0.x`), not here.

| Area | Files | What |
|---|---|---|
| Linux release and CLI portability | `deploy/linux-release.sh`, `bin/zmsg` | deterministic linux/arm64 release; the CLI the server runs works with GNU tools |
| Server identity | `cmd/zmsgd/*`, `bin/zmsg-remote` | systemd-held socket, TLS 1.3 with a key generated on the server, the client pins that key (no retry by address) |
| Store manifest and relay conformance | `bin/zmsg-manifest`, `tests/relay-conformance-v1/v2.sh` | a read-only manifest and file-for-file check for the store move; a deterministic transcript of the writer behaviour |
| CD | `deploy/cd/*` | root actuator (server-side `ssh-keygen -Y verify`), forced-command gate, signer (one signing at a time, synced counter, stdout mode), the unattended runner (fetch, build, sign, push as four users) |
| Backup | `deploy/backup/*` | nightly age-encrypted snapshot, read-only pull gate, pull client, restore test, and the ENG-UK vault receiver and weekly sender |
| Alarm | `bin/zmsg-watch`, `bin/zmsg-alert` | independent per-host alarm (health, runner, backup, vault); the alert program writes a local file that never fails |
| matormini as a client | `bin/zmsg`, `bin/zmsg-remote`, `cmd/zmsgd/main.go` | `~/.config/zeo/messenger.mode` = `remote` hands the mail verbs to `zmsg-remote` (pin required, exit 6 otherwise); the server API takes an optional `json` flag (additive, strict decoding unchanged; zeo-rt: no objection) |
| Registry (bundled; lands first as its own PR) | `deploy/seats.json`, maps | ten Codex seats and the rehearsal identity `zmsg-rehearsal` |
| Hermetic baseline | `tests/hermetic-v1.sh` | counts receipts asserted by fixture seat names, floor 7145 disclosed |
| Tests | `tests/*` | 16 new or changed suites; `make verify` = 38 suites, hermetic 108/0 |

## Verification

`make verify` at `af30df2`: all gates passed, 38 suites, `hermetic-v1: 108 passed, 0 failed` (evidence log `/Volumes/ZeoWork/zeomessenger/evidence-hosting-verify4.log`, first line `head: af30df26b2253b21dc8bbf23585b1000074a3e77`). Council: verdict `zc-zmsg-v08-e538-v1`, the branch ADEQUATE as code; its PR-readiness conditions: (a) the other open ready PRs, (b) the Makefile is a sensitive path and the bundled registry commits.

## Sensitive paths and risk

- `Makefile` (suites list only). `bin/zmsg` gains an early branch for remote mode and `--json` handling; with no mode file its behaviour is unchanged (the existing suites run unmodified).
- Nothing here installs anything: releases still go through `make stage` then `zmsg upgrade --install`. The server API change is additive and optional.
- Rollback: revert the merge; delete `~/.config/zeo/messenger.mode` to leave remote mode.

## Not in this PR

The registry's four live ops seats (separate registry PR), the doctor report and the staged register (`register-report-20261017`), the stage fix (`stage-gold-ref-20261017`).
