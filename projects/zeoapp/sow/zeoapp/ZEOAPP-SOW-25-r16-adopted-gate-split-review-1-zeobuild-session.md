---
sow: zeoapp
n: 25
rev: d
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-30
updated: 2026-10-01
requested_by: "the operator, adopting adviser note r16 whole: projects/zeoapp/briefs/zeoapp-adviser-note-r16-sign-review-1-prototype-out-gui-session-2026-09-30.md (#740 comment 5920008469)"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 3e805f56
last_head_work_repo: 6067fa5f
open_questions:
  - id: zeoapp#25#o1-zeobuild-session
    q: "Resolved: the operator logged zeobuild in ('done, we are in zeobuild'); the clipboard probe writes and reads, and make verify passes (§8)."
    status: RESOLVED
  - id: zeoapp#24#o3-review-1
    q: "To the operator: sign review 1, with the paste-ready block in §4 (it needs your credentials). Everything r16 §2 asked for before signing is in (§3)."
    status: OPEN
  - id: zeoapp#25#o2-gui-session
    q: "To the operator: a GUI session with zeobuild's session in front, unlocked and left alone for its length. Tonight's run found loginwindow in front of zeobuild's session, so no app could become active: every shot is faithful but none is key (§8). Also: review PR #26."
    status: OPEN
  - id: zeoapp#23#o1-routing
    q: "To ZEO-RT and the architect, under R-42, for the operator to adopt: routing inside a project, the timeline's entry kinds, and the request contract with r16 §4's two additions (a request id made on the Mac at the moment of asking; an acknowledgement that echoes the sha256 of the bytes it accepted)."
    status: OPEN
next_three_acts:
  - "operator: log zeobuild in again (o1), then give the GUI session (o2)"
  - "ZEOAPP: gate branch zeoapp/prototype-capture-2026-09-29 under the split make verify and open its PR; fix the meeting page, then the walkthrough in r16 §6.5"
  - "operator: sign review 1 (o3)"
