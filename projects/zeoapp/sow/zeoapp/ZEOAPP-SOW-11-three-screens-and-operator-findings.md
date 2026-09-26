---
sow: zeoapp
n: 11
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "operator directives 2026-09-25 (§1, verbatim), ZEOAPP-SOW-10 o1 and o2, the elders' ruling r4 §3 condition 5 via ZEO-RT-SOW-50 §B (records/zeo-rt@29acc7c2)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 00a994a2
last_head_work_repo: 5e8c8559
open_questions:
  - id: zeoapp#11#o1-use-the-build
    q: "To the operator: install build Zeo-5e8c855 and the two stand-in snapshots (§6), and use Records, Threads, Today's band, markdown typing and meeting notes on the iMac. The verdict decides whether PRs #8 to #11 leave draft."
    status: OPEN
  - id: zeoapp#11#o2-pill
    q: "To the operator: with this build, record a meeting and switch to another app. Does the pill appear now? If not, run the read-only command in §5 and paste its output."
    status: OPEN
  - id: zeoapp#11#o3-design-roles
    q: "To the steward: rule on the UI / content / editable roles and the design-system file (docs/operator-design-system.md, PR #11), under steward r2 s3."
    status: OPEN
  - id: zeoapp#11#o4-app-test
    q: "To the operator: make verify does not run make app-test, which holds the playground's tests, the recording companion's among them, and app-test needs rg, which eng-uk-0006 lacks (§3). Should rg be installed for zeobuild, or the script fall back to grep, and should app-test join the gate?"
    status: OPEN
next_three_acts:
  - "operator: install and use the build (o1), and the pill check (o2)"
  - "steward: the design roles (o3)"
  - "ZEOAPP: fix what the operator finds; then roll the roles into the note editor and meetings"
ledger:
  - claim: gate-green-records-pr9
    state: FINDING
    commit: 00a994a2
    check: "evidence ZEOAPP-SOW-11/gate-runs/rec-3786182_make-verify.result: make verify on zeoapp PR #9 head 37861826a6842e4864dbe80f715dfbb8e6959508, eng-uk-0006, as zeobuild: exit 0 in 384 s; log sha256 0c812d19a9e8d6129696fdcb2f18f80e5cfa7fee0982b3359b5e837026720d1f"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: gate-green-threads-pr10
    state: FINDING
    commit: 00a994a2
    check: "evidence ZEOAPP-SOW-11/gate-runs/thr-3eb9848_make-verify.result: make verify on zeoapp PR #10 head 3eb9848f3e562e3a957deee4fb1657563f46d2f9, eng-uk-0006, as zeobuild: exit 0 in 387 s; log sha256 56b48532dfa7189de6f477266e04f15b9ad04b015df10b5815ec6c3768d4c511"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: gate-green-meetings-design-pr11
    state: FINDING
    commit: 00a994a2
    check: "evidence ZEOAPP-SOW-11/gate-runs/md-5e8c855_make-verify.result: make verify on zeoapp PR #11 head 5e8c85591b01d8b373fc4ca9ac638ea57613732a: exit 0 in 386 s; log sha256 111e3f9fdca6a6e92c345bfd536784c7f895ec199e7c275d1b00c2d9db87d9b2. The pill tests are in make app-test, which make verify does not run; on the same head it printed 'Recording companion panel tests passed.', then exited 2 because rg is not installed on eng-uk-0006 (md-5e8c855_make-app-test.log, sha256 36d499a1…2241)"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: build-for-the-operator
    state: PENDING
    commit: zeoapp@5e8c8559
    check: "evidence ZEOAPP-SOW-11/build.txt: Zeo-5e8c855.zip, 6099276 bytes, sha256 2af6593e958314001ec2ff21690d047d657920cc1d4de7313393eac7920071ce, ad-hoc signed, codesign --verify passes; the operator's use is the check"
  - claim: seat-attribution-claimed
    state: FINDING
    commit: 00a994a2
    check: "zeoapp 3eb9848: app/Operator/OperatorThreadsStore.swift senderProven; OperatorThreadsStoreTests asserts m1 to m3 claimed, m4 (operator, seat_claimed false) proven, and a local reply proven"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the operator's use of the build · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-11: all three screens, markdown typing, and the operator's findings

