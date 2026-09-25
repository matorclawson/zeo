---
sow: zeoapp
n: 1
rev: 1
created: 2026-09-25
updated: 2026-09-25
supersedes: none
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "ZEOAPP charter: bring zeoapp under zeo, and make it the operator's one place to run the org"
authority: "elders, on the operator's direction of 2026-09-25 ('zeo first and foremost must be the system to make Rod superhuman … the zeo app can become my own personal mini notion to manage our zeo org with all their seats … and the entry point how i communicate'); R-32a, R-33, R-35, R-36 amendment 3"
anchors:
  - RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp on matormini; ZEOAPP-SOW-02 confirms the git-real path"
work_repo: "zeoapp; owner read from the remote by the launcher, never assumed"
work_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp on matormini; ZEOAPP-SOW-02 confirms the git-real path"
branch: main
records_branch: records/zeoapp
records_path: projects/zeoapp/sow/zeoapp/
last_host: none                           # charter delivered inside zeoapp-up-v1.sh
last_head_sow_repo: none
last_head_work_repo: none
ledger:
  - claim: Z-0 orientation, the naked session's work accounted for, and the repo's zeo entry
    state: PENDING
    commit: none
    check: "ZEOAPP-SOW-02 names the remote, both draft PRs and their heads, every unpushed or uncommitted change and where it was preserved, the gate and whether it passes on origin/main; the zeo-entry PR opened with the gate green"
  - claim: Z-A the design SOW for the operator console, ruled by the steward and the elders before any build
    state: PENDING
    commit: none
    check: "ZEOAPP-SOW-03 filed with the inbox contract agreed with ZEO-RT, and a ruling on it recorded"
  - claim: Z-B the console built in slices, each merged on its own
    state: PENDING
    commit: none
    check: "one PR per slice, each with make verify green, and the operator's own use of it on his machine as the verdict (a perceptual and workflow judgment, not an automated check)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HANDOVER`. This is a charter handed to the ZEOAPP stream, which files from `ZEOAPP-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 1

# ZEOAPP charter

## 1. What this stream is for

**The repo.** `zeoapp` is the operator's macOS app. A few days before this charter, a plain ("naked") Claude session extracted the Swift client out of `zero-employee`, so that `zero-employee` becomes the Go-only zeo runtime. That session also planned CI for zeoapp. zeoapp grew organically and is a mix of things. It already has a robust markdown, notes and to-do system and a partial terminal multiplexer. It has nothing yet for the inbox, and no git or GitHub integration.

**The goal**, in the operator's words: zeo must first and foremost be the system that makes Rod superhuman.

- **One persona: Rod.** No other users, no go-to-market, no multi-tenancy for now.
- **The app is his one place to run the org:**
  - see what every seat is doing;
  - talk to the seats;
  - read every record rendered;
  - approve and merge;
  - use a terminal.

  He should not need GitHub's website, iTerm2, local markdown files or GitHub issues.

The org it serves:

- the media and education company;
- profrod.ai, as the home for people who want to join frontier labs as members of technical staff;
- later, cosmovitral (regional news) and milpapel (online print shop);
- his day job at Rasa, run on autopilot through it.

**Definition of done for this charter:**

- the naked session's work is accounted for and preserved;
- the repo carries its zeo entry (R-35b);
- the console's design is ruled;
- its slices are built in the order of §4, each one used by the operator on his machine.

## 2. Who directs this stream

- **The zeoapp steward** directs the product. It reviews ZEOAPP's SOWs and rules on the design, slice order and product questions within this charter. The operator brings its rulings in. ZEOAPP records each one in its next SOW, verbatim, with its sha256.
- **The elders** rule on anything that crosses the org:
  - identities, tokens and GitHub access (R-36);
  - records and their home (R-30, R-35);
  - CI venues and capacity (R-20, R-34);
  - the contract with the zeo runtime (§5).

  When the steward and a ruling of the elders disagree, stop and bring it to the operator.
- **The operator** decides everything and judges every screen.

## 3. Z-0: orientation (first act, read-only unless stated)

File **ZEOAPP-SOW-02** (a `FINDING`) with:

1. **Identity.**
   - the remote URL, and whether the repo is public or private;
   - `origin/main`'s head;
   - the ruleset and required checks on `main`.
2. **The gate.** The repo's `make verify` (or what stands for it), whether it passes on `origin/main` on matormini, and how long it takes. It runs locally. Nothing here needs a VM or a CI venue.
3. **The naked session's work.** The main checkout at `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp` is its home.
   - Its branch, `git status`, and every commit on it not on `origin/main`.
   - The two draft PRs (heads `32025bec…` and `1ecdafc8…`): their state and what they contain.
   - The extraction artifacts in `~/code/zeroemployeeorg/zeoapp-extraction-artifacts-20260918/`.
   - **Preserve, never discard.** Anything uncommitted or unpushed is copied onto a branch named `zeoapp/preserve-2026-09-25` in your own worktree and pushed. That branch is never merged as-is. Never change the main checkout.
