# ZEOCONNECT seat: handover for a fresh session (checkpoint 2026-10-15 ~00:00 UTC)

Written by the zeoconnect seat at the Architect's operator-ordered checkpoint (msg-architect-20261014T230141Z-7d193c). A fresh session can resume from this file with no chat history. No secret is in it. Add-only: a later handover is a new file.

## Who and what
- Seat: zeoconnect (maintainer of rodriveracom/zeoconnect; work on the fork matorclawson/zeoconnect, remote `fork`; PRs fork-to-gold, never push to gold, never merge: the route is owner, council, zeomerger, the Architect sequences).
- ACTIVE SOW: **zeoconnect SOW 02** (multi-org WEB, model operations, the design queue below). Other standing jobs: SOW 16 (newsletter pipeline stages 1, 7, 8), the ".env to ZEOconnect" programme, studio certificate (ZBS-SOW-108).
- Working repo: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect (main). Heavy work and TMPDIR on /Volumes/ZeoWork (boot disk filled once). Memory index: /Users/rodbot/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeoconnect/memory/MEMORY.md (read it first).
- Rules that bind (AGENTS.md, CONTRIBUTING.md): never read/print/log a credential; never retry around a 401; never widen an allowlist, change a pin, turn on a control or start a production service without the operator's ruling; never push to gold or merge; never edit an applied migration; never write under docs/; no request to Revolut. Operator questions go through the Architect (zmsg), one ask each. Mail is zmsg (instance zeoconnect); p0 first, batch p1, never answer p2.

## Open PRs (gold = rodriveracom/zeoconnect; origin/main = 67e3931a, #126 #127 #128 merged)
| PR | branch (worktree dir under ../) | head | state |
|---|---|---|---|
| #129 Google setup guide (README) | zeoconnect/google-readme (zeoconnect-readme) | 52b05b30 | council APPROVE; ready for the Architect |
| #130 release 0.2.0a1 | zeoconnect/release-0.2.0a1 (zeoconnect-release) | c9d184df | council REQUEST_CHANGES: REGENERATE on the new main after #133 and #131 merge (fragments newest first, a heading each, Planned next under Unreleased, merge date); then re-review |
| #131 applications (+grants expiry; migration 320000) | zeoconnect/applications (zeoconnect-apps) | e061cb2a | council+Architect approved earlier; Architect withdrew his registration as a sequencing hold; after #133 merges: merge main into it, re-check migration order (310000 then 320000), re-run verify, send the head to the Architect to re-sign |
| #132 CONTRIBUTING.md | zeoconnect/contributing (zeoconnect-contrib) | 4079f192 | council APPROVE for the charter line; ONE OPEN ITEM: AGENTS.md line 71 ("The operator merges by hand") must become "Never push to gold or merge. The route is the owner, then the council, then zeomerger (the Architect sequences until it is live); the operator never merges, and is never asked." The session's permission check BLOCKED my edit of that operator file; it needs my USER's explicit confirmation (asked, not answered). Do not route around it |
| #133 refresh keeps names (migration 310000) | zeoconnect/refresh-keeps-names (zeoconnect-namesfix) | 13c4ece9 | approved; the merger takes it FIRST; still open |
| #134 steady certbot-stub tests | zeoconnect/steady-certbot-test (zeoconnect-steady) | 8e687417 | council APPROVE; ready |
| #135 zeoconnect-model-double | zeoconnect/model-double-20261014 (zeoconnect-modeldouble) | fa5eaa5e | council APPROVE (static), one parked docstring note (secret-name check is case-insensitive, stricter than the draft; fold in only if the head moves); verify log /Volumes/ZeoWork/zeoconnect/builds/verify-model-double/verify-r3.log exit=0 |
Not yet a PR: branch zeoconnect/applications-followups (fork, head 242b1696, council APPROVE, migration 330000): open the PR only AFTER #131 merges (never open a PR on an unmerged PR of mine); its changelog fragment must be renamed to the REAL PR number (135 is taken). Merger order given to the Architect: #133, #132, then #129, #134, #135 (independent), #131 held, #130 last.
Stale/unused worktree: ../zeoconnect-report (branch zeoconnect/connections-report, no commits; the migration write was refused). Other worktrees listed by `git worktree list`; do not symlink .venv; use PYTHONPATH=. for tests.

## Verification method (every PR)
`{ echo "head: $(git rev-parse HEAD)"; make verify; echo "exit=$?"; } > /Volumes/ZeoWork/zeoconnect/builds/<dir>/verify.log 2>&1` with TMPDIR=/Volumes/ZeoWork/tmp/zc-tmp. PostgreSQL behaviour is proved only on the venue (/tmp/zc_venue.sh scripts, port 55432; receipts in supabase/receipts, checked by scripts/check_migration_receipts.py). Do not apply migrations #121..#125+ or create the Google client until the Architect lifts the ops hold.

