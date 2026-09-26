# ZEO App — Direction Brief

**Audience:** ZEO App steward
**From:** Rod (operator)
**Date:** 2026-09-26
**Status:** Direction set. Supersedes earlier framing that targeted non-technical owners ("Lucy").

---

## 1. Why this brief exists

Building ZEO App as a native macOS app has been harder than expected: design, snappiness, and distribution all take more effort than the web equivalents. After working through it, the direction is **not** to retreat to web. It's to narrow who the app is for and to be deliberate about where native effort goes.

This brief captures the decisions, the target experience, the architecture, the recommended libraries, and the build sequence.

---

## 2. Who the app is for

**Rod first. Only Rod, for now.**

- We are building "our Bending Spoons" first: become superhuman with our own tooling and doctrine, and build meaningful businesses with it before thinking about selling it.
- Non-technical owners (Lucy and her ice cream shop) are no longer the target user. They will most likely use Meta Muse Spark, or openclaw if adventurous. We have no wedge there.
- Our wedge is building an educational media empire.

**Consequences for the build:**

- No onboarding, no abstraction layer that hides machinery, no App Store.
- Power-user density is allowed where it makes Rod faster.
- Every feature is judged by one test: *does this make Rod faster at running the org?*

### Forcing functions

The app must earn its keep against real output. Dogfood it first on the repos behind:

1. **The animation flywheel** (DuckTyper).
2. **profrod.ai** as the home for anyone wanting to join a frontier lab.
3. **Rasa autopilot** — the job running without Rod watching. This is the second test: the app has to work while the operator is away.

**Guardrail:** tooling that is "for me" can quietly become the business. It must not. If a feature does not shorten the path to shipping on the three items above, it waits.

---

## 3. The problem we're solving

Rod's daily tools, used for hours: **git, GitHub, Sublime Text, Claude Code, Codex, tmux, iTerm.**

Each is good at one piece. None knows about the others, so Rod is the manual glue between 10+ repos, many seats, and a constant stream of signals.

The biggest pains, in Rod's words:

1. Dealing with git and GitHub workflows.
2. The flurry of information the org generates.
3. Coordinating the seats.
4. Sharing new ideation and external feedback with the seats.
5. Managing 10+ projects (GitHub repos) in parallel, each with its own seats.

**The app's job:** be the one thing that knows the whole shape — every project, its seats, its git state, and what needs Rod right now.

---

## 4. Experience bar

> **iTerm-grade speed, Things-grade calm.**

- **Notion** is beautiful but not a joy to use: typing is sluggish, it's a dump for structured data, not a place to author. Avoid.
- **iTerm** is not especially pretty but very decent to use. Match its reliability.
- **Sublime Text** sets the bar for typing and responsiveness.
- **Things 3** sets the bar for calm, native visual polish.

Joy comes from speed and predictability: keyboard-first, instant response, nothing that makes Rod wait or hunt. Beauty is the calm layer on top, not the substance.

**Maximize macOS nativeness.** This is a deliberate choice, not a default.

---

## 5. Core object model

```
Project  (a GitHub repo)
 └── Seat      (a Claude Code / Codex agent session, in its own worktree)
      └── Work (branches, PRs, CI runs, issues, decisions pending)
Signal   (anything incoming: pasted Claude output, email, external feedback, CI failure, stuck seat)
```

- A **Project** has many Seats.
- A **Seat** owns a PTY session (via the daemon, §7.2), a git worktree, and a branch.
- **Work** is derived state: computed from local git + GitHub API, not stored by hand.
- A **Signal** is routed to a Project and optionally a Seat. Unrouted signals sit in Intake.

---

## 6. Primary surfaces

### 6.1 Cockpit (cross-repo)

One view across all projects answering: **what is blocked on me?**

- PRs awaiting Rod's review.
- Seats that are stuck, errored, or idle.
- Failing CI.
- Decisions pending from seats.
- Unrouted signals.

Triage by *what needs Rod*, not by *source*. This is the answer to "the flurry of information."

### 6.2 Project page

Everything for one repo in one place:

- The repo's seats as live terminals (from the daemon).
- Each seat's worktree, branch, ahead/behind, dirty state.
- Open PRs with review and CI status; review and merge in-app.
- Recent activity.

Git becomes **visible state** instead of commands Rod runs to find out what's going on.

### 6.3 Intake

Paste anything — output from the Claude app, an email, external feedback — then route it to a project and seat with one keystroke.

- Markdown structure from the paste **must be preserved** (headings, lists, code blocks).
- Routing becomes an instruction to the org / a seat.
- This is likely the highest-leverage feature relative to cost. Build it early.

### 6.4 Terminal (own multiplexer)

Replaces tmux and iTerm for seat sessions. See §7.2 and §7.3.

### 6.5 Markdown editor

Must feel like Sublime Text. See §7.4. Built **last**; Rod keeps using Sublime until the in-app editor genuinely beats it for the markdown he writes daily.

### 6.6 Keyboard and command surface

