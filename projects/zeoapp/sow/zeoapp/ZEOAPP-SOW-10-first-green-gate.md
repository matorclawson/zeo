---
sow: zeoapp
n: 10
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r3-sow-07-08-deprecation-round-trip-heading-2026-09-25.md (steward ruling r3, pre-schema brief, no n:), zeoapp#9, operator directive 2026-09-25"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: b64885f7
last_head_work_repo: 2ddc71a0
open_questions:
  - id: zeoapp#10#o1-dictation-test
    q: "To the operator: the dictation test on the iMac with build Zeo-7afb3ed (§4). Its result lets zeoapp#6 leave draft for his review."
    status: OPEN
  - id: zeoapp#10#o2-level-four
    q: "To the operator: does heading level 4 read right in the sample (§3)? It sits beside a bold phrase of the same size."
    status: OPEN
next_three_acts:
  - "operator: the dictation test (§4) and the level-4 sample (§3)"
  - "ZEOAPP, on a passed dictation test: mark zeoapp#6 ready for the operator's review; after it merges, retarget #7 to main"
  - "ZEOAPP: the records slice's first PR, against the labelled stand-in, after the operator's verdict on the records mock"
ledger:
  - claim: native-gate-green-pr6
    state: FINDING
    commit: b64885f7
    check: "evidence ZEOAPP-SOW-10/gate-runs/pr6-7afb3ed_make-verify.result: DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer NO_LAUNCH=1 make verify on zeoapp#6 head 7afb3ed1f85fad20706ab6da65e0f5435a3e5ff4, eng-uk-0006, as zeobuild with its GUI session: exit 0 in 380 s; log sha256 e7f08c0f573297c77f5fd4950a7a41cde42e42f9e02506f223380f304d6f31ef (the log beside it hashes to that)"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: native-gate-green-pr7
    state: FINDING
    commit: b64885f7
    check: "evidence ZEOAPP-SOW-10/gate-runs/pr7-2ddc71a_make-verify.result: make verify on zeoapp#7 head 2ddc71a079503eced48cd13dfa221be080c8aeea: exit 0 in 371 s; log sha256 6c3dd0bcf34720965b3d1def028d8b5bbc4473ae210003552c671a7c3f57a9f1; the model suite reports levels 1-4 and body at 21/17/15/14/14 pt and saves as the same bytes twice"
    gate: "make verify, recorded per the elders' SOW-41 ruling B.1"
  - claim: dictation-build-ready
    state: PENDING
    commit: zeoapp@7afb3ed1
    check: "evidence ZEOAPP-SOW-10/dictation-build.txt: /Volumes/ZeoWork/tmp/zeoapp/builds/Zeo-7afb3ed.zip on matormini, 5788079 bytes, sha256 bc31201cf20014cf99f32c5bd768bdad77f74375069c0b7f1d2b028b923eefd3, ad-hoc signed, codesign --verify passes; the operator's dictation test is the check"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the operator's dictation test and his eye on level 4 · **Lifecycle:** RECON · **Rev:** a

# ZEOAPP-SOW-10: zeoapp's native gate is green for the first time

## 1. The build host is back

- **The operator, in chat, 2026-09-25, verbatim:** "operator here, the device is back online".
- **The host's own readback, as `zeobuild`:**
  - up 1 day, so it wasn't rebooted, only offline;
  - the console user is `zeobuild`, and its GUI domain is present;
  - the battery is charged;
  - the disk is at 63%;
  - `xcodebuild -showComponent MetalToolchain` reports `Status: installed`.

So all three of ZEOAPP-SOW-08's blockers for the gate were cleared by the operator: the Metal toolchain, a GUI session for `zeobuild`, and the host itself.

## 2. zeoapp#6: four runs to green, one cause fixed per run

All four runs used `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer NO_LAUNCH=1 make verify` on eng-uk-0006, as `zeobuild`. Every run's log and result are in `gate-runs/`, and each log hashes to the sha256 its result records.

