---
sow: master
project: ducktyper
rev: handover
n: 99
schema_rev: 17
created: 2026-08-18
status: HANDOVER
lifecycle: HANDOVER
resolved_by: "ruling: RULING-299"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session 2026-08-18: 'we are starting a new session,
  provide a handover sow for your successor'"
genre: sow
---

# Master Handover — 2026-08-18, covers v2 and open threads

## 0 — where main is, right now

`ducktyper` main tip: `7614c918` (merge: covers v2 step 1 + feed-distance gate,
RULING-297, covers-SOW-13). Fully gated, pushed, archive-tagged.

**NOT yet on main**: `feat/covers-v2-archetypes-and-batch-v1` (HEAD `e260ef44`) — the
5-step follow-on (archetypes/chrome/rotation/texture/batch) just finished, pushed to
origin, all 4 gates green, but **NOT MERGED**. Its own SOW:
`projects/ducktyper/sow/covers/covers-SOW-14-v2-archetypes-rotation-texture-and-batch.md`.

## 1 — THE IMMEDIATE NEXT ACT

**Get the operator's eye-verdict on the real rendered grid before doing anything else
with covers.** The grid is at
`/Users/rodbot/code/zeroemployeeorg/ducktyper-covers-v2-archetypes-and-batch-v1/renders/covers-v2-batch-v2/GRID.png`
— 20/65 real episodes rendered through the new frame-not-form architecture. I (outgoing
Master) viewed it directly and found real, mixed results:

- **Real progress**: full-bleed colour worlds (not cream-void), genuine hue variety,
  chrome restored to full weight, several covers show real scale contrast.
- **Real gaps still visible**: several frames are STILL a flat blurred-gradient field
  with a small character floating in otherwise-empty space ("Why Attention, Really?",
  "The Source Card Test," "Where the Audience Leaves") — closer to the OLD v1 problem
  (RULING-293/295's own complaint) than the "staged scene" bar RULING-297 §2 demands.
  Only 25/65 episodes have an authored `displayTitle`+subject at all — most of the
  corpus can't even enter a batch yet.

RULING-297 §7 item 2 ("have I watched this" test) is the actual, explicit acceptance
bar and it is NOT self-certifiable by any stream or by Master. **Do not merge
covers-SOW-14 on gates-green alone — it needs the operator's own eyes first**, per this
whole session's own established discipline (never trust a textual claim about visual
quality; only a real render, really looked at, counts). If the operator approves: run
the standard 4-gate merge ritual (rebase → gate ×4 → merge --no-ff → gate ×4 → push →
archive-tag). If they want changes: don't merge, dispatch a follow-on stream against
their specific feedback (same pattern as RULING-294→295→297's own iteration history —
each real design review sharpened the last, don't treat any of them as final until the
operator says so).

## 2 — the covers arc, compressed (read the actual rulings for full detail, this is a map)

Four rulings, each superseding the last, each triggered by a real operator eye-verdict
or relayed design review — **do not re-litigate earlier ones, RULING-297 is current**:

- RULING-290 (session start): diagnosed why covers looked the same (hand-authored
  frontmatter collisions, unused design variety). Fixed, `covers-SOW-7`.
- RULING-293→294 (superseded same day): slot-based redesign (4 slots: chrome/title/
  subject/face + badgeReserve). Built real, `covers-SOW-10`. Then the operator looked at
  real output and said "still bad" — dead whitespace, boxed character, shrunk chrome.
- RULING-295 (superseded by 297): "one grammar, four dialects" — corrected framing
  (cheaply-filled slots are the risk, not slots themselves) but still slot-based.
  `covers-SOW-11` (24-episode sweep with a real subject-device library) — operator
  rejected this too, calling for a full architectural rethink.
- **RULING-297 (CURRENT, binding)**: "a cover is a frame, not a form." Covers are now
  one-frame episode renders through the SAME `compile()`/renderer pipeline episodes use
  — no standalone cover renderer, no glyph-device library (deleted). Chrome restored to
  FULL weight (explicit reversal of RULING-294's "shrink chrome," named as a real
  mistake). A feed-distance gate (`CoverSignature`: archetype/hue/variant/expression/
  world/phash, 4 independent rejection axes) is the actual anti-sameness MECHANISM —
  this is what every prior version lacked; RULING-297's own diagnosis is that stating
  "uniqueness required" in prose never works, only a real gate does.
  - Step 1 + feed-gate: `covers-SOW-13`, MERGED (`7614c918`).
  - Steps 2-4/6/7 + glyph retirement: `covers-SOW-14`, built, gated, **awaiting merge
    pending operator verdict** (§1 above).

