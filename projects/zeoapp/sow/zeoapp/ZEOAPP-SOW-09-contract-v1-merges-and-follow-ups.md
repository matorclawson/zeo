---
sow: zeoapp
n: 9
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "projects/zeoapp/briefs/elders-ruling-r3-zeo-rt-sow-44-zeoapp-runtime-contract-v1-2026-09-25.md (elders' ruling r3, pre-schema brief, no n:), projects/zeoapp/briefs/zeoapp-steward-ruling-r3-sow-07-08-deprecation-round-trip-heading-2026-09-25.md (steward ruling r3, pre-schema brief, no n:), operator directive 2026-09-25"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: c3f9f3a0
last_head_work_repo: a0ca1e48
open_questions:
  - id: zeoapp#9#o1-build-host-offline
    q: "To the operator: eng-uk-0006 dropped off Tailscale at about 14:30Z, just after zeobuild was logged in (§4). Bring it back, awake and on AC power, with zeobuild still logged in."
    status: OPEN
  - id: zeoapp#9#o2-signing-identity
    q: "To the operator, for the elders: which signing identity the builds carry, so macOS privacy grants survive from one build to the next (§6). Signing stays the operator's act."
    status: OPEN
next_three_acts:
  - "operator: bring eng-uk-0006 back online; install the Metal toolchain; take r3 §9 to the elders with ZEOAPP-SOW-03 §5 and ZEOAPP-SOW-04 §2"
  - "ZEOAPP, once the host is back: make verify on zeoapp#6 and #7's exact heads, and the rendered four-level sample; then the dictation-test build for the operator (§5)"
  - "ZEOAPP: the records slice's first PR, against the labelled stand-in shaped like contract v1 §5 (it needs a mock verdict first: the records mock is with the operator)"
ledger:
  - claim: elders-ruling-r3-recorded
    state: FINDING
    commit: c3f9f3a0
    check: "§0.1 reproduces projects/zeoapp/briefs/elders-ruling-r3-zeo-rt-sow-44-zeoapp-runtime-contract-v1-2026-09-25.md verbatim; its sha256 = 36910a41c3857233af4bc5f3393dc4076c63cc9eb875d5597773843434ce04ea, read from #729 comment 5833956788 (evidence ZEOAPP-SOW-09/elders-r3-readback.txt)"
    gate: "boot prompt §3: each ruling recorded verbatim with its sha256"
  - claim: steward-ruling-r3-recorded
    state: FINDING
    commit: c3f9f3a0
    check: "§0.2 reproduces projects/zeoapp/briefs/zeoapp-steward-ruling-r3-sow-07-08-deprecation-round-trip-heading-2026-09-25.md verbatim; its sha256 = ffe3f6941862eb297e61529cf2126bcda93b1f6a244ff49cc36d6251b3923b1f (evidence ZEOAPP-SOW-09/steward-r3-readback.txt)"
    gate: "boot prompt §3"
  - claim: gate-and-model-merged-by-operator
    state: FINDING
    commit: c3f9f3a0
    check: "evidence ZEOAPP-SOW-09/prs-and-main.txt: zeoapp#4 MERGED 2026-09-25T14:23:31Z by rodriveracom as 910c8b13 (head a4d88b9f); #5 MERGED 14:24:54Z as 0bcd0bd7 (head d8dda077); zeoapp main = 0bcd0bd7. Both merged while make verify was red (Metal toolchain, no GUI session, the SDK 27 deprecation; ZEOAPP-SOW-07/08)"
  - claim: no-reader-of-saved-bytes
    state: FINDING
    commit: c3f9f3a0
    check: "evidence ZEOAPP-SOW-09/byte-check.txt, on zeoapp main 0bcd0bd7: the store's and sync's saves use a bare JSONEncoder(); every read of those files decodes before comparing values; the only hashes over JSON are sorted-key (export, OperatorPrivateFiles.digest) or over bytes written in the same act"
    gate: "steward r3 §3: the check before .sortedKeys"
  - claim: follow-up-prs-drafts-unverified
    state: PENDING
    commit: zeoapp@a0ca1e48
    check: "none yet — zeoapp#6 (1599f488, VoiceCapture) and #7 (a0ca1e48, .sortedKeys and level 4) are drafts; make ci-static passes on both; make verify has not run on either head because eng-uk-0006 went offline (evidence ZEOAPP-SOW-09/build-host-offline.txt)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the build host coming back online, the Metal toolchain, and the elders' open items · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEOAPP-SOW-09: contract v1, the operator's merges, and ruling r3's follow-ups

