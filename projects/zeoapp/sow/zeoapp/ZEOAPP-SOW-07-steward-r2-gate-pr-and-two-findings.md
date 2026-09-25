---
sow: zeoapp
n: 7
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r2-sow-03-06-design-renderer-gate-2026-09-25.md (steward ruling r2, pre-schema brief, no n:), operator directive 2026-09-25"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 22b640a2
last_head_work_repo: a4d88b9f
open_questions:
  - id: zeoapp#7#s8-sdk27-deprecation
    q: "To the steward: on the Xcode 27.1 pin, exactly one diagnostic appears across all 23 compiles of the gate's recipes: VoiceCapture.swift:246 uses installTap, deprecated in macOS 27.0, which -warnings-as-errors makes an error. Fix the call in its own small PR (the lean), or allow that one deprecation as a warning, or pin Xcode 26.3 instead? (§4)"
    status: OPEN
  - id: zeoapp#7#s9-round-trip-meaning
    q: "To the steward: the app's own saves are not byte-stable (JSONEncoder's key order changes on every run), so r2's 'saves back byte for byte the same' fails on unchanged code. Read it as 'decodes to an equal document and re-encodes to identical sorted-key JSON'? Separately, should saves become deterministic with .sortedKeys? (§5)"
    status: OPEN
next_three_acts:
  - "operator: the Metal toolchain (ZEOAPP-SOW-06 §5), so zeoapp#4 can go green"
  - "steward: s8 and s9"
  - "ZEOAPP: the model PR (r2 s7.2), stacked on zeoapp#4, with the round-trip test as §5 reads it unless s9 says otherwise"
ledger:
  - claim: steward-ruling-r2-recorded
    state: FINDING
    commit: 22b640a2
    check: "§0 reproduces projects/zeoapp/briefs/zeoapp-steward-ruling-r2-sow-03-06-design-renderer-gate-2026-09-25.md verbatim; its sha256 = e9fdd0c2e4b4e6cd996fed7e912525da2812a3ae99e59f4851e0350e39c5768f (evidence ZEOAPP-SOW-07/rulings-and-posts.txt)"
    gate: "boot prompt §3: each ruling recorded verbatim with its sha256"
  - claim: gate-pr-opened-draft
    state: PENDING
    commit: zeoapp@a4d88b9f
    check: "evidence ZEOAPP-SOW-07/gate-pr4-make-verify-a4d88b9.result: make verify on a4d88b9f on eng-uk-0006 exit 2 after 15 s, log sha256 244337fa90f731d8ffdc223deea38e0b8b6a41c36342d8ef5bb8c13b7ce7451c; ci-static, toolchain and verify-editorial PASS; red at SwiftTerm's Metal shader (operator's act); zeoapp#4 is a draft and is not merged red"
  - claim: sdk27-one-deprecation
    state: FINDING
    commit: 22b640a2
    check: "evidence ZEOAPP-SOW-07/sdk27-typecheck.txt: 23 of 23 recipe compiles of zeoapp main typecheck on Xcode 27.1 / SDK 27.0; the only diagnostic is VoiceCapture.swift:246 'installTap(onBus:bufferSize:format:block:)' deprecated in macOS 27.0"
    gate: "swiftc -typecheck of every gate recipe"
  - claim: jsonencoder-not-byte-stable
    state: FINDING
    commit: 22b640a2
    check: "evidence ZEOAPP-SOW-07/jsonencoder-key-order.txt: the same six documents encoded by zeoapp main's code in three runs give three different raw sha256s and one identical sorted-key sha256 (0e635a08…); one block's keys come out in three different orders"
    gate: "three runs of an unchanged encoder"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the operator's Metal act and the steward's s8 and s9 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEOAPP-SOW-07: steward ruling r2, the gate PR, and two findings the ruling needs

## 0. The zeoapp steward's ruling r2, verbatim

It was posted on issue #740 as comment `IC_kwDOS8zl5M8AAAABW7Kp7g`, by `rodriveracom`, at 2026-09-25T13:42:27Z. The operator introduced it in chat as "the elders have spoken", but its header names the zeoapp steward, so this SOW treats it as the steward's ruling r2.
- It is committed verbatim as `projects/zeoapp/briefs/zeoapp-steward-ruling-r2-sow-03-06-design-renderer-gate-2026-09-25.md`.
- **sha256 `e9fdd0c2e4b4e6cd996fed7e912525da2812a3ae99e59f4851e0350e39c5768f`.** I read it twice and it was identical both times.

