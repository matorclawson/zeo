---
sow: font-infra
project: ducktyper
rev: c
n: 3
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: b
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-font-infra
branch: fix/tweetspotlight-inter-fonts
last_host: riverar
last_head_sow_repo: 2d49d86f8c6fdda262406aba13703cebba758c21
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# DESIGN. Master ruled scope fork (a): font-infra re-scoped to the component fix (SOW-02
# finding). The fix is byte-grounded and precedent-anchored: TweetSpotlight.tsx loads Inter
# at MODULE scope (delayRender fires at bundle-eval, ~18s before the card mounts at frame
# 530, FontFace.load() hangs headless, 28s timeout aborts). The repo already holds a WORKING
# local-FontFace loader — comic-episodes/src/BrandFont.tsx (DG-D24) — that does the same load
# INSIDE a component (useState(()=>delayRender()) + useEffect + done-guarded finish + cleanup)
# and settles in the render env. Fix = convert TweetSpotlight's module-scope block into an
# invisible loader component matching BrandFont, keeping the LOCAL pinned TTFs (preserves the
# byte-identity invariant). No new dep; google-fonts REJECTED (CDN breaks byte-identity),
# @remotion/fonts REJECTED (not installed, not needed). Gate: render clears frame 530.
ledger:
  - claim: "fix-design-anchored-to-working-precedent — the fix matches comic-episodes/BrandFont.tsx's proven in-component FontFace loader, preserving the local pinned TTFs"
    state: DESIGN
    commit: 2d49d86f8c6fdda262406aba13703cebba758c21
    check: "none — DESIGN state, no code landed yet; the SHIPPED gate (SOW-04) is the render clearing frame 530. This entry records the design decision, byte-grounded in FI-RECON-27's BrandFont-vs-TweetSpotlight diff, not a landed change."
    gate: "none — design memo; the build's gate is the render (deferred to the PROGRESS/SHIPPED rev)"
---

# FONT-INFRA SOW-03 — component-fix DESIGN (match BrandFont's working loader) — Master ruled (a)

> **Supersedes SOW-02 (the FINDING).** SOW-02 falsified the charter's missing-file cause and
> escalated the scope fork. Master ruled **(a)**: re-scope this stream to the component fix,
> font-infra owns it (holds the diagnosis + the provisioned green worktree). This memo
> records the byte-grounded fix design before any code lands — recon-before-build, and the
> design is anchored to a working in-repo precedent, not invented.

## A. Master's ruling (the frame this build runs under)
Scope fork (SOW-02 §D) ruled **(a)**: font-infra re-scoped from "render-pipeline font
infrastructure" (the charter's frame, targeting a falsified missing-file cause) to the
**component render-logic fix** in `TweetSpotlight.tsx`. Rationale (Master): font-infra holds
the byte-grounded diagnosis and a baseline-green worktree; the fix is small and
self-contained; and `TweetSpotlight.tsx` is a render template (font-load mechanism), NOT the
color-descriptor surface ARCH-SEP-4 owns — font-load and color-descriptor logic are
orthogonal, so no ARCH-SEP fence breach. The charter's problem (render aborts on the
tweet-card font load) stands; its cause and candidate fixes are superseded by SOW-02.

## B. The working precedent (byte-grounded — this IS the design)
Recon (FI-RECON-26/27) found the repo already holds a WORKING local-font loader that does
exactly what TweetSpotlight fails at: `packages/comic-episodes/src/BrandFont.tsx` (DG-D24,
"deterministic Space Grotesk registration"). Same Remotion core (`^4.0.0`), same `FontFace`
API, same `staticFile` local-TTF source, same `delayRender`/`continueRender` gating — but it
SETTLES in the headless render, because of WHERE and HOW it runs. The diff is the fix:

| aspect | BrandFont.tsx (WORKS) | TweetSpotlight.tsx (HANGS) |
|---|---|---|
| load location | inside a component (`BrandFont: React.FC`, :63) | **module scope** (:49, top-level `if (typeof document...)`) |
| `delayRender` timing | on mount — `useState(() => delayRender(...))` (:64), per-render | **bundle-eval** — once, ~18s before the card mounts at frame 530 |
| effect | inside `useEffect` (:66), React-lifecycle-managed | bare top-level `Promise.all().then()` — no lifecycle |
| double-continue guard | `let done=false` + `finish()` (:67-73) | none |
| cleanup | returns `finish` from effect (:83) | none |

BrandFont's own header states the rule TweetSpotlight violates (:22-24): *"Mounted inside
EpisodeComposition — a sibling of `<Composition>` would only run in studio, not in a real
render."* TweetSpotlight's module-scope load is precisely the render-context failure that
comment warns against. BrandFont :26 even names the symptom — *"a missing font must NEVER
hang the render."* The repo learned this at DG-D24; TweetSpotlight predates or missed it.

## C. The fix (mechanical, precedent-matched)
Convert TweetSpotlight's module-scope block (`TweetSpotlight.tsx:49-71`) into an **invisible
loader component** matching BrandFont's structure:
- `const [handle] = useState(() => delayRender("loading Inter for tweet card"))` — handle
  created on MOUNT (per-render), not at bundle-eval.
- `useEffect(() => { ... }, [handle])` — the `FontFace` load runs in the React lifecycle.
- Load the SAME local pinned TTFs via `staticFile("fonts/Inter-Regular.ttf")` /
  `Inter-Bold.ttf` — **preserves the byte-identity invariant** the :43-45 comment protects
  (browser and Resvg shape from identical font bytes → identical wrap points). BrandFont
  proves local `FontFace`-in-component settles; this keeps the pinned bytes AND fixes the hang.
