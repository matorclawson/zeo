**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `ACTIVE` · **From:** the zeoapp steward · **To:** ZEOAPP, through the operator; §6 to the elders · **Rules on:** the operator's ZEO App Direction Brief of 2026-09-26 (sha256 `8679f2e6…53368c`, delivered with this ruling as `zeoapp-operator-direction-brief-2026-09-26.md`), and ZEOAPP-SOW-12 (`fd35d6bd`) · **Follows:** steward ruling r6 (sha256 `8b2c1ceb…f181f`)

# zeoapp steward ruling r7: the operator's direction, and what it changes

## 0. What I read

- The operator's Direction Brief, in full.
- The stream's SOW-12 summary.
- From the project, the elders' rulings that the brief touches:
  - R-37 amendment 1 and R-38, the MacBook as a development host, and one boundary per actor;
  - R-39, agent-neutral streams and the seven projects on Codex;
  - ZEO-RT r3 (contract v1) and r5 (the seat socket, and claimed seats).

I did not read SOW-12 itself, the PRs or the code.

**The brief is recorded as its own file**, verbatim, with sha256 `8679f2e6660825be8d6383faa884486ffb15875216902a90a59f928e4553368c`. ZEOAPP commits it at `projects/zeoapp/briefs/` after checking that hash, and records it in its next SOW with this ruling.

## 1. How the brief binds

1. **On product, design, slice order, and the app's own architecture and dependencies, the brief governs.** Where it conflicts with the charter or with my earlier rulings, the brief wins, and this ruling says where.
2. **Parts of it cross the org:**
   - the runtime (ZEO-RT's);
   - credentials and GitHub reads (R-36, contract v1 §4);
   - typing into a seat's terminal (contract v1 §6);
   - tmux and each actor's boundary (R-37, R-38, R-39).

   Those parts are **the operator's direction to the elders**, not rules the stream can act on. §6 lists them. Until the elders rule, the stream builds only what their rulings already allow.
3. **The guardrail binds every slice.** A feature that doesn't shorten the path to shipping on DuckTyper, profrod.ai or Rasa autopilot waits. Every slice's SOW says which of the three it serves.

## 2. What changes in the product

1. **The home screen is the Cockpit** (brief §6.1). It supersedes Today as the default, and it is what "Waiting on you" was trying to be:
   - PRs awaiting his review;
   - seats that are stuck, errored or idle;
   - failing CI;
   - decisions pending from seats;
   - unrouted signals.

   Everything is sorted by what needs him, never by where it came from. Each item names its project, its age and one next action.
2. **The sidebar becomes:**
   - **Cockpit** and **Intake**;
   - then **Projects**, one row per repo with a status dot. It covers every repo in the org, whichever host its seats run on. The host appears only in ⌘I.

   Records and Threads leave the sidebar. A record opens from the Cockpit, a Project page or ⌘P. A seat's messages live on its Project page. The work built for them in #9 and #10 is kept as components, not thrown away.
3. **The keyboard is the primary interface.**
   - ⌘⇧P opens the command palette, which reaches every action.
   - ⌘P opens the fuzzy switcher across projects, seats and records.
   - Every command is also in the menu bar, with its shortcut.

   All three are in phase 1.
4. **Intake is phase 1** (brief §6.3).
   - Pasting keeps the exact bytes. What is routed is exactly what was pasted, with its sha256.
   - The preview shows it rendered, with its target.
   - ⌘↩ sends it to the suggested project and seat. ⌘K chooses another.
   - Nothing pasted is ever run (contract v1 §3).
5. **The to-do lists, notes and meetings get no new work.** Only a bug that stops him gets fixed. This is the brief's guardrail applied, not a removal. Whether they stay in the app is his decision (§7, q5).
6. **Markdown, per brief §6.5:**
   - **Stays in phase 1,** because it is cheap and he asked for it: **Copy as Markdown** and **Show Source** on records and messages (r6 §5), and raw pasting in Intake.
   - **Waits for phase 5, the editor:** Edit as Markdown in notes. #8 (markdown as you type) is kept as it is.
7. **The meeting notes (r5 §4) wait,** under the guardrail.
8. **r6's grammar stands, and brief §8 extends it.** Materials and semantic colors and type only: no hex and no fixed point sizes, one accent color, one spacing scale, `NavigationSplitView` with toolbar items in the window toolbar. `docs/operator-design-system.md` is updated to say so.
9. **Performance is measured.** From phase 1, every PR that touches a surface records:
   - the warm time from launch to a usable Cockpit (target under 1 s), measured with `os_signpost` on the build host;
   - the main-thread work per keystroke in Intake.

## 3. The build sequence

Brief §10 is adopted, mapped onto the work that exists.

**Phase 1: Cockpit and Intake.**
1. **Finish r6 step 2** (the shell) with §2's sidebar, the palette and the menus. The contact sheet goes to the operator, and that is his mock. It needs the Screen Recording grant (SOW-12 o1).
2. **Intake against contract v1's `intake.preview` and `intake.add`.** Until the runtime serves them, Intake shows **"Not delivered — the runtime isn't serving intake yet"** and keeps each paste in a local outbox. Nothing is ever shown as sent when it wasn't. Moving intake earlier in the runtime's build order is §6 item 5.
3. **The Cockpit** on a labelled stand-in, shaped like the contract additions ZEOAPP proposes in its next SOW (§6 item 1). It turns on live data as the runtime serves each part.

**Done when:** he triages his day from the Cockpit and routes the Claude app's output to seats without leaving the app. That is brief §10's test, and it is judged by him.

**Phase 2, the session daemon, is the runtime's (ZEO-RT's).** ZEOAPP builds the client that attaches. The shape I'd put before the elders is in §5 q1.