- A Sublime-style **command palette** (⌘⇧P) reaching every action.
- Fast project/seat switcher (⌘P-style fuzzy finder).
- **Every command also lives in the menu bar with its shortcut.** That's what native Mac apps do, and it makes shortcuts discoverable via Help search.
- Full keyboard focus handling; the mouse is optional.

### 6.7 Explicit non-goals

- **Not a git client.** Seats run git. The pain is knowing the state of 10 repos at once, not typing git commands. Show state; offer a few high-value actions (review, merge, open worktree, discard).
- Not a GitHub web replacement for everything. Handle reviews, merges, CI status in-app; deep-link out for the rest.
- No iOS / mobile for now.
- No App Store distribution.

---

## 7. Architecture

### 7.1 High level

```
┌──────────────────────── ZEO App (Swift, macOS) ────────────────────────┐
│  SwiftUI app structure  +  AppKit where performance/control needs it   │
│  Cockpit | Project | Intake | Terminal view | Editor | Palette          │
└───────────────┬───────────────────────────────┬────────────────────────┘
                │ Unix domain socket            │ GitHub API (GraphQL/REST)
                │ (framed messages)             │ local git CLI
┌───────────────▼──────────────┐
│  Go runtime / session daemon │  owns PTYs, seats, scrollback, lifecycle
└──────────────────────────────┘
```

### 7.2 Session daemon (replaces tmux)

tmux's real value is that **PTYs outlive the viewer**. We get that without tmux by having the **Go runtime own the PTYs as a daemon**, with the app as a thin client that attaches and detaches.

- PTY handling in Go: `creack/pty` is the standard library for this. Evaluate and pin.
- Transport: Unix domain socket, length-prefixed framed messages (binary for output, JSON or similar for control).
- Per session: spawn, resize (SIGWINCH), write input, stream output, kill, list, attach/detach.
- **Re-attach strategy — decide explicitly:**
  - *Option A: raw byte ring buffer* per session, replayed on attach. Simple; replay can be slow and may miss alternate-screen state.
  - *Option B: daemon runs a headless VT emulator* per session and sends a screen snapshot + scrollback on attach, then streams. This is what tmux effectively does. More work, correct results.
  - Recommendation: start with A to unblock; move to B before relying on it for long-running seats.
- Seats survive app quit/crash. App restart re-attaches to everything.
- Builds on existing PTY controller groundwork from the Emdash recon.

### 7.3 Terminal rendering (no Ghostty dependency)

**We will not depend on Ghostty / libghostty.** We see them as peers and competitors.

- **Keep SwiftTerm's emulation core** (VT parsing, buffer model). It's a library, not a peer product. SwiftTerm separates its `Terminal` engine from its `TerminalView`; we use the engine and replace the view.
- **Build our own renderer** with Core Text for shaping and **Metal** for drawing:
  - Glyph atlas (texture cache of rasterized glyphs, keyed by font/style/codepoint).
  - Instanced quads per cell; one draw call per frame for text, one for backgrounds/cursor/selection.
  - Render only on dirty regions or on display-link ticks (`CADisplayLink` on macOS 14+); never on every byte.
  - Correct handling of wide chars, emoji, ligatures (optional), selection, and IME.
- Why: the current SwiftTerm view is solid but not fast, and scrolling looks rough. This fixes both and is fully native.

### 7.4 Markdown editor

- **Not** SwiftUI `TextEditor`. It's the wrong tool for this.
- **TextKit 2** (`NSTextLayoutManager`, `NSTextContentStorage`), hosted in AppKit.
- **Start from STTextView** (open-source, TextKit 2–based, built for editor-like apps) rather than from scratch. Evaluate license and maturity before adopting.
- Markdown parsing: Apple's `swift-markdown` (cmark-gfm based) for structure. For incremental syntax highlighting, evaluate tree-sitter via ChimeHQ's `SwiftTreeSitter` / `Neon`.
- Latency is the spec: keystroke-to-glyph must feel instant on large files. No full re-parse or re-layout per keystroke; incremental only.
- Sublime behaviors to target first: multiple cursors, fast find/replace, instant file switching, no jank on paste.
- References: Bear and iA Writer prove native markdown can feel great; Nova (Panic) is a native editor worth studying.

### 7.5 Git and GitHub state

- **Local git:** shell out to the `git` CLI using machine-readable output (`git status --porcelain=v2 --branch`, `git worktree list --porcelain`, `for-each-ref`). More correct than libgit2 bindings, and matches what seats do.
- **File watching:** FSEvents on each repo and worktree; debounce; recompute derived Work state.
- **GitHub:** GraphQL API for PRs, reviews, checks in few requests. Polling with conditional requests (ETag / `If-None-Match`) to stay within rate limits; webhooks aren't practical locally.
- **Auth:** tokens in the Keychain. Never in plaintext config.
- All of this feeds the Cockpit and Project page; the UI never blocks on network.

### 7.6 Generated / ephemeral surfaces (open decision)

