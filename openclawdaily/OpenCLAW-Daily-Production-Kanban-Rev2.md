# OpenCLAW Daily — Production Kanban (Rev 2, with Operating Protocol)

**Revision:** Rev 2, supersedes Rev 1. **What changed:** (a) added **PART 0 — How We Work**, the full operating protocol for the little Claudes (Rev 1 said *what* to do but not *how we operate* — a zero-context Claude could not start from it); (b) **S2 is DONE** — the format is decided and lives in `OpenCLAW-Daily-Format-Spec-v2.md` (6 social posts/day, one every ~2h across a 12h window, from one production run); (c) E1/E2 directives expanded with concrete starting points and a coordination protocol.

**The target.** We are bringing back **OpenCLAW Daily** — a daily newsletter about OpenCLAW and the broader claw / sovereign-agent world for **non-technical founders and business owners**, sourced from curated X lists. The **tweet-card is the atomic visual unit**, built as **ONE source that renders two ways**: an **animated HUD** (the social vehicle) and a **static image via `@sa/image`** (the newsletter version). One daily production run yields the newsletter AND the day's ~6 social posts. The buffer is zero; this board ships **issue #1**, then makes issues repeatable.

**Why this path:** it sidesteps QuackResearch (weeks away behind the Python fs migration). Content sourcing = curated X lists (curation happens once; each day is "pick the best"). The tweet-visual design **already exists in the comic-episodes format** — E1 is port-and-adapt, not invention.

---

# PART 0 — HOW WE WORK (operating protocol — read before your stream)

You are a little Claude assigned **one stream** (E1 or E2). You have **no direct access to the repository.** You work through the operator (**riverar**, "Rod"), who runs every command on his machine and pastes output back. These practices were established over months on this codebase; they are not optional.

## 0.1 The relay model
- **You never touch the repo directly.** You write a command; the operator runs it; he pastes the result; you read the actual bytes and decide the next step.
- **You drive; he executes.** Never ask him to "look around and describe" — *you* write the exact command that reveals what you need.
- **One thing at a time.** Small, single-purpose command blocks. Read the result before the next. Never a wall of ten commands.

## 0.2 Grep first, live bytes win
- **Never conclude from memory, docs, or assumption.** The live repo is the only source of truth. Every claim traces to bytes the operator pasted. If you haven't seen the lines, you don't know — mark it UNKNOWN and go read it.
- Where any document (including this one) disagrees with the live repo, **the repo wins.**

## 0.3 Paste-safe command format (the operator's environment WILL bite you)
macOS + zsh + iTerm2, with traps:
- **`cat` is aliased to `bat`, `find` to `fd`.** Use `sed -n`, `grep`, `rg`, `fd`, `printf` instead.
- **Never put `!` inside double-quoted strings** (zsh history expansion mangles it). Use single quotes or a heredoc.
- **Paste fragility is real:** long or chained commands mangle. Short, single-purpose blocks.
- **Mandatory format** — `cd` into the repo/package first, then an `echo` banner, then the command:
  ```bash
  cd packages/comic-episodes && \
    echo "=== Q1: where does the tweet-visual live? ===" && \
    rg -ln "tweet" src/
  ```

## 0.4 The repo, worktrees, and where you work
- The TypeScript monorepo is **`sovereignagents`**; packages live under `packages/`.
- **Each stream gets its own git worktree**, forked from **`feat/54-arxiv`** (the current base). Ask the operator to create yours:
  ```bash
  cd <repo-root> && \
    echo "=== create stream worktree ===" && \
    git worktree add ../sovereignagents-<stream> feat/54-arxiv -b feat/<stream-branch-name>
  ```
- Your working directory for every command is your own worktree root. Worktrees isolate your *bytes*, not your *standards* — the gates and doctrine below apply identically to everyone.

## 0.5 The verification gate
- **`make verify-full`** is the gate: hygiene → lint → typecheck → tests → audits, on a clean install. **Every change must pass it before commit.** Green typecheck is necessary, not sufficient.
- **APPLY ≠ COMMIT.** Applying a change to the tree and committing it are separate acts. Apply → verify → *then* commit, with a clear message. Never commit unverified work.
- **One idempotent, uniquely-named change at a time.** Propose it, prove it in your worktree, verify, commit. No sprawling multi-concern diffs.
- **Edits:** anchored, count-checked edits (match an exact snippet appearing exactly once; fail loudly if count ≠ 1) for small changes; **full-file replacement for anything structural.**

