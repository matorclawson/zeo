---
sow: covers
project: ducktyper
rev: c
n: 11
schema_rev: 17
created: 2026-08-18
supersedes:
status: DRAFT
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: TBD
last_host: rodbot
issue_first: true
done_when: "a wide render sweep (real fixtures/episodes, spanning as many of the 4 formats
  as this SOW actually builds) produces real viewable output the operator can eye-verdict at
  RULING-295 s3's acceptance bar; subject-library authoring for at least the swept episodes
  is real (not the same placeholder device reused per RULING-295 s0/s1's own named risk);
  make hygiene-check / npm run typecheck / make lint-ci / make test all exit 0 in a fresh
  worktree rebased onto current origin/main"
restaufwand: 3
requested_by: "RULING-295 (covers one grammar, four format dialects, plus wide render sweep),
  itself extending RULING-294. Sequencing gated by RULING-291 s3: this SOW's own output is
  the operator eye-verdict gate before the 3-repo split or profrodai outro/chrome work
  proceeds."
genre: sow
---

# Charter — covers format grammar + wide render sweep (RULING-295)

## 0 — what this is and why it exists now

`covers-SOW-10` (merged) proved the RULING-294 slot mechanism works on ONE fixture in
`episodeCover`. That was correct for its own narrow scope but is not what the operator
asked for: real viewable output at scale ("render new covers... existing ones all look more
or less the same or just plainly bad"), and a real accounting for the OTHER cover surfaces
this repo has or needs — HUD social shorts, comic sliders, long-form 16:9 YouTube — which
RULING-294 never touched.

A third relayed design review corrected the framing this whole thread had been operating
under: **slots are not what causes boring covers — cheaply-filled varying slots are.**
Real, rigid slot systems (Kurzgesagt, MrBeast, Veritasium, 3Blue1Brown, every newspaper
front page) are not boring; recognisability IS the fixed part, and what varies (the
subject) is expensive, authored work in every one of those examples. RULING-294's own
`covers-SOW-10` shipped a single reused atom-ring subject for every episode — that is now
explicitly named (RULING-295 §0) as the live instance of the actual risk: a slot that looks
complete while being cheap.

**Read RULING-295 in full before starting — it is the spec, same as RULING-294 was for the
first build.** §1 corrects the fixed/varies framing precisely. §2 gives real per-format
guidance for the 3 new formats. §3 states the actual gate: a wide render sweep, eye-verified
by the operator, before the 3-repo split (RULING-291) or profrodai outro/chrome work can
start (RULING-291 §3's sequencing hold — this SOW's output IS that gate).

## 1 — scope

1. **Subject-library authoring, real, for at least the episodes this SOW renders.** Not a
   config toggle — a real, nameable object per episode representing its actual idea,
   matching RULING-294 §3's own rule ("if you cannot name the object for an episode, that
   episode's idea isn't sharp enough for a thumbnail yet — escalate rather than
   decorate"). This is the highest-priority item in this charter, named first because
   RULING-295 names it as the actual risk, not a decoration pass.
2. **A real design pass for the 3 non-episodeCover formats** (RULING-295 §2):
   - **HUD social shorts**: confirm/refute by design whether text-hook or face should
     dominate (the review's hypothesis: text-hook, since this is often a "stopping frame"
     not a designed cover) — check against the REAL `hud-sm-shorts` render pipeline
     (`packages/hud-sm-shorts/src/`), which currently has NO dedicated cover/thumbnail
     component at all (confirmed absent this session via `find`) — this is real net-new
     surface, not a port.
   - **Comic sliders**: `packages/comic-slides/src/` also currently has no dedicated cover
     component (confirmed absent). Design the partial-reveal pattern RULING-295 §2
     describes (a panel cut at the frame edge, a hidden-payoff speech bubble) — `subject`'s
     MEANING changes here, not just its geometry.
   - **Long-form 16:9**: `packages/covers/src/videoCover/` ALREADY EXISTS, already has 3
     real designs (`PullQuote`/`HUDHeadline`/`DataCallout`), already supports `16x9`
     aspect, and already has a live CLI (`sa-image generate-video-cover` /
     `generateVideoCover.ts`) and real consumers (`hud-sm-shorts`). This is NOT net-new —
     read these files first. Apply RULING-295 §2's guidance (face at 40-50% of frame, much
     larger than episodeCover's ~30%; A/B variant generation as a real, in-scope feature
     since long-form is where CTR data is actually collectable) to what's already there
     rather than building a parallel system.
3. **A genuinely wide render sweep.** Real fixtures/episodes, across whichever formats this
   SOW actually builds (episodeCover's slot-composite already exists from covers-SOW-10 —
   use it; do not just re-render the same single fixture 900 again). Target a batch large
   enough for a real operator eye-verdict at scale — RULING-294 §7#9's "8 covers side by
   side at 200px" is the floor, not the ceiling; if time permits, go wider. If you cap the
   batch, name the cap and what's excluded explicitly (no silent truncation, per this
   corpus's own standing discipline).
4. **The fixed/varies structural check** (RULING-295 conformance (b)): a lint or test that
   fails if chrome-shape/palette-source/type-family diverge across format dialects without
   a named reason. Real, not aspirational — even a minimal version that catches an obvious
   drift is worth landing.

## 2 — sequencing within this SOW

Do the subject-library authoring and the render sweep BEFORE committing heavily to new
format builds (HUD shorts / comic sliders) if time is limited — the operator's most direct
complaint was "existing ones look bad/same," which episodeCover + a real subject library +
a wide sweep addresses most directly. The 3 new-format design passes may be scoped down to
"real design proposal, not full build" if this SOW is time-boxed — name that explicitly if
so, per the charter's own `done_when`.

## 3 — what NOT to do

Do not start the 3-repo split (RULING-291) or any profrodai outro/chrome build work — both
remain held behind RULING-291 §3 / RULING-295 §3's gate, which THIS SOW's own output feeds.
Do not touch `comicCover`'s pipeline (unrelated to this charter). Do not bump
`SCHEMA_VERSION` — if new format work seems to need an IR change, stop and escalate rather
than proceed. Do not re-litigate RULING-294's already-shipped slot geometry/title contract/
badgeReserve mechanism — build on it, per RULING-295 §4.

## 4 — gate

`make hygiene-check` / `npm run typecheck` / `make lint-ci` / `make test`, all green, fresh
worktree, rebased onto current `origin/main` (check for drift — several packages have moved
recently: `@sa/atmospherics`, `packages/brand-descriptor/src/schema.ts`, `@sa/covers`
itself). Real render evidence for the sweep — actual exported images, actually viewed, not
reasoned about from geometry or config.

## 5 — resume pointer

Start by reading RULING-295 in full, then `covers-SOW-10`'s own filed SOW (for the
mechanism you're building on) and its restaufwand §6 item 5 (the atom-ring placeholder —
this is what item 1 above replaces). Then read `packages/covers/src/videoCover/` in full
before assuming long-form needs new infrastructure — it does not.