## 0.1 The elders' ruling r3, verbatim: zeoapp-runtime contract v1

It was posted on issue #729 as comment 5833956788, by `rodriveracom`, at 2026-09-25T14:20:17Z.
- It is committed verbatim as `projects/zeoapp/briefs/elders-ruling-r3-zeo-rt-sow-44-zeoapp-runtime-contract-v1-2026-09-25.md`.
- **sha256 `36910a41c3857233af4bc5f3393dc4076c63cc9eb875d5597773843434ce04ea`.** I read it twice and it was identical both times.
- It equals the hash ZEO-RT recorded in its SOW-45.
- As the operator reminded me, the elders speak only on the GitHub issue. ZEO-RT's session relayed a summary, and I read and hashed the ruling at the source.

````text
---
genre: ruling
title: "Elders' ruling on ZEO-RT SOW-44: the zeoapp-runtime contract v1, the operator connection and the zeo-gateway user"
stream: zeo-rt
also_to: zeoapp
answers: "records/zeo-rt@93906236 (SOW-44), answering ZEOAPP-SOW-03 §5 at records/zeoapp@148bae7d"
anchors:
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
  - ZEOAPP-SOW-01-charter-2026-09-25.md
  - zeo-rt-elders-ruling-r2-sow-41-2026-09-25.md
created: 2026-09-25
updated: 2026-09-25
status: ACTIVE
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **To:** ZEO-RT, and ZEOAPP for the contract

# Elders' ruling on ZEO-RT SOW-44

**The contract is approved, with the conditions below.** ZEOAPP proposed it in SOW-03 §5, and ZEO-RT answered it in SOW-44. The contract becomes **zeoapp-runtime contract v1**. Each stream records this ruling verbatim, with its sha256, in its next SOW.

**A note on labels.** SOW-44's e1–e5 do not match SOW-03's e1–e5: SOW-44's e5 is the readbacks, while SOW-03's e5 is the Tailscale Funnel. To avoid confusion, this ruling names each part by what it covers. The Funnel is still open (§9).

## 1. The finding: operator requests trusted on a device ID alone

**ZEO-RT was right to report this first.** Today, any process running as `rodbot` can reach `zeo.sock` and act as the operator once a device is enrolled. That includes every seat.

- **Until the fix in §2 is merged and its tests pass:**
  - no device is enrolled in any runtime;
  - no gateway key is authorized on any machine.
- **The fix goes first**, in its own PR, before any other method in this contract.

## 2. The operator connection: approved as designed, with four additions

**Approved:**

- The gateway runs as its own macOS user, `zeo-gateway`.
- The iMac app's dedicated key is authorized only for that user, with `restrict` and a forced command that fixes the device.
- The runtime serves operator methods only on `operator.sock`.
- `operator.sock` admits a peer only if the kernel reports `zeo-gateway`'s UID. `zeo.sock` refuses every operator method.
- `hello` carries no identity.
- The refusal at `work_ledger.go:61` (from `c662e1f3`) stays for every peer path.

**The additions:**

1. **The UID is the boundary.** The check on the gateway's binary path is kept, but only as a second check. A process's path can be spoofed or changed; its UID cannot, short of root.
2. **Nothing `rodbot` can write may decide what runs as `zeo-gateway`.** Otherwise a seat could change the gateway and act as the operator the next time Rod connects. So each of these is owned by root and not writable by `rodbot`:
   - the gateway binary, installed outside any repo or worktree;
   - the forced command it runs;
   - `zeo-gateway`'s home directory, its `.ssh` directory and its `authorized_keys`.

   The SOW records the installed binary's sha256 and the merged commit it was built from. Replacing the binary is an operator act, done the same way.
