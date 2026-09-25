---
sow: zeoapp
n: 8
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r2-sow-03-06-design-renderer-gate-2026-09-25.md (steward ruling r2 s6 and s7.2, pre-schema brief, no n:), zeoapp#7"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: e7f3fab0
last_head_work_repo: d8dda077
open_questions:
  - id: zeoapp#8#o1-aqua-session
    q: "To the operator: zeoapp's AppKit suites need a logged-in GUI (Aqua) session for zeobuild on eng-uk-0006; today it has none (§2). May zeobuild be logged in by fast user switching and kept logged in, so the stream can run the suites inside that session?"
    status: OPEN
next_three_acts:
  - "operator: the Metal toolchain (ZEOAPP-SOW-06 §5), and o1 (a GUI session for zeobuild)"
  - "steward: s8 (the one SDK 27 deprecation) and s9 (the round-trip reading), which zeoapp#5 already implements"
  - "ZEOAPP: once those land, make verify on zeoapp#4's and then zeoapp#5's exact heads, recorded per the elders' SOW-41 ruling B.1"
ledger:
  - claim: model-pr-opened-draft
    state: PENDING
    commit: zeoapp@d8dda077
    check: "evidence ZEOAPP-SOW-08/model-pr5-runs.txt: on zeoapp#5's exact head d8dda077 on eng-uk-0006, the Makefile's document-model-tests recipe (-warnings-as-errors) exits 0: 6 fixtures from main decode, stay supported and re-encode to the same sorted-key JSON; levels 1-4 and body are 21/17/15/13/14 pt at weights 8/8/8/9/5. make verify is not yet green (Metal, o1, s8), so #5 stays a draft"
  - claim: appkit-suites-need-aqua-session
    state: FINDING
    commit: e7f3fab0
    check: "evidence ZEOAPP-SOW-08/model-pr5-runs.txt: document-tests exits 133 at OperatorDocumentTests.swift:243 'shared rich clipboard was not consumed' on zeoapp main (tree 23ce707b) and on #5's head alike; launchctl print gui/504 -> absent; the console user is the operator's admin account"
    gate: "the same suite, both trees, same host"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the operator (the Metal toolchain, and o1) and the steward (s8, s9) · **Lifecycle:** RECON · **Rev:** a

# ZEOAPP-SOW-08: the model PR is open, and the gate needs a GUI session

## 1. The model PR: zeoapp#5, a draft stacked on #4 (r2 s7.2, s6)

[zeoapp#5](https://github.com/rodriveracom/zeoapp/pull/5), head `d8dda077`, targets `zeoapp/gate-2026-09-25` because it needs `make verify`. After #4 merges, it is retargeted to `main`.

**The pure move.** Three pieces move into model-level files:
- `OperatorDocumentDisk`, from `OperatorDocumentStore.swift:32-64`;
- `OperatorWritingOwner`, from `OperatorWritingSync.swift:3-7`, into `OperatorWritingSource.swift`;
- the task-link appearance, from `OperatorTaskLinks.swift:4-27`.

Each moved block was checked by `diff` against its original lines. The four Makefile recipes that compiled the old files list the new ones as well.

**Heading levels 3 and 4.**
- `heading3` and `heading4` are valid from schema 5 only. Schemas 1–4 keep their contract.
- They use the system `title3` and `headline` styles.
- The export writes `###` and `####`.

**The round-trip test, as ZEOAPP-SOW-07 §5 reads r2** (pending s9):
- **The fixtures:** six documents, written by `main`'s own code on the build host with Xcode 27.1, covering every schema 1–4 feature. They're in `app/OperatorTests/Fixtures/documents-main-6b4c5dae/`, with the writer that made them.
- **The test:** each fixture must decode, stay `supported`, re-encode to identical sorted-key JSON, and decode back equal.
- **The result:** the suite compiles **from the model files alone** (so the split holds), and it **passes with `-warnings-as-errors`** on #5's exact head (`model-pr5-runs.txt`).

**My own mistake.** The first version didn't compile: I used `try` inside a non-throwing autoclosure. The build host caught it, and the fix is a second commit on the branch.

## 2. Finding: the AppKit suites need a GUI session that `zeobuild` doesn't have

**What happened.** The existing `document-tests` suite stops at `OperatorDocumentTests.swift:243` with "shared rich clipboard was not consumed". It fails **identically on `main` and on #5**, so #5 didn't cause it.

**Why.** On eng-uk-0006:
- `launchctl print gui/504` finds **no GUI domain** for `zeobuild`;
- the console user is the operator's admin account.

AppKit's shared pasteboard needs a logged-in Aqua session. The naked session's `ci/README.md` already said so: "AppKit suites need an unprivileged Aqua session; no permission to unlock the Operator's session is implied."

**So `make verify` needs three things before it can be green:**
1. the Metal toolchain (the operator's act; ZEOAPP-SOW-06 §5);
2. a GUI session for `zeobuild` (the operator's act; o1, here);
3. s8, the one SDK 27 deprecation (the steward's call).

**Why no act is written out here.** Getting the suites to run inside that session, for example as a LaunchAgent in `gui/504` started over SSH as `zeobuild`, is **unproven**. Once the session exists, I'll test it read-only first and report, before claiming it works.

**Proposed shape of o1:**
- the operator logs `zeobuild` in once, by fast user switching (or by Screen Sharing on the LAN), and leaves it logged in;
- `zeobuild` holds no credentials and isn't an admin;
- it never gets automatic login, which would weaken the host;
- after a reboot, logging it in again is the operator's act, as the boot prompt's operator act 10 already says.

## 3. Resume pointer

- **Resting status:** `HELD`. It waits on:
  - the operator: the Metal toolchain, and o1;
  - the steward: s8 and s9;
  - the elders: e1–e5.
- **Nothing is merged, and both PRs are drafts.** Each goes to the operator only with a green `make verify` on its exact head, recorded with its command, head, exit code and log sha256 (elders' SOW-41 ruling B.1).
- **Channel audit:** no decision exists only in chat.