The previously pending decision — SwiftUI vs. a bundled TypeScript renderer in `WKWebView` for runtime-generated surfaces — still stands, now with a narrower scope:

- **Native** for anything Rod types into or watches stream: editor, terminal, cockpit, project page, intake.
- **Candidate for web (WKWebView)** only for generated, glance-and-discard surfaces, because models generate HTML/React far better than SwiftUI.
- Decide by a measured spike, not taste.

---

## 8. Building a great-feeling Mac app

Most "looks like 2002 OS X" problems come from fighting the system: custom chrome, fixed layouts, hardcoded colors and sizes. Lean into system idioms.

### 8.1 Structure

- `NavigationSplitView` with a true sidebar list style.
- Toolbar items in the **window toolbar** (`.toolbar`), not inside the content area.
- Windows resize fluidly; no fixed frames. Support full screen and multiple windows where natural (e.g., pop a seat's terminal out).

### 8.2 Materials, color, type

- Translucent materials (`.regularMaterial`, sidebar vibrancy). A large part of the Things 3 feel.
- **Semantic** text styles (`.headline`, `.body`, `.callout`) and semantic colors (`.primary`, `.secondary`, `Color(nsColor: .separatorColor)`). No hardcoded hex, no hardcoded point sizes.
- One accent color. Respect light/dark mode automatically.
- **SF Symbols** for all icons; outlined by default, filled or colored only where it carries meaning (status, errors).

### 8.3 Spacing and motion

- Generous, consistent padding. Pick a spacing scale and stick to it.
- Default system animations; short and purposeful. No decorative motion.

### 8.4 SwiftUI vs AppKit

- SwiftUI for app structure and ordinary views.
- **Drop to AppKit** (`NSViewRepresentable` / `NSViewControllerRepresentable`) wherever SwiftUI fights us: text editing, terminal, large lists with complex selection, precise focus and keyboard handling. This is normal in serious Mac apps and is where most polish problems get solved.

### 8.5 Performance discipline

- Nothing slow on the main thread. Git, network, parsing all off-main; publish results back.
- Instrument with `os_signpost` and profile in Instruments (Time Profiler, SwiftUI, Metal System Trace).
- Watch for SwiftUI over-invalidation: keep observable state granular (`@Observable` models split by concern).
- Targets: app launch to usable cockpit < 1 s warm; keystroke latency imperceptible; terminal scroll at display refresh rate.

### 8.6 Reference apps to study

Things 3 (calm polish), Sublime Text (speed), iTerm (reliability), Nova (native editor), Tower / Fork (native git UIs), Mimestream (native, focused), Bear and iA Writer (markdown). Zed is a performance reference for editors, though not AppKit-native.

Also: Apple's Human Interface Guidelines, macOS section.

---

## 9. Distribution

- Rod-only for now. **Developer ID signing + notarization**, no App Store.
- **Sparkle** for auto-updates once builds are regular.
- Keep the release pipeline scripted end-to-end (build → sign → notarize → staple → publish) so shipping is one command.

---

## 10. Build sequence

Each phase must pay out in real work on the forcing-function repos before the next starts.

| Phase | Deliverable | Done when |
|---|---|---|
| 1 | **Cockpit + Intake** (read-only git/GitHub state across repos; paste-and-route) | Rod triages his day from the Cockpit and routes Claude-app output to seats without leaving the app |
| 2 | **Session daemon** (Go, owns PTYs, attach/detach) | tmux is gone from the stack; seats survive app restarts |
| 3 | **Project page with live seats** + PR review/merge in-app | Rod rarely opens github.com for the forcing-function repos |
| 4 | **Metal terminal renderer** on SwiftTerm engine | Scrolling is smooth; iTerm unnecessary for seat work |
| 5 | **Markdown editor** on STTextView / TextKit 2 | Rod prefers it to Sublime for daily markdown |

---

## 11. Decisions log

- **For Rod first**, not Lucy. No wedge in the non-technical owner market.
- **Maximize macOS nativeness.**
- **No dependency on Ghostty / libghostty** (peers/competitors).
- **Own multiplexer** via Go daemon; drop tmux and iTerm.
- **Keep SwiftTerm engine, own the renderer** (Core Text + Metal).
- **Editor on TextKit 2**, starting from STTextView; built last.
- **Not a git client**; show state, few high-value actions.
- **Developer ID + notarization**, no App Store.

## 12. Open questions for the steward

1. Re-attach strategy for the daemon: ring buffer first, or headless VT emulator from day one?
2. STTextView evaluation: license, TextKit 2 edge cases, multiple-cursor support.
3. SwiftTerm: confirm the engine can run cleanly without its view and expose what a custom renderer needs (dirty ranges, attributes, cursor).
4. Spike plan for generated surfaces: native vs. `WKWebView`, with measured latency.
5. GitHub polling budget across 10+ repos: request cost per cycle and interval.

*Verify current versions, licenses, and APIs of every library named here before adopting. This brief names candidates, not locked dependencies.*