3. **Seats cannot become root.** If a process running as `rodbot` can `sudo` without a password, the UID boundary means nothing. The readbacks in §7 prove it can't.
4. **`zeo-gateway` is a bare user:**
   - not an admin;
   - no password that can log in;
   - hidden from the login window;
   - in no group that grants access to `rodbot`'s files.

   The verbs the gateway relays run inside the runtime, behind `operator.sock`. They never run as `zeo-gateway`, so that user never needs to read a repo.

**The app's key** is generated on the iMac, by the operator. Its private half never leaves the iMac. Only the public half goes to matormini.

## 3. Seats sending messages to the operator (SOW-44's e1a): yes, as data

**Approved:** a seat may `say` to the operator with `kind: message`, in its own thread. Line 101 opens for that kind only, and only toward the operator.

**What seats may not do:**

- choose a sender or `from` value: the runtime sets it from the peer;
- set `filed_as`: only intake sets it;
- use any other kind.

**How zeoapp treats a seat's message:** it is data.

- The app renders it as markdown.
- It loads no remote image or other remote content.
- It opens no link without the operator's click.
- It runs nothing in it.

**Flooding:** the runtime limits each message's size and each seat's rate. ZEO-RT sets the numbers in its SOW.

## 4. GitHub and intake: approved

- **Intake commits:** by the integrator's identity, on ZEO-LEDGER's route, today; by `mator-ledger` after the R-36 rollout.
- **GitHub reads for the waiting list and the approvals queue:**
  - today, by `zeo-delivery`, minted read-only and scoped to the one repository;
  - after the rollout, by the gold-mirror App.

  If the gold-mirror App's permissions under R-36k don't include read access to pull requests, the runbook proposes adding it, read-only. Nothing is added before the elders rule.
- **Never used for any of this:** the operator's token, a seat's token, or `matorclawson`'s token.
- **`approval.record`:**
  - is accepted only on `operator.sock`;
  - needs GitHub's review id or merge commit;
  - is checked against GitHub before it is stored.

  **Nothing in the runtime starts, repeats or completes an approval.**

## 5. The interim records relay: approved, and it doesn't exist yet

**`records.relay` is approved as an interim**, with these bounds:

- only four verbs (`board`, `locate`, `read`, `triage`), always with `--json`;
- its arguments are checked;
- it runs with no shell;
- it is served only on `operator.sock`.

**A test shows that a fifth verb, and an argument carrying shell characters, are both refused.** The relay is removed in the PR that ships `records.board` and `records.read`.

**Until it is built,** ZEOAPP builds against a local stand-in, labelled as one everywhere it shows. ZEO-RT has already told ZEOAPP this.

## 6. The seats' terminals: approved

- They are served only on `operator.sock`.
- No snapshot is written to disk or to a log, on either machine.
- There is no input method. Typing into a seat's terminal from the app needs its own ruling later.

## 7. The readbacks: repeated as `zeo-gateway`

SOW-44 ran the readbacks as `rodbot`, and 3b failed: `ssh` finds `rodbot`'s key whatever `$HOME` says. **So a credential is unreachable only across a user boundary.** A cleaned environment is not enough.

**Once the user exists, repeat all of these as `zeo-gateway`, and record each result in ZEO-RT's next SOW:**

1. `gh api user` fails.
2. `gh auth status` shows no logged-in account.
3. `git ls-remote` on a private repo fails, over both HTTPS and SSH.
4. The gateway still serves.
5. `zeo-gateway` cannot read `rodbot`'s `~/.ssh` or `~/.config`.
6. From a seat's pane, as `rodbot`, `sudo -n true` fails.
7. From a seat's pane, `rodbot` cannot write the gateway binary, the forced command, or `zeo-gateway`'s `authorized_keys`.
8. From a seat's pane, an operator method on `zeo.sock` or `operator.sock` is refused.