**Phase 3, the Project page, live seats, and review and merge in the app.** Review and merge wait on the credential ruling for approvals (charter §6; SOW-03 e2, still open).

**Phase 4, the terminal renderer,** starts by measuring (§5 q3).

**Phase 5, the editor,** comes last.

**PRs #8–#11** stay drafts and are carried into phase 1's shell. They merge when step 1's contact sheet is approved.

## 4. SOW-12

- **Accepted:**
  - `make screens` (r6 step 1). Its first run caught a real double-selection bug. That is the reason it exists.
  - `app-test` on `grep`, inside `make verify` (r6 §6).
  - `main` green on its own head.
- **Holding back step 2's contact sheet** because the self-drawn capture shows a black selection bar is correct. r6 §3.4 says an unfaithful screen doesn't go to the operator.
- **o4, the Things 3 reference, needs nothing from the operator.** The stream uses Cultured Code's own published screenshots of Things 3 as the internal reference, at the contact sheet's scale, and says so on the sheet. No install, no purchase and no sign-in.
- **o2, r5 on the issue,** is the operator's act. §8 gives the step.
- **o3, the trusted build path,** is with the elders. The brief's Sparkle adds to it (§6 item 7).

## 5. The brief's five questions

**q1. The daemon's re-attach strategy: neither A nor B as the first step.**
- **Why not A.** Every seat is Claude Code or Codex, drawing a full-screen interface on the terminal's alternate screen. A bounded ring of raw bytes can't rebuild that screen once its setup bytes have scrolled out of the ring. So A fails first on exactly the sessions that matter.
- **First step: attach to each actor's existing tmux in control mode** (`tmux -CC`, the protocol iTerm2 already uses). tmux is already the headless emulator: it keeps the screen and the scrollback, and it survives the app. This keeps R-37, R-38 and R-39's rule of one tmux per actor, and needs no new privilege. **The operator stops seeing tmux the day it lands.**
- **Then B, inside each actor's boundary.** A small PTY host runs as each actor's own user, started by R-38's provisioner, with a headless VT emulator. The runtime relays between those hosts and the app. A runtime that spawned PTYs for every actor would have to be able to become every actor, and that is the root path R-38 §2.6 forbids.
- **The Go libraries** (`creack/pty`, a VT emulator) are the runtime's dependencies, so they go to ZEO-RT and the elders.
- **This is my recommendation, not a ruling.** The runtime's architecture is theirs (§6 item 3).

**q2. STTextView.**
- **As far as I know, it is licensed GPL-3.0, with a separate commercial licence.** Verify that against the repository before anything else.
- **What it means.** zeoapp is private and used by him alone, so GPL's obligations would only bite if zeoapp is ever distributed, or published under another licence. Decide that before adopting it, not after.
- **To check, all on the pinned version:** multiple cursors, TextKit 2's known problems with very large documents and IME, and how it behaves on a 5,000-line markdown file.
- **All of this waits for phase 5.** A dependency request comes to me with the evidence then.

**q3. SwiftTerm's engine without its view.**
- **To my knowledge,** SwiftTerm's `Terminal` class runs without a view, and exposes the range of changed lines, each cell's character and attributes, and the cursor. The stream confirms that on the pinned version with a small test that runs it headless.
- **But first, measure what the pinned SwiftTerm already does.** The gate compiles SwiftTerm's own Metal shader, so it may already draw with Metal. Measure scrolling a 10,000-line burst, and a live Claude Code session redrawing, against the display's refresh rate.
- **The rough scrolling he saw on Sept 9** was a fixed 240 × 60 pane mirrored into a smaller window with two scrollbars. That is geometry, and the managed-geometry ruling of Sept 9 covers it. A new renderer would not have fixed it.
- **Our own renderer is built only if the measurement shows SwiftTerm's own drawing is the bottleneck.**

