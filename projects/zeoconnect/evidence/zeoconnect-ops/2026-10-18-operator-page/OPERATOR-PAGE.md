# Operator page, Gmail critical path (zeoconnect-ops, SOW-10). Draft for the Architect.

Rules for every line: ONE line, pasted as it is, no leading `!`, no pipe characters, each line only after the previous one ended with its `RESULT ... OK`. Nothing secret is ever typed or printed. Two machines: the **Mac mini** (user `rodbot`, Terminal on the Mac mini) and the **iMac** (his own user). `/Volumes/ZeoWork` is a local disk of the Mac mini only: iMac lines fetch their script from the Mac mini with `scp` and check its sha256 before running it.

## Setup, once, on the iMac
`K1_KEY` = the path of the K1 private key FILE on the iMac (K1 has no passphrase). He sets it with: `export K1_KEY=<path>` (the path is not secret; he knows where the file is). Every iMac line below that needs it says so.

## 1. Key swap, PART ONE ONLY (council ADEQUATE zc-zcops-keyswap-lines-6081-v1; lines `evidence/zeoconnect-ops/2026-10-17-key-swap/operator-lines-pipefree-v2.txt`)
| line | machine | needs |
|---|---|---|
| CENSUS BEFORE | iMac | `K1_KEY` |
| STEP 2 check, STEP 2 real (adds K1 to root; removes nothing: both keys work afterwards) | Mac mini, rodbot | nothing |
Per the Architect (04:25Z): STEP 3, STEP 4, CENSUS AFTER and the Hetzner key deletion are DEFERRED (steps 3 and 4 remove the old key; the unloaded consumer plist names it). Ops note: the consumer install below does NOT use the old key (consumer_load substitutes the consumer's own gated key and checks it), so steps 3 and 4 can run right after `RESULT CONSUMER-LOAD OK`, if the Architect wants.

## 2. WITHDRAWN (Architect ruling 2026-10-18, zeoconnect-seat-SOW-17): Gmail connect is a web button
No Google Cloud steps, no client file, no google_client_v2, no hosted-domain line. Retired from the page and from the records.

## 3. Migrations (Mac mini, rodbot): NO database password, NO psql: the Supabase CLI's own sign-in (the access token already in the Keychain)
Option B (Architect, 04:40Z). Lines in this order, each after the previous ended OK:
1. **Check the dedicated repo** (read-only, no variables; the shared zeoconnect checkouts are NOT touched): `REPO` is a dedicated clean clone on ZeoWork at the pinned commit, prepared by ops (clone, `git checkout --detach 5a5e661c`, `npm ci --ignore-scripts`: the supabase CLI 2.116.0, and the production link files copied into `supabase/.temp`). The line `repo_check_line.txt` reads back HEAD, a clean status, the linked project and the CLI. It needs only `supabase/migrations`, `supabase/.temp/project-ref` and `node_modules/.bin/supabase` in REPO; no python venv.
2. **Export REPO** in the same Terminal window (`repo_export_line.txt`): `export REPO=/Volumes/ZeoWork/zeoconnect-ops/repo-5a5e661c` (not secret). This is the ONLY variable.
3. **Batch migrations** `cb_batch_v7_line2.txt`. Before the push it records the newest completed Supabase recovery point (supabase backups list) and REFUSES unless it is younger than 24 hours. Result `RESULT CB-STEPB OK`.
(Register rasahq has LEFT the Gmail path; it is for the Rasa move. zeroemployeeorg is registered by the 040000 backfill, which the registry readback below proves.)

## 4. The consumer: the CD, installed once (Mac mini, rodbot, and the iMac)
1. `local_run_line.txt` (Mac mini): local only; installs the released consumer (release 0.1.3, gold main d9b63b6b; main is frozen for merges until CONSUMER-LOAD OK), stages the host files, makes the consumer's own key. Needs nothing.
2. `imac_consumer_host_check.txt`, then `imac_consumer_host_run.txt` (iMac). Needs `K1_KEY`.
3. `load_run_line.txt` (Mac mini): loads both launchd jobs, clears the first hold with the migration digest, waits for the public origin to serve the release. Needs the ledger line written by step 3.2 (it checks). Result `RESULT CONSUMER-LOAD OK`.

## 5. The registry readback (Mac mini), then the Google lines and the Broker restart (iMac)
a. `registry_run_line.txt` (Mac mini, rodbot; read-only; through `supabase db query --linked`; needs `REPO` exported as above): lists the registered organisations and writes `STEPREG` only if `zeroemployeeorg` is registered (the intake processor exits for EVERYTHING if the env names an unregistered organisation). If it says NOT registered, stop: the Architect rules (a register line for it first).
b. env_google is HELD until zeoconnect answers the route (which env lines, if any, remain). Not on the page.

## 6. Then, in WEB (clicks, an owner): sign in with Google once (label Newsletters), approve the device at /device, assign the zeofetch app with the read grant.
