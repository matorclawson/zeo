# SOW — Phase BR — Rev AC · SESSION HANDOFF (fresh Claude continues here)

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent, isolated worktree — cannot flip) · **Supersedes:** Rev AB.
**Purpose:** Full-context handoff to a NEW Claude session (image-sharing limit reached; (V-a)'s verdict is a
render and needs fresh eyes). This SOW is written so the next Claude continues with ZERO context loss. Read it
top to bottom before acting.

---

## 1. WHO YOU ARE / THE PROTOCOL (unchanged, binding)

You are "Phase FX", the BR (speech-bubble redesign) engineer. You have NO direct repo access. An operator
(riverar, macOS/zsh, **Node v24.14.1, tsx 4.22.0**) runs your bash blocks against the real repo and pastes
results back. You give **plain copy-pasteable command blocks** (the operator runs them; you don't have a tool
that does). Iron rules:
- **The RENDER (stills/pngs) is the ONLY verdict.** Structural/golden/tsc green ≠ aesthetic pass. This is the
  spine of the whole phase (see §7 doctrine).
- **APPLY ≠ COMMIT.** Cuts ship as deterministic tarballs with a hardened installer; apply first, render-verify,
  THEN gated-commit.
- **Stage SPECIFIC files, never `git add -A`.** (The installer's gate enforces this.)
- **Deterministic tarballs:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner`.
- Ship to `/mnt/user-data/outputs` + `present_files`. **UNIQUE names** (never reuse a tarball number/SOW letter
  — except re-shipping a not-yet-committed fix under the same name, which is fine).
- **Escalate cross-boundary / §0.1 / acceptance / commit-mechanism calls to "master Claude"** (a separate
  Claude the operator relays to; its rulings are binding, quoted as SOW revisions). You do NOT self-authorize
  git-history actions.
- **SOWs now go to a DEDICATED SOW REPO** (`sovereignagents-sows`), not the platform repo. You still ship the
  Rev .md to `/mnt/user-data/outputs`; the operator files it in the SOW repo. The old `sow/` dir is GONE from
  the platform repo.

## 2. WORKTREE SETUP (the structural fix that ended the git-recovery detour)

The session spent ~12 revisions fighting commit-hygiene incidents whose ROOT CAUSE was: four Claude tracks
(BR/LS/WP/narrative-author) sharing ONE checkout, so `.git/HEAD` flipped under whoever didn't move last, and
`git add -A` swept other tracks' work. **FIXED STRUCTURALLY:**
- **Per-track branches** (each track its own branch; `feat/54-arxiv` is the integration branch, no direct
  commits, receives reviewed one-directional merges at milestones).
- **Per-track git WORKTREES** — each track has its own working DIRECTORY. **BR's worktree is
  `~/repos/profrodai/sovereignagents/sovereignagents-br/`, permanently on `feat/br-bubble-redesign`.** The
  branch CANNOT flip (each worktree has its own HEAD). **ALL your file ops + commits happen there** — first
  step of any block: `cd ~/repos/profrodai/sovereignagents/sovereignagents-br`.
- `.sa-applied-tarballs.log` is now **untracked** (per-worktree install-state, gitignored class) — never
  appears in commits, never stage it. SOWs go to the SOW repo.
- **Standing disciplines (keep as cheap habits even though the worktree makes them un-failable):** confirm
  branch before git actions (`git rev-parse --abbrev-ref HEAD`); reset ONLY to explicit SHAs, never relative
  refs (`HEAD~1` is a landmine — it bit once when the branch moved 3 commits under FX).

## 3. WHAT'S DONE (committed on `feat/br-bubble-redesign`)

- **BR-01 (Z) + fix-1** — the organic bubble BODY: `estimateContentWidth` true-pixel sizing (squash fixed),
  `preserveAspectRatio="none"`, the glyph-advance estimator. Committed (`f53d732b` + the V-0 commit chain).
- **(V-0) the shadow fix** — committed `c6523971`. The organic spline carries its own
  `drop-shadow(3px 4px 0 rgba(0,0,0,0.14))`; SpeechBubble's div boxShadow is `organicBubble ? "none" : ...`.
  Killed the "gray stub" (the div's rectangular shadow peeking out beside the position:absolute spline).
  **Render-verified on all 3 ON fixtures: stub gone, organic bubble casts its own spline-tracking shadow.**
- **`a1c97364`** — chore: untrack `.sa-applied-tarballs.log`.
- Worktree HEAD is at/after `c6523971`.

## 4. IN-FLIGHT: (V-a) the edgeStyle foundation — BUILT, validated in-container, ONE bug to clear

**(V-a) = the lumpiness fix.** Master ordered the sequence: (V-0) shadow → **(V-a) edgeStyle foundation, clean
SMOOTH body, NO tail** → (V-b) tail-join on the foundation → (V-c) spiky-shout + tailless → (V-d) variable
tail → (V-e) cloud-thought + stacked-oval tail. **Body before tail, foundation before variants.**

**What (V-a) does (all built + validated in-container):**
- Parameterizes `boxOrganicPath` with `edgeStyle: "smooth" | "spiky" | "cloud"` (ONE path, master-ratified) —
  ships `"smooth"`.
- **Root cause of lumpiness** (the operator's "like a small child drew it"), measured from the committed
  generator: (1) INDEPENDENT per-point jitter (±18%, neighbours swing opposite → high-freq wobble); (2) the
  jittered ring points were used AS bezier handles (curve wobbles between anchors).
- **The smooth fix** (PROVEN via prototype renders AND the committed-primitive's actual output): (1) correlated
  LOW-FREQUENCY harmonics (sum of 3 seeded sinusoids, freqs 2/3/5, amp ≈0.10 = irregularity×0.55) so neighbours
  move together → confident waviness; (2) Catmull-Rom→cubic-bezier handles computed from neighbour anchors
  (`c1=p1+(p2−p0)/6`, `c2=p2−(p3−p1)/6`) for C1 continuity → curve flows THROUGH anchors.
- **The prototype-to-primitive gap is CLOSED by measurement:** the real `@sa/dynamics` `bezier.ts` was read.
  `bezierToSVGPath` consumes controlPoints as `M cp[0]; for i+=3: C cp[i+1] cp[i+2] cp[i+3]` — i.e.
  `[anchor, abs-handle, abs-handle, anchor, ...]`, standard ABSOLUTE cubic handles — EXACTLY what the Catmull
  conversion emits. `createBezierCurve` validates `3k+1`. The cut emits `[A0, c1,c2, A1, c1,c2, ..., A_K(=A0)]`
  = `1+3K` points = `3k+1` BY CONSTRUCTION; first==last (closed). So the primitive faithfully produces the
  prototyped curve — VERIFIED by rendering the primitive's ACTUAL output (not the prototype's) in-container on
  all 3 fixtures: clean smooth bodies, lumpiness gone.
- **Enclosure re-proven** on all 5 fixtures: ✓ with **ZERO repairs** (gentler correlated perturbation encloses
  naturally — BETTER than the old generator which needed repairs). Measured, not assumed.
- **`edgeStyle` enters the seed** key: `normalizeBubbleText(text) + ":" + String(maxWidthPx) + ":" + edgeStyle`
  (geometry-consumed value, §0.1). **Sibling golden added:** "different edgeStyle → different d". All existing
  goldens stay green (they're PROPERTY-based — determinism/enclosure/height — no pinned `d`-strings, so the
  deliberate geometry change doesn't false-alarm them).
- 3 files: `organicBubbleGeometry.ts` (full replace — parameterized path + `buildAnchors`/
  `anchorsToControlPoints` helpers + `EdgeStyle` type), `organicBubbleBody.tsx` (5 surgical edits — edgeStyle
  into seed key + passed to boxOrganicPath + props + import), `organicBubbleBody.test.ts` (the sibling golden).

**THE ONE BUG TO CLEAR (trivial — already fixed in the shipped artifact):** an earlier installer version
injected duplicate imports into the test file (it added `splitSeed`/`BR_SEED_BASE`/`normalizeBubbleText` which
the committed test ALREADY imports → tsc TS2300 "Duplicate identifier" ×6). **FIXED in the shipped tarball
`phase-br-edgestyle-smooth-1.tar.gz` sha256 `20bfd1e917a5b8897ea722138540ed2aa9f114ab357ea27f80a35c18487b94d8`**
(the test-edit no longer touches imports — the committed test already has all 4 symbols). The operator's last
run showed the tsc error because the machine ran a STALE extracted copy — the `~/Downloads` re-extract didn't
overwrite. **FIRST ACTION for the next session: re-download the `20bfd1e9` tarball, extract it FRESH
(`rm -rf ~/Downloads/phase-br-edgestyle-smooth-1` first), and re-apply — tsc will then be clean.**

## 5. IMMEDIATE NEXT STEPS (in order)

1. **Re-ship/confirm the (V-a) tarball reaches the machine.** The shipped `20bfd1e9` is correct; the operator
   must extract it FRESH (delete the stale `~/Downloads/phase-br-edgestyle-smooth-1` dir first). Re-present it
   from `/mnt/user-data/outputs/phase-br-edgestyle-smooth-1.tar.gz` so they re-download.
2. **Apply in the worktree:** `cd ~/repos/.../sovereignagents-br && bash ~/Downloads/phase-br-edgestyle-smooth-1/install.sh`
3. **Verify:** `npx tsc -p packages/comic-primitives --noEmit` (MUST be clean now), eslint (1 sonarjs
   duplicate-string WARNING on the golden is acceptable — not an error), `npx vitest run .../organicBubbleBody.test.ts`
   (20 tests: 19 + sibling golden).
4. **Render:** `npx tsx --tsconfig scripts/_harness_support/harness.tsconfig.json scripts/render-organic-baseline.mjs`
   — writes ON pngs to `/Users/riverar/Documents/SA_Media/render-diagnostics/br-organic-baseline/`.
5. **GET THE RENDER VERDICT (the gate):** operator attaches `organic-short-ON.png`, `organic-multi-line-ON.png`,
   `organic-validate-18-ON.png`. **Confirm: the body reads as CONFIDENT SMOOTH hand-drawn waviness — the jagged
   independent kinks GONE.** Structural gates (enclosure ✓, 20 tests) are necessary but NOT the verdict; the
   pngs are. This is why the session handed off — the verdict is visual.
6. **Gated commit (only after the render confirms smooth):**
   `bash ~/Downloads/phase-br-edgestyle-smooth-1/install.sh --commit` — the hardened installer's `--commit`
   mode ABORTS unless on `feat/br-bubble-redesign` AND exactly the 3 BR files are staged (proven fail-closed,
   see §6). Lands (V-a) on the BR branch.
7. **Then (V-b):** the tail-join rebuilt on the clean smooth foundation (the reverted (A) architecture comes
   back, joining a tail to a body that's ALREADY good, so the join is judged on its own merits — the (A)
   confound was a lumpy body + pinched tail simultaneously).

## 6. THE HARDENED BRANCH-GATED INSTALLER (the durable commit-step fix — reuse this pattern for EVERY cut)

Built across Revs Y/AB after three commit-hygiene incidents. Every installer now has:
- **default (apply):** applies files, makes `.sa-bak-<id>` backups, logs, does NOT commit. Refuses if not on
  `feat/br-bubble-redesign`.
- **`--commit`:** commits EXACTLY the cut's files, but ONLY if (a) backups exist (apply-before-commit enforced
  — commit-before-apply impossible) AND (b) current branch == `feat/br-bubble-redesign` AND (c) the staged set
  is exactly the cut's files. ABORTS (exit 1, nothing committed) otherwise. **No free-floating commit command
  to run out of order.**
- **`--selftest-gate`:** PROVES the gate fails-closed in a throwaway repo (wrong staging set → aborts; wrong
  branch → aborts; exact set on right branch → passes). Master's requirement: "an untested gate is a printed
  comment with better intentions." RUN THIS before trusting a new installer's gate.
- **`--uninstall`:** restores from backups, de-logs.
The pattern's source is in the shipped `phase-br-edgestyle-smooth-1` tarball's `install.sh` — copy it for
future cuts (V-b…V-e).

## 7. BANKED DOCTRINE (the phase's intellectual spine — master-ratified, carry forward)

- **The render is the verdict; structural correctness and aesthetic correctness are SEPARABLE.** (A) — the
  earlier tail-join — passed EVERY structural check (tsc, 21 goldens, enclosure, height, −3px seam gone) and
  the render was aesthetically WORSE ("like a small child drew it"). There is NO golden for "reads as
  hand-drawn," only the eye. Every verification layer can be green while the thing that matters is wrong.
- **The all-layers-green trap recurs at every level:** data-gates silent on pixels (the squash); the harness
  crop that lied to the eye; metric-green-while-render-wrong; and — most instructively — **the program's core
  failure-class fired on the program's OWN fix for it:** a commit gate that was a printed COMMENT not an
  enforced GATE let a bad commit through. A verification that's DISPLAYED but not STRUCTURALLY ENFORCED is not
  a verification. Structural-over-behavioral = make the wrong thing IMPOSSIBLE TO EXECUTE, not written down.
- **Measure the most-ground-truth thing; when instrument and eye disagree, suspect the instrument; promote
  what the eye caught into a committed measurable instrument.**
- **Prototype-to-primitive gap:** a prototype proving a shape is the "two fit points"; the real
  committed-primitive's output on all fixtures is the "validation you haven't measured." Resolve by measuring
  the primitive's contract, then render the PRIMITIVE's actual output as the verdict — not the prototype's.
- **§0.1 determinism:** anything that changes `d` MUST be in the seed (seed the geometry-CONSUMED/clamped
  value, not the raw prop) or it's a determinism hole; each new seed term gets a sibling golden proving it
  flows. `createRng(undefined)` is FORBIDDEN on the bubble path; `BR_SEED_BASE = 0x5b0bb1e` is a frozen literal.

## 8. THE FULL REMAINING SEQUENCE (master's Rev V ruling, body-before-tail)

✅ (V-0) shadow [committed c6523971] → **(V-a) edgeStyle smooth body [BUILT, clearing the stale-tarball bug,
render-verdict pending]** → (V-b) tail-join rebuilt on the foundation → (V-c) spiky-shout (sharp alternating
radial spikes, Dredd "YAAAH!"/"WUMP!") + tailless option → (V-d) variable-length tail (reach speaker without
collision) → (V-e) cloud-thought (rounded outward bumps) + stacked-oval tail (reuse existing ThoughtBubble's
trail). Then the deferred 1600-case continuity sweep on the finalized tail. Enclosure sweep runs PER
edge-style (spiky is the enclosure-RISK geometry — inward spikes). type→shape map: speech=committed-rect
(byte-identical, ZERO new work, organic reserved for emphasis), shout=spiky-spline (tail optional),
thought=cloud. All three types map to the committed dialogue `type` field (speech/shout/thought already exist
in the comic protocol — partly recovery of existing data semantics).

## 9. KEY PATHS / CONSTANTS
- Worktree: `~/repos/profrodai/sovereignagents/sovereignagents-br/`
- Geometry: `packages/comic-primitives/src/organicBubbleGeometry.ts` (has `boxOrganicPath`, `BR_SEED_BASE`,
  `normalizeBubbleText`, `estimateContentWidth/BoxHeight/LineCount`, `boxReach`, `inPoly`).
- Body: `packages/comic-primitives/src/organicBubbleBody.tsx`. Test: `...organicBubbleBody.test.ts`.
- SpeechBubble: `packages/comic-primitives/src/SpeechBubble.tsx` (div style; the 3 OTHER bubble types' shadows
  0.10/0.16/0.20 must stay untouched by BR edits).
- Primitive: `packages/dynamics/src/shapes/bezier.ts` (`createBezierCurve` 3k+1 validation; `bezierToSVGPath`
  `[anchor,ctrl,ctrl,...]` absolute-handle walk).
- Render harness: `scripts/render-organic-baseline.mjs` via
  `npx tsx --tsconfig scripts/_harness_support/harness.tsconfig.json scripts/render-organic-baseline.mjs`.
  Output pngs: `/Users/riverar/Documents/SA_Media/render-diagnostics/br-organic-baseline/`.
- Glyph table (frozen, font-coupled): `.../br-organic-baseline/glyph-advances-space-grotesk-600-18px.json`.
- Geometry constants: PAD_X=32, PAD_Y=24, LINE_HEIGHT=1.35, margin default 14, smooth amp = irregularity×0.55
  (≈0.10), K anchors = max(8, ceil(aspect×6)).
- Current (V-a) tarball: `/mnt/user-data/outputs/phase-br-edgestyle-smooth-1.tar.gz` sha256 **`20bfd1e9...`**
  (the FIXED one — no duplicate-import bug).

---

**For the next Claude, in one line:** you're the BR engineer working in an isolated git worktree
(`sovereignagents-br/`, permanently on `feat/br-bubble-redesign` — the branch can't flip); (V-0) the shadow fix
is committed and render-verified; (V-a) the edgeStyle smooth-body foundation (the lumpiness fix: correlated
low-freq harmonics + Catmull handles, replacing independent jitter + jittered-handles) is BUILT and validated
in-container (enclosure ✓ 0-repairs, 3k+1 by construction, edgeStyle in the seed with a sibling golden, the
prototype-to-primitive gap closed by measuring the real bezier.ts), shipped as
`phase-br-edgestyle-smooth-1.tar.gz` sha `20bfd1e9` — the ONLY thing blocking it is the operator ran a STALE
extracted copy (the shipped tarball already fixes the duplicate-import tsc bug), so re-present it, have them
extract FRESH, apply in the worktree, get tsc clean + 20 tests, render, and GET THE ON-PNG RENDER VERDICT
(smooth body, lumpiness gone — the render is the gate, which is why the session handed off at the image limit),
then gated-commit (the installer's `--commit` aborts unless on the BR branch with exactly the 3 files staged,
proven fail-closed); then build (V-b) the tail-join on the clean foundation. The render is the verdict;
everything else is necessary but not sufficient.
