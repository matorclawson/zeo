---
sow: zeoconnect-ops
n: 9
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-15'
updated: '2026-10-15'
genre: sow
issue_first: false
requested_by: "the Architect, msg-architect-20261015T033549Z-d8c2cb (lift of the migrations hold), superseded in timing by ans_7fcd4d1f258497ae (hold until the operator's go, about 12:00Z)"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, at rodriveracom/org-zeroemployeeorg@af93749c"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 2de4c4441b98e8988d533874c5706a1f35dd3bbe
done_when: "main 2de4c44 (release 0.2.0a1) is staged, its migrations through 20261013320000 applied after a backup, broker.env set as ruled, the release switched, and each readback recorded"
ledger:
  - claim: zeoconnect-ops-golive-020a1-scripts-filed
    state: FINDING
    commit: rodriveracom/zeoconnect@2de4c4441b98e8988d533874c5706a1f35dd3bbe
    gate: "council review of the three scripts, then the Architect's approval and the operator's go"
    check: "cd projects/zeoconnect/scripts/zeoconnect-ops/golive-020a1 && shasum -a 256 -c SHA256SUMS prints OK for three files; sh -n on each is clean"
---

# zeoconnect-ops: SOW 9. Go-live of 0.2.0a1, scripts filed for review (nothing run)

## 1. State

Nothing is run and nothing in production changed. Production still serves `0.1.0a1+3c9bf93afe39`. The Architect holds every production act until the operator's go (about 12:00Z, 2026-10-15). This record files the scripts for review only.

## 2. The scripts (`projects/zeoconnect/scripts/zeoconnect-ops/golive-020a1/`, hashes in `SHA256SUMS`)

| Script | Author | What it does |
|---|---|---|
| `stage_release.sh` | zeoconnect-ops | builds the 0.2.0a1-2de4c4441b98 entry from gold main into the local feed, verifies its hashes, creates the release dir and its own venv on the host (hash-pinned). Switches and restarts nothing. Removes a half-built dir on failure. |
| `golive_020a1_part_a_v3.sh` | zeoconnect | preflight, backup (needs Docker running on matormini), migrations through `20261013320000`, profrodai owner check (grants only if none), broker.env hosted domain and organisations, intake unit, release switch, one intake run, readbacks. |
| `golive_020a1_part_b_v3.sh` | zeoconnect | adds `ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE` to broker.env, minutes before the operator's `zeoconnect-google-oauth set`. |

Order agreed by the Architect: stage, part A, operator steps A to C, part B, steps D and E, then `gmail_ops` v2 with the one-Google-connection guard and a Broker restart (the guard cannot pass before step E).

## 3. Open decisions for the operator (one block, via the Architect)

1. Backup: Docker Desktop started on matormini, or Supabase's own project backup (then part A's step 2 is dropped).
2. profrodai: which organisation id, and whether it has an active owner (otherwise the owner grant values are needed).
3. Whether the rasahq grant from zeoconnect's `ans_edc91b317011d773` follows (part A grants profrodai only).

## 4. Findings

