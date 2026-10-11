---
sow: pomar-cc
n: 26
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: FINDING
lifecycle: RECON
done_when: "the operator adopts a replacement for tmux in Pomar seats, and the interactive qualification runs on it"
restaufwand: "the operator's adoption; then the build (four PRs, section 4), reviewed by the Architect and the POMAR Codex"
last_head_sow_repo: "records/pomar-cc @ 5ffb4b4be, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 59a9d18"
title: "POMAR-CC: replacing tmux. A recon of the Pomar repository and of the alternatives, and a proposal: no terminal for driven seats, and Pomar's own session holder for the interim human attach"
authority: "the operator, 2026-10-11: 'how can we get rid of tmux, it feels so outdated and unnecessary, and ideally, pomar offers something like that somehow? ... Start by doing a recon based on the pomar repo, and also look online and explore alternatives to tmux and let's adopt what makes sense for us such that we can have something that follows the zeo doctrine'"
requested_by: "Rod"
---

# POMAR-CC: replacing tmux

## 1. What tmux does in Pomar today (the repository, main `59a9d18`)

1. **Driven seats use no terminal at all.**
   - Pomar already runs long-lived Codex (`codex app-server` on stdio) and long-lived Claude Code (`claude -p`, stream-json on stdin and stdout, `internal/claudeactor`). The controller drives both through the host API.
   - These are the seats the doctrine wants: "controlled through zeort and the architect, not through the human" (the operator, 2026-10-06).
2. **Interactive seats use tmux for one job:** keeping a PTY alive across the operator's detach.
   - `pomar-agent-guest -actor seat` starts a tmux server as the coding user, with one session holding Pomar's own supervisor (`internal/seatterm/supervisor.go`). The supervisor starts the pinned Claude Code only when asked, records its session ID, and fences a second actor with a lock.
   - `pomar seat attach` carries the operator's terminal over Pomar's own framed stream (`pomar-terminal/v1`: keys, screen, resize) to a fresh PTY in the guest, which runs a **tmux client**. Detaching is tmux's `Ctrl-b d`.
   - So Pomar already owns the stream, the PTY, the supervisor and the fence. tmux is only the session holder in the middle, plus its keybindings.
3. **What tmux costs.**
   - A package and two libraries in every seat image. The `libtinfo6` dependency broke the seat image's guest once (SOW 18, defect 3).
   - A second process tree to supervise and reason about.
   - Its keybindings, which the operator must learn.
4. **On the hosts,** the zclaude seats run in tmux sessions. That ends as each seat moves into a Pomar guest: `pomar seats` is the menu and `pomar seat attach` the way in.

## 2. The alternatives (researched 2026-10-11; sources in section 6)

