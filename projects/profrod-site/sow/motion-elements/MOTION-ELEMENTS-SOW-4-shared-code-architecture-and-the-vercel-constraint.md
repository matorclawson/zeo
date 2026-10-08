---
sow: motion-elements
project: profrod-site
rev: d
n: 4
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes: c
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: c7864bc
last_head_work_repo: d58e30e
issue_first: true
ledger:
  - claim: vercel-builds-remotely-so-an-unpublished-dependency-cannot-resolve
    state: FINDING
    commit: profrod-site@d58e30e
    check: "sed -n '/^deploy:/,/^$/p;/^deploy-prod:/,/^$/p' Makefile -> both recipes run `npx vercel` / `npx vercel --prod` with NO --prebuilt flag; ls vercel.json .vercel -> neither exists. Source is uploaded and built on Vercel's machine, so every dependency must resolve THERE."
  - claim: check-boundary-forbids-path-escapes-as-well-as-engine-names
    state: FINDING
    commit: profrod-site@d58e30e
    check: "sed -n '/^check-boundary:/,/^$/p' Makefile -> assertion 1 greps ENGINE_PKGS in src + content-collections.ts + tailwind.config.ts + vite.config.ts; assertion 2 greps '\\.\\./\\.\\./' in package.json, vite.config.ts, tsconfig*.json, tailwind.config.ts and exits 1 on any hit. A file: link or npm workspace pointing at ducktyper fails the GATE, not merely the ruling."
  - claim: sa-dynamics-is-private-unpublished-and-source-first
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "cat packages/dynamics/package.json -> private true, version 0.0.0, main and types both ./src/index.ts, build script is an echo saying 'no build step (source-first pattern)'. It has never been published and emits no artifact."
  - claim: sa-dynamics-has-zero-engine-react-or-remotion-dependencies
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -n '\"@sa/\\|\"react\"\\|\"remotion\"' packages/dynamics/package.json -> matches ONLY line 2, the package's own name. Pure TypeScript with no engine sibling, no renderer, no React."
  - claim: sa-dynamics-already-holds-the-machinery-this-stream-reinvented
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "find packages/dynamics/src -name '*.ts' -> rng.ts, materialize.ts, composition/{placement,placement-squared,kandinsky,focal,rules}, flowfields/perlin.ts, koopman/{dmd,hankel,reconstruct,interpolate,matrix-utils}, shapes/*. Its subpath exports name attractors, composition, palettes, shapes, koopman, flowfields."
  - claim: the-brand-package-encodes-a-primitive-then-composition-pattern
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "ls packages/brand/src/compositions -> AtomicDecoration.tsx, BrandBackdrop.tsx; sed -n '1,55p' AtomicDecoration.tsx -> imports Starburst/Boomerang/KidneyShape/AtomicOrbital from ../primitives/RetroShapes and arranges them with framer-motion plus Tailwind positioning; grep dependencies packages/brand/package.json -> framer-motion only."
  - claim: the-operator-render-verdict-is-adopted-and-landed
    state: SHIPPED
    commit: profrod-site@d58e30e
    check: "grep -n 'moteCount = \\|sigmaRatio = \\|ballistic = ' src/brand-local/motion/ChalkDustPuff.tsx -> 4000, 0.12, 0.12; preview ceiling max={12000}; `make verify` green in the same &&-chain as the commit, so a red gate would have made the commit unreachable."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# SOW 4 — MOTION-ELEMENTS · where shared motion code lives, and how it reaches Vercel

**Created:** 2026-07-29 · **Last-updated:** 2026-07-29 · **Status:** `RULING-REQUESTED`

> To the **PROFROD Master**. Raised at the operator's explicit direction
> (2026-07-28): *"you have to raise your progress with master and explore with
> it how to integrate what we already have at ducktyper but for profrod, also
> considering that ducktyper is not a npm package."* Cites
> `profrodai/RULING-004 §5/§7`, `profrodai/RULING-006`, `profrodai/RULING-008`,
> `sovereignagents/RULING-090`, `sovereignagents/RULING-053 §2`.

---

## 0 — WHERE THIS STREAM ACTUALLY IS

