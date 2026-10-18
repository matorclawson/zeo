---
sow: zeoapp
n: 6
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/zeoapp-steward-ruling-r1-sow-02-orientation-2026-09-25.md (steward ruling r1 §4.2 and §4.9, pre-schema brief, no n:), zeoapp#3, zeoapp#5"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 3ee490d2
last_head_work_repo: 14fdb899
open_questions:
  - id: zeoapp#6#o1-metal-toolchain
    q: "To the operator: install Xcode 27.1's Metal toolchain on eng-uk-0006 (§5 block). SwiftTerm needs it, so zeoapp's native gate cannot run without it."
    status: OPEN
  - id: zeoapp#6#s6-heading-levels
    q: "To the steward: records use h3 and h4 heavily, and OperatorDocument has two heading levels, so h2-h4 render alike (§2.2). Add a third heading level to the document model (a schema bump the notes share), or render h3+ as a bold paragraph?"
    status: OPEN
  - id: zeoapp#6#s7-gate-pr
    q: "To the steward: the first build PR is the gate itself (§6): editorial harnesses, the toolchain re-pin to Xcode 27.1, make verify, and the document model separated from the editor. May it go ahead before the slice rulings, since it adds no screen?"
    status: OPEN
next_three_acts:
  - "operator: the §5 block (Metal toolchain) on eng-uk-0006"
  - "steward: rule s4 on this spike, s6, and s7, alongside SOW-03's s1-s5"
  - "ZEOAPP, on s7: the gate PR, with make verify green on its exact head on eng-uk-0006"
ledger:
  - claim: build-host-access-established
    state: FINDING
    commit: 3ee490d2
    check: "evidence ZEOAPP-SOW-06/build-host-readback.txt: ssh zeobuild@100.125.183.112 answers as uid 504 zeobuild, not in admin; ls /Users/rodbot -> Permission denied; disk 61%"
    gate: "read-only recon"
  - claim: renderer-spike-foundation-parser
    state: FINDING
    commit: 3ee490d2
    check: "evidence ZEOAPP-SOW-06/spike-run-2.txt, run on eng-uk-0006 from zeoapp@14fdb899 (source on the pushed branch zeoapp@14fdb899, whose file sha256s are in build-host-readback.txt): on 5 real records, mapped headings, code blocks and tables equal the CommonMark source counts; a 2,391-line brief reaches its first laid-out screen in 18.1 ms median (18.4 worst of 10) and full layout in 48.8 ms; the 144,688-line review's first screen in 378 ms; degradations: h3/h4 rendered as subheading, 1 inline HTML fragment as text, HTML comments dropped"
    gate: "steward r1 §4.2: spike on real records, what renders wrong, 2,000-line open time"
  - claim: native-gate-red-on-main
    state: FINDING
    commit: 3ee490d2
    check: "evidence ZEOAPP-SOW-06/native-gate-main.txt: make test on zeoapp main 6b4c5dae (tree 23ce707b) with Xcode 27.1 exits 2 at verify-editorial ('_main' undefined: no harness); with verify-editorial skipped, exits 2 at SwiftTerm's Metal shader ('missing Metal Toolchain'; xcodebuild -showComponent MetalToolchain -> Status: uninstalled)"
    gate: "make test, the repo's native gate"
  - claim: self-correction-xcode-present
    state: FINDING
    commit: 3ee490d2
    check: "evidence ZEOAPP-SOW-06/build-host-readback.txt and native-gate-main.txt: /Applications/Xcode.app is Xcode 27.1 (27A9269), usable with DEVELOPER_DIR; contradicts ZEOAPP-SOW-03 §3.2 and this stream's own earlier readback ('no Xcode.app')"
    gate: "read-only recon"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the operator's Metal-toolchain act and the steward's s4, s6 and s7 · **Lifecycle:** RECON · **Rev:** a

# ZEOAPP-SOW-06: the renderer spike, and the native gate's first real run

**What this answers:** the steward's ruling r1 §4.2 (prove the renderer on real records) and §4.9 (the gate). It also records what the first native run on the build host found.

**The rules it kept:**
- Everything native ran on eng-uk-0006 as `zeobuild`. Nothing native ran on matormini or on the operator's iMac.
- No app code was changed on `main`. The spike lives on `zeoapp/spike-renderer-2026-09-25` (`8bfc4be`…`14fdb899`), pushed for provenance and never to be merged.

## 1. The build host, reachable

- **The operator's act worked:** SOW-05's block, on 2026-09-25, created `zeobuild`: uid 504, not admin, in `com.apple.access_ssh`, holding the `JAZp…` key with its purpose comment.
- **matormini's check:** `ssh zeobuild@100.125.183.112` answers as `zeobuild`, and `ls /Users/rodbot` gives **Permission denied**. Candidate code runs apart from Pomar's token file (`build-host-readback.txt`).
- **Disk:** 61%.
- **For the Pomar stream: the host now runs macOS 27.0 (26A428).** POMAR-SOW-02 §1.1 froze it at 26.4 (25E246). This is its own MDM risk (§2.3 there) come true, relayed here through the operator. I did nothing about it.