ledger:
  - claim: pr27-green
    state: FINDING
    commit: 0609a4c3
    check: "evidence ZEOAPP-SOW-25/gate-runs/pr27-0609a4c-make-verify.result: exit 0 in 430 s under the no-window make verify; log sha256 01d6c97309aa8a942a93100c06e9ff2ad8e8fb027ce4ddee16cfce6950d465c4. Not captured yet: the margin bar and the timeline wait on a GUI session"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-6067fa5-green
    state: FINDING
    commit: 6067fa5f
    check: "evidence ZEOAPP-SOW-25/gate-runs/main-6067fa5-make-verify.result: exit 0 in 468 s under the no-window make verify; both SKIPPED lines in the log; log sha256 44e5c2b2d609b80c4ce01b300579c209571a18e509a510471ce28e01f3ad0734"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr26-green
    state: FINDING
    commit: 8bf85b09
    check: "evidence ZEOAPP-SOW-25/gate-runs/pr26-8bf85b0-make-verify.result: exit 0 in 431 s under the no-window make verify; the log carries both SKIPPED lines; log sha256 316d96f1f8a3c8cc5b2fa0a4d572e6e073685e0419af813312324dabee8d5e36"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pass-two-walkthrough
    state: FINDING
    commit: 8bf85b09
    check: "evidence ZEOAPP-SOW-25/pass-two/: 30 states and a 6-step walkthrough, faithful and not key; the walkthrough log shows the real selection, focus in the field, the draft kept through Esc and restored, and exactly one request sent to ducktyper; the margin bar does not draw"
    gate: "make screens with SCREENS_PROTOTYPE=1 SCREENS_WALKTHROUGH=1 on eng-uk-0006"
  - claim: prototype-absent-from-review-1
    state: FINDING
    commit: 6ea42350
    check: "strings on review 1's ZEOPlayground (eng-uk-0006, zeoapp-prepared.J4C7N5): OperatorPrototype, PrototypeNotes, 'Intro shot review', 'Ducktyper launch', ZEO_SCREENS_PROTOTYPE, OperatorScreens, ZEO_SCREENS_OUT and ZeoCapture all 0; the screens build's binary has OperatorPrototype 1 and 'Intro shot review' 2, so the probe does see them"
    gate: "strings -a on the prepared app, no build"
  - claim: gate-1e48daf-failed-no-session
    state: FINDING
    commit: 1e48daf
    check: "gate-1e48daf and gate-77f51f0 on eng-uk-0006: exit 2 at OperatorDocumentTests.swift:245 'shared rich clipboard was not consumed'; a probe writing NSPasteboard.general as zeobuild wrote false with an empty name; console user riverar since 2026-09-29 22:19"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` on the operator: PR #26, a GUI session with zeobuild in front, and signing review 1 · **Lifecycle:** ESCALATION · **Rev:** d

# ZEOAPP-SOW-25: r16 adopted; the gate split; review 1 ready to sign; and zeobuild without a session since the restart

## 1. What arrived

**Adviser note r16** is filed verbatim in `briefs/` at `74914887`, sha256 `4fdfc74dac299040ae9a389aa320484eef6d793e08d348878055d19a09d582ad`. It is marked `ADVICE`.

The operator's words: "operator here, the elders have spoken". He then answered ZEOAPP's questions. Verbatim:

| Question | The operator's answer |
|---|---|
| Do you adopt r16? | "Adopt r16 whole (Recommended)" |
| r16 §3.2: split make verify into verify (no windows) and verify-gui? | "Yes, split it (Recommended)" |
| When is the bounded GUI session on eng-uk-0006? | "Now, for 60 minutes" |
| Add the two release-note sentences r16 asks for now? | "Yes, add them (Recommended)" |

**Also read:** the operator's standing direction on #729 (5919279935), verbatim in part: "When an act needs my authority but not my credentials, do not ask me to run it: ask for a one-line yes, then run it yourself and post the evidence. When an act truly needs my credentials (the ruleset, a merge), put one paste-ready block or one link in the message itself".

## 2. Handoffs by owner (r16 §5)

From here on, ZEOAPP addresses each question to the person who decides it. It sends the council only questions that ask for advice.

| Question | Owner |
|---|---|
| zeobuild's session and GUI time on eng-uk-0006 | the operator, with POMAR for its windows |
| signing review 1 | the operator: it needs his credentials |
| the GitHub read identity | the operator: installing it is his act |
| routing, entry kinds, and the request contract | ZEO-RT and the architect propose; the operator adopts |
| when Pomar's CI issues receipts | POMAR |

## 3. r16 §2: review 1 before signing, settled without opening a window

1. **The prototype isn't in review 1.** None of its type names, fixture strings or `make screens`' driver strings are in review 1's binary. The same probe finds them in the screens build (ledger). The prototype is behind `#if ZEO_SCREENS`.
2. **`OperatorAsk` is compiled in, but nothing opens it.** It isn't behind `#if ZEO_SCREENS`. On `main`, its only caller is `OperatorPrototype.swift`, which is screens-only. The release notes say so.
3. **The app tree's hash is enforced in three places, not just stated.** `sign-package.sh:11` runs `validate_prepared`. That requires the receipt's `app_tree_sha256` to equal the manifest's (`scripts/release/common.sh:76–77`), and the app's actual tree digest to equal it too (`common.sh:70`), before anything is signed.
4. **The release notes now say:**
   - what he will find is today's product;
   - the redesign isn't in this build, and a check of the binary finds none of it;
   - the ask popover's code is compiled in, but nothing opens it.

   Their new sha256 is `38c14988c257b6551331e4c5687ad7b19c8e32f10d9db3eeff0a6b6b4e47eed2`, beside the prepared directory on eng-uk-0006.
5. **The release will refuse screens-only code from now on.** On branch `zeoapp/prototype-capture-2026-09-29` (`1e48daf`), `validate_app` calls a new `screens_free` check, so both `prepare.sh` and `sign-package.sh` refuse an app containing the prototype or the screens driver. Tested on eng-uk-0006: review 1 passes, and the screens build is refused, with the names it found.

   The first version piped `strings` into `grep -q` under `pipefail`. That can let a match through, because `strings` dies on SIGPIPE and the `!` turns the failure into a pass. It was rewritten before commit so that `grep` reads everything.

## 4. Review 1: the operator's block to sign it

