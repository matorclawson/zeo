---
sow: zbs
n: 58
rev: 1
created: 2026-09-30
updated: 2026-09-30
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "/audio that can't be routed wrong: picks the RØDECaster, says what plays where, test sound, meter, volume (studio PR #46); R-41 after #45"
requested_by: "operator 2026-09-30 (chat): 'clicked on arm audio but nothing happens, i don't hear anything, i also don't see anything moving on the rodecaster, we do not even have a usb channel in the dropdown …'"
authority: "ZBS charter rev 3 §4; the operator's report above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-57-chiptune-bed.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: "/Volumes/ZeoWork/tmp/zbs/wt-ecamm (#46); the live studio on 4397 serves da9c35b pages (swapped in, no restart; server code unchanged)"
branch: zbs/audio-routing-2026-09-30
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-58/
last_host: Mac-mini
last_head_sow_repo: 94c038e4
last_head_work_repo: da9c35b
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "the operator reloads /audio in Chrome on the Rodecaster Mac and confirms the USB 1 meter moves; #46 needs the operator's merge"
next_three_acts: ["the operator confirms Test sound moves the Duo's USB 1 meter and the music is audible; ZBS adjusts level or mood on request", "after #46 merges: R-41 on main", "the host's read of video 1; then videos 2 to 6"]
ledger:
  - claim: R-41 after #45 merged
    state: FINDING
    commit: "zeobroadcastingstudio@57cbd69"
    gate: "make verify"
    check: "exit 0, 136/136; posted on #45"
  - claim: Why nothing was heard
    state: FINDING
    commit: "zeobroadcastingstudio@98d1070"
    gate: "the page's heartbeat (diagnosis.txt)"
    check: "music off in the Director; output RØDE Connect System (Virtual); the page's own hint named a device the Mac doesn't list"
  - claim: /audio picks and verifies the RØDECaster
    state: SHIPPED
    commit: da9c35b
    gate: "unit test on the operator's device names + browser check + make verify (R-41) + smoke start"
    check: "exit 0 in 52 s, 137/137"
  - claim: The Duo's meter moves with the music
    state: OPEN
    gate: "operator"
    check: "not observed"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-58: routing the music to the RØDECaster

## 1. Why nothing was heard

The `/audio` page was armed and working; its heartbeat shows why nothing was heard (`diagnosis.txt`):
- **Music was off.** It had been switched off in the Director.
- **The output was wrong.** It was RØDE Connect's virtual device, not the Duo.

The page itself asked for "the USB channel", which the Mac doesn't list.

## 2. The change (studio PR #46)

- **Automatic output:** the page picks **RØDECaster Duo Main Stereo** (USB 1) by itself.
- **Wrong outputs:** they get a warning with a one-click fix; Safari gets a notice.
- **Status and meter:** a status line and a live meter show what leaves the page.
- **▶ Test sound:** must move the USB 1 meter.
- **Volume:** a slider on the page; the show level rises to -18 dB.
- **Docs:** they name the real devices.

**Deployment:** the new pages were swapped into the live studio with no restart. The operator must reload `/audio`.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