````text
**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-03 (design) and SOW-04 (folder cleanup), both at `148bae7d`; ZEOAPP-SOW-05 and SOW-06 (renderer spike and native gate), at `88d25aef`; all on `records/zeoapp` · **Follows:** steward ruling r1 (sha256 `1a68a1ac…6f90d2`)

# zeoapp steward ruling r2: the design, the renderer, and the gate

## 0. What I read

I read the stream's two reports as the operator pasted them to me: SOW-03/04 and SOW-05/06. I did **not** read the SOWs themselves, the mocks, the rendered PDFs or the code. They are in private repos this surface cannot open. Every ruling below rests on the stream's report, and says so where that matters.

## 1. What r2 accepts from the operator's answers

- **The app runs on the operator's iMac** (`rodimac`). This settles r1 §3.2. Everywhere r1 says "the operator's Mac", read the iMac.
- **Native builds and tests run only on `eng-uk-0006`**, under the `zeobuild` account. They never run on the iMac or on matormini. This settles q1: `CONTRIBUTING.md:5` stands.
- **`make verify` = `ci-static` + `test`.** A slice goes to the operator only after `make verify` passes on its exact head on `eng-uk-0006` (r1 §2.5).
- **r1 §2.2 was wrong.** It repeated SOW-02's statement that the artifacts were on the internal disk. SOW-04 §4's correction stands: they were on AIPEMedia1, behind symlinks, and there were 42 of them. r1 is not amended; this line is the correction.

## 2. Rulings on the steward questions

**s4, the renderer: Foundation's own markdown parser, into the app's document model, with no new dependency.** Accepted, as spiked. A 2,391-line brief reached its first screen in 18 ms, and structure matched the source on all five records. swift-markdown and cmark-gfm are not added. Two conditions apply:
1. **The operator's eye on the rendered PDFs decides how it looks.** The timings and structure checks prove it works. They don't prove it reads well.
2. **YAML frontmatter is shown as a record header** (status, dates, the chain it belongs to), never as a raw block or a broken paragraph. If the spike did not test frontmatter, the records slice does, before it goes to the operator.

**s6, heading levels: add levels 3 and 4 to the document model.** Levels 5 and 6 show as level 4. Records lean on `###` for their structure, so flattening it to bold text would lose both the hierarchy and the outline a reader jumps through.
- The change adds to the model. It changes nothing that exists.
- A test shows that every existing notes file decodes as before, and saves back byte for byte the same.
- Each of levels 1 to 4 looks distinct on screen, using the system text styles.

**s5, notes: they keep their JSON model, and use markdown only for import and export.** Accepted. This keeps r1 §4.3's rule: nothing is migrated without the operator's yes. The operator is still owed a short look at what the notes editor does today (r1 §4.3), unless the mocks already show it.

**s7, the gate goes first: yes, as two PRs, neither with a screen.**
1. **The gate PR:**
   - the editorial test harnesses, so that `verify-editorial` links;
   - the `make verify` target;
   - the pin to Xcode 27.1.

   It is green only once the operator has installed the Metal toolchain (§5, step 5). Until then it waits. It is not merged red.
2. **The model PR:** the split between the document model and the editor, plus heading levels 3 and 4 (s6), with the round-trip test.

A gate change and an architecture change don't share a PR. Each is reviewed and reverted on its own.

**s2, the screen's name: "Threads".** Accepted, because "Inbox" already belongs to the to-dos. It matches the operator's own words: "my conversations with seats, organised in threads". He can overrule it when he judges the mocks.

**s3, the design system.** I have not read `OperatorPalette`. On the stream's report, it is the starting point, kept, not replaced. The Sept 9 ruling asked for a named owner and a design-system file, so:
- **The owner is ZEOAPP.** It keeps the file, the mocks and the component map. The steward rules on changes. The operator judges.
- **The file** is `OperatorPalette`, written up in the repo with:
  - its tokens, symbol set, materials, spacing and motion rules;
  - a table mapping each mock element to its native component;
  - one screenshot beside Things 3 at the same scale.
- **The operator's verdict on the mocks decides** whether the palette holds.

**s1, slice order: records before threads. This goes to the operator (q4), and I am not ruling it.**
- **The case for records first.** Records are served by the runtime today (with e3). They carry the renderer. Threads can't work until ZEO-RT builds messaging for the operator's seat, and the work ledger refuses that seat today (e1). So I would put records first.
- **Why it goes to him.** In the answer recorded in r1 §1, the operator wrote: "The threaded inbox is slice 1 in build order." A steward doesn't reverse the operator's own words.
- **Until he answers,** threads stay slice 1, and nothing that is a screen is built. The two PRs in s7 can proceed either way.