**If the operator wants more covers work after this**: read RULING-297 in full first,
it is the current spec. Its own restaufwand (in `covers-SOW-14`'s filed SOW, 6 items)
names the honest remaining gaps: subject-authoring coverage (25/65), feed-gate
threshold tuning, a couple of pre-existing repo gaps found along the way.

## 3 — other threads, current state

- **Rename (RULING-296, sovereignagents → zeroemployee.org)**: DONE, merged
  (`c47c8ed7`), tagged. A real, correctly-escalated scope question (the `@sa/` npm
  workspace scope, `SovereignGrid.tsx`, a real `sovereign-agent` pip dependency) was
  ruled OUT of scope via RULING-298 — do not silently fold these into any future rename
  work; they're a deliberately separate, larger, not-yet-chartered concern if ever
  wanted.
- **3-repo split (RULING-291)**: chartered (approach C, concurrent burndown), but
  **HELD** behind a sequencing gate (RULING-291 §3, amended 2026-08-18): covers must
  land + get a real operator eye-verdict, THEN a full episode re-render, THEN the split
  starts. Covers still hasn't cleared that gate (§1 above) — do not start split work.
- **profrodai outro/chrome**: real, standing operator instruction, filed as a HELD SOW
  (`projects/ducktyper/sow/profrod-site/PROFROD-SITE-SOW-4-...md`) behind the SAME
  covers-first gate. Also likely a real 5th "archetype dialect" of RULING-297's own
  cover grammar once that settles — don't design it in isolation.
- **font-infra**: DONE this session (Fraunces/Routed Gothic vault-verified, descriptor
  gains `teaching`/`annotation` slots). Merged, tagged.
- **repo-split leak burndown (RULING-053/291's concurrent-burndown half)**: partial
  progress (pillarMaps converted to data). Real remaining work, not urgent, not gating
  anything else right now.

## 4 — standing operational discipline (do not relearn these the hard way)

- **Master spawns, never executes stream work.** Use `zeo-stream` agents.
- **Merge ritual**: rebase onto origin/main → gate 4x (`make hygiene-check`,
  `npm run typecheck`, `make lint-ci`, `make test`) in the stream's own worktree → merge
  `--no-ff` from the main-holding tree → gate 4x again on merged main → push → archive-
  tag (`archive/integrated/<name>`) and push the tag.
- **`--no-verify` is banned, no exceptions, for any stream or Master.** If a gate fails,
  find and fix the real cause (this session found and fixed 2 real repo-wide bugs this
  way: `defaultCharactersDir()`'s `process.cwd()`-dependence silently corrupting
  character `species` data, and a stale-render gap in a merged covers batch).
- **A textual claim ("it renders correctly," "the covers look good") is never enough —
  view the actual output.** This session caught real gaps THIS way multiple times: half
  a merged covers batch turned out to be stale pre-fix PNGs; a design review's promised
  fix ("shrink chrome") turned out to be a real mistake once seen rendered at scale.
- **Real-world facts (domain ownership, external package names, live handles) — never
  guess, always ask.** The rename was correctly blocked for most of this session until
  the operator confirmed `zeroemployee.org`/`@zeroemployeeorg` directly.
- **The `zeo` governance CLI was upgraded mid-session to `sow-lint` 0.34.0.** The org
  repo's pre-commit hook was regenerated to match (now calls `sow-lint --commit-check`
  per staged file + `--commit-check-corpus` for ruling files). If you hit a hook that
  just prints `--help` and exits 2, that's this exact issue recurring — the fix is
  `zeo hooks install` (or `sow-lint hooks install`) run for real in the affected repo,
  NOT `--no-verify`. **Warning: this command executes for real even when you pass
  `--help` after it** — it wrote fresh `tools/hooks/*` files and overwrote
  `.git/hooks/pre-commit` when this was discovered, mid-session, unintentionally, by two
  different sessions independently. It's already fixed in both `ducktyper` and `org`
  repos as of this handover — you likely won't need to re-run it.
- **The `org` checkout (`/Users/rodbot/code/zeroemployeeorg/org`) is a SHARED path** —
  at minimum this session and a peer governance session (`zero-employee-c9`) both write
  to it directly, no worktree isolation. A real `git reset` collision happened once this
  session (self-recovered via reflog, no data lost, root-caused to a stream's own
  overly-broad commit). Before any commit there: `git fetch origin main` +
  `git rev-parse HEAD`/`origin/main` and confirm they match immediately before staging,
  and commit with an explicit pathspec (`git commit ... -- <files>`), never a bare
  `git add -A`/bare `git commit`.
- **A known flaky test**: `packages/studio/tests/unit/postiz-watcher.test.ts`'s
  "independent folders" case times out under heavy concurrent session load, always
  passes in isolation. Confirmed repeatedly this session — re-run once before treating
  it as a real regression.
- **Worktree/branch hygiene** (just done, 2026-08-18): local `ducktyper` worktrees are
  now exactly `main` + 3 genuinely mid-flight branches (`covers/full-sweep-batch1-v2`,
  `feat/covers-v2-archetypes-and-batch-v1`, `feat/d2-watcher-voice-chokidar-wrapper`).
  Every other branch from the operator's own cleanup list was independently re-verified
  (not trusted from their own `+`/no-`+` markers, which were stale) merged or not before
  any worktree removal or branch deletion. 2 dead orphaned worktrees
  (`ducktyper-animated-variants`, `ducktyper-props`, pointing at a now-nonexistent
  parent repo path) were identified but left for the operator's own `rm -rf` — Master's
  permission system correctly refuses that class of action even under bypass mode.

## 5 — what's actively running as of this handover

Check `ListAgents` first — nothing should legitimately still be running given this
handover is being written after the last stream's completion, but verify rather than
assume.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