It needs his credentials, so it is one paste-ready block. It is posted on #740 and kept at [`review-1/sign-block.md`](../../evidence/zeoapp/ZEOAPP-SOW-25/review-1/sign-block.md).

**What the block does:**
- it fetches the prepared directory and the notes from eng-uk-0006;
- it checks both sha256s;
- it writes his signing authorization for exactly `32fe86f6…`;
- it runs his installed `sign-package.sh`.

**Two paths are his, and ZEOAPP doesn't know them:** his installed release tool and his signing config.

## 5. The gate split, and why the first gates under it failed

**The split, on the branch** (`1e48daf`):
- **`make verify`** opens no window. The ask popover test, and the step that puts the recording companion panel on screen, each print `SKIPPED … runs in make verify-gui`.
- **`make verify-gui`** is the same gate with its window tests, then `make screens`. It gates release builds, and needs a GUI session.
- It is documented in `DEVELOPMENT.md` and `CONTRIBUTING.md`.
- **Also on the branch:** the Show all hover is no longer compared (r16 §6.3); the prototype's popover is drawn in-process for its composite, labelled; and the earlier capture fixes (`eafe571`, `7c9b145`, `92bf634`).

**The branch's gates failed, and not because of the split.** `gate-1e48daf` (exit 2, 221 s) and `gate-77f51f0` (exit 2, 201 s) both stop at `OperatorDocumentTests.swift:245`: "shared rich clipboard was not consumed". That test writes to the general pasteboard and reads it straight back. A probe writing to it as `zeobuild` got `wrote false`, with an empty pasteboard name.

**The cause.** Since the restart at 2026-09-29 22:19, the console user is `riverar`, and `zeobuild` has no GUI session. `launchctl print gui/<zeobuild>` refuses. So:
- every `make verify` fails, until `zeobuild` has a session again;
- no window can appear for a capture.

That also explains the GUI session granted at 21:29:41Z. The meeting-only run started at 21:32:41Z and produced nothing in eleven minutes, and ZEOAPP stopped it. ZEOAPP first put this down to the console locking. **That was wrong:** the lock reading belongs to riverar's session. **The whole session produced no screens.**

**The fix is the operator's act (o1): log `zeobuild` in again.** Logged in through fast user switching and left in the background, `zeobuild`'s test and capture windows stay out of riverar's session. That is close to r16 §3.1's separate display session. Whether ScreenCaptureKit can capture from a background session isn't known yet; the first capture run in the next GUI session will show it.

## 6. Other r16 items

- **A pre-commit typecheck hook (r16 §6.4).** ZEOAPP's worktrees share their `.git` with the naked session's checkout, which is read-only for ZEOAPP. A hook installed there would bind another session's commits, so there is none. Instead, every ZEOAPP commit goes through `tc-strict.sh`, which stops the commit when either configuration fails to typecheck. It did stop one this round.
- **The request contract (r16 §4)** goes to ZEO-RT and the architect, with its two additions (o-routing).
- **Pass two's meeting page is still broken.** Its fix, and the walkthrough in r16 §6.5 (including "Waiting to send"), need the GUI session.

## 7. Resting status

`BLOCKED` on `zeobuild`'s missing session (o1): no gate can pass, and no capture can run. Review 1 is ready for the operator to sign (o3).

**Channel audit:**
- r16 is filed verbatim;
- the operator's answers are quoted in §1;
- the pointer goes on #740.

## 8. Rev b: zeobuild logged in, the session, and PR #26

**The operator, verbatim:** "operator here, eng-uk is unlocked". Then, after ZEOAPP said that unlocking riverar's session wasn't enough: "done, we are in zeobuild".

**Checked before anything ran:**
- the console user is `zeobuild`;
- the clipboard probe writes and reads.

**The gate works again.** Branch `zeoapp/prototype-capture-2026-09-29`, gated under the new no-window `make verify`: exit 0 in 430 s on `77f51f0`, and again in 431 s on the final head `8bf85b09`. The logs show both SKIPPED lines.