## 2. The renderer spike (r1 §4.2)

### 2.1 What ran

- **The code:** `app/Operator/OperatorMarkdownImport.swift` turns markdown into `OperatorDocument`. It splits the frontmatter off, parses with Foundation's `AttributedString(markdown:, interpretedSyntax: .full)`, and maps each presentation intent to a block.
- **The display path is the app's own:** `OperatorDocumentAdapter.attributed`, then TextKit layout in a 720-point column.
- **The timings:** 10 runs per record; 3 for the outlier.
- **The records:** five real ones from `org-zeroemployeeorg` at `1c2e1f3f`. Their sha256s are in `build-host-readback.txt`.
- **Compiled with `-warnings-as-errors` in 5.3 s** (`spike-compile-6.log`, then `-7.log`).

| Record | Lines | First screen, median / worst | Full layout, median | Mapped vs. source |
|---|---:|---:|---:|---|
| ZEOAPP-SOW-02 (frontmatter, a table, nested lists) | 235 | 12.3 / 24.3 ms | 17.3 ms | headings 11/11, tables 1/1, 23 frontmatter keys |
| zero-employee-go-SOW-01 | 1,283 | 14.0 / 15.0 ms | 38.7 ms | headings 55/55, code 13/13, tables 6/6 |
| ZEO-RUNTIME-LOCAL-INFERENCE-SOURCE-MAP REV-1 | **2,391** | **18.1 / 18.4 ms** | 48.8 ms | headings 26/26, code 17/17, tables 2/2 (327 cells) |
| principal-zcp3 pending-resources | 3,934 | 14.3 / 15.6 ms | 48.4 ms | code 35/35, headings 1/1 |
| principal-continuation-review v1 (the outlier, 7 MB) | 144,688 | 378.2 / 387.3 ms | 1,641 ms | headings 588/588, code 586/586 |

**The time budget is met with a wide margin.** r1 §4.2 names the 2,000-line open time: it is **18 ms**, against one second. Even the 7 MB outlier shows its first screen in under 0.4 s. Its full layout of 1.6 s would run incrementally in the real view.

### 2.2 What renders wrong

These are exact, not estimates. The source counts come from a CommonMark-correct scan in `spike-run-2.txt`.
1. **Heading levels 3 and 4 look the same as level 2.** `OperatorDocument` has only `heading` and `subheading`. Records use `###` heavily: 34 h3s in one SOW, 585 in the review. **Section structure flattens. This is the one real loss**, and it goes to the steward as s6.
2. **One inline HTML fragment showed as literal text** (zero-employee-go-SOW-01).
3. **HTML comments are dropped.** In this corpus they are review-file markers, so that's the right result. The corpus has no raw HTML blocks. The counter reports them, so a future record that has any will show up.
4. **Frontmatter isn't rendered in the body.** It's split off into key/value pairs for the header strip in mock 3 (ZEOAPP-SOW-03 §7).