| Option | Screen on reattach | Several viewers | Fit for us |
|---|---|---|---|
| **dtach**, **abduco** | none: the program must redraw itself | yes | **No.** Claude Code's TUI doesn't reliably repaint on a resize alone (its tracker: #43273, #9693). abduco's last release was 2016. |
| **shpool** (Google, Rust) | replayed from a vt100 model | **one client only** | No: it adds a third-party daemon, and allows one viewer. |
| **zmx** (Zig) | replayed from libghostty-vt | yes | Possible off the shelf, but new, in Zig, and another binary in the image. |
| **zellij**, **WezTerm mux**, **GNU screen**, **tmate** | yes | yes | No: full multiplexers as heavy as tmux or heavier, with their own keys or clients. |
| **Claude Code's own background sessions** (`claude --bg`, `claude attach`, a per-user supervisor) | the client redraws fresh | **one** ("Two processes can't write to the same transcript") | Not now. See below. |
| **Codex `app-server --listen unix://`** with `codex --remote` | the client redraws fresh | requests serialised per thread | Promising for Codex. Websocket use is called experimental by a community contributor, not by OpenAI. |

**Claude Code's background sessions,** checked in its official docs ("agent view") and on the pinned 2.1.280, which has `--bg` and `agents`:
- the docs call it a **research preview**;
- the supervisor **stops a session that is idle and unattached for about an hour** unless it is pinned;
- only one client can attach at a time;
- naming a session for `attach` needs 2.1.290 or later;
- it would put a second, version-churning supervisor inside the guest, outside Pomar's incarnation fence, for Claude only.

**Go emulators** for restoring a screen: `charmbracelet/x/vt` (MIT; render, scrollback, resize, an alternate-screen flag; untagged and pre-1.0); `hinshun/vt10x` (little activity).

## 3. The proposal (what makes sense for us, under the doctrine)

**A. The target: no terminal.** Seats are driven seats.
- Claude Code in stream-json and Codex through app-server, both run by the controller.
- Peers talk to them through Messenger, and the operator and peers read their progress through the `pomar` CLI (JSON output, fixed exit codes).
- This is what the doctrine asks, and Pomar already has it. **Nothing replaces tmux here, because nothing needs it.**

**B. The interim human attach: Pomar's own session holder, not a new tool.** It reuses what Pomar already owns (the doctrine: unify and reuse components).
1. **The supervisor holds the PTY itself.** The guest's seat mode starts the supervisor on a PTY that Pomar opens, and keeps the master. There is no tmux server.
2. **Attach joins that PTY over the existing stream.** The seat route connects the operator's `pomar-terminal/v1` stream to the held PTY, with one writer and any number of read-only viewers. The window size follows the writer.
3. **The screen on reattach** comes from a pinned Go emulator (`charmbracelet/x/vt`) that the holder feeds with the PTY's output. A new client first gets its rendered snapshot, then the live bytes, then a resize and Claude Code's own redraw (`Ctrl+L`).
4. **Detaching** is a key handled by `pomar seat attach` itself (proposed: `Ctrl-]`, as in telnet), never sent to the seat. A dropped connection detaches too.
5. **tmux leaves the seat images,** and so do its two libraries.

**Why not the off-the-shelf options.**
- dtach and abduco can't restore the screen.
- shpool allows one viewer.
- zmx and the multiplexers add a third-party binary with its own protocol, beside a stream Pomar already has.
- Claude's own background sessions are a research preview, which stops idle sessions and allows one client.
- **To revisit** if Claude's background sessions leave preview: an attach could then run `claude attach <id>` on a fresh PTY, under the same supervisor and fence. The same holds for Codex with `codex --remote` on a guest-local socket.

**Timing.** No interactive seat has been qualified yet; the qualification waits on the planned reboot and one sign-in. **Replacing tmux before the qualification means it is qualified once, on the final design**, rather than qualified on tmux and then again.

## 4. The build, if adopted (POMAR-CC's, reviewed by the Architect and then the POMAR Codex; one super PR per the operator's rule)

1. `internal/seatterm`: a session holder.
   - It owns the supervisor's PTY.
   - It fans the output out to viewers and accepts input from the writer only.
   - It refuses a second writer.
   - Its teardown is bounded, as #106, #108 and #114 made `Attach`'s.
2. A screen snapshot from a pinned `charmbracelet/x/vt`, sent on attach. It is tested against the pinned Claude Code's actual output, both normal and fullscreen.
3. `pomar seat attach`: the detach key, and `-view` (read-only).
4. `pomar-agent-guest`'s seat mode without tmux, and the seat images without its packages. Then the interactive qualification (SOW 18 §3) runs on it.

Each change passes `make verify` and keeps the existing fence and incarnation binding. Nothing changes the driven seats.

## 5. Risks

- **The emulator can drift from a real terminal.** It is pre-1.0, so it is pinned to a commit and tested against both agents. The fallback on a bad snapshot is Claude Code's own full repaint.
- **Claude Code's resize bugs** (duplicated scrollback, no redraw until the next input) can still affect a client that resizes mid-session. The mitigation is `Ctrl+L` on attach, or the documented full-repaint setting.
- **Viewers at different sizes:** only the writer's size holds.

## 6. Sources (fetched 2026-10-11)

- Claude Code: code.claude.com/docs/en/agent-view, /fullscreen, /headless, /sessions, /remote-control.
- Claude Code issues: anthropics/claude-code #43273, #49086, #51828, #57145.
- Codex: github.com/openai/codex discussion #21935, and `codex-rs/app-server/README.md`.
- The tools: github.com/crigler/dtach, github.com/martanne/abduco, github.com/shell-pool/shpool, github.com/neurosnap/zmx, zellij.dev (programmatic control), wezterm.org/multiplexing.
- The emulators: pkg.go.dev/github.com/charmbracelet/x/vt, github.com/hinshun/vt10x.
