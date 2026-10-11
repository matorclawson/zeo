---
sow: pomar-cc
n: 27
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
lifecycle: DESIGN-MEMO
done_when: "an operator, from `pomar` or from ZEOAPP's console, can enter any seat, see its exact screen, type into Claude Code or Codex or a diagnostic shell, and leave, with no tmux anywhere in a seat"
restaufwand: "the Architect's review of this design; ZEOAPP's agreement on the session protocol its console renders; then the build (section 5)"
last_head_sow_repo: "records/pomar-cc @ 2a41920fb, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 59a9d18"
title: "POMAR-CC: Pomar sessions, a replacement for tmux at the level the operator needs. Enter any seat to fix, check or diagnose, from the CLI or ZEOAPP's console; SOW 26's minimal proposal superseded"
authority: "the operator, 2026-10-11: 'a human attaching is temporary, yes, but a human should be able to enter it to fix things, give direct commands to the claude code or codex inside, etc ... the operator needs to intervene and either fix, or check, or diagnose. Also Zeoapp has its own console, and the goal is to have there a top experience, so no, just the minimum possible option is not a good idea, we need something that is up to the level that we need'"
requested_by: "Rod"
supersedes: "POMAR-CC SOW 26 section 3 B and section 4 (the minimal holder); its recon (sections 1, 2, 5, 6) stands"
---

# POMAR-CC: Pomar sessions

## 1. The correction

SOW 26 proposed the smallest possible replacement for tmux: one held PTY and a basic attach. **The operator rejects that as below the level needed.**
- Seats are meant to be controlled programmatically, but **today the operator has to intervene**: to fix, to check, to diagnose, and to give Claude Code or Codex direct commands.
- **ZEOAPP's console is to give a top experience** for that.

So Pomar provides a full session layer, and two front ends use it: the `pomar` CLI and ZEOAPP's console.

The recon in SOW 26 stands:
- tmux's only job in a seat is to keep a PTY alive;
- dtach and abduco can't restore the screen;
- shpool allows one client;
- Claude Code's own background sessions are a research preview with one client.

## 2. What the operator must be able to do

1. **See every seat and enter any of them,** whether interactive or driven, from `pomar` or ZEOAPP.
2. **See the exact current screen at once,** and scroll and search its history.
3. **Type into the agent directly:** Claude Code or Codex in its own TUI, with its permission prompts, slash commands and interrupts.
4. **Open a diagnostic shell** in the same guest, beside the agent, as the coding user: to look at files, run the gate, or fix things. tmux's "second window" is used for exactly this today.
5. **Give a driven seat direct commands without a TUI:** send it a message, interrupt it, answer a permission, read its transcript. Pomar's controller API already has submission and interrupt for headless actors; the console uses the same calls.
6. **Watch without taking over.** Several people or programs view a seat; one controls input; control is taken and handed back explicitly, and the operator can always take it.
7. **Leave cleanly.** Detaching never stops anything, and a dropped connection is a detach.
8. **Afterwards, know who entered which seat, when, and who held control.**

## 3. The design: Pomar sessions

### 3.1 In each guest: the session host

- **It replaces tmux.** It is part of `pomar-agent-guest`, one signed binary, and adds no third-party daemon.
- **It holds named sessions,** each a PTY:
  - `agent`: Claude Code under Pomar's existing supervisor (with its session record and actor fence), or Codex's TUI;
  - `shell`: a diagnostic login shell as the coding user, started on demand;
  - further named sessions when asked, each bounded in number.
- **Each session keeps a screen model:** a pinned Go terminal emulator (`charmbracelet/x/vt`, pinned to a commit) fed by the PTY's output. It holds the current screen and a bounded scrollback, so any client gets the exact screen at once, and history is searchable. The emulator is tested against the pinned Claude Code and Codex output, in normal and fullscreen mode. The fallback on a bad snapshot is the agent's own full repaint.
- **Clients:** any number of viewers and **one controller**. A viewer sees everything and types nothing.
  - **Control** is requested and granted explicitly. The controller's window size is the session's.
  - **The operator's principal can always take control,** and the previous controller becomes a viewer and is told.