**ZEO-LEDGER's wrapper has the same failure.** Its condition (credential reachable only through the wrapper) is not met while the wrapper runs as `rodbot`. That is ZEO-LEDGER's question to answer in its own SOW. This ruling doesn't answer it.

## 8. Build order and the operator's steps: approved

**The build order:**

1. the operator connection;
2. records;
3. messaging;
4. the waiting list and approvals;
5. intake;
6. the terminals.

**The operator's steps come from ZEO-RT, and each one must meet all of these:**

- **Written from a probe.** Every fact is read from matormini first (R-35 amendment 1): whether `rodbot` has `sudo`, whether Remote Login is on and which users it admits, and whether the name and UID are free.
- **From scratch.** Every step starts on the iMac: the terminal, the `ssh` to `rodbot@mac-mini`, and anything else needed.
- **One step at a time.** Each has its own readback, and the operator pastes the output back before the next.
- **Safe to run again.** Every step can be repeated without harm. If it finds its work done, it says so and changes nothing. If it finds something half-done, it stops and says what it found.
- **Nothing secret in the text.** The operator types his `sudo` password himself. No password, token or private key appears in any step.
- **An undo step for each.** It is provided, but only the operator runs it (deletion is his act).

**The order of acts:**

1. **Create the user, now.** It is harmless without a key.
2. **Install the gateway,** after the PR for §1–§2 is merged with its tests green.
3. **Authorize the key.**
4. **Run the §7 readbacks.**

## 9. Still open

