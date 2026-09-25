---
sow: zeoapp
n: 2
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/ZEOAPP-SOW-01-charter-2026-09-25.md (the elders' charter, filed verbatim as a brief), operator directive 2026-09-25"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini; see §1
last_head_sow_repo: ea167e69
last_head_work_repo: ce42d6ad
open_questions:
  - id: zeoapp#2#q1-native-gate-host
    q: "To the operator: CONTRIBUTING.md:5 forbids native builds and tests on the credentialed host; charter §3 item 2 asks for the gate run locally on matormini. Which binds? (§3)"
    status: OPEN
  - id: zeoapp#2#q2-artifact-second-copy
    q: "To the operator: the extraction artifacts not already in a repo live as one copy on the internal disk. Where should a second copy go, if anywhere? (§4)"
    status: OPEN
  - id: zeoapp#2#q3-woodpecker-on-gold
    q: "To the elders: Woodpecker is already linked to rodriveracom/zeoapp (gold) and runs ci/woodpecker/pr/app-static on its PRs. Is that the interim, or is it to be unlinked until ZEO-RT onboards the fork (R-36i)? (§1 item 6)"
    status: OPEN
next_three_acts:
  - "operator: rule q1, and approve and merge zeoapp#3 (AGENTS.md, CLAUDE.md) once ci/woodpecker/pr/app-static is green on ce42d6ad"
  - "steward: review this SOW; on its ruling, ZEOAPP-SOW-03 (the design SOW, charter §4, §5)"
  - "ZEO-RT: read §4 (the app still in zero-employee) and §7 (what zeoapp's CI must check)"
ledger:
  - claim: z0-identity-read
    state: FINDING
    commit: ea167e69
    check: "evidence ZEOAPP-SOW-02/live-state.txt and github-state.txt: rodriveracom/zeoapp is PRIVATE; origin/main 89062b82; one active ruleset (23681818) on ~DEFAULT_BRANCH with deletion, non_fast_forward and pull_request (1 approval, last-push approval, merge only), no bypass actors and no required status check"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-02/"
  - claim: z0-gate-static-green-on-main
    state: FINDING
    commit: ea167e69
    check: "evidence gate.txt: make ci-static on 89062b82 exit 0 in 0.33 s; native make test NOT RUN (q1)"
    gate: "make ci-static (the repo has no make verify target)"
  - claim: z0-naked-session-work-accounted
    state: FINDING
    commit: ea167e69
    check: "evidence naked-checkout.txt: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp on main = origin/main 89062b82, status --ignored empty, no stash, no local commit off origin/main; bundle-heads.txt: 13 of 13 bundle heads IN_MAIN; extraction-artifacts-inventory.txt: 43 files by path, size and sha256, each folder's own SHA256SUMS verifies"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-02/"
  - claim: z0-app-still-in-zero-employee
    state: FINDING
    commit: ea167e69
    check: "evidence zero-employee-swift.txt: zero-employee main bc68cbd4 (PR #162, 2026-09-25T11:21:38Z) holds 175 .swift files and 237 files under app/"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-02/"
  - claim: z0-app-map
    state: FINDING
    commit: ea167e69
    check: "evidence app-map-reads.txt, and the file:line citations in §5, each read at 89062b82"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-02/"
  - claim: z0-zeo-entry-pr-opened
    state: PENDING
    commit: zeoapp@ce42d6ad
    check: "make ci-static on ce42d6ad exit 0 (gate.txt); zeoapp#3 open, ci/woodpecker/pr/app-static PENDING at filing (pr3.txt); merge is the operator's act (R-36f)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `FINDING`, stopped for the steward's review · **Lifecycle:** RECON · **Rev:** a

# ZEOAPP-SOW-02: orientation (Z-0)

This is the charter's first act (ZEOAPP-SOW-01 §3). Every claim cites a file in `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-02/` or a `file:line` read at `origin/main` `89062b82`.

## 0. What reached me, and where it is filed

The launch note (`CLAUDE.local.md`, not committed) named three inbox files with their sha256. All three matched (`inbox-sha256.txt`), and each is now committed verbatim with the same hash:

| File | sha256 | Filed at |
|---|---|---|
| charter | `a41bee46…2c40927` | `projects/zeoapp/briefs/ZEOAPP-SOW-01-charter-2026-09-25.md` |
| boot prompt | `0bcf69f1…47f3420` | `projects/zeoapp/briefs/zeoapp-boot-prompt-v1-2026-09-25.md` |
| R-36 amendment 3 | `2bed3edb…a965487` | `projects/zeoapp/briefs/RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md` |

None of the three was in the records repo before (their hashes matched no file on `main` `fa1a2413`). R-36 amendment 3 is an org ruling, so its verbatim copy lives in `briefs/`. ZEO-LEDGER integrates it into `ruling/`, and I assign no number. No steward or elders ruling addressed to ZEOAPP has arrived yet.

## 1. Where the live state differs from the charter

The live state wins. Each of these is a difference:

1. **Host name.** `scutil --get LocalHostName` reads `Mac-mini`, and ComputerName reads `Mac mini` (`live-state.txt`). The charter, the boot prompt and peer SOWs say `matormini`. I record `last_host: matormini` to match the org's usage, and flag that the machine doesn't call itself that.
2. **"The two draft PRs" are merged.** PR #1 (`32025bec`) and PR #2 (`1ecdafc8`) were merged by `rodriveracom` at 11:00:21Z and 11:00:51Z today. `origin/main` `89062b82` is PR #2's merge (`github-state.txt`).
3. **There is no `AGENTS.md` or `CLAUDE.md`.** The launch note says "This repo's `AGENTS.md` governs its code and content", but no such file existed. The repo's rules are in `CONTRIBUTING.md`, `DEVELOPMENT.md`, `SECURITY.md` and `ci/README.md`. The zeo-entry PR (§6) creates `AGENTS.md`.
4. **There is no `make verify`.** The Makefile's gates are `ci-static` (source only), `test` (= `verify-operator-shell` plus the ConsoleRenderer package tests, `Makefile:7-8`) and `ci-native` (the protected guest only).
5. **There is no markdown engine to reuse.** Charter §4 slice 1 says "rendered with the existing markdown engine". The app writes markdown but never parses or renders it (§5.1). This is the largest input to ZEOAPP-SOW-03.
6. **zeoapp's CI is already partly live.** Woodpecker at `mac-mini.tail29b7b0.ts.net:8443` (repo 20) ran `ci/woodpecker/pr/app-static` on zeoapp#3 (`pr3.txt`). That is the naked session's `.woodpecker/app-static.yml`, on gold, not on a fork (q3). I didn't touch it.
7. **The records checkout's object store is on the internal disk.** `org-zeoapp`'s common git dir is `/Users/rodbot/code/zeroemployeeorg/org/.git` (`live-state.txt`). That is light, and the disk is at 64%, so it is no problem today. I'm noting it because the boot prompt keeps heavy work off the internal disk.
8. **My work worktree shares the naked checkout's object and ref store.** `zeoapp-zeoapp`'s common dir is `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp/.git`. I never fetched, so its `origin/main` stayed as it was. But my branch `zeoapp/zeo-entry-2026-09-25` and the remote-tracking ref my push created now appear in that store's ref list (`naked-checkout.txt`). The naked checkout's working tree, index, `HEAD` and `main` are unchanged. The launcher's layout makes this unavoidable. A standalone clone for later streams would remove it.

## 2. Identity (charter §3 item 1)

From `github-state.txt` and `live-state.txt`:

- **Remote:** `git@github.com:rodriveracom/zeoapp.git`, **private**. Issues and the wiki are off.
- **`origin/main`:** `89062b82187c62e8a30a9b9f361f08b4ab0d931a`.
- **Rules on `main`:** one active repository ruleset, `main` (id 23681818, updated 2026-09-25T11:04Z), on `~DEFAULT_BRANCH`:
  - deletion blocked;
  - non-fast-forward blocked;
  - pull request required: 1 approval, stale approvals dismissed, last-push approval required, merge commits only;
  - **no required status check** and **no code-owner review**;
  - `bypass_actors` is null, and for the reading account `current_user_can_bypass` is `never`.

  Classic branch protection is absent (404). Against R-36a's lock, this ruleset lacks the required `ci/zeo/*` check, the code-owner rule and the refs ruleset. zeoapp hasn't been moved to a fork yet (R-36 §Rollout), so that is expected, but it is recorded here.
- **The identity I act as:** the `gh` login and git author are `matorclawson` ("Mator Clawson"). This is the architect account, which R-36b says the master seat must stop carrying. Until zeoapp is moved, streams "keep working as they do today" (R-36 §Rollout). So I pushed one PR branch to gold under that identity. I merge nothing.

## 3. The gate (charter §3 item 2)

- **`make ci-static`** passes on `origin/main` `89062b82`: exit 0 in **0.33 s**, in a detached scratch worktree that was then removed (`gate.txt`). It checks whitespace, runs `bash -n` on every `.sh`, runs `jq empty` on every `.json`, and checks the pinned Newsroom contract digests (`scripts/ci/static-v1.sh`). It executes no candidate code, and says so in its own output.
- **Native `make test`: not run.** This is a conflict between the repo's rules and the charter (q1):
  - `CONTRIBUTING.md:5`: "Native builds, tests and graphical probes require an approved isolated native venue. Do not run candidate code on the credentialed development host."
  - `DEVELOPMENT.md:20`: "Run native gates only in the approved venue."
  - Charter §3 item 2: the gate "runs locally … on matormini. Nothing here needs a VM or a CI venue."

  The launch note says a conflict between the repo's rules and the charter goes to the operator. I stopped there and ran nothing native.

> **q1, for the operator.** Which binds for zeoapp's native gate?
> - **(a) Allow the native suites on matormini's host.** A PR amends CONTRIBUTING.md and DEVELOPMENT.md to say so, and adds `make verify` (= `ci-static` + `test`).
> - **(b) Keep the venue rule.** Then every slice's "make verify green" waits on a native venue that ZEO-RT or Pomar must provide, and I report native results as "not done, environment unavailable".
>
> **My lean is (a).** Every slice already ends with you running the built app on this same machine (charter §6, "Perceptual judgment"). So the venue rule doesn't keep candidate code off the host; it only keeps the *tests* off it. Nothing I build signs with a real identity: `app/Operator/build-operator-shell-v3.sh:38` signs ad hoc. It is your call, because it relaxes a written repo rule.

## 4. The naked session's work (charter §3 items 3 and 4)

**The main checkout** (`naked-checkout.txt`) is on `main` at `89062b82`, equal to `origin/main`. It is clean, including ignored files. It has no stash, no other local branch, and no commit off `origin/main`. **So there is nothing uncommitted or unpushed to preserve, and I did not create `zeoapp/preserve-2026-09-25`.** An empty preserve branch would imply a preservation that didn't happen.

**The two PRs:**
- #1 `codex/native-app-extraction-20260918` (`32025bec`): "Extract Swift app and prepare Woodpecker validation and releases". Merged by `rodriveracom`; merge commit `84a7070b`.
- #2 `codex/newsroom-content-review-20260919` (`1ecdafc8`): "Develop pinned Newsroom content review and native revision recovery". Merged by `rodriveracom`; merge commit `89062b82`.

Their remote branches no longer exist (`ls-remote` in `live-state.txt`).

**The extraction artifacts** are in `~/code/zeroemployeeorg/zeoapp-extraction-artifacts-20260918/`: 43 files, 6.8 MB, on the internal disk (`extraction-artifacts-inventory.txt`).

- **The bundles:** there are 7 git bundles in the folder and its subfolders. **All 13 of their branch heads are ancestors of `origin/main`** (`bundle-heads.txt`), so every commit they carry is already on gold.
- **The folders' own `SHA256SUMS`:** all four verify. `linux-enrollment-20260919/org-issue.md` (8557 bytes, `a882598d…`) was written at 17:46, after its folder's `SHA256SUMS` (02:55), and is not listed in it.
- **Already in the records repo:** 8 of the `linux-enrollment-20260919/` files are byte-identical to `projects/zero-employee/imported/local/zeo/zeoapp-linux-enrollment-20260919/`.
- **The rest exist only as this one copy:** the PR bodies and check JSONs under `ci-observability-20260919/` and `ci-release-20260919/`, `credential-discovery-20260919/` (two of its files are mode 0600), and `org-issue.md`. They are listed by path, size and sha256 only, and none of their content is in this record.
  - I started to copy the credential-scan-clean subset into this evidence directory. The session's permission guard declined, because the source folder holds credential-discovery material. I left it there, and **q2** asks you whether and where a second copy should go.
  - Nothing was deleted, moved or changed.

**The extraction's other half (item 4).** zero-employee's `main` is `bc68cbd4` (PR #162, 11:21:38Z today), read through the API without fetching (`zero-employee-swift.txt`). **The whole Swift client is still there:**
- 175 `.swift` files and 237 files under `app/`, with `app/ConsoleRenderer/Package.swift`;
- by directory: `app/Operator` 76, `app/ZEOPlayground` 43, `app/ZEOPlaygroundTests` 26, `app/OperatorTests` 23, `app/ConsoleRenderer` 4, `app/Support` 2, `app/DesignStudies` 1.

A read-only survey of a local checkout found no commit on zero-employee's `main` that removes `app/`, and no doc there saying it moved to zeoapp. So the extraction *copied* the app and did not *move* it, and the client now lives in two repos. This is ZEO-RT's to resolve in its own repo. I report it and change nothing there.

## 5. What exists (charter §3 item 5)

About 31.4k lines of Swift under `app/`: Operator 14,329; ZEOPlayground 9,044; OperatorTests 3,575; ZEOPlaygroundTests 2,471; Support 1,345; ConsoleRenderer 295; DesignStudies 295 (`app-map-reads.txt`). The build is `app/Operator/build-operator-shell-v3.sh`: `app/build/Zeo.app`, bundle id `org.zeroemployee.zeo.operator` (`:14`), ad-hoc signed (`:38`).

1. **Markdown rendering: none.**
   - Notes are edited in a custom `NSTextView` (`OperatorRichTextView`, `app/Operator/OperatorRichEditor.swift:212`, bridged at `:89`), over a JSON document model (`app/Operator/OperatorDocument.swift`). The model has headings, lists and checklists, inline marks, tables, attachments, and source and task references.
   - Markdown is *written* for export (`app/Operator/OperatorDocumentExport.swift:93`) and for meeting summaries (`app/ZEOPlayground/Meeting/MeetingSummary.swift:108`). No code parses or renders it: there is no `AttributedString(markdown:)`, `WKWebView`, cmark or markdown package (`app-map-reads.txt`).
   - Rendering SOWs, rulings and threads (slices 1 and 3) needs a markdown renderer that doesn't exist yet. That choice goes to the steward in SOW-03. A new package needs the steward's approval first.
2. **Notes and to-dos.**
   - To-dos: `OperatorTask`, `OperatorProject` and `OperatorWorkspaceSnapshot` (`app/Operator/OperatorWorkspace.swift:13,33,46`), in one JSON file `~/Library/Application Support/Zeo/Workspace/workspace-v1.json` (`:87-90`).
   - Notes: documents with drafts and revisions, per the survey of `app/Operator/OperatorDocumentStore.swift`.
   - Voice notes: plain markdown in `~/Documents/ZEO/Voice Notes` (`app/ZEOPlayground/VoiceNoteStore.swift:46`).
3. **The multiplexer: a read-only viewer of runtime snapshots, and no terminal of its own.**
   - `ZEOConsoleRenderer` (SwiftTerm) draws snapshot bytes. Keyboard input is blocked with "Input disabled — read-only observation" (`app/ConsoleRenderer/Sources/ZEOConsoleRenderer/ConsoleScreen.swift:54`).
   - It polls `console.catalog` and `console.snapshot` over the runtime's Unix socket `<root>/service/zeo.sock` (`app/ZEOPlayground/OperatorConsole.swift:187,264,301`). It checks the peer's uid (`:76`) and is labelled "Read-only feasibility" (`:192`).
   - There's no pty and no tmux attach. It gets as far as seeing a seat's pane; it can't type into it, and it has no terminal of the operator's own.
4. **Storage: JSON files, with no database.**
   - Workspace: as above.
   - Operator connection and cache: `OperatorGateway.swift`, `OperatorStore.swift` (0600 files, per the survey).
   - Meetings: `~/Documents/ZEO/Meetings`.
   - Preferences: UserDefaults.
   - The app keeps its own copy of the workspace and notes. For org truth (the inbox, records and approvals), charter §5 forbids a second copy, so SOW-03 separates what stays local from what is read through the runtime.
5. **Talking to the runtime.** The code for these paths is real, but DEVELOPMENT.md:20 says "Runtime admission remains proposed and disabled".
   - **Gateway:** a child process `<zeo> gateway serve --runtime-root R --device D`, locally or over `/usr/bin/ssh` (`app/Operator/OperatorModels.swift:238,246`). It speaks length-prefixed JSON and sends `hello` before any call (`app/Operator/OperatorGateway.swift:15`). The survey lists these methods: `work.list`, `plan.get`, `operation.get`, `project.status`, `project.team.*`, `writing.*`.
   - **Console:** the socket above.
   - **Newsroom:** an HTTPS client with a Bearer credential (`app/Operator/OperatorEditorialNewsroom.swift:443`).
   - **Contracts:** `contracts/runtime-interface-v1.json`, `contracts/newsroom-editorial-v1/`, and `protocol/`.
   - **Nothing reads an inbox, records, or pull requests.**
6. **Also present:** meetings and voice (local transcription, a llama.cpp summary, NeuTTS), editorial and newsroom, money views, and a design study.
7. **Dependencies** (`app/ConsoleRenderer/Package.resolved`): SwiftTerm at revision `5d144068` with no tag, and swift-argument-parser 1.8.2. The lockfile's set is these two.

## 6. The zeo entry (charter §3 item 6)

**zeoapp#3** (<https://github.com/rodriveracom/zeoapp/pull/3>), head **`ce42d6ad78ff9b79604400a79dba5a7fce63e4a8`**, adds two files (`pr3.txt`):
- `AGENTS.md`, 13 lines. It says:
  - zeo operates the repo, and the operator is `rodriveracom`;
  - it belongs to zeroemployeeorg, with its records in `rodriveracom/org-zeroemployeeorg` under `projects/zeoapp/`;
  - a stream's instructions arrive in a launch note that names the charter and its sha256;
  - the repo's own rules govern its code, and a conflict with the charter goes to the operator;
  - `make ci-static` is the local gate.
- `CLAUDE.md`, one line: `@AGENTS.md`.

**Its state:**
- `make ci-static` passes on `ce42d6ad` (exit 0, 0.29 s, `gate.txt`).
- `ci/woodpecker/pr/app-static` was **PENDING** at filing. Pending is not success.
- The PR is `BLOCKED` on `REVIEW_REQUIRED`. Approving and merging it are the operator's acts. I do neither.

## 7. What zeoapp's CI must check (for ZEO-RT)

The naked session's 2026-09-19 plan (a Linux worker enrolled for zeoapp, DuckTyper's worker stopped, a Woodpecker agent registered) is superseded by the charter, and I ran none of it. For ZEO-RT to build, on the fork, under R-36i:

1. **Static, on any Linux venue:** `make ci-static`, as `.woodpecker/app-static.yml` already does, non-root and without secrets.
2. **Native, on macOS arm64 (Pomar's macOS venue once it runs CI):** `make ci-native SOURCE_SHA=<head>`.
   - It pins Xcode 26.3 (17C529) and the macOS SDK 26.2, refuses when a credential is in the environment, and requires a clean tree (`scripts/ci/native-v1.sh:10-19`).
   - It runs `verify-operator-shell`, the team tests, the renderer's `swift test --disable-automatic-resolution`, and the installer-layout tests (`:57-64`).
   - Ad-hoc signing, `NO_LAUNCH=1`.
3. **Dependency lock:** resolution only from `Package.resolved`, with no automatic resolution. A new dependency fails the gate until the steward approves it.
4. **R-36a guard:** zeoapp is private gold, so a test that `.github/workflows` does not exist. There is none today, and the inactive template sits at `ci/templates/operator-native.yml`.
5. **The required context names** the naked session proposed are `ci/woodpecker/pr/app-static` and `ci/zeo/zeoapp-native` (`ci/native/required-checks-proposal.json`). Under R-36i, gold's required check is `ci/zeo/*` from the status App.

## 8. Discipline ledger (my own mistakes and near-misses)

- **One combined read was declined** by the permission layer. It included `gh auth status`. I split it and dropped that command. No credential was read.
- **Copying the artifacts was declined** (§4). I didn't retry it by another route.
- **My first check of whether the inbox files were already on `main` was malformed** (a `head -0` in a pipeline). I redid it cleanly before relying on it.
- **The records repo's pre-push Go governance gate caught two of my mistakes**, and my first push was refused:
  - I had filed the verbatim charter at `sow/zeoapp/ZEOAPP-SOW-01-…`, where it is graded as a schema-era SOW and fails `project-missing` and `requested_by-missing`. A verbatim file can't gain fields without changing its hash, so a follow-up commit moves it to `briefs/`, the home R-33 gives verbatim briefs. Its sha256 is unchanged (`a41bee46…`). The chain's own SOWs start at 02, as the boot prompt §3 says.
  - My `open_questions:` entries lacked `status: OPEN`.

  Both were fixed in new commits before anything left this machine. Nothing was amended. The gate now passes on this range. This SOW has no `incarnation:`, because there is no `sow-lint` on this host (boot prompt §2).

## 9. Resume pointer

- **Resting status:** `FINDING`. Z-0 is done except for zeoapp#3's merge, which is the operator's act, and q1. I stop here for the steward's review, as the boot prompt §5 requires.
- **Next:** on the steward's ruling, ZEOAPP-SOW-03, the design SOW. That covers:
  - the markdown renderer question (§5.1);
  - the runtime contract (charter §5), building on the gateway's existing framing;
  - what stays local and what is read through the runtime (§5.4).
- **Channel audit:** every decision and ruling request from this session is filed in this SOW (q1–q3). None exists only in chat.