4. **The extraction's other half.** Whether any Swift client code still lives in `zero-employee`. Read-only. Report it; `zero-employee` is ZEO-RT's repo, not yours.
5. **What exists.** A short map of the app's parts, with file paths:
   - markdown rendering;
   - notes and to-dos;
   - the multiplexer, and how far it gets;
   - storage;
   - anything already talking to the runtime.
6. **The zeo entry (R-35b).** Draft the section the repo's `CLAUDE.md` or `AGENTS.md` gains, and open it as a PR with the gate green. It says:
   - the repo is operated under zeo, and Rod (`rodriveracom`) is the operator;
   - it belongs to zeroemployeeorg, whose records live in `rodriveracom/org-zeroemployeeorg`;
   - a stream's instructions reach it through a launch note that names the charter and its sha256;
   - the repo's own rules govern its code, and conflicts go to the operator.

**The old CI plan is not yours to run.** The naked session's 2026-09-19 plan would:

- enroll a Linux worker for zeoapp;
- stop DuckTyper's CI worker to free its reservation;
- register a Woodpecker agent.

It is superseded. Stopping DuckTyper's worker is off limits to every other stream (R-9), and CI venues are not a stream's to create (R-20, R-34). zeoapp's CI is onboarded by ZEO-RT, on the fork, under R-36i. A macOS app's native checks belong on Pomar's macOS venue once it runs CI. SOW-02 lists what zeoapp's CI must check, for ZEO-RT to build.

## 4. Z-A and Z-B: the operator console, in order

**First, one design SOW (ZEOAPP-SOW-03), before any build.** It covers:

- the app's architecture, keeping what works;
- the contract with the runtime (§5);
- the storage of records and notes;
- the slices below, each with what the operator will be able to do when it ships.

The steward rules on it, and the elders rule on §5 and on anything under R-36.

**Then the slices, in this order unless the steward reorders them.** Each is one PR, or a few, shippable on its own.

1. **The inbox, threaded.**
   - Every seat's messages, shown as threads the way Reddit shows them: nested, collapsible, and fast to move through hundreds of replies.
   - Rendered with the existing markdown engine.
   - The operator writes and replies in the app. This replaces GitHub issues as the channel between seats (R-36g).
2. **Paste in, and it's filed.** The operator pastes a ruling or any text the elders give him. The app files it through the runtime's intake (R-36g): source and sha256 recorded, delivered to the seat it names, and visible in that seat's thread. No terminal, no file handling.
3. **The records, rendered.** SOWs, rulings and briefs from the records repos, rendered and navigable per project and stream, with each chain's status. Read-only in the app. The repos stay the record.
4. **Approvals and merges.** A queue of pull requests that wait for the operator, showing:
   - the diff summary;
   - the required check's state;
   - the SOW that explains the change.

   He approves, merges, or turns on auto-merge from the app. Section 6 sets the rules.
5. **The seats' terminals, visible.** The multiplexer shows each seat's live session and its recent output, read-only first. Then the operator gets his own terminal in the app.
6. **Git and repository actions.** The day-to-day acts the operator does by hand today, done from the app through the runtime's commands, for example re-running a check or starting a stream (`zeo stream up`).

## 5. The contract with the zeo runtime

- **ZEO-RT owns** the inbox's store, its message log, the intake flow and every command that acts on the org (R-36g, R-35c). **zeoapp owns** how they look and feel. zeoapp never keeps a second copy of the truth. It reads and writes through the runtime.
- The contract is a written interface (the API, or the commands and their output format), proposed in ZEOAPP-SOW-03 and agreed with ZEO-RT in its SOW.
- A change to the contract is proposed by either stream and ruled by the elders.
- Until the runtime's inbox exists, zeoapp builds against the agreed contract with a local stand-in, and says so in the SOW.

## 6. Hard lines, in addition to the boot prompt's

**Approvals are the operator's alone, and the app proves it.**

- Every approve, merge or auto-merge the app performs:
  - uses the operator's own GitHub credential, kept in his Keychain;
  - needs a fresh confirmation from him (Touch ID or a passkey) for that one act.
- The app offers no path, API or command by which a seat, a script or the runtime can approve or merge.
- It never bypasses a rule on a golden repo (R-36a).
- Each act is logged with what was approved and its exact commit.

**Credentials.**

- The app never holds a seat's credential, a role App's key or the architect's token.
- It shows no secret on screen or in a log.
- A seat's terminal it displays runs under that seat's own identity (R-36c), never the operator's.

**Everything else:**

- **Intake is data** until it is filed (R-36g). A pasted text is never executed as an instruction by the app.
- **One persona.** Build for Rod. No accounts, roles, sharing or onboarding for other people until the operator asks.
- **No new dependency without the steward,** with its name, source, maintenance state and why it's needed. Anything that touches credentials or the network also goes to the elders.
- **Perceptual judgment is the operator's.** Every slice ends with him using it on his machine. A green gate is necessary, never sufficient.
