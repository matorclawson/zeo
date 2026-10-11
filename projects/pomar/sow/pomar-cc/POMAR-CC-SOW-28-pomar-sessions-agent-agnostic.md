---
sow: pomar-cc
n: 28
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
lifecycle: DESIGN-MEMO
done_when: "Pomar sessions run any agent, or any program, the same way; nothing in the session host, the protocol or the front ends depends on which agent is inside"
restaufwand: "feedback from ZEOAPP, the POMAR Codex, the Architect and ZEO-RT on SOW 27 as amended here; then the build"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "records/pomar-cc @ 3b8e7dfacf92471f5b3c8a5d56e6ba24f5b366f1, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 59a9d186cb562ee45ec97099e1c6504940add568"
title: "POMAR-CC: Pomar sessions are agent-agnostic. SOW 27 amended so that nothing depends on Claude Code, Codex or any other agent inside; and the Architect's low findings on SOW 25 recorded"
authority: "the operator, 2026-10-11: 'remember that we can't overoptimize for claude code, we are agnostic in pomar to claude code and codex and others, we should not care who is running inside. Thus, share your design with zeoapp, the codex pomar, the architect and zeort and gather their feedback'"
requested_by: "Rod"
---

# POMAR-CC: Pomar sessions are agent-agnostic

## 1. The rule

**Pomar doesn't care who runs inside.** Claude Code, Codex and any later agent are equal, and so is a plain program.

SOW 27 leaned on Claude Code in four places:
- it sent `Ctrl+L` to make Claude Code redraw;
- its agent state was Claude-shaped (waiting on a permission);
- it named a Claude-specific supervisor;
- it tested the emulator against Claude Code's output.

This SOW amends those. Everything else in SOW 27 stands.

## 2. What changes

1. **The session host runs programs, not agents.**
   - A session is a PTY running one command that the seat's class supplies.
   - `internal/seatterm` and the session host know nothing about which program it is.
2. **The agent launcher is an adapter, chosen by the seat's class.**
   - Today's supervisor (`internal/seatterm/supervisor.go`) generalises into a launcher. It has one contract:
     - start the agent on a PTY;
     - keep its conversation identity, using the agent's own resume mechanism (Claude Code's `--session-id` and `--resume`; Codex's thread resume);
     - fence a second instance with the lock it already has.
   - Each agent supplies its own adapter: Claude Code, Codex, or another one later. The seat declaration already names the agent and version (`provider.agent`).
3. **The screen comes from the emulator alone.**
   - The emulator snapshot is the reattach mechanism for every program.
   - On a resize, the host sets the PTY's size (`TIOCSWINSZ`) and nothing more.
   - No key is ever sent to make a program redraw.
   - The emulator is tested against a matrix:
     - every qualified agent's real output, in its normal and full-screen modes;
     - plain terminal programs (a shell, a pager, an editor), so no agent's habits shape it.
4. **Agent state is generic, plus whatever the adapter declares.**
   - **Always, for any program:** running or exited (with its exit code), and the time since its last output.
   - **When the adapter declares it:** structured states taken from the agent's own structured channel, never by scraping the screen. Examples are "waiting for input" or "waiting on an approval".
   - The protocol carries them as named states, with the adapter as their source. A front end shows what is declared, and never assumes a state that isn't.
5. **Driven seats keep one neutral API.** Pomar's controller already speaks one vocabulary to every driven agent: submit, interrupt, answer, the transcript. Codex app-server and Claude Code's stream-json both map onto it. The operator's direct commands to a driven seat go through that API, whichever agent it is.
6. **Capabilities are declared, never assumed.**
   - Anything only some agents can do is an adapter capability that the seat's class declares, and a front end offers it only when declared.
   - Example: a live TUI opened onto a thread the controller drives, which Codex's app-server may allow with a second client.
   - Each capability is qualified on the pinned version first.

## 3. Unchanged from SOW 27

- Named sessions per guest (the agent, a diagnostic shell, more on demand).
- Snapshot, scrollback and search.
- One controller and many viewers, with explicit handover; the operator can always take control.
- An audit of metadata only.
- `pomar-terminal/v2`, which serves the `pomar` CLI and ZEOAPP's console.
- The identity transition (section 4 of SOW 27).
- tmux leaves the seat images.

## 4. The Architect's low findings on SOW 25 (org PR #834, approved with lows)

**Taken, and applied from this SOW on:**
- **Frontmatter:** this SOW gives `sow_repo`, `work_repo` and real SHAs for `last_head_*`, and has no `resting` field beside a working status.
- **SOW 25's own status** (PROGRESS with `resting: HELD`) breaks the terminal-state rule. The record is add-only, so SOW 25 isn't edited. Its correct reading: status HELD, lifecycle DECISION-RECORD, and one ledger entry at `5ffb4b4b`: "check: none, the operator's clicks pending".
- **SOW 25's vague end condition** ("or a make target over a CLI") is named here: the SOW lint becomes the target `make sow-lint` over `zeo lint`, until the records repository's required CI check replaces it.
- **More named transitions:**
  - `tools/build-release.sh` ends when `make release` exists;
  - `tools/install.sh` ends when `make install` and `pomar upgrade` exist. `pomar upgrade` now exists, after #119.

  The POMAR Codex owns both targets (its reply of 2026-10-11).
- **Signing identity per binary:** `pomar-dist`, and any public release candidate, are distributed, so they need Developer ID plus notarisation. Internal binaries use the internal identity. `pomar-host`'s signing moves into the shared release component.
  - **The exact list** comes from the POMAR Codex's per-platform distribution inventory. The Linux guest and shim binaries, and build-only tools, aren't Mach-O executables for the Mac signer.
- **The merger is OPEN.** SOW 25 named zeocore's `zeo_core.merger`. The Architect's guide names a `zeomerger` service whose key ZEO-RT holds. The Architect is reconciling the two with zeocore and ZEO-RT, so SOW 25's sentence is to be read as an open question, not a fact.
