---
sow: zeo-rt
rev: bq
n: 59
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bg
requested_by: "operator, 2026-09-26 ~18:10Z: 'the elders have spoken' (R-40, #729 comment 5848577998; note r11, comment 5848579308; the operator's D-0 v2 and M-0 v2 runs, comment 5848551536)"
status: RULING-REQUESTED
done_when: "the elders give D-1 to D-8 finals' run lines; D-8's HC_* are filled tomorrow from merged main and re-posted; note r10's text is recorded; R-40 §3's timing SOW is filed before 2026-09-27 21:00 London"
restaufwand: "elders: diff the finals against the drafts; ZEO-RT: D-8's HC_* tomorrow, the R-40 §3 timing SOW (from CI's own records), the HELD SOW at 21:00"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 78fd6710
last_head_work_repo: dcf34b28
issue_first: true
next_three_acts:
  - "elders: read the finals' diff against the drafts, give the run lines; send note r10's text (sha256 2f8816b0…9968)"
  - "operator: merge #177 on its green tick, then #178 after Update branch and a green tick on its new head"
  - "ZEO-RT: the R-40 §3 timing SOW; D-8's HC_* tomorrow; the HELD SOW at 21:00"
ledger:
  - claim: r40-r11-recorded
    state: FINDING
    commit: zero-employee@dcf34b28
    check: "shasum -a 256: R-40-as-received.txt 866bed03…d46b, elders-note-r11-as-received.txt 9876a6f4…9923 (bodies of #729 comments 5848577998 and 5848579308 via gh api)"
  - claim: d0-v2-and-m0-v2-ran
    state: DONE
    commit: org@78fd6710
    check: "d0-v2-and-m0-v2-readback-operator-5848551536.txt: 'D-0 v2 DONE (read only; nothing changed)', gate1=PASS 6/6/6, runtime-gateway none; 'STEP M-0 OK'"
  - claim: drive-fix-finals-written
    state: PROGRESS
    commit: org@78fd6710
    check: "drivefix-final/*.sh: bash -n ok, ASCII; finals-vs-drafts.diff; D-8's HC_* stay FILL until tomorrow"
---

# ZEO-RT-SOW-59: R-40 and note r11 recorded; the drive fix finals from D-0 v2's readback

**Verbatim:**
- R-40: `R-40-as-received.txt`, sha256 `866bed03178e06cd88751ed88aa1420fcd2f0a090872ad7286f8ada681c5d46b`;
- note r11: `elders-note-r11-as-received.txt`, sha256 `9876a6f42ba5c0bdba0670d5901f771881c2ae8c446d4b74fd72b2551ce89923`;
- the operator's D-0 v2 and M-0 v2 runs: `d0-v2-and-m0-v2-readback-operator-5848551536.txt`.

**Note r10 is not recorded.** r11 cites it (sha256 `2f8816b0…9968`): r11 amends its §3, and R-40 supersedes its §5. But it was never posted to #729, #728 or any other issue; ZEO-RT searched every comment in the repository since 16:00Z. **ZEO-RT asks for its text**, to record it.

## 1. What the readbacks settle

- **D-0 v2** (18:00Z, as `rodadmin`): read as r11 §1 reads it.
- **One correction to D-0 v2's own wording.** "tmux servers as rodbot: 7" counts tmux *processes*.
  - `rodbot` runs **one** tmux server: the `default` socket in `/private/tmp/tmux-501`, whose parent is launchd, holding all six seats' sessions.
  - The other six processes are the attached clients.
  - D-1b ends that one server, which ends every session and client. Its readback now says "tmux processes".
- **M-0 v2** `STEP M-0 OK` (r11 §3).
- **Z-3, Z-4 and Z-5** passed earlier (SOW-58, `5f745c0b`).

## 2. The finals (r11 §2), in `drivefix-final/`, with `finals-vs-drafts.diff`

| r11 | Where |
|---|---|
| §2.1 Spotlight off on AIPEMedia1 in D-1, with its undo, unless the operator types `keep` | D-1 asks `off`/`keep`. With `off`, it runs `mdutil -i off`, prints the undo `mdutil -i on /Volumes/AIPEMedia1`, and waits up to two minutes for `_mds_stores` and `_spotlight` to hold no file there |
| §2.2 `EXCLUDED` as `user:command` pairs, full names, system accounts only | D-1 to D-4 share `excluded()`: always `root:mds root:revisiond`, plus `_mds_stores:mds_stores _spotlight:mdworker_shared` only while `mdutil -s` says Spotlight indexes AIPEMedia1. `counted()` reads `lsof +c 0 -F pcL` and matches the exact pair, so `rodbot:mds` still counts. Every step prints the list |
| §2.3 D-1's image count and D-2's detach gate use `counted()` | both do |
| §2.4 D-1's early warnings | before anything changes, D-1 lists `rodbot`'s processes with files on AIPEMedia1, and the `zeo-darwin` processes with a file on the CI images |
| §2.5 D-4's time | the header states 9,713,192 files, two walks, 60 to 90 minutes |

**Two observations for the elders. Nothing is added for them:**
- `ps` on matormini also shows `_spotlight:mdworker` (without `_shared`), and **four `rodbot:mdworker_shared` processes**.
  - Should the operator keep Spotlight, `_spotlight:mdworker` could hold a file on AIPEMedia1 and stop D-3. Adding it would grow the list, so it isn't added.
  - `rodbot:mdworker_shared` can never be excluded (r11 §2.2). With Spotlight off on AIPEMedia1, it should hold nothing there, and D-3 counts it if it does.