| Head | Exit | What stopped it | The fix |
|---|---|---|---|
| `1599f488` (run 1) | 2 | SwiftTerm's Metal shader: "missing Metal Toolchain", although the component reported installed | `zeobuild`'s own `xcrun` cache was stale. `xcrun --kill-cache` (the user's own cache only) found the installed tool. No code change. |
| `1599f488` (run 2) | 2 | `OperatorConsole.swift:5`, "no such module 'ZEOConsoleRenderer'" | SwiftPM 6.4 puts the module straight into the bin path (`.build/out/Products/Release`), with no `Modules/` folder. **Commit `5e518c9f`:** 15 build scripts search both places. |
| `5e518c9f` | 2 | `VoiceReply.swift:89`: Swift 6.4's `#ImplicitStrongCapture`, an error under `-warnings-as-errors` | **Commit `7afb3ed1`:** `Task { [self] in` makes the task's existing strong capture explicit. No behaviour change; the callback stays `[weak self]`. |
| **`7afb3ed1`** | **0** | nothing. 380 s, log `e7f08c0f…` | |

**What the green run passed:**
- `ci-static` and the toolchain pin;
- all the editorial suites;
- every native suite, including the AppKit ones that failed without a GUI session in ZEOAPP-SOW-08;
- the app build, with the Metal shader;
- the renderer's `swift test`: 4 tests, 0 failures.

**#6 now holds three commits,** each caused by the Xcode 27.1 pin: the `installTap` replacement, the module path, and the explicit capture. Its description records this run. It stays a draft until the operator's dictation test (steward r3 §2).

**A correction to ZEOAPP-SOW-07 §4, which is mine.** SOW-07 said the 27.1 pin costs "exactly one diagnostic across all 23 compiles of the gate's recipes". That was true of the Makefile's recipes. **The gate also runs the app build scripts, which I hadn't surveyed,** and they add one more (`VoiceReply.swift:89`). I found it by typechecking all three build configurations (playground, console, shell) at the app's own target, macOS 14. After the fix, all three show **zero diagnostics under `-warnings-as-errors`**.

## 3. zeoapp#7: stacked on #6, and green

- **Why it's stacked.** #7 (`.sortedKeys` and level 4) can only be green with #6's fixes. #6 was merged into it with a **merge commit**, so no pushed history was rewritten, and #7's base is now `zeoapp/voice-tap-2026-09-25`.
- **The run:** `make verify` on head `2ddc71a0` gave **exit 0** in 371 s, log `6c3dd0bc…`. The model suite reports levels 1–4 and body at **21/17/15/14/14 pt** (weights 8/8/8/8/5) and "save as the same bytes twice".
- **The level-4 sample for the operator's eye** (steward r3 §4), in `heading-sample/`:
  - `heading-levels-light.pdf` and `heading-levels-dark.pdf`, rendered by the app's own adapter from #7's tree;
  - the program that drew them is beside them.

  **What to judge:** level 4 (14 pt semibold) sits next to a bold phrase in body text (14 pt bold). o2 asks whether that reads right.

## 4. The dictation test: the build is ready (steward r3 §2)

**The build** was made by the green run on #6's exact head. It is ad-hoc signed and never launched (`dictation-build.txt`):
- on matormini: `/Volumes/ZeoWork/tmp/zeoapp/builds/Zeo-7afb3ed.zip`;
- 5,788,079 bytes;
- sha256 `bc31201cf20014cf99f32c5bd768bdad77f74375069c0b7f1d2b028b923eefd3`.

**On the iMac, in Terminal.** The operator pulls it, and nothing is pushed to the iMac. Use the same route to matormini as always:

```sh
scp rodbot@mac-mini:/Volumes/ZeoWork/tmp/zeoapp/builds/Zeo-7afb3ed.zip ~/Downloads/
shasum -a 256 ~/Downloads/Zeo-7afb3ed.zip     # expect bc31201cf20014cf99f32c5bd768bdad77f74375069c0b7f1d2b028b923eefd3
mkdir -p ~/Applications/Zeo-7afb3ed && ditto -x -k ~/Downloads/Zeo-7afb3ed.zip ~/Applications/Zeo-7afb3ed/
open ~/Applications/Zeo-7afb3ed/Zeo.app
```

It goes into its own folder, so it replaces nothing.

**The test,** as ZEOAPP-SOW-09 §5 wrote it:
1. Open a note: Today, then any to-do with notes, or a new document.
2. Click in its text, then click **Dictate** (the microphone symbol) or press **⇧⌘D**.
3. Allow the microphone and speech-recognition prompts. That is the operator's act at the screen.
4. Say "Testing zeoapp dictation, one, two, three".
5. **Expected:** while you speak, the control reads **Stop dictation** and the level moves. When you stop, the words are inserted at the cursor.
6. **A failure is** "The microphone could not be started", no level movement, or nothing inserted.

**Notes:**
- The app isn't connected to a runtime, so the org screens show offline. Dictation into a local note doesn't need the runtime.
- An ad-hoc build asks for its privacy grants again with every new build (ZEOAPP-SOW-09 §6).

## 5. Resume pointer

- **Resting status:** `HELD`, on the operator's dictation test (o1) and his eye on level 4 (o2).
- **Then:**
  1. #6 becomes ready for his review; he approves and merges;
  2. #7 is retargeted to `main`, and its gate runs again on the new head;
  3. the records slice's first PR, after his verdict on the records mock.
- **Still open elsewhere:** the elders' r3 §9, and the signing identity (ZEOAPP-SOW-09 o2).
- **Channel audit:** the operator's words are quoted in §1, and no decision exists only in chat.
