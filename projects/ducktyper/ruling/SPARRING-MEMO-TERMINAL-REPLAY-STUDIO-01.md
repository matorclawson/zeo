---
genre: sparring-memo
from: sparring
to: [ducktyper-master, operator]
authority: sparring
scope: project:ducktyper
created: 2026-08-01
updated: 2026-08-01
status: ACTIVE
answers: "operator direction 2026-08-01: the terminal replay studio - Screen-Studio-style directed terminal videos from recorded sessions, replay-only"
cites: ["SPARRING-DIRECTIVE-THE-MULTI-TARGET-DERIVATION-CONTRACT", "SPARRING-MEMO-DERIVATION-CONTRACT-BUILD-PREP-01", "SPARRING-MEMO-COMPILED-MEDIA-PROGRAM-02 (the own-the-modality thesis)", "SPARRING-ANSWER-PROFRODAI-TYPEFACE-RELAY-2026-07-31 (the font-load barrier)", "DT master Rev 36 s27 (motion grammar, taste-as-parameters)"]
landing_commit: self
---
# SPARRING MEMO — THE TERMINAL REPLAY STUDIO (charter preparation)

**The concept in one sentence:** a recorded terminal session becomes a
directed video — auto-zoom on typing, pull-back on output, keystroke
overlays, brand chrome — by compiling the session's DATA STREAM into a
terminal-IR and rendering it as a pure function, which is possible precisely
because a terminal, unlike a screen, is not pixels: it is a fully
describable event stream, so the camera never guesses where the action is.
It KNOWS.

## 0 — THE REPLAY-ONLY LAW (the operator's instinct, stated as design law)

**The render path executes NOTHING. Ever.** No PTY, no shell, no system
access anywhere in compile or render — the demo already happened; what the
pipeline holds is its frozen record. Consequences, each load-bearing:
determinism by construction (same cast → same frames, byte-identity
certification inherited for free); safety (a cast is parsed, never
executed); un-flakeability (a demo cannot fail during rendering, because
rendering is not running it); and CI-friendliness (no interactive anything).
Any future request to "just run it live in the renderer" is a defect against
this memo.

## 1 — THE CAPTURE: OFF THE SHELF, AND THE CAST IS AN ATOM