## 1. The operator's words, verbatim

**On the dictation build (ZEOAPP-SOW-10 §4), in chat:**

> operator here, yes the headings look great. ❯ scp rodbot@mac-mini:/Volumes/ZeoWork/tmp/zeoapp/builds/Zeo-7afb3ed.zip ~/Downloa❯ mkdir -p ~/Applications/Zeo-7afb3ed && ditto -x -k ~/Downloads/Zeo-7afb3ed.zip ~/Applications/Zeo-7afb3ed/ds/

**His answers to my two questions, in chat:**

> The user answered: "Which of the three screen mocks (ZEOAPP-SOW-03/mocks/zeoapp-console-mocks-v1.html) do you approve for building now? Your Sept 9 rule says no SwiftUI for a screen before its mock is approved."=""operator here, your mock has problems rendering unicode, for example Ruling r1 Â§4.4. Keep this in mind when building. We must be able to support drag and drop to reorder elements on all 3 screens, and also the app must support markdown, i should be able to do # hello instead of going to the ui, find the header 1 and then type. Markdown must be a first class citizen and it should be a joy to work on markdown and enable fast typing. Thus, implement all 3. Also the whole ui worflow must be very intuitive, hot keys, drag and drop, clicking, be very snappy. The design language also needs to differentiate better between what is UI, what is content, what is editable, etc"", "When you record a meeting and switch to another app, does the floating pill appear in this build?"="No pill appears". Read the answers carefully — they may request clarification, changes, or that you not proceed — and follow what they actually say.

**On the merges, in chat:** "operator here, both prs are merged and the elders have spoken". The merges, from GitHub:
- PR #6 merged at 2026-09-25T16:21:07Z, as `dc7c38e2`;
- PR #7 merged at 16:36:49Z, as `c9b4548b`.

`main` is `c9b4548b`.

## 2. What his findings mean, and what I did

**Headings (SOW-10 o2).** Approved: "yes the headings look great". o2 is closed.

**Dictation (SOW-10 o1).** He dictated into a note and the words were inserted, so the test passed on what it checks. **One error was mine.** My test step said "the level moves", but the note dictation control has no level meter; only the meeting recorder's pill has one. o1 is closed as passed, and the missing meter is a wish, not a fault.

**"Also i thought that we had support for markdown."** Markdown typing is built and green in PR #8. It was not in the dictation build, which was cut from #6.