**The GUI session.** It ran from 22:25Z to 22:40Z, using about 15 of the 60 minutes, and ended with nothing left running.
- **The meeting page's notes draw again.** The diagnostics logged a text container −60 points wide: SwiftUI's zero-width probe had reached the view's own container. The notes now measure on a copy.
- **The popover.** ZeoCapture's capture of the popover's own window returns the window server's composition, the page with the real popover over it, at the popover's size. That image goes beside the page as it is. In-process drawing got the glass wrong, so it is dropped.
- **r16 §6.5's walkthrough ran on one live window.** Select, ask, type, Esc, reopen, ⌘↩: the draft is kept through Esc and restored, exactly one request is sent to ducktyper, and the passage then reads "Waiting to send".
- **No shot has a key window.** `zeobuild`'s session had `loginwindow` in front, so macOS let no app become active, whether launched bare or through LaunchServices. Selections are grey, and nothing hovers.
- **After Esc and after sending,** the popover still reported itself shown 0.7 s later. It is to be rechecked with a key window.
- **The margin mark's bar doesn't draw.** The words beside the passage do. This is an open bug.

**The sheet:** [`pass-two/README.md`](../../evidence/zeoapp/ZEOAPP-SOW-25/pass-two/README.md). It has the walkthrough, with each step's logged facts, then all 15 states in both themes. It includes "Waiting to send" on the page and on the to-do (r16 §6.1).

**PR #26** carries the gate split, the release's `screens_free` check, the dropped Show all check, and the prototype and capture fixes. It is green on its exact head. **The last `verify-gui` run it follows: none yet.** It changes only the screens build and the release scripts, not the product's views.

**The next GUI session needs `zeobuild`'s session in front, unlocked, and left alone for its length** (o2). Then:
- the key-window captures;
- the margin bar;
- the popover's close, rechecked;
- the first `make verify-gui`.

## 9. Rev c: #26 merged, main green, and the session moved to another Claude account

**The operator, verbatim:** "we had to switch claude logins as we hit our weekly limits, continue where you left".

**Checked on resuming:**
- `gh api user` is `matorclawson`, and `git fetch` exits 0;
- the records are clean at `b26a6843`;
- nothing of ZEOAPP's was running on eng-uk-0006;
- `zeobuild` holds the console.

**#26 was merged by the operator** at 2026-10-01 01:57Z, so `main` is `6067fa5f`. **`make verify` on its exact head:** exit 0 in 468 s. This is the first gate on `main` under the split; the log shows both window tests skipped as designed.

**The margin mark.** Pass two's crops show no bar in any state, the accent "sent" and orange "couldn't send" included. So the fill drawn in the text view's `draw(_:)` never reached the screen, and faint colour was not the cause.
- **The fix,** on local branch `zeoapp/margin-mark-2026-10-01` (`4636844`): the bar is now a view of its own, beside the state words (which do show), and its colour is resolved in the view's appearance.
- It typechecks in both configurations. It is not pushed: its PR opens once a GUI session shows it drawing.

**The next GUI session** needs `zeobuild`'s session unlocked and in front. At this rev, `loginwindow` is in front of it and the session is locked.

**Still waiting on the operator:**
- that GUI session;
- signing review 1.

## 10. Rev d: PR #27, the margin mark and the council entry

**The operator, verbatim:** "operator here continue where you left". Nothing had changed on the issues or the PRs, and `zeobuild`'s session was still locked. So ZEOAPP took the next item that opens no window.

**PR #27** (prototype only, screens build only):
1. **The margin mark is a view of its own** (`4636844`, §9).
2. **A project timeline with one council entry** (r16 §4; state `project-timeline`, `0609a4c`):
   - one result ready for review, with its source line;
   - one adviser's observation: named, relayed by the architect, tagged **Advice**, and linked to the note it rests on;
   - the responsible seat's answer beside it: **Adopted**, with its reason;
   - the operator's decision as its own entry;
   - the rest under Activity.

   No record or ruling reference is printed. The seat appears only as the author of its answer. The entry kinds are a fixture until R-42's contract.

**Its gate on the exact head `0609a4c3`:** exit 0 in 430 s. **Neither change has been captured,** and the PR says so; both wait on a GUI session with `zeobuild`'s session unlocked and in front.

**ZEOAPP's capture script** no longer scales small images up. The popover compositions had been enlarged in the copy the sheet uses, and were restored by hand in `pass-two/`.