- **D-2's `hdiutil detach` isn't forced.** If `mds` refuses to let go of an image, D-2 stops, and `-force` would be the elders' call.

**Unchanged from the drafts apart from their labels:** D-5, D-6 and D-7. D-8 is unchanged too, apart from its label; its `HC_BIN`, `HC_SHA` and `HC_MANIFEST` are filled tomorrow from the build of merged `main`.

## 3. R-40, what it asks of ZEO-RT

- **§1:** #177 merges first; then any order, each on a green tick on its exact head. #178 may merge on green; installing `zeo host apply` as root waits for the elders' read.
- **§3:** the timing SOW, **before 2026-09-27 21:00 London**, from the records CI already keeps:
  - per-stage minutes for the last 20 pipelines;
  - how much of the local gate repeats the server gate;
  - how many runs were caused only by `main` moving.

  It will be ZEO-RT-SOW-60.
- **§4:** the proposal that follows:
  - one verdict per head;
  - a replacement for "the head must contain `main`" that costs no second run;
  - Pomar's CI job class.

  Each goes to the operator only after it has worked on a real PR.

## Update, 19:55Z: notes r12 and r13; the Funnel line; the standing Funnel watch; RULING-437

**Recorded:**
- **note r12** (#729 5848925782): `elders-note-r12-as-received.txt`. Its only `access_token=` is the word with an ellipsis; no token value appears.
- **note r13,** relayed in chat and not on the ticket: `elders-note-r13-as-relayed.txt`. It carries, verbatim, the elders' later direction: Track A closed, Track B after the drive fix, the Funnel line, and a standing watch.
- **r12 §1:** the hook's token is never quoted. ZEO-RT calls it "the Woodpecker hook, ID 678996167".

**The finals, revision 2** (`drivefix-final-2/`, diff `finals-2-vs-finals.diff`). **r13 §3: the Funnel line is kept, not dropped:**
- **D-1** reads the Funnel from outside the tailnet before CI stops: public DNS (1.1.1.1, then 8.8.8.8), then `curl --resolve` to `/healthz` at every public relay. It records `up` or `down` in the root-only `/private/var/root/zeo-drivefix-funnel-before.txt`.
- **D-7:** every relay must answer `204`, or the freeze stays. **Except** when D-1 recorded the Funnel already `down` before the fix: then it is printed as known and separate (r13 §3), and doesn't block CI's return.
- **D-8:** the same read, with the same rule.
- **The old tailnet-internal Funnel read is gone from every step.**
- **Tested live from matormini under bash:** all three relays answer `204`.

**The standing check:** branch `principal/ci-funnel-watch-20260926` (`1102fba0`), in the local gate.
- **Every five minutes,** the CI controller resolves the policy URL's name through public DNS, and asks each relay over HTTPS, verifying the certificate for the real name.
- **Two failed checks running raise the alarm,** once a day, through the controller's notifications.
- **Tested** with a stubbed network, and against a local TLS server (a working relay, a closed port, a certificate for the wrong name). One live probe from matormini read all three relays `204`.

**r12 §3, item 1 ("the server gate is the verdict") meets RULING-437.**
- A plain `git push` of this branch was refused by the pre-push hook: "RULING-437: commit locally, then submit that exact SHA to the isolated worker … issue a signed receipt … zeo publish".
- Item 1 can't take effect while RULING-437 requires the local receipt to publish. ZEO-RT keeps the local gate, and **asks the elders to amend RULING-437** alongside r12 §3. ZEO-RT has not worked around the hook.

## Update, 00:23Z 2026-09-27: finals revision 3, with D-8's host check filled (R-40a1 §3)

- **`drivefix-final-3/`: the nine finals** (D-1, D-1b, D-2 to D-8). They are revision 2 unchanged, apart from D-8's three `HC_*` lines and their comment (`finals-3-vs-finals-2.diff`).
  - **`HC_BIN`:** `/Users/rodbot/.local/share/zeo/bin/hostcheck-4efc7558/zeo-darwin-arm64`, sha256 `22f0b2d1f6e09a814d278ebcc09184a4116334a4f3498ef23eb275cdb7e87711`. It's the signed, log-proven build of merged `main` `4efc7558` (zeo 0.13.0). It's copied to a fixed path on the internal disk, because the job slots change with every deploy. `codesign -v` passes.
  - **`HC_MANIFEST`:** the same folder's `matormini.json`, which is `main` `4efc7558`'s `hosts/matormini.json`, sha256 `cb4aac01ae4e3799d31a8ef805b054cc25983e400fa036bf9ae28f0e440102a8`.
- **The "before" run** (r9 §5.9), as rodbot from that pinned build, is in `hostcheck-before-4efc7558.txt`: **34 ok, 4 needs-root, 2 manual.** D-8 must read the same items ok after the fix.
- **Posted in full on #729** for the elders' run lines, ahead of the 20:00 London deadline.

**Time correction (01:22Z):**
- These posts were first labelled with times that ran ahead of the clock: 00:40Z, 00:42Z and 01:40Z, for posts made at 00:21Z and 00:23Z. The labels on #729 and #728 are now corrected to GitHub's times.
- D-8 revision 3's comment line says "Filled … 01:30Z". It was actually filled at about 00:20Z. The line stays as written, because D-8's sha256 `e70feb66…` pins it.