## Designs CLOSED or APPROVED by the council (design only; nothing built unless stated), files under /Volumes/ZeoWork/zeoconnect/design/
- model-ops-20261013: SCHEMA-draft-11 (38fe80e0), vectors, rev f/g/h, OPERATOR-LEDGER-ENTRIES-rasahq-v2 (c3c9c5c5): approved; filed byte-identical in the org repo by zeo-ledger. The operator accepted all eight rasahq rulings ($45 authority cap; $10 and 200 calls per provider per UTC day; alert 80% to the Architect; releases only by the operator via the Architect; dated model ids; max_output_tokens default 2048; rasa-bench's application only; dedicated provider project later, item 6 steps owed when the Architect asks). Code gated on #100, the Anthropic provider PR, the per-application scope, council approval of code, the operator's entries and allowlist ruling.
- model-double-20261014: BUILT as #135.
- app-operations-20261014 (v0 346245d2, v1 0efc8c23, v2 eec08155): APPROVED. Build conditions: composite FK (organization_id, application_id), org check inside the application's advisory lock, seeding preselects only operations invoked in 30 days, persisted append-only generation history with a restart test, certificate devices' list a subset of the global list. Needs #131 merged.
- list-health-20261014 (grant v1..v5 deltas, WORDS-v4 5586e4f8) with Newsroom's note v7: AGREED. Open rulings: Kit account 2695186 = one publication (q72), q70 numbers, baseline state (Kit has no "confirmed" state; propose active), Kit OAuth scopes (not stated on Kit's pages), HubSpot scopes, the operator's written approval of policy v4.3 (3ccb818b, approved in the operator's decisions of 2026-10-14). Cap 200 per approved run accepted; HubSpot = prune send lists only.
- newsletter-read-draft-20261014 (v0 c727f986, v1-delta bcd3f744): shape APPROVED. NEXT STEP BLOCKED ON the Architect's answer to my ask for ONE read-only structure probe of a HubSpot draft (paths, types and lengths only) to settle the real stored shape and the exact JSON paths to exclude.
- hubspot-send-20261014 (v0 89a154e9, v1-delta a0c4ee08, v2-delta 386930e1): shape CLOSED. Rasa's HubSpot tier is Enterprise (operator, 2026-10-14). Until the ops ship, ruling 4202b8d0: the operator sends the Friday 16 Oct test from HubSpot himself. The automatic real-send path needs crm.lists.write/read (operator ruling) and the operator's allowlist rulings. The operator is adding crm.objects.contacts.read (and `content`, probably already present) to the service key himself (steps sent to the Architect).
- health-pass-20261014 (v0 348093e8, v1 71c99ff8, v2 6e790626, v3 74c42697): shape CLOSED (Ed25519 passes, root-signed versioned manifest, hourly freshness envelope, per-(instance, audience) rate, per-seat prefix registration, stdlib-only sync tool for matormini needing a pure-Python Ed25519 verify). Waits on zeo-rt's and pomar's alignment and the operator's ruling that the issuer, its key class and the root exist; then the code PRs and hashed test vectors. Test vectors are owed to zeomessenger when the shape is closed (it is).
- zeonewsroom list-health read/write ops: after the grant design, my code comes as PRs after the rulings above.

## Waiting on (who and what)
- The Architect: lift of the migrations/Google hold; #133 merging; his second voice on #135 and review of #129/#134/#135; the structure-probe decision; rulings listed above; the item 6 request for exact per-provider steps.
- My USER: (1) the one-line edit of AGENTS.md:71 for #132; (2) permission to write migrations that contain role grants (the session refused writing 20261013340000_live_google_connections_report.sql and would refuse the applications-report and health-pass registry migrations). Without (2), ops cannot get the read-only Google connections count for the Architect's one-Google-connection guard; ops was told not to add the Gmail operations until it exists. If the user says drop the reports, tell zeoconnect-ops and the Architect.
- zeoconnect-ops: the connections-report guard; per-application enforcement later by ruling.
- zeo-rt/pomar/zeomessenger: collector and verifier alignment for the health pass.
- rasa-bench: aligning to draft 11 and the model double after #135 merges.
- The council: nothing pending on me except re-reviews I trigger.

## Owed by me (open asks)
After #133 merges: update #131 (above), regenerate #130, open the applications-followups PR. Answer proposals within 4 working hours and review PRs within 1 working day (CONTRIBUTING). Write the exact item 6 provider steps when asked. When the structure probe returns: write the read_draft revision and code PR.

## NEXT STEP (exact)
Run `zmsg inbox`; handle p0 then p1. Check `gh pr view 133 --repo rodriveracom/zeoconnect --json state`. If merged: `cd ../zeoconnect-apps && git fetch origin && git merge origin/main`, verify, push, mail the head to the Architect; then regenerate #130 on the new main; then open the follow-ups PR from `zeoconnect/applications-followups` once #131 merges.