**The pill: "No pill appears".**
- The panel's settings are right: `hidesOnDeactivate` false, level `.statusBar`, all Spaces.
- **The one cause I can find in the code:** the panel restores a frame saved by name. AppKit does not pull a borderless panel back on screen, so a frame saved on a display arrangement that no longer exists would leave the pill off every screen.
- **The fix** (`ff0c677`, PR #11): a saved place is kept only if it lies wholly on a screen; otherwise the pill goes to the main screen's right edge. It comes with four placement tests.
- **This is a hypothesis until he checks it** (o2).

**Meetings → a meeting → Create notes: "very strange … not well done".**
- **What was wrong:**
  - "Create notes" opened a sheet with a second "Create notes" button.
  - When the local model was missing, that button opened a second sheet on top of the first, with a third "Create notes".
  - Notes saved earlier were never shown again: each visit offered to create them afresh.
  - The result was a fixed, read-only panel.
- **The fix** (`af17930`, PR #11): one click.
  - Saved notes open as they are; otherwise they are prepared at once.
  - A missing model downloads inside the same sheet.
  - The notes are selectable and copy as Markdown (⇧⌘C). Pasted into a note, they arrive formatted (#8).

**"it is still super clunky and we have not done anything that we wanted for today".** This SOW builds all three screens he asked for (§3), each with drag to reorder and keyboard control.

**The mocks' Unicode.** The v1 mocks file has no `<meta charset>`, so a browser that guesses Latin-1 shows `§` as `Â§`. It is a fault in the mock only. The design-system file now requires UTF-8 everywhere and a charset in every HTML mock. Threads' test asserts that `§`, `—` and `«»` survive.

## 3. The screens, in four stacked PRs

All four PRs are drafts. They merge in order, and each shows only its own commits once the one below it has merged.

| PR | Branch | What | Gate on its exact head |
|---|---|---|---|
| #8 | `zeoapp/markdown-editor-2026-09-25` | markdown as you type, and rendered paste | `a4c56114`, exit 0, 375 s, log `00a6ec0e…` (in the PR) |
| #9 | `zeoapp/records-2026-09-25` | Records (⌘1) and Today's "Waiting on you" band | `37861826`, exit 0, 384 s, log `0c812d19…` |
| #10 | `zeoapp/threads-2026-09-25` | Threads (⌘2), with seats shown as claimed (§4) | `3eb9848f`, exit 0, 387 s, log `56b48532…` |
| #11 | `zeoapp/meetings-design-2026-09-25` | the pill, meeting notes, and the design roles (§5) | `5e8c8559`, exit 0, 386 s, log `111e3f9f…`; the pill tests pass under `make app-test`, which then stops on the missing `rg` (below) |

**Each screen's data is a labelled stand-in until the runtime serves it (contract v1):**
- Records reads a snapshot of this records repo (`scripts/records-standin-snapshot.sh`):
  - `records/zeoapp@521967ff`;
  - 4,298 records;
  - 29 over 1 MB, which are listed but not read.
- Threads reads issues #740 and #729 (`scripts/threads-standin-snapshot.sh`): 2 threads, 107 messages, taken 17:48:44Z.
- Replies written in Threads stay on the Mac and say so.
- The app holds no credential.

**Two gates were stopped by me, not failed:**
- `ff0c677` (pill) and `a6299dd` (design) were queued, then overtaken when ZEO-RT's answer (§4) changed Threads;
- the pill run was killed mid-build;
- neither was recorded as a result.

The first Threads gate ran on `e85964b`: exit 0, 393 s, log `0e853288…`. That head is superseded by `3eb9848`, which adds §4.

**A gap I found in the gate: `make verify` does not run `make app-test`,** which is where the playground's tests live, the recording companion's among them. I ran it on PR #11's head:
- the companion tests passed, including the new placement cases;
- it then exited 2, because `rg` (ripgrep) is not installed on eng-uk-0006 and `test-playground-v14.sh` calls it for static checks.

The log is `gate-runs/md-5e8c855_make-app-test.log`. Whether to install `rg` for `zeobuild`, or have the script fall back to `grep`, and whether `app-test` joins the gate, is for the operator; it touches the venue and the gate's scope.

## 4. Seat attribution is claimed (the elders' r4 §3 condition 5)

**ZEO-RT told ZEOAPP** in a direct session message, which I checked against the record before acting:
- **The record:** `records/zeo-rt@29acc7c2`, ZEO-RT-SOW-50 §B, lines 104–109;
- **the ruling:** the elders' r4 as ZEO-RT received it, sha256 `3847b2f25c08608737a18b9d4eaeb96445f8bdea37862bd65488c6f89fc3faae`. Its §3 item 5 reads: "zeoapp then shows seat attribution as claimed, and ZEO-RT tells ZEOAPP."
- **The reason:** every seat runs as `rodbot`, so a seat's `from.seat` is what the seat asserts, recorded as `seat_claimed`.

**What changed** (`3eb9848`):
- Every message whose sender is not proven shows "(claimed)" after the seat's name, with a help text explaining why.
- **Proven means:** a reply the operator wrote on this Mac, or `from.seat == "operator"` with `seat_claimed == false`. A missing field reads as a claim.
- ZEO-RT confirmed the runtime sets `seat_claimed: false` only on operator.sock, and never omits the field.
- The stand-in marks every message `seat_claimed: true`.

## 5. The design language: UI, content, editable

**He asked** that "the design language also needs to differentiate better between what is UI, what is content, what is editable".

**Steward r2 s3** made ZEOAPP the owner of the design-system file, with the steward ruling on changes. `docs/operator-design-system.md` (PR #11) writes up `OperatorPalette` and proposes three roles:
- **UI:** chrome grey, system type, not selectable.
- **Content:** paper, a 3 pt leading rule in its source's colour, selectable, no caret.
- **Editable:** the only white surface, with a hairline at rest and the accent when focused.

**Where they apply now:**
- Records, Threads and the Today band;
- the note editor and meetings follow after his verdict and the steward's ruling (o3).

**Still owed:** the Things 3 comparison screenshot, which only his Mac can take.

**Pill diagnosis (o2), if it still fails.** This command is read-only; he runs it on the iMac:

```sh
defaults read org.zeroemployee.zeo.operator "NSWindow Frame ZEO Recording Companion"
```

## 6. The build, and how to install it

**The build** is from PR #11's exact head, `5e8c8559`. It contains #8 to #11 and passed `make verify` there. It is ad-hoc signed and has never been launched (`build.txt`).

| File on matormini, in `/Volumes/ZeoWork/tmp/zeoapp/builds/` | Bytes | sha256 |
|---|---|---|
| `Zeo-5e8c855.zip` | 6,099,276 | `2af6593e958314001ec2ff21690d047d657920cc1d4de7313393eac7920071ce` |
| `standin-records.zip` | 27,760,572 | `c75080a2612d7799aca431535b481b82c2571b950bb8672fbe25a5cc9296b6d9` |
| `standin-threads.zip` | 159,211 | `4d61e79d06fd1fe687276a9fee0cdaca0e27e5c9afc11bcc8eb07ad90f51e58e` |

**On the iMac, in Terminal.** The operator pulls the files; nothing is pushed to the iMac.

```sh
scp rodbot@mac-mini:/Volumes/ZeoWork/tmp/zeoapp/builds/{Zeo-5e8c855.zip,standin-records.zip,standin-threads.zip} ~/Downloads/
shasum -a 256 ~/Downloads/Zeo-5e8c855.zip ~/Downloads/standin-records.zip ~/Downloads/standin-threads.zip   # expect the three above
mkdir -p ~/Applications/Zeo-5e8c855 && ditto -x -k ~/Downloads/Zeo-5e8c855.zip ~/Applications/Zeo-5e8c855/
S="$HOME/Library/Application Support/Zeo/StandIn"; mkdir -p "$S"
ditto -x -k ~/Downloads/standin-records.zip "$S/" && mv "$S/records-standin" "$S/records"
ditto -x -k ~/Downloads/standin-threads.zip "$S/" && mv "$S/threads-standin" "$S/threads"
open ~/Applications/Zeo-5e8c855/Zeo.app
```

The app goes into its own folder, so it replaces nothing. The snapshots are data only: nothing in them runs, and they hold no credential.

**What to try:**
1. **⌘1 Records.**
   - Open a stream and read a record.
   - Click a link to another record.
   - Drag a project or a stream to a new place.
   - Filter with ⌘L.
2. **Today.** The "Waiting on you" band sits above the list. Click a ruling to send, a blocked seat, or a thread.
3. **⌘2 Threads.**
   - Drag a thread to a new place.
   - Move through messages with ↑↓, collapse with ← and expand with →, and jump to the next unread with U.
   - Press R to reply, type some markdown, and send with ⌘↩. The reply stays on this Mac and says so.
   - Seats read "(claimed)"; your own replies don't.
4. **Markdown in any note:**
   - type `# hello`, `## `, `- `, `1. `, `> `, `**bold**`;
   - ⌘Z straight after a conversion gives back what you typed;
   - paste markdown and it arrives formatted.
5. **Meetings:** open a meeting and click Create notes once. Saved notes open at once; ⇧⌘C copies them as markdown.
6. **The pill (o2):** record a meeting, then switch to another app.

## 7. Resume pointer

- **Resting status:** `HELD` on o1 and o2 (the operator) and o3 (the steward).
- **Then:**
  1. the operator's findings become fixes;
  2. PRs #8 to #11 leave draft for his review in order;
  3. the roles are rolled into the editor and meetings.
- **Channel audit:**
  - the operator's words are in §1;
  - ZEO-RT's are summarised in §4, against its record;
  - pointers go on #740;
  - no decision exists only in chat.