- **The sessions outlive every client.** Teardown is bounded as #106, #108 and #114 made `Attach`'s.

### 3.2 The protocol: `pomar-terminal/v2`

It extends today's framed stream (v1: data, resize, close), and v1 stays supported until the CLI moves. v2 adds:
- **session listing, open and create:** `agent`, `shell`, or a named one;
- **a snapshot frame:** the rendered screen and cursor, then live bytes;
- **a scrollback range request**, and a search;
- **control frames:** request, grant, release, taken;
- **presence:** who is viewing, and who controls;
- **agent state beside the terminal:** whether the agent is running, waiting for input, or waiting on a permission prompt. This comes from the supervisor, never from scraping the screen.

**Framing stays bounded and typed.** Pomar's host routes it over the existing seat route, bound to the environment's current session and incarnation.

### 3.3 Two front ends, one protocol

- **The `pomar` CLI** for terminals:
  - `pomar seat attach` (control), `-view` (read-only), `-session shell`;
  - a detach key handled by the client (proposed `Ctrl-]`), never sent to the seat;
  - `pomar seat sessions`, which lists sessions, viewers and the controller, in JSON with fixed exit codes, so other seats can operate it.
- **ZEOAPP's console**, for the top experience:
  - the same protocol, rendered natively, with the snapshot, scrollback and search, the presence and control, and the agent-state badges;
  - for driven seats, the structured view (transcript, send a message, interrupt, answer a permission) through the controller API.

  **The console's design is ZEOAPP's.** Pomar provides the protocol and API, and ZEOAPP asks for what it needs.

### 3.4 Driven seats

- A driven seat (Claude Code in stream-json, or Codex through app-server) has no TUI to attach to. Its intervention surface is the controller API: submit, interrupt, permission answers, the transcript.
- **Codex can also show a live TUI:** its app-server accepts more than one client (`codex --remote` on a guest-local socket), so a console can open a real Codex TUI onto a driven thread. This needs a qualification on the pinned version first.

### 3.5 What is recorded

- **Always:** who entered which seat and session, when, with what role (viewer or controller), and every control change. This is metadata only.
- **Never by default:** keystrokes or screen contents. A secret can be typed at a prompt, and frame.go's rule stands ("Nothing it carries is recorded"). Recording a session is a separate, explicit act per session.

## 4. Identity

- **Today:** the operator enters as the host owner, through the host socket, which is the shared OS user. That is the transition.
- **The target:** every client is an authenticated principal (the operator, the Architect, a seat), bound by ZEO-RT's authority. Control is granted per principal, and the audit names the principal.
- That is the same per-seat principal work the keymaster needs (council item 11), so it isn't built twice.

## 5. The build

POMAR-CC's, reviewed by the Architect first and then the POMAR Codex, as one super PR per the operator's rule. **The interactive qualification runs on the result,** so it is qualified once.

1. `internal/seatterm`: the session host (named PTY sessions, fan-out, one controller, bounded teardown), and v2 framing, with v1 kept.
2. The screen model: a pinned emulator, the snapshot, scrollback and search, tested against both agents' real output.
3. The control and presence frames; the agent-state feed from the supervisor; the attach and control audit (metadata only).
4. `pomar seat attach` (control, `-view`, `-session`, the detach key) and `pomar seat sessions` (JSON).
5. `pomar-agent-guest`'s seat mode on the session host, and the seat images without tmux.
6. The protocol document for ZEOAPP's console, agreed with ZEOAPP.

## 6. Open, for others

- **ZEOAPP:** what its console needs from the protocol, and when.
- **ZEO-RT:** the principal binding for clients (section 4).
- **The POMAR Codex:** the Codex TUI over app-server as a second client, on the pinned version.