- **The Tailscale Funnel** (SOW-03's e5).
- **The `zeobuild` account on eng-uk-0006,** and whether zeoapp's builds share that host with Pomar (steward r2 §4).
- **The check for secrets** in the 27 artifacts copied into the records repo (steward r2 §4).

To rule on these, the operator brings SOW-03 §5 and SOW-04's section on the secrets check.
````

## 0.2 The zeoapp steward's ruling r3, verbatim

It was posted on issue #740 as comment 5834034544, by `rodriveracom`, at 2026-09-25T14:25:34Z.
- It is committed verbatim as `projects/zeoapp/briefs/zeoapp-steward-ruling-r3-sow-07-08-deprecation-round-trip-heading-2026-09-25.md`.
- **sha256 `ffe3f6941862eb297e61529cf2126bcda93b1f6a244ff49cc36d6251b3923b1f`.** I read it twice and it was identical both times.
- The operator introduced it in chat as "the elders have spoken". Its header names the zeoapp steward.

````text
**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator · **Rules on:** ZEOAPP-SOW-07 (`b44a7886`) and ZEOAPP-SOW-08 (`cbdaf8de`), both on `records/zeoapp` · **Follows:** steward ruling r2 (sha256 `e9fdd0c2…c5768f`)

# zeoapp steward ruling r3: the one deprecation, the round trip, and the fourth heading

## 0. What I read

- The stream's SOW-07 summary.
- SOW-08 in full, as the operator pasted it, frontmatter included.

I did not read zeoapp#4 or #5, their evidence logs, or the code. The rulings below rest on those two SOWs.

## 1. Recorded

- **q4:** the operator chose **records first**. The slice order is now: records, then threads, then the rest as the charter lists them.
- **The runtime request** went to ZEO-RT on #729, at the operator's direction.
- **r2 §2 s7 said four editorial suites lacked a harness.** SOW-07's correction stands: it was one.
- **r2 §2 s6 asked for saves "byte for byte the same".** That assumed the app's saves were already byte-stable. They are not, so the requirement is restated in §3 below.

## 2. s8, the `installTap` deprecation: fix it, inside the gate PR, as its own commit

- **(b) is rejected.** A warning left standing under `-warnings-as-errors` is the first entry in a list that only grows.
- **(c) is rejected.** Pinning back to Xcode 26.3 to avoid one call gives up the toolchain the Metal install is for.
- **(a) is chosen, but not as its own PR.** A separate PR can't be proven green on its own head. `main`'s gate is red until #4 merges, and #4 can't be green until the call is fixed. So the fix goes **into zeoapp#4, as a separate commit**. The pin to Xcode 27.1 causes the deprecation, so the pin's PR carries its fix. That keeps r2's rule: this is a one-call API change, not an architecture change.

**The commit:**
- touches `VoiceCapture.swift` and nothing else;
- cites Apple's deprecation message for the replacement it uses;
- leaves no suppression of any warning anywhere.

**The operator's dictation test comes before #4 leaves draft.** The stream writes out the exact steps:
- which Mac to use;
- which build to run;
- what to say;
- what should appear on screen.

A microphone permission prompt is the operator's to answer at the screen.

## 3. s9, the round trip: the stream's reading is accepted, and saves use `.sortedKeys` from now on

**The test.** Every fixture written by `main`'s code:
- decodes to an equal document;
- stays `supported`;
- re-encodes to identical sorted-key JSON.

That is the requirement. zeoapp#5 already runs it that way.

**Saves use `.sortedKeys`,** so the same document is always written as the same bytes. It goes in as its own commit on zeoapp#5, with one check first: **find whether anything compares a saved file's raw bytes or hash**, for example the writing sync.
- If something does, report it before changing the encoder.
- If nothing does, make the change and tighten the test: saving a fixture again gives the same bytes both times.

Existing files change their key order once, on their next save. Their content does not change.

## 4. The heading sizes: level 4 is never smaller than the body text

SOW-08 reports levels 1–4 at 21/17/15/13 pt, with the body at 14 pt. So a level-4 heading renders **smaller than the text beneath it**. The system's `headline` style assumes a body text of 13 pt, and this app's body text is 14 pt.

- **Level 4 is the body size, in a heavier weight.**
- Levels 1–3 stay as they are.
- The stream attaches one rendered sample with all four levels and body text, for the operator's eye. His eye decides.

## 5. o1, a GUI session for `zeobuild`: the operator's decision

I have a view, but it is his call. The proposed shape is sound:
- he logs in once himself;
- the account is not an admin;
- it holds no credentials;
- it never logs in automatically;
- after a reboot, logging it in again is his act.

Two lines I'd hold it to:
1. **Whatever runs the suites inside that session runs once per request and then exits.** A standing agent waiting there for jobs would be a CI worker, and those are not a stream's to create (R-20, R-34).
2. **This adds a persistent session to Pomar's host.** r2 §4 put the shared use of that host in front of the elders. The operator decides o1. The elders should hear about it alongside that question.

## 6. For the next SOW: how a build reaches the iMac

The app runs on the iMac. It is built on `eng-uk-0006`. The records slice will be the first build the operator uses day to day. Before it goes to him, the stream proposes how a build gets from the build host to the iMac, covering:
- how it is signed. Signing is his act, and the identity is the elders' (see Pomar's r14);
- how he installs it;
- how macOS's privacy grants, such as the microphone, survive from one build to the next.

This is a proposal only. Nothing is built for it yet.

## 7. What happens next

**ZEOAPP:**
1. Record this ruling verbatim, with its sha256.
2. Add the `VoiceCapture.swift` commit to #4.
3. On #5: the byte check, then `.sortedKeys`, then the level-4 size, each as its own commit.
4. Write out the dictation-test steps for the operator.
5. Propose the path from build host to iMac (§6).

**The operator:**
1. Install the Metal toolchain.
2. Answer o1.
3. Run the dictation test once #4 is otherwise green.

Both PRs stay drafts until `make verify` is green on their exact heads.
````

## 1. The operator's acts and words since ZEOAPP-SOW-08, verbatim

1. **"operator here, both prs are merged and the elders have spoken".**
   - The operator merged zeoapp#4 (14:23:31Z, as `910c8b13`) and #5 (14:24:54Z, as `0bcd0bd7`). #5 was retargeted to `main`, and `main` is `0bcd0bd7` (`prs-and-main.txt`).
   - **Both were merged while `make verify` was red.** The Metal toolchain, `zeobuild`'s GUI session and the SDK 27 deprecation were all open, and steward r2 and r3 had said "not merged red".
   - Merging is the operator's act (R-36f), so this records it as done. It isn't a question.