- `done`-guarded `finish()` + `.catch` that `continueRender`s anyway (never hang on a missing
  font) + cleanup `return finish` — copied from BrandFont's proven shape.
- Mount the loader inside the `TweetSpotlight` component body (or as a sibling in the
  composition tree that runs in a real render, per BrandFont :22-24), NOT at module scope.

The two blind spots SOW-02 §C deliberately left open, now the build's first confirmations:
1. **module-scope-eval timing** — confirmed structurally (FI-RECON-24: block at :49, component
   at :107, so the handle is created at bundle-eval). The build re-confirms by observing the
   fix (in-component handle) clears the timeout.
2. **staticFile URL reachability under the render server** — BrandFont resolves `staticFile`
   fonts fine in a real render, so the URL path works; the variable was the module-scope
   timing/lifecycle, not the URL. The render gate confirms.

## D. Rejected alternatives (append-don't-revert — recorded so no one re-reaches for them)
- **`@remotion/google-fonts`** (already a dep; `Inter.mjs` loader exists, FI-RECON-26 [5]):
  **REJECTED.** It loads Inter from Google's CDN — a different Inter build than the pinned
  local TTF Resvg feeds the static render. That breaks the byte-identity invariant (:43-45):
  browser Inter ≠ Resvg Inter → different wrap points → the two renders diverge. The whole
  reason the card pins local TTFs is to guarantee identical wrapping; a CDN font defeats it.
- **`@remotion/fonts` `loadFont()` (local):** **REJECTED** — not installed (FI-RECON-26 [1],
  only `google-fonts` present). Adding it is a §8 new-dependency checkpoint AND unnecessary:
  BrandFont proves plain `FontFace`-in-component already settles, so no new package is needed.
- **Charter candidates 1-3** (add plain Inter to vault+manifest / repoint to optical-split /
  font-registry): **REJECTED by SOW-02** — all target the falsified missing-file cause; the
  files are present, reachable, hash-correct. Nothing to add/repoint/resolve fixes a hang.

## E. The gate (unchanged — behavior, not presence)
The fix is SHIPPED only when `make hud-sm-shorts-render post=2026-07-04 format=9x16
quality=social` RENDERS PAST FRAME 530 (rc=0, mp4 produced) — the same frame that aborts
today (SOW-02 §A). A grep that the code changed, or a still that never hits the card, is
presence. The render past the failing frame is the verdict. That gate lands in the next rev
(SOW-04, PROGRESS→SHIPPED); this memo is DESIGN only.

## F. Build plan (next rev)
1. Edit `TweetSpotlight.tsx` — module-scope block → in-component invisible loader matching
   BrandFont (anchored, count-checked edit; the module-scope block appears exactly once).
2. `make verify` green on the font-infra worktree (attributable-clean — baseline was green
   at FI-PROV-10, so any red is the edit's).
3. Render gate: `post=2026-07-04`, prove it clears frame 530 (rc=0, mp4). THAT render is the
   SHIPPED gate — route the mp4 to operator eyes for the perceptual verdict (does the card
   render in Inter, not serif fallback) since font-appearance is a perceptual claim.
4. On gate-green: single-concern commit (flat message), `git push -u origin
   fix/tweetspotlight-inter-fonts` (explicit, never bare), bring the commit to Master for the
   MASTER-MERGE (verified ancestor-check) that defines MAIN_FONT and unblocks the rebases.

## G. Rev-13 doctrine candidate (live proposal — banked so a distiller pass keeps it)
> **A charter's stated cause is an instrument, not the ground.** SOW-01's charter inherited
> LLMaLS-HUD SOW-11's "optical-split only / nonexistent files" recon — true when SOW-11 made
> it, stale by charter time (C1/C2 had centralized the fonts in between). The charter
> propagated a stale cause into a fix spec; three candidate fixes were aimed at it. Recon
> caught it before a line was built. The rule: recon-before-build applies to CHARTERS too —
> the executing stream falsifies the charter's diagnosis against live bytes before building,
> because a charter written against a prior stream's recon inherits that recon's staleness.
> Master banked this as a Rev-13 amendment candidate (it's a charter Master wrote that proves
> it — the right way for the lesson to land). Recorded here as the evidence; the CLAUDE.md
> edit is Master's, not this stream's.

## H. Resume pointer
Cursor **FONT-INFRA-SOW-03** (DESIGN, ruled (a), ready to build). State:
- Worktree `sovereignagents-font-infra` @ `676924e9`, branch `fix/tweetspotlight-inter-fonts`,
  provisioned + baseline-green, **still zero source edits**.
- Design byte-grounded: match `comic-episodes/src/BrandFont.tsx`'s in-component
  `useState(()=>delayRender())` + `useEffect` + `done`-guarded `finish` + cleanup loader,
  keeping the local pinned Inter TTFs. Fix location: `TweetSpotlight.tsx:49-71` (module-scope
  block) → in-component loader.
- Next action: implement per §F, `make verify`, render `post=2026-07-04` past frame 530
  (rc=0, mp4) — that render is the SHIPPED gate, mp4 to operator eyes — then commit to Master.
- Finding `2d49d86f` (SOW-02) push-clears on the next sows batch; this SOW-03 commits behind it.
- LLMaLS-HUD SOW-11 unblocks when the MASTER-MERGE lands MAIN_FONT.

FONT-INFRA-SOW-03
