---
sow: zbs
n: 91
rev: 1
created: 2026-10-07
updated: 2026-10-07
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The split live (851a870 → 9125bfd → db242d0, #98); YouTube publishing for multi-GB 4K, built across zeocore #79, zeoconnect #19 and studio #99, open"
requested_by: "operator 2026-10-07 (chat): 'Ecamm is currently open, use it'; 'understand zeoconnect and make any adjustments … The goal is that you can handle after the postprocessing all the youtube part uploading everything, scheduling, etc'; 'you should learn from postiz for the scheduling, but you should follow the existing ruling … you will be uploading 4k files … handle disconnections, resume'; 'if you are publishing the queue on behalf of zeort such that it takes it over later, you have to account for that'; 'yes go ahead and do all that and don't come back until we have all that youtube part developed and automated'"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562, 5959891794 and 5964642889; the 2026-09-05 DuckTyper principal brief §§2.6, 4, 5.4, 7 (org-zbs projects/ducktyper/briefs) for connector, credential and cadence ownership; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-90-content-split.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "zeroemployeeorg/zeocore; rodriveracom/zeoconnect; rodriveracom/zeobroadcastingstudio"
work_worktree: "/Volumes/ZeoWork/tmp/zbs/zeocore-zbs, /Volumes/ZeoWork/tmp/zbs/zeoconnect-zbs, /Volumes/ZeoWork/tmp/zbs/studio-publish"
branch: "zbs/youtube-publish-executor-2026-10-07; zbs/youtube-connector-2026-10-07; zbs/youtube-publish-queue-2026-10-07"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-91/
last_host: Mac-mini
last_head_sow_repo: 2cbdc046
last_head_work_repo: "zeocore 1ff5bf1e; zeoconnect e60c934; studio 9613e56"
read_735_through: 6029998869
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "zeocore #79, zeoconnect #19 and studio #99 await the operator's merge (in that order). The live trial is blocked by zeoconnect's own open deployment gate: production runs create_app() with no member services (no Vault loading, no SQL stores, no enrollment or approval routes), for every provider, so a deploy today cannot connect a channel. That composition is zeoconnect's security-critical work and awaits the operator's decision on who builds it"
done_when: "the three PRs merged; zeoconnect deployed with YouTube on; this Mac paired; one private upload of a real multi-GB take to a test channel completes, with a dropped connection mid-upload resuming, and the job's receipt matches the channel; the session-link question (direct or relay) answered by that trial; studio #99 deployed in an agreed window"
restaufwand: 3
next_three_acts: ["after the merges: re-pin zeoconnect to merged zeocore main and deploy studio #99 in a window", "pair this Mac (Post → Publish → Pair) and run the test-channel trial, including a pulled network cable mid-upload", "retire server/youtube-upload.ts once the trial passes"]
ledger:
  - claim: "The split went live in two stages, then #98: 851a870 (#95, #96) 03:49, 9125bfd (split, CONTENT.lock 0bd2a27) 03:50, db242d0 (#98) 04:10 London; deployed pair printed"
    state: SHIPPED
    commit: db242d0
    gate: "R-41 per stage; rehearsal of stage B and its rollback on a disposable clone; pages 200; dry thumbnail run through the links"
    check: "#735 6029998869; deploy-manifest-db242d0.txt"
  - claim: "zeocore: provider client opens resumable sessions in custody; credential-free transfer resumes at the exact byte; write-once job directory with ZEO Runtime's occurrence identity; executor CLI; custody relay fallback"
    state: PROGRESS
    commit: 1ff5bf1e
    gate: "make verify: format, ruff, mypy strict 789 files, import-linter 5/5, hygiene; 4,295 passed, coverage 91.06%; 3 Keychain tests fail identically on untouched main (headless)"
    check: "zeocore-verify-1ff5bf1e.txt; runtime-identity-go-vectors.txt"
  - claim: "zeoconnect: connector google.youtube@1 (5 reads, 5 approved effects), YouTube enrollment, sealed chunk relay with a token cache, production wiring gated by configuration"
    state: PROGRESS
    commit: e60c934
    gate: "make verify green at e60c934 (421 passed, 12 Postgres skips already present; agent-reported, cited in PR #19); a test runs zeocore's own relay_youtube_chunk against the API; create_app tested with and without the YouTube setting"
    check: "rodriveracom/zeoconnect#19"
  - claim: "Studio: publish queue (Runtime-adoptable job records), runner that only continues operator-authorized jobs, /publish screen with batch times and pairing"
    state: PROGRESS
    commit: 9613e56
    gate: "make verify exit 0 (267 + 2); browser review on a spare port with a fake zeocore; both skins"
    check: "publish-*.png; studio-zeocore-crosscheck.txt"
  - claim: "A job.json written by the studio's own code validates in zeocore and publishes end to end against the fakes, directly and through the relay"
    state: PROGRESS
    commit: "studio 9613e56 + zeocore 1ff5bf1e"
    gate: "three cross-check runs; the first caught a real mismatch (source.publish_entered), fixed in zeocore"
    check: "studio-zeocore-crosscheck.txt"
---

**Created:** 2026-10-07 · **Last-updated:** 2026-10-07 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC unless marked London · **#735 read through comment 6029998869**

# ZBS-SOW-91: the split live, and YouTube publishing for multi-GB 4K

## 1. The split went live, then #98

The window in two stages, as the adviser staged it (#735 6029998869):

- **Stage A:** `851a870`, which is #95 and #96 on the old layout, live at 03:49 London.
- **Stage B:** `9125bfd`, the split, live at 03:50 London.
  - `.content` sits at `CONTENT.lock` `0bd2a27`, with 20 links.
  - The rollback was rehearsed first on a disposable clone.
- **Then #98:** `db242d0`, live at 04:10 London (reflog). It contains:
  - Ecamm's "Finish" recognised;
  - ⚠ Freeze on the prompter;
  - the engine's gate refusing content;
  - the manifest fix;
  - ducktyper-visuals at merged `a0ea91a`, so the `df2dd65` exception closed.

`deploy-manifest-db242d0.txt` is the deployed pair, printed today. Its `dirty: true` comes from the untracked rollback
folders; no tracked file differs. The manifest wasn't written to a file at deploy time; this record is that file.

**Still open:** the countdown trial on the real Ecamm, with the operator.

## 2. YouTube publishing, built for multi-GB 4K

**What the operator asked for:**
- after post-production, YouTube handled end to end: upload, schedule, thumbnail, captions, playlist;
- credentials in zeoconnect;
- ideas from Postiz, but following the existing ruling;
- multi-GB 4K files that survive disconnections and resume;
- a queue ZEO Runtime (Go) can take over later.

**Where the ruling puts it:** the 2026-09-05 DuckTyper principal brief gives connectors, credentials and dispatch to
zeocore and zeoconnect. Cadence, attempts and authority go to ZEO Runtime. The device never receives a credential (§7).

**What the research found:**
- The Postiz-inspired scheduler is DuckTyper's `packages/studio/src/postiz/`, a dry-run stub. RULING-112 shelved its
  live wiring.
- `rodriveracom/postiz-app` is an unmodified fork.
- **What Postiz does well:**
  - it probes the resumable session before sending bytes;
  - publishing steps are never retried;
  - a post whose outcome is unknown becomes "unconfirmed";
  - an hourly sweep catches posts whose job died.
- **Where it would fail on 4K:**
  - it uploads at publish time, never using `publishAt`;
  - it caps files at 1 GB;
  - it gives up after about 6 hours;
  - it keeps the session link only in memory;
  - a thumbnail failure marks the whole post failed;
  - it doesn't notice the private lock on unverified projects.
- **ZEO Runtime at `3c378e59`:**
  - it has occurrences and effects;
  - it dispatches only to Claude or Codex sessions;
  - its operation list is closed;
  - its socket allows 1 MiB per request and 10 s per connection.

  So Runtime decides *when* and *whether*. A separate executor always moves the bytes.

**The design** (contract v1, `youtube-contract-v1.md`):

| Piece | Where | Holds |
|---|---|---|
| Provider client (zeocore `service`) | inside zeoconnect | the channel's token |
| Transfer + executor (zeocore `transfer`, `job`, `publish`, `relay`) | this Mac | session links only (Keychain) |
| Queue, runner, `/publish` (studio) | this Mac | job records, no secrets |

- **Sessions open in custody, and the bytes go from the Mac.** Every attempt probes first, so a drop, a kill or a reboot
  resumes at the exact byte.
- **No duplicate after a lost answer.** The executor journals `final_chunk_sent` before the last byte. If the answer is
  lost and the session can't be asked again:
  - one matching upload is adopted;
  - several hold the job;
  - none opens a new session.
- **The schedule is YouTube's own.** Videos upload early as private, with `publishAt`.
- **Privacy is checked.** If YouTube overrides privacy or schedule (an unverified project), the job is held instead of
  reported done.
- **The custody relay.** Google's guide shows a token on every chunk. If YouTube refuses the bare link, the job switches
  to zeoconnect's relay: sealed chunks of at most 4 MiB, the token added inside custody, no link stored.
- **Runtime-adoptable records.**
  - Files are written once, events are appended, and there is one receipt.
  - The IDs follow Runtime's `engine.go:96-98`, tested against vectors computed by Go
    (`runtime-identity-go-vectors.txt`).
  - The studio never authorizes or schedules by itself. The operator's Publish press is recorded, and every provider
    effect still needs zeoconnect's browser approval.

**Evidence.**
- **zeocore `make verify`** (`zeocore-verify-1ff5bf1e.txt`): 4,295 passed, coverage 91.06%. Three Keychain tests fail
  identically on untouched `main` on this headless Mac.
- **zeocore tests:**
  - against a fake upload server with real byte offsets: a drop mid-chunk, a lost final answer, expiry, a refused link;
  - against a fake broker with zeoconnect's approval behaviour;
  - an autouse guard fails any test that touches the network. It was added after one CLI test, written before the byte
    transport could be injected, sent fake-ID PUTs to googleapis. Google answered 404; no credential was involved.
- **The cross-check** (`studio-zeocore-crosscheck.txt`): a job.json written by the studio's own code is validated and
  published by zeocore, directly and through the relay. The first run caught a real mismatch, fixed in zeocore.
- **The studio's review screenshots:** `publish-*.png`, on a spare port with a fake zeocore.
- **zeoconnect:** the connector, enrollment, the relay with a token cache, and production wiring. The `make verify`
  result is the agent's report, in PR #19.

**Not done, and why.**
- **No live request to YouTube** has been made by any of this. zeoconnect isn't deployed yet, and the operator said it
  must be before the handshake.
- **zeoconnect's production composition doesn't exist**, for any provider. Verified on `efe1ef6`:
  - `app = create_app()` runs with no member services, and the Broker profile refuses to start without them.
  - No Vault reference is ever loaded.
  - No route serves enrollment or approval.
  - The README already lists composing "the SQL repositories, broker, custody and trusted member browser flow" as a
    deployment gate.

  #19 adds the YouTube part that composition will call (`compose_youtube`, gated by
  `ZEOCONNECT_GOOGLE_YOUTUBE_CLIENT_REF`). It doesn't build the composition: that's security-critical deployment work,
  awaiting the operator's decision on who builds it.
- **The session-link question** (direct or relay) is answered only by that trial.
- **Studio #99 isn't deployed.** That needs a window.
- **`server/youtube-upload.ts`** stays until the trial passes.

## 3. Remaining

1. **The operator:** merge zeocore #79, then zeoconnect #19 (re-pinned to merged main), then studio #99.
2. **zeoconnect's production composition** (an open gate; owner to be decided). Then deploy zeoconnect with a YouTube
   OAuth client (the steps are in #19), and pair this Mac.
3. **The test-channel trial,** with a pulled network cable mid-upload.
4. **Deploy #99** in a window, then retire the old uploader.
5. **The countdown trial** on the real Ecamm, still open from SOW-90.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (ticket filed with this SOW).