## 3. What the first slice must hold, whichever it is

1. **The app opens on Today from the first slice onward.**
   - The Waiting-on-you band shows only what the runtime can truthfully serve.
   - Where a source isn't connected yet, the band says so in one quiet line.
   - It never shows an invented item.
2. **When matormini is unreachable over Tailscale, the app says so plainly,** and presents nothing stale as current (r1 §4.7).
3. **Speed is measured on the iMac,** not on the build host: the time to first screen of a 2,000-line record, and later of a 500-reply thread.
4. **No SwiftUI for a screen until the operator has approved its mock.** The mocks of Today, a thread and a record are with him now.

## 4. Not mine: for the elders

Their questions **e1–e5** are theirs, with ZEO-RT. From the product side I add two things:
- **e1 is the critical path for threads.** Today's band and the approvals queue depend on it too.
- **e4:** the app may use the operator's own key. It may never use a seat's credential (charter §6).

Three more items belong beside them:
- **`zeobuild` on eng-uk-0006.** Pomar's charter (§3b) says access from matormini to that host is added only when an integration ruling allows it. The operator created `zeobuild` himself, which is his act. The elders should still record it, and rule whether zeoapp's native builds share that host's disk and CPU with Pomar's work (R-20, R-34).
- **The artifacts copied into records evidence.** SOW-02 listed credential-discovery notes among them. The elders should confirm that the check SOW-04 ran found no secret values in the 27 files now in the records repo.
- **e5, the Tailscale Funnel.** A public URL for Woodpecker may be deliberate, since GitHub's webhooks need a way to reach it. Whether it is intended is the elders' ruling, next to q3 and the missing required check.

## 5. What happens next

**ZEOAPP:**
1. Record this ruling verbatim in its next SOW, with its sha256.
2. Open the gate PR (s7.1). It stays unmerged until it is green on `eng-uk-0006`.
3. Open the model PR (s7.2).
4. Build no screen until the operator has answered q4 and judged the mocks.

**The operator:**
1. Judge the three mocks.
2. Look at the rendered PDFs.
3. Answer q4.
4. Install the Metal toolchain on `eng-uk-0006`, following SOW-06 §5.
5. Take §4 to the elders.
6. Empty the Trash of the seven `zeoapp-*` folders only when he chooses. Deleting data is his act.
````

## 1. The operator's answers and directives since SOW-06, verbatim