- Architect's rulings (msg-architect-20261015T042654Z-682617): C1 no Python on matormini and no new exception (stage uses jq; part A refuses when profrodai has no active owner, the owner grant is its own reviewed step on the zeoconnect host); C2 yes (checks before the backup); target stays 2de4c44 (migrations through 320000), main a4a3e3a7 rides the next release.
- Re-filed for the council's re-check: stage_release.sh `e1d9422336d67755a050a72fc8cd1fdd9594eeeb45dd13623c034b745bb89cf4` (no build on matormini: it takes a prebuilt entry dir named for the release, verifies the commit and SHA256SUMS, then copies it to the host; the host builds its own venv), part A v3 `3f4f672f04fcaf4daf5da15601f1d2b6b23234275746d76e8fabcc950539a21e`, part B v3 `26c8587580f9cf77ba6e3ee7cf58a8cb959eb7580191ae7ef689893b3410cf39`. Open: who builds the entry on ENG-UK and delivers it to `/Volumes/ZeoWork/zeoconnect-ops/golive-020a1/`.
- Council re-check (msg-zeocouncil-zeocouncil-golive-020a1-v3-recheck-ba24693d): stage APPROVE with C3 (the entry is bound to an ENG-UK build receipt: wheel sha256 and SHA256SUMS sha256), part A v3 APPROVE, part B v3 APPROVE.
- The one operator paste: `golive_paste.sh` (sha256 see SHA256SUMS), phase 1 (sha checks, Docker, the C3 compare, checkout at 2de4c44, stage, part A) and phase 2 (part B after his Google steps). BACKUP=supabase is refused until a part A v4 has a skip.
- Council last look at golive_paste.sh b454c1de: REQUEST CHANGES, one line (:39, the wheel glob aborted phase 1 silently under set -e and pipefail). Fixed to the council's exact line (one top-level wheel, as stage reads it); new sha256 `ca7e7589f24a1bda44bb3e1138f25d7eebfb8c9698bc885d8987d63bb88b5005`. INFO: phase 1 detaches the zeoconnect seat's working checkout; afterwards `git -C <checkout> checkout main`.
- The entry 0.2.0a1-2de4c4441b98 was built by the zeoconnect seat on its own Mac, not on ENG-UK (no ENG-UK route exists): wheel sha256 `da22a0a763271eb789053f1c0d7ed55dde51de362264c8197669cff7f933586e`, SHA256SUMS sha256 `511766167186be5825739a98038cc68ad1a30461739a42f2513853cbdb821bbd`; I re-read both on matormini and `shasum -c` passes. Provenance for C3 is therefore the builder's own receipt, for the Architect and the council to accept or rule otherwise.
- Architect's correction (msg-architect-20261015T050046Z-7b8772, 04:59Z): 'no Python on matormini' binds only zeo-ledger and the Architect's own sessions; the zeoconnect seat's build on matormini is fine. Header and message text in stage_release.sh and golive_paste.sh no longer say ENG-UK (comment and echo text only, plus the paste's pin of the stage hash): stage `6d12c4de36be3ccd4baa04bfa0d42e4f24fbf184ffd37655d0597ea568f39ea1`, paste `710ce3ccabe41b6437a085eab295c4782766d7ef47b418dbb6cb806d51743c18`. The build receipt is filed at `projects/zeoconnect/evidence/zeoconnect-ops/2026-10-15-golive-020a1/build-receipt.txt` (zeoconnect's file sha256 `7764b00798217813be350bbc2803e82ee8a7d0a4e838088c19459134ae956c9f`): source gold 2de4c4441b98 (clean worktree), release 0.2.0a1-2de4c4441b98, host matormini, 2026-10-15T04:49:13Z, wheel `da22a0a763271eb789053f1c0d7ed55dde51de362264c8197669cff7f933586e`, SHA256SUMS `511766167186be5825739a98038cc68ad1a30461739a42f2513853cbdb821bbd`. The council's text-only check (msg-zeocouncil-zeocouncil-golive-text-only-8b9b2b85-verdict) APPROVED stage 6d12c4de and paste 710ce3cc.
- Added at 19:45Z: `projects/zeoconnect/scripts/zeoconnect-ops/allowlist-read/allowlist_read.sh` (sha256 `7dc672a1b3d9576859468acdc0b92a0b87d849902d58cb3073d8f99b0707f346`, 21 lines, read-only, not run): prints the Broker's allowed operation NAMES, whether hubspot.newsletter.create_draft and the two Gmail read operations are present, and the device count only. It settles whether create_draft is callable on the live release. Needs the council's review and the Architect's approval before the operator types it.
- Council review of allowlist_read.sh 7dc672a1: SOUND, 2 P3 (msg-zeocouncil-zc-review-allowlist-read-7dc672a1). P3-1 fixed (quotes and spaces removed before the exact match): new sha256 `535799547b8724d8afc7e3f0c6559f3337296fa6c0a3287bc7ae241c03e85814`. P3-2 (hashed known_hosts) not changed: this file's first field is a plain host, as in every script that has already run.
- The operator ruled out Docker for the go-live backup (via msg-architect-20261015T194335Z-2f7ffd): the route is Supabase's own backup, checked fresh by a read-only step before part A; zeoconnect writes part A v4. Every Docker step leaves my plan: golive_paste.sh gets a v2 when v4 is filed.
- 19:55Z, no Docker: zeoconnect's part A v4 (`394fc63bfd9a562672ff5389273d7dd6c37a3ab6299623718adadcf6532d915a`; diff against v3 is step 2 only: a read-only check that Supabase's own project backup is COMPLETED and younger than MAX_AGE_HOURS, default 30, or BACKUP=pgdump if the operator rules it) and the owner-grant step v2 (`6e9ad6a060ebde38df6800c644ca64f59e62b863726a796d0e24c0b6fbd126c4`; runs the merged `memberships list|grant`, read-only unless GRANT=yes) are filed for the council. My paste v2 (`d5d28cdd2a83220ab4109124ed54b2e415b19eaccf19230bf04b837f4056c162`) drops every Docker step, pins part A v4 and passes BACKUP through. FACT from zeoconnect: one read-only `supabase backups list` for the production project returned walg_enabled true, pitr_enabled false and an EMPTY backup list, so part A v4 refuses until a COMPLETED backup exists (dashboard Database > Backups, or the operator's ruling for pgdump).
- Council on paste v2 d5d28cdd: CHANGES (msg-zeocouncil-zc-review-golive-paste-v2-d5d28cdd): re-pin part A v5 (`942a3b97dc2949e3ce1c1997bff11408892f44d2818bcd4a0ddc590573894d65`, no backup default, pg_dump by libpq variables), no BACKUP default (`:?`), pass BACKUP explicitly. Done: paste v3 `8361c302690f261ba7e4c0eeab453e08be3e411524a32feb2130ddcc31616e5c`. The owner grant goes by the product command directly (Architect's ruling); the wrapper v2 (SOUND) is not used.
- 20:05Z, rulings of msg-architect-20261015T195703Z-81cd8e: backup = pgdump through part A (v6 `05edfc4ca36c7bcb60afb036e1771acc3b71bffb347da7e01f0495dec9fac030`, council CONFIRMED over v5); the grant by the product commands directly from the matormini zeoconnect checkout at origin/main, before part A; the Gmail guard tonight is the operator's eye on WEB /connections. Paste v4 `342207532a509a37e564c0e58d0215050eaca1ae66fbbd7b8a53b7d2d9816d52` pins part A v6 and gains phase 3, which runs `gmail_ops_v2.sh` (`b38e5a5a87cfff9bb811100dc4c20a4827fb0899ae260d7ffb9eac8a54ad6fbe`): requires GOOGLE_ROWS_CONFIRMED=rod@aip.engineer and a DEVICE_ID dev_<uuid>, adds the two Gmail read operations and the device to the Broker's allowlists with a 0600 backup, reads both back, restarts the Broker. It replaces gmail_ops.sh v1 (never run). Needs the council's review.
- 20:15Z, council on paste v4 (CONFIRMED) and gmail_ops_v2 (CHANGES, 3 P2 and 3 P3; msg-zeocouncil-zc-review-paste-v4-gmail-ops-v2). Done: `gmail_ops_v3.sh` `06cb08ff19146b14dddb1e8b7a2326d752761d8e00a6a6013c916c213af5cd27` (device id mirrors the Broker's dev_[0-9a-f-]{36}; exactly one clean line per key; restore the backup and restart on any failure after the edit; every earlier operation and device must survive; CR stripped; allowed device ids printed; DEVICE_IDS may name several devices; WITH_CREATE_DRAFT=yes also adds hubspot.newsletter.create_draft, so one pass covers the Gmail read and the HubSpot draft). Paste v5 `f89eec7dba326467e788be1ae367eb98bcea8572bf5bbfbebe81f04dfd338f2d` re-pins G_SHA and passes DEVICE_IDS and WITH_CREATE_DRAFT through. gmail_ops v2 and v1 are withdrawn.
- 20:20Z: council SOUND on `gmail_ops_v3.sh` and CONFIRMED paste v5 (msg-zeocouncil-zc-review-gmail-ops-v3-paste-v5); phase 3 may go on the page. INFO-2 taken: `gmail_ops_v2.sh` is back in the directory, WITHDRAWN (superseded by v3, never run, not in any paste); gmail_ops v1 was never filed. INFO-1: WITH_CREATE_DRAFT=yes adds a write operation under the Gmail guard; the operator sets it only if allowlist_read shows create_draft absent and he intends drafts tonight.
- zeoconnect (ans_6e8e864680d5eb55): create_draft needs the connection's RECORDED scopes first (refused after first use); the Broker resolves none of the six request values; the report file is where the template path, subscription id and operator-test list id come from; from_email and office_location_id are read by him in HubSpot; zeonewsroom's device must be approved at /device and allowlisted, and each draft write is approved at /approvals/<id>. New: `record_scopes.sh` (`record_scopes.sh` sha in SHA256SUMS; read-only against HubSpot; writes one audited scope record; run after phase 1, before phase 3), filed for review.
- 21:25Z, the operator's step 1a (relayed msg-architect-20261015T211506Z-7a40c5): `allowlist_read.sh` ran OK: hubspot.newsletter.create_draft present, the two Gmail operations absent, allowed devices 0, broker.env `400 zeoconnect-broker` (so the broker user CAN read it; my 20:30Z correction's reason was wrong, its lines still work). `scopes-v2.sh` FAILED on the host: `jq: command not found` after the report was written (scopes: 11 read, subscription_types 10, recent_marketing_emails 20, lists 100, email_templates 24). The host has no jq, which would also have stopped `record_scopes.sh` AFTER its one-time write. Fixed in `projects/zeoconnect/scripts/zeoconnect-ops/hubspot-scopes/`: `scopes-v3.sh` (sha256 `1161f2c6045012ab1c4bc2b8b344c36709dac31bff258c9a051e509ebc6925c5`; read-only; the host's venv python prints the sorted scope names, their count, ok= and status=; removes its report file on exit and says whether it is gone; removes, by exact name, the v2 leftover /tmp/hubspot-scopes-20261015T211319Z.json after printing its mode) and `record_scopes_v2.sh` (sha256 `3208051be74bd31da71080902604667ad028a21d459df2f50f280d0efed2a0b2`; same, no jq). `record_scopes.sh` (eb4b28b7, jq) is WITHDRAWN: do not run. The 11 against the expected 6 are unexplained until scopes-v3 prints the names.
- Open: the profrodai owner grant is not in any filed script; part A stops without an active owner.

- Council verdict on head 1253c498 (msg-zeocouncil-zeocouncil-golive-020a1-verdict-1253c498, record `zeo-evidence/zeocouncil/reviews/2026-10-15-zeoconnect-golive-020a1-stage-partA-partB-v2-and-137-7dee4091.md`): stage_release.sh REQUEST CHANGES (python3 on matormini at the feed loop, hash comparison, a readback that could not fail); part A v2 APPROVE with C1 (Python on matormini: the consumer at stage, `uv run python` for the owner grant; the Architect to rule) and C2 (move the ssh, staged-release and ORG_ID checks before the backup and migrations); part B v2 APPROVE. Decision for the Architect: the scripts pin 2de4c44 (LAST 320000), main is now a4a3e3a7 with 330000.
- Stage change made: `jq` replaces python3 in the feed loop, the host copy's hashes are compared with the feed entry and the script stops on a mismatch, and the final readback now refuses when the commit or the intake entry point is wrong. New sha256 `12aef3a5d083c0b7a78d88ecc48d3ec57308ad18c3e6f9443de8ab24ab5d08f6`. Still python3 in the S1 build (the installed consumer) pending the Architect's ruling C1.

- Part A and part B (v1, sha256 `d6f59735af61abaa29ace6a02df479a64494e399b8f1590244a94e3f41f225dd` and `d376cfbc1ad93ec23485f543416cabaae5419d15589860f903b6e6c1a4f4ad00`, in zeoconnect's `ops-scripts-20261015/`) hard-code the host address. Records carry no addresses, so they are not filed. zeoconnect's v2 (ans_5cf9bc89788ab092; a diff against v1 shows only the host line and a comment) reads the host from `~/.ssh/known_hosts_zeoconnect`; v2 is what is filed.

- The zeoconnect checkout is at `3c9bf93`; part A refuses unless it is at `2de4c44`. Moving it waits for the go.
- Part A's owner query reads `document->>'role'`; zeoconnect confirmed it is the shape the migrations themselves read (20261012120000:206, 20261013020000:63).
- Staging assumes the host can reach the package index for `--require-hashes` installs, as for the previous release; stage_release stops at the first failure.
