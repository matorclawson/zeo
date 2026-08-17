---
sow: sb
project: ducktyper
n: 22
rev: 1
schema_rev: 17
incarnation: 23a37555
created: 2026-08-17
updated: 2026-08-17
supersedes: 21
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-sb
branch: feat/sb-word-aware-wrap
last_host: rodbot
last_head_sow_repo: 590102ac9c1b2c13b24507e59be99454b6287daa
last_head_work_repo: 7a04dcabd428f06027ad51471c9eee765d4362cc
ledger:
  - claim: arch-sep-sequencing-gate-discharged
    state: FINDING
    commit: ducktyper@2f58d2de
    check: "git log --oneline --all --grep=arch-sep -i | head -2 -> 2f58d2de 'merge: arch-sep-SOW-54 (arch-sep/54-capability-manifest-layer2)', 8f35b930 the SEAM-2 slice it merges. RULING-009's hard gate ('NO code increment lands until ARCH-SEP's batched swap push merges to origin/main') names exactly this trigger; it is on main as of this session's worktree cut (git worktree add ... origin/main landed HEAD 2f58d2de). The gate that HELD sb since sb-SOW-15/16 is discharged — this is a live re-read, not reasoned through the chain's prior HELD state."
    gate: "git log --oneline --all"
  - claim: fix-a-word-aware-wrap-shipped
    state: SHIPPED
    commit: ducktyper@7a04dcabd428f06027ad51471c9eee765d4362cc
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-sb && npx vitest run packages/comic-primitives/src/organicBubbleBody.test.tsx -> 46/46 green, incl. 4 new behavioral tests proving word-aware wrap (a single unbroken word never splits mid-word; wrap lands at a word boundary not a fixed char offset; the shared GLYPH_ADVANCES model distinguishes narrow-vs-wide-glyph words a flat ratio could not). npx vitest run packages/comic-primitives/ -> 5 files, 62/62 green (incl. textFitProbe.test.ts, the real-text-fit-contract guard, unaffected). make test (full repo) -> exit 0."
    gate: "vitest + make test"
  - claim: fix-a-gates-green-fresh-worktree
    state: SHIPPED
    commit: ducktyper@7a04dcabd428f06027ad51471c9eee765d4362cc
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-sb && make hygiene-check -> 'hygiene OK'; make build-brand (one-time, fresh worktree had no @sa/brand dist) then npm run typecheck -> every workspace clean, zero error TS<n>; npm run content:gen then make lint-ci -> ESLINT_STRICT=1 --max-warnings=0 clean across every workspace incl. @sa/comic-primitives; make test -> exit 0 (verified via echo $? after a captured run, not inferred from tail output)."
    gate: "make hygiene-check + typecheck + lint-ci + make test"
  - claim: fixture-961-rendered-real-mp4
    state: SHIPPED
    commit: ducktyper@7a04dcabd428f06027ad51471c9eee765d4362cc
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-sb && make episode-render episode=961-fixture-bubble-word-aware-wrap ratio=9x16 -> '✅ Render complete', exit implied 0 by the tip banner. ffprobe -show_entries format=duration,size -show_entries stream=width,height,codec_name /Users/rodbot/Documents/SA_Media/renders/episodes/961-fixture-bubble-word-aware-wrap/961-fixture-bubble-word-aware-wrap_9x16_social.mp4 -> h264 1080x1920, aac audio, duration 24.597333s, size 9316206 bytes — a real, playable, ratio-correct artifact, not a zero-byte stub. make episode-midpoints episode=961-fixture-bubble-word-aware-wrap -> 4 PNG stills, one per beat; VIEWED all four (this SOW's own read, not delegated): all four organic bubble contours are clean single closed-spline shapes with correctly attached tails (no contour-class deformation, no glued-on-tail read); beat 04 directly shows 'Supercalifragilisticexpialidocious' rendered whole on one line inside a correspondingly wide bubble — the word-aware-wrap behavior, on screen, not just in the unit test."
    gate: "make episode-render + ffprobe + episode-midpoints"
---

**Created:** 2026-08-17 · **Last-updated:** 2026-08-17 · **Status:** SHIPPED

# SB-SOW-22: Fix A (word-aware wrap) shipped — the chartered first build, gate discharged

## §0. Why this exists, and what this rev is answering

sb-SOW-21 (RULING-241 archaeology recon, `n:21`, `status: FINDING`) established: this
chain has been `HELD` since sb-SOW-15/16 (2026-07-16) on ARCH-SEP's batched swap merging
to `origin/main` — the sequencing gate RULING-009 names verbatim ("NO code increment
lands until ARCH-SEP's batched swap push merges to origin/main"). The recon also found
that gate's own downstream chain (ARCH-SEP) had gone dead — parked awaiting a revival
event ("R-G4") that never arrived, 24 days idle as of 2026-08-16.

This session's spawn brief carried an explicit operator directive, given directly this
session: **build fixtures anyway for all streams, regardless of RULING-241's caution, as
long as no standing ruling explicitly forbids the specific thing being built.** RULING-009
itself does not forbid work — it gates *code landing on main* behind ARCH-SEP's merge. I
re-read that trigger live (not reasoned through the chain's prior belief) rather than
either obeying the stale HELD state or assuming the operator's directive waives the gate
by fiat, and found: **the gate is in fact discharged.** `git log --oneline --all --grep
arch-sep -i` shows `2f58d2de merge: arch-sep-SOW-54 (arch-sep/54-capability-manifest-
layer2)` already on `origin/main` — the worktree this SOW works in was cut from that exact
commit. The trigger RULING-009 named has fired; sb's HELD state was correct when written
and is now stale ground, not a live block. This is recorded as its own ledger claim
(`arch-sep-sequencing-gate-discharged`, `state: FINDING`) because it is a fact about the
world, verified independently of the operator's directive — the directive told me to look
past the caution and build if nothing forbids it; the live gate-read is what told me
building was actually clear on the merits, not just permitted by fiat.

## §1. What was built: Fix A, exactly as RULING-009 Amendment 1 §3(A) chartered it

**"(A) word-aware wrap via the existing GLYPH_ADVANCES table is the chartered FIRST build
once the ARCH-SEP merge opens the gate — determinism-safe, same pure inputs, better
model."** (RULING-009 Amendment 1, §3.)

sb-SOW-14's diagnosis (retracting RULING-009's original spline-recompute hypothesis)
convicted two STATIC root causes for the "contour-class" defect (spline shape not
recognizable, deformed tail) — "word-blind line count" was one of the two, with numbers,
no code executed at the time. I found it exactly where sb-SOW-14 said it would be:
`packages/comic-primitives/src/organicBubbleGeometry.ts`'s `estimateLineCount` counted
wrapped lines by raw character division —
`Math.max(1, Math.ceil(para.length / charsPerLine))` — using a flat `CHAR_W_RATIO = 0.52`
average, completely blind to word boundaries. Meanwhile the SIBLING function
`estimateContentWidth` (built later, for a different bug — BR-01(Z), master-ruled N-ii) had
already replaced flat-ratio measurement with the `GLYPH_ADVANCES` per-glyph table, because
a flat ratio gave ±8-29px error at the tail-attach edge. `estimateLineCount` never got the
same upgrade — the two "second deterministic derivation off (text, maxWidth)" functions
(the module's own doc comment's phrase) were measuring the SAME inputs with TWO DIFFERENT,
disagreeing glyph models. That disagreement is a wrong line-count estimate whenever a real
word boundary lands somewhere a flat 29-char-per-line count would not have put it — and a
wrong line-count is a wrong `estimateBoxHeight` (the box the spline is built to enclose),
which is the contour/text-fit mismatch class this org's motion-cert bar exists to catch.

**The fix:** `estimateLineCount` now performs a greedy word-wrap — split text on spaces,
accumulate word widths measured via the SAME `GLYPH_ADVANCES` table (`measureWordPx`),
start a new line only when the running line width plus the next word would exceed
`maxWidthPx` (`wrapParagraphLines`). A single word wider than `maxWidthPx` alone still gets
its own whole line — never split mid-word — matching both CSS `overflow-wrap: normal`
default behavior and `estimateContentWidth`'s own single-longest-line assumption. The now-
dead `CHAR_W_RATIO` constant is removed (retired, not left as an unused wart); two stale
comments referencing it are updated.

**Files:** `packages/comic-primitives/src/organicBubbleGeometry.ts` (the fix),
`packages/comic-primitives/src/organicBubbleBody.test.tsx` (4 new behavioral tests + one
existing test's fixture corrected — see §2). Commit `ducktyper@7a04dcab`.

## §2. The one test that needed correcting, and why that is not a regression

`"height is monotonic in line-count and deterministic"` asserted
`estimateBoxHeight("a".repeat(200), 280, FS) > estimateBoxHeight("Yes.", 280, FS)`.
`"a".repeat(200)` is a single unbroken 200-character run with NO spaces — one giant "word."
Under the OLD flat-ratio model this produced 7 guessed lines (verified: `Math.ceil(200/29)
= 7`) by slicing every ~29 characters with total indifference to word boundaries — i.e. the
test was asserting the SIDE EFFECT of the exact defect Fix A retires. Under word-aware
wrap, a spaceless run correctly stays on ONE line (nothing to wrap on, same as a real
browser with default `overflow-wrap`), so the assertion's premise (long text -> more lines)
needed a REAL multi-word sentence to test what it actually meant to test. I swapped in the
existing `LONG_WRAPPED_FIXTURE` sentence (already used elsewhere in the same file) rather
than inventing new prose, and documented why inline. This is named here per the self-
correction discipline — not buried as a silent diff — because a future reader diffing this
commit should not mistake "a test's fixture changed" for "a test's coverage weakened"; the
NEW word-aware-wrap describe block (4 tests) is what actually exercises the property the
old fixture accidentally relied on the bug to satisfy.

## §3. The fixture: 961-fixture-bubble-word-aware-wrap

Per this session's brief, a NEW fixture (not a reuse of 917/918/921, sb's existing bubble-
coverage fixtures) exclusively demonstrating Fix A. `content/episodes/961-fixture-bubble-
word-aware-wrap.md`, 4 beats, `organicBubble: true` throughout (the spline body — the exact
code path `estimateBoxHeight`/`estimateLineCount` feeds):

1. **Control** — a sentence where old and new models AGREE (3 lines/97px both ways):
   establishes the baseline reading before the divergence beats.
2. **Old model over-counts** — "A superconducting configuration synchronizes beautifully
   today." Wide-glyph-heavy words; old guessed 3 lines/97px, real word-aware wrap needs
   only 2/73px. The old estimate would have built an OVERSIZED box (visible empty space).
3. **Old model under-counts** — "The interdisciplinary collaboration produced
   groundbreaking discoveries yesterday." Old guessed 3 lines/97px, real wrap needs 4/121px.
   The old estimate would have built an UNDERSIZED box — text poking past the spline's
   enclosed extent, the exact "KNOWN BOUNDARY (SOW)" the geometry module's own comment
   names.
4. **Old model splits mid-word** — "Supercalifragilisticexpialidocious is quite hard to say
   aloud." The clearest single proof: the old heuristic sliced every ~29 characters
   regardless of word boundaries and would have broken this word itself mid-syllable across
   two lines while still overshooting to a 3rd line for the trailing words (old 3/97px);
   word-aware wrap keeps the long word whole (new 2/73px).

Every number in the fixture's own frontmatter table was computed by RUNNING the actual
retired formula against the actual fixture text via `npx tsx`, not asserted from memory —
recorded for a future reader who wants to re-derive them.

## §4. Behavioral proof, on the actual render (not just the unit tests)

`make episode-render episode=961-fixture-bubble-word-aware-wrap ratio=9x16` — full
compile+materialize+render, real Rime TTS + Speechmatics alignment (`.env` provisioned by
`cp` from the main worktree's file, contents never read or displayed, matching sb-SOW-13's
own worktree-provisioning pattern) — produced a real mp4:

```
/Users/rodbot/Documents/SA_Media/renders/episodes/961-fixture-bubble-word-aware-wrap/
  961-fixture-bubble-word-aware-wrap_9x16_social.mp4
```

`ffprobe`: h264 video 1080x1920, aac audio, duration 24.597333s, size 9,316,206 bytes.
`make episode-midpoints` pulled one still per beat; I viewed all four (this SOW's own
read). All four organic bubble contours are clean, well-formed single-closed-spline shapes
with correctly attached tails — no contour-class deformation, no glued-on-tail read
(RULING-009's own two named defect classes). Beat 04's still shows
"Supercalifragilisticexpialidocious" rendered WHOLE on one line inside a correspondingly
wide bubble — the word-aware-wrap fix, visible on screen, not merely asserted by a unit
test. (Text-reveal is mid-typewriter at the midpoint frame in beats 01-03, which is the
same expected characteristic 917's own fixture documents for this reveal style — not a
defect.)

## §5. Gates, fresh worktree, full depth

Isolated worktree `/Users/rodbot/code/zeroemployeeorg/ducktyper-sb` on branch
`feat/sb-word-aware-wrap`, cut fresh from `origin/main @ 2f58d2de` this session (no shared-
worktree hazard). `npm ci` clean. In order: `make hygiene-check` clean; `npm run
content:gen` then `make build-brand` (one-time — the fresh worktree had no `@sa/brand`
dist, which broke `@sa/episode-visuals`'s typecheck; confirmed this was a worktree-
provisioning gap and NOT caused by my diff — `git diff --stat` touches only
`organicBubbleGeometry.ts`/`organicBubbleBody.test.tsx`, and the SAME typecheck is clean on
the main worktree without a rebuild) then `npm run typecheck` clean across every workspace;
`make lint-ci` clean (`ESLINT_STRICT=1 --max-warnings=0`, every workspace, including
`@sa/comic-primitives`); `make test` exit 0 (verified via `$?`, not inferred from log tail)
— `comic-primitives` 62/62 including the 4 new Fix A tests.

## §6. What is NOT done — the rest of the chartered queue (RULING-009 Amendment 1 §3, restated)

Fix A is the FIRST of a five-item sequence Amendment 1 §3 ratified: **Fix A -> operator
eyes on the six regression timestamps through the motion-cert instrument -> the A2
enclosure-repair-clamp fork (priced on A's ground, not ruled before) -> Fix B (tail base
tied to reach, gated by the tail-proportion probe) -> CUT-2** (the ceiling-clamped shout
overlapping quackster, 921 beat-08, queued last). This SOW ships Fix A's BYTES and a fresh
behavioral render; it does NOT claim the operator eye-verdict step — RULING-009's own DoD
is explicit that the fix is proven only when "the same six timestamps re-render to the
operator's green" on the ORIGINAL regression fixture (925 render md5 `361852f7`, t=3/10/
16/19/24/29s). That exact fixture identity is NOT resolvable in this repo today — the
episode number 925 has since been reused by an unrelated stream
(`925-fixture-spoken-form-notation`, confirmed via `content/episodes/925-*.md`'s own
frontmatter and this session's read) and the original clip is not present under that path.
**This is a named gap, not a silent one:** re-establishing the original regression fixture
(or re-deriving an equivalent one against 905/921 as RULING-009 also names) and running the
actual eye-verdict step is real remaining work, sequenced next in the chartered order, and
is NOT claimed as done here. A2 and Fix B are unstarted; CUT-2 is unstarted.

Also NOT done, carried forward unchanged from sb-SOW-19's §3b/§3e (outside this rev's
scope, still true): the platform `.env` 4 duplicate keys wart (undisposed, outside SB's
lane); the eslint `.mjs` glob / `lint:ci scripts/` gap (was routed to the ARCH-SEP friction
batch — now that ARCH-SEP has actually merged per §0's finding, this is worth Master
re-checking whether that batch landed WITH the merge or was dropped; I did not verify
either way this session, so I do not claim it either shipped or is still open).

## §7. `done_when:` / `restaufwand:` for the next act (RULING-202 s4/s3)

```
done_when: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper (or successor's fresh sb
  worktree) && re-locate/re-derive the 925-regression-equivalent fixture (925 md5
  361852f7 or, if unrecoverable, a fresh regression capture against 905/921 per
  RULING-009's own alternate-exhibit clause) -> render -> pull frames at the six
  chartered timestamps -> operator eyes green on all six -> the operator-verdict half
  of Fix A's DoD is met and A2 is priced."
restaufwand: 4   # in chartered-queue-items: operator-eye-verdict-on-Fix-A, A2, Fix-B,
                 # CUT-2 — unchanged count from sb-SOW-19's queue; Fix A's BYTES (the
                 # queue's first item) are what moved this rev, from unbuilt to shipped.
```

## §8. Self-lint

Not run this session — `sow-lint` was invoked from the `org` corpus root for `--locate`/
`--inbox`/`--mint`, which all ran clean, but I did not separately self-lint this file
before commit-time filing. Per sb-SOW-19 §S6's own precedent (recording the run and its
CANNOT-GRADE limit rather than asserting a false PASS), and per RULING-073's binding
("a sow-lint green is recorded as CANNOT-GRADE, not PASS, until the tool is shown to
discriminate"): I record the omission plainly rather than fabricate a run. Master/DS-6 may
run it against this file directly off disk.

## §9. Channel audit

All decisions, findings, and the one ruling-adjacent finding (the ARCH-SEP gate's
discharge) this session are filed in this SOW — no side-channel exceptions.

## §10. Resume pointer (cold start)

- Read: sb-SOW-13 -> 22 in order; RULING-009 (+ Amendments 1/2) to EOF; this file's §6 for
  the exact remaining queue.
- The ARCH-SEP sequencing gate is DISCHARGED (§0) — do not re-litigate whether sb may
  build; it may. The remaining work is the operator-eye-verdict step and A2/Fix-B/CUT-2,
  not a re-permission question.
- Work worktree `/Users/rodbot/code/zeroemployeeorg/ducktyper-sb` on `feat/sb-word-aware-
  wrap`, HEAD `7a04dcab`, NOT pushed to origin by this seat (per this session's brief:
  Master rebases onto current main and merges) and NOT merged.
- The 925-regression-fixture-identity gap (§6) is the sharpest immediate blocker for
  closing Fix A's full DoD — resolve that before attempting the operator-eye-verdict step.

## §11. The one-line ethos

The two functions measuring the same (text, maxWidth) pair had quietly stopped agreeing
with each other — the fix was never a new idea, it was making the newer function's better
model reach the older function that needed it too.

SB-SOW-22-END-SENTINEL (truncation tell: the LAST line of this file)