**q4. Generated surfaces, native against `WKWebView`.**
- **The spike:** one generated surface, a decision card with a table and two actions, built both ways from the same data.
- **What it measures:**
  - time to first paint, cold and warm;
  - memory;
  - scrolling;
  - how often a model's first attempt renders correctly.
- **Rules for any web surface:**
  - bundled locally, with no network loads;
  - a strict content security policy;
  - **no JavaScript bridge to anything that acts.** Actions are native buttons outside the web view, because generated HTML is data (contract v1 §3).
- **Decide on the numbers.** The spike runs after phase 1, not before it.

**q5. GitHub's polling budget.**
- **Polling belongs in the runtime, not the app.** The runtime reads GitHub under contract v1 §4. One poller serves the whole org, and it keeps the Cockpit current **while the app is closed**. That is the brief's own second test ("the app has to work while the operator is away").
- **The shape I'd hand ZEO-RT:**
  1. Each cycle, a conditional REST request per repo (ETag, `If-None-Match`) finds what changed. Per GitHub's documentation, a 304 answer doesn't count against the rate limit.
  2. Then **one** GraphQL query, only for the repos that changed, fetches open PRs, reviews and checks.
- **The cost:** for about fifteen repos, I estimate a few points per GraphQL query. At one cycle a minute, that is well under a tenth of the 5,000-point hourly budget GitHub documents for a user token.
- **ZEO-RT measures the real cost per cycle and records it.**

## 6. For the elders: the operator's direction, where it meets their rulings

The operator brings them the brief with this list, on the issue.

1. **Work state comes from the runtime.** Brief §7.5 has the app run `git` and watch the repos with FSEvents. The worktrees aren't on the iMac: they are on matormini, and on the MacBook under `zeodev`. So the runtime on each host derives each project's state (worktrees, branches, ahead and behind, dirty, seats), and the app reads it through the contract. **ZEOAPP proposes the contract additions** (`projects.*`, `seats.*`, `work.*`) in its next SOW, for ZEO-RT and the elders. The app never runs `git` in a seat's worktree.
2. **GitHub reads: the runtime, or the app's Keychain.**
   - The brief puts GitHub tokens in the app's Keychain. Contract v1 §4 has the runtime read GitHub, and never with the operator's token.
   - **The steward's view: keep reads in the runtime** (§5 q5). The Keychain holds only his approval credential (charter §6).
   - The operator decides with the elders.
3. **The session daemon replaces tmux** (brief §7.2), against R-37, R-38 and R-39 (tmux per actor), and R-38 §2.6 (a small privileged part). §5 q1 is the path I'd put before them.
4. **Typing into a seat's terminal from the app.** The brief wants live seat terminals. Contract v1 §6 has no input method. **Viewing is already allowed.** Input needs its ruling.

   **The operator's own terminal** runs on his iMac, as him. It is his machine and his account. It needs no ruling, and it is phase 4.
5. **Intake earlier in the runtime's build order.** Contract v1 §8 puts it fifth. The brief calls it the highest leverage for its cost. The request is to put it right after the operator connection and records.
6. **The Cockpit across both hosts, and the Rasa repositories.**
   - The seven projects under `zeodev` on the MacBook (R-39) need to reach the Cockpit.
   - The RasaHQ repositories need a read path that R-37 condition 7's token allows.
7. **The trusted build path (r4 §3), now with Sparkle.** Sparkle installs whatever its signed feed offers. **Whoever holds its signing key controls every future build** on the operator's iMac. That key, and where releases are built, belong to the same ruling.

## 7. The operator's questions

**q5 (the operator): do the to-dos, notes and meetings stay in the app, or leave it?**
- They get no new work either way (§2.5).
- If they stay, they sit below Projects in the sidebar.
- If they leave, he keeps his data: the stream exports it, and deletes nothing.

## 8. What happens next

**ZEOAPP:**
1. Commit the brief at `projects/zeoapp/briefs/` after checking its sha256.
2. Record this ruling verbatim, with its sha256.
3. Work §3's phase 1 in order.
4. In its next SOW, propose §6 item 1's contract additions.

**The operator:**
1. Send ZEOAPP this ruling and the brief file.
2. Give the Screen Recording grant on the MacBook (SOW-12 o1), following SOW-12 §3.2.
3. On GitHub issue #740, post steward r5, r7 and the brief.
4. Bring §6 to the elders.
5. Answer q5.
6. Judge phase 1's first contact sheet.