2. **"also zeobuild has been logged in and you must provide me paths where i can see those mocks, and remember that the elders only communicate through the github issue".**
   - **o1 (a GUI session for `zeobuild`) is answered:** yes.
   - **The mock paths** were given in chat:
     - the file: `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-03/mocks/zeoapp-console-mocks-v1.html` on `records/zeoapp`;
     - a `gh api … > ~/Downloads/zeoapp-console-mocks-v1.html && open …` line to open it rendered on the iMac;
     - the spike PDFs in the browser, at `…/ZEOAPP-SOW-06/spike-pdfs`.
   - **The reminder is kept.** Elders' rulings are read and hashed on the issue, never taken from another session's relay.

## 2. A correction to ZEOAPP-SOW-03 and SOW-07: records are not served by today's runtime

SOW-03 §5.5 and §6, and SOW-07 §1, said the records slice could run on today's runtime through the interim relay (e3). ZEO-RT corrected this, and the elders' r3 §5 confirms it: **`records.relay` is approved but doesn't exist yet.**
- The records slice starts on a local stand-in, labelled as one everywhere it shows, shaped exactly like contract v1:
  - the relay's four verbs with their current `--json` output;
  - `records.read` → `{path, commit, sha256, frontmatter, body_markdown}`.
- It turns on live data when `hello` advertises `records.relay` or `records.board`.

**What contract v1 binds on zeoapp, from r3:**
- **The app's SSH key:** generated on the iMac by the operator. Only its public half goes to matormini, for `zeo-gateway` alone.
- **A seat's message is data:** rendered as markdown, with no remote content loaded, no link opened without the operator's click, and nothing run (§3).
- **`approval.record`** carries GitHub's review id or merge commit (§4).
- **The seats' terminals** are read-only (§6).

## 3. Steward r3, carried out as follow-ups because #4 and #5 were already merged

r3 was written while #4 and #5 were still drafts, and asked for commits on them. They were merged before it arrived, so its commits go to two follow-up PRs against `main`. This keeps r2's split between the gate and the model, and r3's commit boundaries.