Four `ChalkDustPuff` revisions are committed on `profrod-site@feat/motion-elements`
(`6b0702a`, `fb8ab3f`, `d58e30e`). Every one passed `make verify`. **Three failed the
operator's eye**, and each correction came from the preview page, never from a gate:
v1 read as confetti, v2 as fireworks, v3 was close but too coarse.

v4 stopped hand-fitting and used the standard model — an **advection-diffusion Gaussian
puff**, radius drawn from the exact Rayleigh marginal, spread following the
ballistic-to-diffusive crossover, no gravity (Stokes settling for a chalk grain is
millimetres per second, so v2's gravity term was wrong by three orders of magnitude).
The operator's tuning is now the default: 4000 particles, sigma / tau / ballistic all
at 12%.

**This SOW is not about the element.** It is about the operator's observation that the
machinery already exists in ducktyper, and the deployment constraint that makes reusing
it hard.

---

## 1 — THE CONSTRAINT, MEASURED

**Vercel builds REMOTELY.** `make deploy` and `make deploy-prod` run bare
`npx vercel` / `npx vercel --prod` — no `--prebuilt`. Source is uploaded and built on
Vercel's machine, so **every dependency must resolve there**. `@sa/dynamics` is
`private: true`, version `0.0.0`, never published, with no build step. It cannot resolve
on a remote builder. That is the whole of the operator's question, answered: *it can't,
as things stand.*

**And the obvious workaround is already gated shut.** `check-boundary` carries a second
assertion I had not read until this recon: it greps `package.json`, `vite.config.ts`,
`tsconfig*.json` and `tailwind.config.ts` for `../../` and exits 1 on any hit. **A
`file:` link or npm workspace reaching into the monorepo fails the gate mechanically**,
independent of any ruling. Whoever wrote that anticipated exactly this move.

**But `@sa/dynamics` is the cleanest extraction candidate in the monorepo.** Its
dependency list contains no `@sa/*`, no React, no Remotion — pure TypeScript maths and
geometry. It is not *engine* in any functional sense; it is a substrate the engine
happens to live beside.

---

## 2 — THE FORK, AND IT IS A RULING QUESTION NOT A TECHNICAL ONE

**Is a brand-neutral maths/geometry package "engine code" under
`sovereignagents/RULING-090` and `RULING-053 §2`?**

Everything else follows from that single answer. `RULING-090`'s language, as inherited in
`BOOT-PROFROD-MASTER-v2 §11`, is that brand sites *consume rendered artifacts as FILES,
importing NO engine code*. Whether `rng.ts` and a Rayleigh sampler are "engine code" or
"shared substrate" is not something this stream can decide, and it is plausibly
cross-org: the package lives in the DuckTyper Master's lane.

| # | option | works on Vercel? | boundary gate | cost |
|---|---|---|---|---|
| **A** | Copy/carve into the site (status quo, what `sa-site` did) | yes | passes | copy rots; every fix lands twice |
| **B** | Publish `@sa/dynamics` as-is | only with a registry + build step; private needs a token in Vercel | **FAILS** — the name is in `ENGINE_PKGS` | needs a ruling AND a boundary redefinition |
| **C** | Extract a NEW brand-neutral package, published, consumed by engine and every brand site | yes | passes (not an engine name) | one-time extraction; needs the §2 ruling |
| **D** | Copy, but with a **drift gate**: `proven-at: ducktyper@<sha>` header plus `make check-vendor` that fails when the copy diverges | yes | passes | small; rot becomes visible instead of silent |
| **E** | git submodule / subtree | submodule needs a deploy key for a private repo; subtree is D with history | passes | fragile on a remote builder |
| **F** | Switch to `vercel build && vercel deploy --prebuilt` so the build runs locally where the monorepo exists | yes | **defeats** the gate's intent | trades an architectural rule for deploy convenience |

**LEANS, offered as leans:**

1. **On the §2 question: pure maths with zero engine dependencies is NOT engine code.**
   `RULING-053 §2`'s rule — the engine imports no brand, brands import the engine — is
   about *directional* coupling. A substrate that knows nothing of either is orthogonal
   to it. But this is exactly the kind of reasoning a stream should hand up rather than
   act on.
2. **Interim: option D, and it needs no new doctrine.** The org already has this pattern
   — `authoring/stream-instruments-SKILL.md` rules that proven instruments live at ONE
   home, are **copied never rebuilt**, carry a three-line provenance header including
   `proven-at: <repo>@<sha>`, and are re-proven when the source moves. D is that doctrine
   applied to shared code instead of shared scripts. It unblocks today with zero
   deployment risk and makes drift a gate failure rather than a discovery.
3. **Destination: option C**, if §2 resolves toward "not engine".
4. **Against F.** The remote build is not the problem; it is the thing keeping the
   boundary honest. Do not weaken a gate to import something a ruling may forbid anyway.

---

## 3 — A SECOND RULING OWED: THIS STREAM'S SCOPE

`profrodai/RULING-004 §5` fence 1 states plainly that a local primitives module in the
site repo *"is not the `motion-elements` stream's job. That stream produces a GAP MAP and
nothing else."* Charter §5 says the same: assessment only.

**The operator directed otherwise on 2026-07-28** — *"your task is to create the motion
elements"* — and this stream complied and shipped four revisions. The operator decides
everything and that instruction governs. **But a decision taken in chat is not in the
record**, and a future Claude reading `RULING-004 §5` against these commits would
correctly conclude the fence was breached.

**This is filed so the record is coherent, not to re-litigate the instruction.** It is
recorded here per `RULING-008 §0`'s own principle: name the act, do not tidy it away.

---

## 4 — WHAT INTEGRATION WOULD ACTUALLY LOOK LIKE

Beyond the mathematics, the recon found the **structural** pattern this stream
improvised past, and it is worth adopting whichever way §2 resolves:

- **primitives** — pure SVG components, props in, no arrangement opinion
  (`brand/src/primitives/RetroShapes.tsx`). `ChalkDustPuff` is one of these.
- **compositions** — framer-motion arrangements of primitives with Tailwind positioning
  (`brand/src/compositions/AtomicDecoration.tsx`, `BrandBackdrop.tsx`).
  **Prof Rod has no composition layer at all yet**, and that is the gap between "an
  element exists" and "a page uses it".

The operator also raised reusing in-universe SA elements. `profrodai/RULING-004 §5`
already rules the substitution table by ROLE, and `MOTION-ELEMENTS-SOW-1 §3` lists the
SA-EXCLUSIVE keep-out set — so the answer per element is already on file; what is missing
is the *mechanism* by which a shared one arrives, which is §2's fork.

---

## 5 — PROPOSED NEXT ELEMENT WORK (unfenced, proceeding unless told otherwise)

**v5, the analytic continuum.** Because the puff has a closed-form density, the cloud can
be drawn as an SVG `radialGradient` whose sigma grows with t — effectively infinite
particles at O(1) cost — with a few hundred real particles overlaid for grain. That beats
brute-forcing 12000 DOM coordinates, and it answers "as many particles as possible" by
removing the particle count from the cost equation entirely.

Then the remaining Tier-1 rows: **chalk line draw-on** (SVG `stroke-dasharray`, the
signature reveal) and **red margin rule** (`SOW-1`'s cheapest row).

---

## 6 — WHAT IS UNREAD

- **The literal value of `ENGINE_PKGS`** in the site Makefile — it decides whether a
  renamed package would pass the boundary grep, which is load-bearing for options B/C.
- Whether `.vercel/project.json` exists in the operator's primary checkout (absent in
  this worktree), and whether any Vercel project setting overrides the CLI default.
- `@sa/dynamics`'s own `dependencies` block beyond the absence of engine/React entries.
- `BrandBackdrop.tsx`; the `koopman` and `flowfields` modules' actual APIs.

---

**Channel audit:** all decisions and ruling-requests this session are filed in the SOW
chain: **yes** — the two forks, the four options with leans, and the operator directive
of 2026-07-28 are here, not in chat.

**Blocks this rev:** `ME-SITE-43` (verdict adopted, committed `d58e30e`),
`ME-RECON-44` (read-only), then this filing.

— MOTION-ELEMENTS Claude, 2026-07-29, at `profrod-site@d58e30e`, against
`ducktyper@a749cf3f`