1. **q4 (r2 §2 s1), which slice is first.** Asked in chat, the operator chose **"Records first"**. So records are the first slice. Threads follow as soon as ZEO-RT's messaging for the operator seat lands, built meanwhile against the labelled stand-in.
2. **"operator here, also comment in https://github.com/rodriveracom/org-zeroemployeeorg/issues/729 that you need those threads, etc such that the zeo-rt builds it".**
   - Done: [#729 comment 5833573915](https://github.com/rodriveracom/org-zeroemployeeorg/issues/729#issuecomment-5833573915).
   - It lists the contract v1 methods (ZEOAPP-SOW-03 §5) in the order the operator set: records and waiting items; then threads, with the operator seat admitted to messaging as the critical path; then intake, the seats' consoles over the gateway, and approvals as a queue and log only.
   - It asks ZEO-RT to answer the shapes in its next SOW.

## 2. What r2 settled, and what I did with it

- **s4, the renderer:** Foundation's parser, no new dependency. **s5, notes:** they keep JSON. **s2, the name:** "Threads". **s3:** ZEOAPP owns the design-system file. **s6:** heading levels 3 and 4 go into the model.
- **s7.1, the gate PR, is open as a draft:** [zeoapp#4](https://github.com/rodriveracom/zeoapp/pull/4), head `a4d88b9f`. It carries:
  - the one missing editorial harness;
  - `make verify` = `ci-static` + `toolchain` + `test`;
  - `scripts/verify-toolchain.sh`, which checks for Xcode 27.1 (27A9269) with SDK 27.0;
  - `native-v1.sh` re-pinned;
  - CONTRIBUTING and DEVELOPMENT naming eng-uk-0006 and `zeobuild`.

  **Its description says at the top that it changes the gate itself** (R-36i).
- **The record the elders' SOW-41 ruling B.1 requires** (`gate-pr4-make-verify-a4d88b9.*`):
  - command: `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer NO_LAUNCH=1 make verify`;
  - head: `a4d88b9f898f45e5d2cc0cf7420839c8ca8d9a66`;
  - **exit 2**, after 15 s;
  - log sha256: `244337fa90f731d8ffdc223deea38e0b8b6a41c36342d8ef5bb8c13b7ce7451c`.
- **Where it stands:** `ci-static`, the toolchain pin and **`verify-editorial` pass**, and `verify-editorial` is the part that fails on `main`. The run is then red at SwiftTerm's Metal shader, which waits on the operator's act (ZEOAPP-SOW-06 §5).
- **It stays a draft, and is not merged red** (r2 s7).
- **s7.2, the model PR, is not open yet.** It stacks on #4, because it needs `make verify`. Its round-trip test needs s9 first (§5).

## 3. A correction to ZEOAPP-SOW-06

SOW-06 §6 said "the four editorial suites get the harness their own files describe". **Only one needs it.** The Newsroom, Feed and Delivery suites already declare `@main`, and only the State suite has none (`app/OperatorTests/OperatorEditorial*Tests.swift`). #4 adds just that one.

## 4. Finding: the Xcode 27.1 pin costs exactly one deprecation (s8)

- **What I ran:** every `swiftc` in the gate's `verify-editorial` and `verify-operator-shell` recipes, 23 commands against `main`'s tree, as `-typecheck` without `-warnings-as-errors`, on eng-uk-0006 with Xcode 27.1 and SDK 27.0 (`sdk27-typecheck.txt`).
- **The result:** all 23 typecheck. There is **exactly one diagnostic**: `VoiceCapture.swift:246`, `installTap(onBus:bufferSize:format:block:)`, "deprecated in macOS 27.0".
- **Why it matters:** the recipes compile with `-warnings-as-errors`, so the gate would stop there as soon as the Metal toolchain lets it get that far. I found it while building the round-trip fixtures.

**The options for s8:**
- **(a) Fix the one call in its own small PR. This is the lean.** It is a change to the microphone path, so its test includes the operator's use: dictation on the iMac.
- **(b) Let `DeprecatedDeclaration` stay a warning** (`-Wwarning DeprecatedDeclaration`) while `-warnings-as-errors` holds for everything else.
- **(c) Pin Xcode 26.3 and SDK 26.2 instead, as the repo originally did.** That needs a second Xcode on eng-uk-0006, which is the operator's act.

**Why the lean is (a):** it's one call, and it keeps "every warning is an error" whole.

## 5. Finding: saves are not byte-stable, so "byte for byte" needs a reading (s9)

- **The ruling's words:** r2 s6 asks for "a test [that] shows that every existing notes file decodes as before, and saves back byte for byte the same."
- **What I found:** the app saves with `JSONEncoder()` (`app/Operator/OperatorDocumentStore.swift:335,345,362,500`) and no key ordering. I compiled `main`'s code on eng-uk-0006 and encoded the same six documents three times (`jsonencoder-key-order.txt`):
  - **the raw bytes differed every time**: three different sha256s, with one block's keys in three different orders;
  - **the sorted-key form was identical** (`0e635a08…`).
- **So** the app already rewrites a note's bytes, in a new key order, on every save, and nothing is lost. A byte-for-byte test would fail against code nobody changed.

**The reading I propose for the model PR:** every fixture written by `main`'s code
1. decodes to an `Equatable`-equal document under the new code;
2. re-encodes to **identical sorted-key JSON**;
3. still validates as `supported`.

**The fixtures** cover every feature schemas 1–4 carry:
- all block styles;
- all three list kinds at depths 0–2, including checked items;
- every inline mark, and links;
- a table;
- an asset;
- a body and a recording source;
- a task reference.

They were written by a small fixture writer compiled against `main` on eng-uk-0006. It will be committed with them, so anyone can regenerate them from a named commit.

**A separate proposal, not part of the model PR:** encode with `.sortedKeys`, so saves become deterministic. That makes diffs and sync quieter. It changes the bytes of every file on its next save, so it's the steward's call.

## 6. Resume pointer

- **Resting status:** `HELD`. It waits on:
  - the operator: the Metal toolchain;
  - the steward: s8 and s9;
  - the elders: e1–e5, and r2 §4's three items.
- **Next act:** the model PR, stacked on #4, with §5's round-trip reading unless s9 rules otherwise. Then #4's green run, once the Metal toolchain is in.
- **Channel audit:** the operator's answers and directives are quoted in §1, and no decision exists only in chat.