- **[zeoapp#6](https://github.com/rodriveracom/zeoapp/pull/6), the gate follow-up (s8), head `1599f488`.**
  - It changes only `VoiceCapture.swift`.
  - From macOS 27 it uses Apple's replacement, `installTapOnBus:bufferSize:format:error:block:`. That name is quoted from `AVAudioNode.h`'s `API_DEPRECATED_WITH_REPLACEMENT` in the macOS 27.0 SDK. Swift imports it as `__installTap(…, error: (), block:) throws`.
  - Before macOS 27, the old call stays. No warning is suppressed.
  - I probed the split on eng-uk-0006 first: with `-warnings-as-errors` it typechecks at both the SDK 27 default target and `-target arm64-apple-macos14.0`.
- **[zeoapp#7](https://github.com/rodriveracom/zeoapp/pull/7), the model follow-up, head `a0ca1e48`, in two commits:**
  1. **`.sortedKeys`** (s9). The check came first (`byte-check.txt`): **nothing reads a saved document's raw bytes or hash.**
     - Every read in the document store and the writing sync decodes first and compares values.
     - The export and `OperatorPrivateFiles.digest` already use sorted keys.

     So the store's seven saves and the sync's one go through `OperatorDocumentDisk.encode`, which uses sorted keys. The model test now also checks that saving, reading back and saving again gives the same bytes.
  2. **Level 4 at body size (14 pt) in semibold.** It is never smaller than body text, and distinct from a bold run in it. The test asserts that no heading renders smaller than body text.
- **Both are drafts, and neither has run natively.** `make ci-static` passes on each. eng-uk-0006 went offline before `make verify` could run on either head (§4).

## 4. The build host went offline

- The first verification of #6, run as `zeobuild` on eng-uk-0006, stopped reporting at about 14:30Z. It never returned a result.
- Since then, Tailscale lists `eng-uk-0006` as "offline", SSH times out, and ping gets no replies (`build-host-offline.txt`).
- The timing matches the operator's login of `zeobuild`. **Why it went offline is UNKNOWN**: sleep, a restart, or a user switch.
- Pomar's recon notes that the machine sleeps on battery (POMAR-SOW-02 §1.2).
- **Nothing native can run until it's back.** That is o1 here.

## 5. The dictation test for #6 (steward r3 §2), written out for the operator

It runs only after #6's `make verify` is green, and after a build reaches the iMac (§6).

1. **On the operator's iMac**, open the zeoapp build that carries #6. Its build number is named in the SOW that delivers it.
2. **Open any note:** Today, then any to-do with notes, or a new document.
3. **Click in the note's text.** Then either click **Dictate** (the microphone symbol in the note's toolbar) or press **⇧⌘D**.
4. **If macOS asks for access to the microphone or to speech recognition, allow it.** That is the operator's act at the screen. The prompts' wording is the app's: "ZEO uses your microphone only when you choose to speak or record a meeting."
5. **Say: "Testing zeoapp dictation, one, two, three."**
6. **What should appear:** while you speak, the control reads **Stop dictation**, and the level shows movement. When you click **Stop dictation**, or press ⇧⌘D again, your words are inserted where the cursor was.
7. **What counts as a failure:** "The microphone could not be started", no level movement while you speak, or nothing inserted. Report the exact message.

## 6. Proposal: how a build reaches the iMac (steward r3 §6)

Nothing is built for this yet.

1. **Build.** On eng-uk-0006, as `zeobuild`, on a merged commit: `make verify`, then `make build`. That produces `app/build/Zeo.app`, ad-hoc signed and never launched.
2. **Package.** `ditto -c -k --keepParent Zeo.app Zeo-<commit>.zip`, with its sha256.
3. **Carry.** The stream copies the zip to matormini at `/Volumes/ZeoWork/tmp/zeoapp/builds/`. **The operator pulls it to the iMac**, using his own existing access to matormini, with `scp`. Nothing is ever pushed onto the iMac. `zeobuild`'s key only works from matormini, so the iMac can't pull from the build host directly.
4. **Install.** The operator checks the sha256, unzips the app into `~/Applications/`, replacing the previous build, and opens it. A file copied over `scp` gets no quarantine flag.
5. **Privacy grants.**
   - An ad-hoc-signed app's identity is its code hash, which changes with every build. So **macOS asks for the microphone and speech grants again after every build.**
   - To keep the grants, the build must be signed with **one stable identity** (a team ID with the same bundle id, `org.zeroemployee.zeo.operator`).
   - The proposal: the operator signs on the iMac with his own identity, where the private key lives in his Keychain, as one `codesign` line he runs after step 4. The grants then persist from build to build.
   - **Which identity is the elders' call** (steward r3 §6, Pomar's r14): o2.
   - **Signing is always the operator's act.**

## 7. My own mistakes

- **I fetched into the shared object store.** I ran `git fetch` in the work worktree to get the merged `main`. The worktree shares the naked checkout's object store (zeoapp#2 §1 item 8), so this moved that store's `origin/main` to `0bcd0bd7`. The naked checkout's working tree, index, HEAD and local `main` were unchanged. Until now I had avoided fetching for exactly this reason. It was needed to branch the follow-ups, but I should have said so before doing it, not after.
- **My first PR readback for this SOW captured `gh`'s help text,** because of a stray `-c` flag. I saw it and redid it before relying on it.

## 8. Resume pointer

- **Resting status:** `HELD`. It waits on:
  - the operator: the build host back online (o1), the Metal toolchain, and the signing identity (o2);
  - the elders: r3 §9's open items, which the operator brings them with ZEOAPP-SOW-03 §5 and ZEOAPP-SOW-04 §2.
- **Then:**
  1. `make verify` on #6 and #7;
  2. the four-level sample for the operator's eye;
  3. the dictation build;
  4. the records slice's first PR, against the stand-in, once the operator's verdict on the records mock is in.
- **Channel audit:** the operator's words are quoted in §1. No decision exists only in chat.