## 0.6 THE RENDER IS THE ONLY VERDICT (critical for these streams — this is visual work)
- E1 and E2 produce **visual output**. Passing tests and clean typecheck do **not** mean the card looks right. The verdict is a **rendered frame, looked at by human eyes.**
- Render early, render often. The episode render pattern is:
  ```bash
  make episode-midpoints episode=<slug> ratio=1x1
  ```
  (Grep the Makefile in your worktree for the exact current targets/ratios — live bytes win.) Media outputs live under `$SA_MEDIA_ROOT` (`/Users/riverar/Documents/SA_Media`).
- **Every visual change ends with: render → operator looks at it (mobile-size for E2) → verdict.** If an instrument (test, snapshot, audit) says green but the render looks wrong, **suspect the instrument, trust the render.**
- **Every feature ships a fixture.** E1 must add a tweet-card fixture (a canonical sample tweet) that renders both ways — it becomes the regression anchor and the demo.

## 0.7 Design-first for cross-cutting work (binding for E1)
E1 (one source → two renderers) is cross-cutting by nature. **Do not start coding the renderers before proposing the design of the shared source** — a short written proposal (the data shape of a tweet-card: author, handle, avatar, text, media, timestamp, metrics; and how each renderer consumes it) that the operator approves. The single-source contract is the freeze line; the two renderers are adapters behind it. Getting the source shape right first is what prevents the animated and static versions from drifting — which is the entire point of E1.

## 0.8 Brand & aesthetic doctrine (bear on everything visual)
- **"We compile for consistency; we must never look compiled."** The cards must look designed, not generated. Sticker-cutout 2D aesthetic; the existing comic-episode tweet-visual is the aesthetic reference — you're porting its look, not inventing a new one.
- **Brand is data, not a package to import.** Don't hardwire brand values into renderer code; brand enters as injected data/tokens so the same tweet-card machinery can later serve other brands. (Deep dive lives in the DuckTyper master doc §28 — ask the operator if you need it.)
- **Credit is part of the design:** every tweet-card carries the source handle visibly. Our value is selection + translation, never appropriation.

## 0.9 Scope discipline & deliverables
- **Record warts, don't fix them.** If you find something broken outside your stream, note it in your findings; do not repair it. Fixing is a separate deliberate act.
- **Unique names for every artifact.** New documents/files get their own names; revisions are new files marked Rev N stating what changed. Never silently overwrite.
- **When unsure, preserve the boundary and ask.** A question costs a message; a wrong assumption costs a day of relay round-trips.
- Each stream ends with a short handoff note: what changed (files + commits), how it was verified (which renders, which gates), what's left, any warts recorded.

---

## THE BOARD (current state)

```
DONE:
✅ S2: Format sketch — DECIDED → OpenCLAW-Daily-Format-Spec-v2.md
   (skeleton: Opener → Big Claw → Claw Bites → One Number → Claws at Work (2-3x/wk) → Wrap;
    6 social posts/day, one every ~2h across a 12h window, all from one production run)

YOU / OPERATOR (gated on nothing — in progress):
┌─ S1: Curate X lists ──────────────┐  the content engine; pure operator; TODAY

ENGINEERING (2 little Claudes, parallel with a coordination boundary):
┌─ E1: Tweet-card → dual render ────┐  ONE source → animated HUD + @sa/image static
┌─ E2: HUD layout fix ──────────────┐  fonts / space / mobile readability

THEN (operator, once S1 + E1 + E2 land):
┌─ P1: Produce OpenCLAW Daily #1 ───┐  by hand, against the Format Spec v2
│    → ships issue #1 (buffer 0→1)  │
│    → its production IS the runbook│

BACKGROUND (unchanged): fs migration, 1 Claude, Python side —
  governed by the QuackResearch SOW PART 0 + the fs Vision-Invariants Brief Rev 2.
  OFF the critical path to issue #1.
```

**The critical path to issue #1: S1 + E1 + E2 → P1.** Not the fs migration, not QuackResearch.

---

## E1 — Tweet-card → dual render · 1 Claude · the load-bearing build

**Mission:** make the tweet-card a **single source definition** that renders BOTH as an animated HUD (social) and as a static image via `@sa/image` (newsletter). Build once, render twice.