**asciinema cast v2 is the export format** — newline-delimited JSON: a
header (terminal dimensions, env) plus timestamped events
`[t, "o", bytes]` for output and `[t, "i", bytes]` for input (keystrokes,
via `--stdin`). Recording a real Claude Code session is
`asciinema rec demo.cast -c claude` — the PTY wrapper captures everything,
including the TUI's redraws and colors. Nothing to build on the capture
side. The `.cast` file is TEXT: committable, diffable, sha-pinned — a
first-class SOURCE ATOM under the derivation contract's s1 (`source:
path@commit`), which means multi-format fan-out applies from birth: the
9:16 short with tight zooms and the 16:9 walkthrough are ONE cast under two
format targets. (Draft-verify: v2 vs v3 resize-event handling; pin one at
the spike.)

## 2 — THE ARCHITECTURE: COMPILE-HEAVY, RENDERER-DUMB (the house shape)

**The emulator lives in the COMPILER, not the renderer.** At compile time,
the cast replays once through a headless VT parser (`xterm-headless` — parses
ANSI/VT streams into a screen buffer with no DOM), and the compiler emits a
**terminal-IR**: keyframed screen states with cell diffs, a cursor track,
typing bursts (from input events), output bursts, and command boundaries
(OSC 133 semantic markers where the shell emits them — prompt-start /
command-start / output-end — with heuristic prompt-detection as fallback).
The Remotion side then renders PURE DATA in four layers:

1. **The grid** — screen states as real text (crisp at ANY zoom depth, which
   pixels can never give), monospace vault face, cell-accurate colors from
   the cast mapped through brand tokens where themed.
2. **The chrome** — window frame, title bar, traffic lights: brand-tokened
   skin, descriptor-side data.
3. **The camera** — a transform wrapper (scale + translate, spring-settled
   per the motion grammar) driven by CAMERA BEATS the compiler derived. The
   camera is a new CONSUMER of the ruled motion doctrine, not a new motion
   system: taste-as-parameters (zoom depths, spring configs, follow
   dead-zone, dwell times) frozen in a definition, seeded variation within
   bounds if wanted.
4. **The overlays** — the keystroke display (derived from input events —
   this is "the key strokes" rendered Screen-Studio-style), command
   pills/callouts, and later captions/narration.

Because the emulator runs once at compile, there is no per-frame re-parse,
no O(n2) replay problem, and the terminal-IR is inspectable and diffable
like every other IR in the fleet.

## 3 — CAMERA DERIVATION (mechanical, because the data is total)

Beats derive from the stream, not from heuristics over pixels: typing burst
→ zoom toward the cursor region; large output flush → pull back to frame
it; command boundary → hold/settle (the natural cut point); cursor movement
beyond the dead-zone → follow-pan. The spinner/redraw trap (Claude Code is
a TUI; progress spinners rewrite cells constantly) is handled at compile:
the camera keys on INPUT bursts and COMMAND boundaries, never on raw output
cell-churn, with a cursor-stability window before any follow. Directed
overrides ride the same IR (a human or LLMaLS can pin a beat: "hold wide
here"), so auto-direction and authored direction are one timeline.

## 4 — RETIMING (the director feature hiding inside a hack's clothing)

Real sessions have dead air and 40-second installs. The compiler applies
declarative retime rules to the timeline: clamp inter-event gaps to a
max-pause, compress long silent output runs with a visible time-lapse
marker, optionally normalize typing rhythm. Rules are data in the IR
(auditable, per-episode overridable), and the provenance tuple records the
retime ruleset rev — the rendered timeline is reproducible from cast +
rules, keeping the certification story intact.

## 5 — EXISTS / NEW / SHELF

**Exists (composed, not built):** the Remotion pipeline and certification
regime; the motion grammar; brand tokens and chrome styling; the fonts
vault + manifest; the derivation contract (cast = new atom type — a
one-line s1 extension); the narration/voice pipeline for the horizon in s7.
**New (the actual build):** the cast→terminal-IR compiler (emulator run,
beat extraction, camera derivation, retiming) and the four render layers.
**Shelf:** asciinema (capture), xterm-headless (parsing).
**One hard dependency named now:** the MONOSPACE face must be in the vault
and manifest, and the font-load barrier (the typeface relay's confirmed
gap) matters DOUBLY here — a terminal render racing its mono face is
garbage in every cell, not a degraded title. The barrier charter precedes
or ships with this.

## 6 — THE SPIKE (falsifies the one real risk before any camera code exists)

The only genuinely uncertain seam is EMULATOR FIDELITY against a live TUI
(Claude Code's redraws, alt-screen usage, colors). The spike, days not
weeks: (1) record ONE real Claude Code session to a cast with `--stdin`;
(2) run xterm-headless over it in Node, dump the final screen state and ~5
intermediates; (3) FIDELITY GATE: the dumped final state matches what the
real terminal showed (operator eye against a screenshot taken at recording
time — capture it during step 1); (4) render 3 static frames in Remotion
from dumped states with the mono vault face — grid quality verdict; (5) a
10-second hand-authored camera timeline over one typing burst — feel
verdict, operator's eyes. Pass → everything downstream is composition of
certified machinery. Fail → the fidelity gap is named at file:line before a
charter exists, and the alternative parsers get one round.

## 7 — FENCES AND THE HORIZON

Fenced out of v1: live capture UI, any in-render execution (s0, law),
LLMaLS narration (the horizon: the session is TEXT, so the model can read
commands and outputs and generate narration moments synced to command
boundaries — the voiced, directed walkthrough no screen-recorder can make;
that is the own-the-modality thesis applied to the terminal, and it arrives
as its own charter AFTER the silent version renders), and any promise that
the existing static code component merges into this (plausible — a static
block is a degenerate one-state cast — but the stream decides at bytes,
not the memo). Sequencing: the ratchet prices it; the spike is the only
pre-charter act, and it is cheap by design.

*One line: a terminal session is the rare artifact that is simultaneously a
demo, a document, and a data stream — record it once, compile it like
everything else, and the camera work that makes Screen Studio impressive
becomes a mechanical derivation from events the pixels-people have to
guess at.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-01