**Checked and correct:** tables (as `NSTextTable` cells), fenced code, including fences nested inside longer fences (````` ```` ````` wrapping ```` ``` ````), nested lists (none in this corpus goes deeper than two levels, so depth 3 and beyond is untested), and links, including autolinks, which the source counter doesn't count.

**What I can't judge.** The PDFs are too small for me to judge the look. Wide table columns wrap long paths into narrow cells (visible in the SOW-02 extract), and code lines take paragraph spacing. Both are perceptual calls for the operator. The first 2,400 points of four records are in `spike-pdfs/` for his eye.

**My first run counted wrongly.** Its source counter treated every ```` ``` ```` as a fence, and reported losses that weren't there (`spike-run-1-naive-counts.txt`). I fixed the counter (`14fdb899`), not the importer, and re-ran. Run 2 is the result.

### 2.3 What this settles, and what it doesn't

**My recommendation for s4 is option A**, Foundation's parser, with **no new dependency**.
- It meets the budget by roughly fifty times.
- It carries every construct the records use, except the heading depth.
- swift-markdown (option B) isn't needed.

**The steward rules s4 and s6.**

### 2.4 An architecture finding: the document model is tied to the editor

The spike couldn't compile `OperatorDocument` alone:
- `OperatorWritingSource` needs `OperatorWritingOwner`, which lives in `OperatorWritingSync.swift`;
- the asset code needs `OperatorDocumentDisk`, which lives in `OperatorDocumentStore.swift`, which needs the SwiftUI editor;
- `OperatorTaskLinks.swift` mixes the adapter's task-link appearance with an extension of the editor.

The spike used **exact copies** of those three small pieces in `app/Spikes/RendererSpikeStubs.swift` (`OperatorWritingSync.swift:3-7`, `OperatorDocumentStore.swift:32-64`, `OperatorTaskLinks.swift:4-28`), and measured the real adapter.

**For the renderer to be its own unit,** the gate PR (§6) moves those three pieces into model-level files. That is a pure move, with no behaviour change.

## 3. The native gate on `main`: red, for two reasons (r1 §4.9)

`make test` ran on zeoapp `main` `6b4c5dae` (tree `23ce707b`), as `zeobuild`, with `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer` and `NO_LAUNCH=1` (`native-gate-main.txt`):

1. **`verify-editorial` can't link on any machine.**
   - Its recipe compiles `OperatorEditorialState.swift` with `OperatorEditorialStateTests.swift` and no entry point. The link fails with `"_main", referenced from: <initial-undefines>`.
   - The test file says itself it needs "a harness invoking try OperatorEditorialStateTests.run()", and no harness exists anywhere in the repo.
   - The naked session's `scripts/ci/native-v1.sh:65-66` anticipated this: "absent harness is a failure".
   - It stops `make test` after 5 s. **This is a defect on `main`, not a host problem.**
2. **With `verify-editorial` skipped (`make -o verify-editorial test`), the next stop is SwiftTerm's Metal shader.** `metal` can't run "due to missing Metal Toolchain", and `xcodebuild -showComponent MetalToolchain` reports `Status: uninstalled`. **This is a host problem, and the operator's act (§5).**

**So nothing native has passed on `main` yet.** Per r1 §2.5, no slice can be offered to the operator until `make verify` is green on its exact head.

## 4. Self-correction: Xcode was there

- **What I claimed:** ZEOAPP-SOW-03 §3.2 said eng-uk-0006 has "no Xcode, only the Command Line Tools", citing POMAR-SOW-02 §1.3 of 2026-09-23. My own first readback as `zeobuild` printed "no Xcode.app".
- **What's actually there:** `/Applications/Xcode.app` is **Xcode 27.1 (27A9269)**, owned by the operator's admin account, with a bundle date of 2026-09-16. It works per process through `DEVELOPER_DIR`, as DEVELOPMENT.md already prescribes.
- **Why I got it wrong:** my first remote command's glob failed, and I took its fallback message as the answer without checking again. When it was installed relative to Pomar's recon is UNKNOWN.

**Consequences:**
- The spike's first compile, with the Command Line Tools, failed on SwiftUI's `@State` macro plugin (`spike-compile-1-clt.log`: "plugin for module 'SwiftUIMacros' not found"; the CLT ship no SwiftUI macro plugins). The first log of that failure came out empty because I put the redirect in the wrong order, so I reproduced it; `spike-compile-2.log` through `-5.log` are the rounds that found the minimal file set. With Xcode that class of failure doesn't arise.
- `native-v1.sh:18-20` pins Xcode 26.3 and SDK 26.2. The host has 27.1 and SDK 27.x, so the gate PR re-pins, and says so as a CI change (R-36i).

## 5. The operator's block: the Metal toolchain on eng-uk-0006

From the admin account on eng-uk-0006 (from the iMac, `ssh <admin>@ENG-UK-0006.local`):

```sh
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -downloadComponent MetalToolchain
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -showComponent MetalToolchain   # readback
```

- **Expected readback:** `Status: installed`. If the download refuses for lack of rights, run the first line with `sudo`.
- **It touches nothing of Pomar's,** and adds a component to the Xcode the operator installed.
- **The stream's check afterwards,** as `zeobuild`: `xcrun metal --version` prints a version, and `make -o verify-editorial test` gets past SwiftTerm.

## 6. The first build PR: the gate (s7)

The steward's r1 §4.9 asks SOW-03 to define `make verify`. A gate that has never passed can't be relied on, so I propose one PR, `zeoapp/gate-2026-09-25`, before any slice:
- **editorial harnesses:** the four editorial suites get the harness their own files describe (a tiny `@main` each), so `verify-editorial` links and runs;
- **`make verify`** = `ci-static` + `test`;
- **the toolchain pins re-set to Xcode 27.1 and SDK 27.x** in `native-v1.sh` and DEVELOPMENT.md. This is flagged at the top of the PR as a change to the gate (R-36i);
- **CONTRIBUTING.md and DEVELOPMENT.md name eng-uk-0006 as the native host;**
- **the document model separated from the editor** (§2.4): a pure move, covered by the existing document tests;
- **green, measured, before review:** `make verify` on its exact head on eng-uk-0006, with the time recorded.

**It adds no screen and no dependency.** It waits for the operator's §5 act, and for the steward's s7.

## 7. Resume pointer

- **Resting status:** `HELD`, on the operator (§5) and the steward (s4 through this spike, s6, s7, and SOW-03's s1–s5).
- **Channel audit:** every request here is in this SOW, and none exists only in chat.