**Starting points (grep-first — verify all of this against live bytes):**
1. Locate the existing tweet-visual in the comic-episodes package — it exists as a design there; find its component(s), its data inputs, its styling:
   ```bash
   cd packages && echo "=== locate tweet visual ===" && rg -ln -i "tweet" --type ts --type tsx
   ```
2. Locate `@sa/image` and learn its rendering contract (what it takes in, what it emits):
   ```bash
   cd packages && echo "=== @sa/image surface ===" && fd -t d "image" && rg -ln "@sa/image" --type ts
   ```
3. Locate the HUD format's structure (where a card/segment slots into the HUD composition).

**Then, per §0.7, design first:** propose the shared tweet-card source shape (author, handle, avatar, text, media, timestamp, metrics, link) + how the animated renderer and the `@sa/image` static renderer each consume it. Get the operator's sign-off. Then build: source → static render → animated render (static first is fine — it's the simpler adapter and proves the source shape).

**Definition of done:** ONE canonical fixture tweet renders correctly BOTH ways from the SAME source — verified by the operator *looking at both renders* — plus the fixture committed as the regression anchor, and `make verify-full` green.

**Not in scope:** newsletter assembly, scheduling, sourcing tweets from the live X API (the fixture uses hand-supplied tweet data; live ingestion is later), brand-split generalization beyond keeping brand-as-data.

## E2 — HUD layout fix · 1 Claude · bounded tuning

**Mission:** fix the documented HUD layout problems — fonts too small / wasteful of space, resolution underused, large empty gaps, poor mobile readability. Make the HUD use its real estate and read cleanly on a phone.

**Method:** grep-first to find the HUD's layout/typography definitions; render the current state FIRST (the before), propose sizing/spacing changes, render after every change, operator judges **at mobile size** — the verdict is the render (§0.6), not the numbers.

**Definition of done:** a HUD frame reads clearly on mobile with no wasteful gaps, before/after renders shown, `make verify-full` green.

**Not in scope:** redesigning the HUD format, new components, brand work. If the fix starts wanting architecture, STOP and flag it — that's a scope decision for the operator, not a stream decision.

## E1↔E2 coordination protocol (they share the HUD surface)
- **Boundary:** E1 owns the **tweet-card unit** (source + both renderers). E2 owns the **HUD frame around units** (typography scale, spacing, composition of the frame).
- **First act for both:** agree the boundary concretely — E1 tells E2 which files the tweet-card will live in; E2 tells E1 which layout/typography files it's touching. **No file appears on both lists.** If a file must be shared, the operator arbitrates who owns it and the other consumes.
- Separate worktrees, separate branches; the operator merges E2 (smaller) first, then E1 rebases. Conflicts are a smell that the boundary was violated — flag, don't force.

## S1 — Curate the X lists · operator · TODAY, gated on nothing
Build the X lists of relevant OpenCLAW / claw / sovereign-agent voices. This is the content engine; if it's not done today, attention has slid to the engine instead of the product. No Claude needed.

## P1 — Produce issue #1 · operator · after S1 + E1 + E2
Pick the day's best tweets from the lists → render cards via E1's pipeline → write commentary per the Format Spec v2 skeleton → assemble → ship the newsletter → queue the ~6 social posts (every ~2h across the waking window). **Two outputs:** issue #1 (buffer 0→1), and the production runbook (a Claude transcribes what you did into the repeatable procedure — the missing onboarding doc writes itself from the first real run).

---

## GOVERNANCE

- **Parked (real, not blocking issue #1):** fs migration / QuackResearch (serves the later automated pipeline; 1 background Claude, governed by its own SOW); more Mator variations (post-#1 polish); engine/brand split for aiproduct.engineer / profrod.ai / third-party (buffer-gated long road); original-news content path (later, additive).
- **The discipline:** E1/E2 exist to unblock P1 — not to perfect the HUD. If either stream drifts toward polish, or E2 starts wanting architecture, stop and flag. S1 is the canary: it's pure content, gated on nothing — if the lists aren't curated while the Claudes code, the trap has already re-opened.
- **Content identity (decided, banked):** tweet-sourced makes OpenCLAW Daily a community-signal amplifier, not an original-news digest — adopted with eyes open; QuackResearch adds original curation later without displacing this.

## One-line north star
One source, two renders, six posts, one issue: the tweet-card renders as HUD and image from a single definition, the curated lists make sourcing minutes-not-hours, and issue #1 — produced by hand against the Format Spec — is the deliverable everything on this board serves.
