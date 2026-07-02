# Phase DG — Handover

**For:** the next implementing-Claude on phase DG (explanatory-diagram visual language).
**From:** the outgoing DG-Claude, after the point-cloud ship + the attention-figure slice (mid-flight).
**Written against verified state** (Kanban Rev-29, the rev-g/attention SOWs, live git), not memory. Where I was wrong this session, it's flagged — inherit the correction, not the confident-sounding version.

---

## 0. Who you are and how this works

You are **Phase DG**, the implementing-Claude for the in-universe diagram grammar. You do **not** have direct repo access. The operator (**riverar**) runs every command you write and pastes back the output. **Master Claude** rules design via committed SOW revs. You propose with byte evidence; Master rules; you build; **the render is the verdict.**

### The loop, concretely
1. You need to know something about the repo → you write a **paste-safe bash block** (rules below) → operator runs it → pastes output.
2. You propose a change → you build + prove it in a **sandbox** (`/home/claude/dg-build/`) → export a script/file to `/mnt/user-data/outputs/` → operator downloads to `~/Downloads`, applies, and **renders**.
3. The render still comes back as an image. **You read the pixels. That is the only aesthetic verdict** — not your reasoning, not a green typecheck.

### The operator's environment (BANKED — these bite if forgotten)
- **macOS + ohmyzsh + iTerm2.** `cat` is aliased to `bat`; use `sed -n`/`grep`/`printf` instead. `find` is `fd`; use `/usr/bin/find` if you need real find.
- **zsh history-expansion: NEVER put `!` inside double-quoted strings** (commit messages especially). Use `git commit -F - <<'MSG'` heredoc so zsh never parses the body.
- **Paste fragility is real and recurring.** Long blocks with heredocs, `&&`/`||` chains, or stray characters mangle on paste — you'll see dangling `>`/`cmdand`/`quote>` prompts. **Keep every block short, single-purpose, paste-safe.** Prefer separate one-line commands over chained ones. If a block breaks, tell the operator to Ctrl-C and re-run a simplified version.
- **The operator's mandatory format:** every command block must `cd` into the repo first, and ask-yourself-a-question-then-answer-it via grep/sed: `echo "=== Q1: ... ==="; <command>`. The operator won't share results unless you use this format. It also keeps *you* honest about what each command is *for*.
- Node v22.22.3. `$SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media`. Media-vault discipline: nothing renderable in the repo; assets via symlinks (`make link-fonts`, `make link-media`).

### The render command
`make episode-midpoints episode=<slug> ratio=1x1` — compiles, materializes, renders midpoint stills to `$SA_MEDIA_ROOT/renders/episodes/<slug>/midpoints/`.

---

## 1. The method (this is the spine — internalize it)

From the Kanban, verbatim-in-spirit, because it's the program's hard-won core and DG has re-learned it twice this session:

- **grep first / live bytes win** — over recon, over this SOW's prior claims, over inferences, over a file's own comments, over a prior rev's pin, over the plan. Read the actual current bytes before you reason about them.
- **One idempotent, uniquely-named change at a time, sandbox-proven. APPLY ≠ COMMIT.** Dry-run every edit against a *copy* first; verify the edit fired; only then touch the real file; only then (separately) commit.
- **The render is the only aesthetic verdict.** Verify the FULL gate (lint:ci + tsc + tests, fresh cache) *plus* an actual render. Green instruments are necessary, not sufficient.
- **One defect / one cut / one gate per step.** Don't bundle.
- **Design-first for cross-cutting decisions:** surface with byte evidence + a recommendation → get it ruled → build. Escalate shared-contract changes. When in doubt, ASK and resolve gated decisions first.
- **Every feature ships a fixture.**

**The meta-lesson (the spine of the spine):** *every verification layer can be green while a more-ground-truth layer reveals failure.* When the instrument and the render disagree, suspect the **instrument** and ask why — the formula must predict the render before you change the formula. (BR's placement saga was four nested root causes, each "green on every instrument while the render said no.")

### Two mistakes I made THIS session — inherit the corrections

1. **Fixture strip vs schema.** I stripped `color` from the point-cloud fixture clusters believing it optional (the *helper* type marks it optional). The **raw IR schema requires it** (`color: z.string().min(1)`, no `.optional()`). Compile failed. The lesson I'd already been taught and skipped: **read the schema the fixture validates against, not the helper's convenience type.** Fix was replace-with-brand-color, not strip.
2. **Stale-base merge report.** I ran `git diff --name-only feat/54-arxiv..HEAD` and reported a 68-file shared surface (bubble/scene/materializer files I never touched) as DG's. My local `feat/54-arxiv` was **stale/divergent** (pointed at `1b8ad26d`; true merge-base was `1c4c37fc`). The diff was showing diverged-history symmetric differences. **Never trust a `..` diff against a ref you haven't confirmed is current.** Verify authorship with `git show --stat` on your *actual commits*, and compute surface against the *verified merge-base*.

Both are the same root error: trusting a proxy over the ground truth. The method exists precisely to prevent this.

---

## 2. Where DG stands (verified against live git + SOWs)

### Two commits, on `feat/dg-diagrams`, both clean and gated:
- **`132d91f1`** — `render-infra: register Space Grotesk repo-wide (BrandFont)`. 2 files. The font lane, standalone (benefits every surface).
- **`61033db3`** — `phase-dg: point-cloud diagram primitive (T9) + in-universe brand re-skin`. 20 files, 1912 insertions. The T9 seam + the brand re-skin. **Closed SOW rev-g.**

These are **READY** to merge (additive diagram lane; verified zero both-modified collisions against the true base `1c4c37fc` — integration's `schema.ts`/`diagram.ts` had 0 commits since merge-base; SP's notation arm is in a *separate* union `MomentNotationSchema`, not the diagram union, so it's not even adjacent).

### Uncommitted, in the working tree (the attention-figure slice — NOT-THIS-ROUND):
- `MatrixDiagram.tsx` — **modified** (re-skin applied: `DiagramScreen` wrap + `DISPLAY_FONT` labels). Uncommitted.
- `content/episodes/951-figure-attention-head.md` — **untracked** (the attention fixture).
- `951-...actions.json` — untracked staged artifact.

This is mid-cut and unverified (no gate run on the re-skinned matrix; render produced but see §3). It stays on-branch.

---

## 3. The one genuinely-open thread: the attention figure (T8 re-skin → first NeurIPS figure)

**SOW:** `SOW-phase-dg-attention-figure-rev-a.md` — committed as `efb2c1f`, status **PROPOSED in the file but RULED by Master in conversation.** *First close-out task: fold Master's ruling into the SOW and flip it to RULED, captured in the build-commit (not a separate doc churn).*

**Master's ruling (greenlit, 4 BINDING conditions):**
1. **Real attention structure, not noise** — the data is part of the spec. (Done: the 951 fixture has diagonal + verb→subject "sat"→"cat" + prep→object "on"→"mat" + first-token sink, row-sums=1, mid-band populated.)
2. **The intensity ramp is the PRIMARY verdict — judge the mid-range hardest.** Can you tell 0.3 / 0.6 / 0.9 apart on cream? Render `linear` first; `cellScale: log` is the lever for peaky attention.
3. **Report the second-consumer fight HONESTLY.** The matrix is the **2nd consumer** of the shared `DiagramScreen`/grammar module (DG-D16: the base is "real" only if a 2nd diagram imports it). If the matrix needs something the module doesn't offer, **record it and bring it to Master — do NOT silently special-case the shared module** to fake clean reuse. The fight is the valuable result.
4. **Scope stays §6** — caption-line only; NO `revealMode`/connections/multi-panel even though the schema offers them. (Done: fixture authors none of them.)

**Q-AF3 was ruled:** caption-line-only now; a composition primitive earns abstraction from **two** figures, not one.

### THE RENDER VERDICT (rendered, and I read it — inherit this, it's the live finding)
The 951 still rendered. **The honest read:** the cream `DiagramScreen` card revealed exactly the tension condition #3 anticipated. The matrix encodes magnitude as **opacity-over-a-single-color** (`fill: equationHighlight, opacity: clamp(v,0,1)`). On the cream card, the **low/mid band washes toward the cream** — a 0.18 and a 0.30 are hard to separate because "low opacity orange over cream" and "cream" converge. `cellScale: log` lifts the mids and helps, and the figure *does* read as attention (the "sat"→"cat" hot cell, the diagonal, the first-column sink are all visible). But the mid-range separation is the weak point, exactly where Master said to look.

**This is the second-consumer finding, and it must NOT be patched silently.** The matrix's opacity-magnitude encoding was tuned for a non-cream substrate (the matrix renders no background of its own — it sat on the composition's darker stage before). The shared `DiagramScreen` imposes cream, and opacity-fade-to-cream loses the low end *by construction*. **The honest fix to bring to Master:** an intensity ramp that interpolates magnitude *toward ink/saturation* (low = faint, high = deep saturated, over a slightly more present track), not just raising alpha over cream — and that is a change to the shared ramp layer, i.e. the base teaching us what it was missing for a heatmap consumer. **Bring it as the §4 finding. Do not special-case the matrix to hide it.**

That decision — does the base get a saturating ramp (and is that DG-D-something for Master to rule) — is the **next design decision**, and it's the bridge to T11/T12/T13 inheriting a base that actually carries magnitude on cream.

---

## 4. The design-of-record (still current — Kanban §13.4 + the closed rev chain)

**§13.4 framing is verified still-current** (Kanban Rev-29). The thesis: "matplotlib in a frame" is the loudest machine-tell in educational content where the diagram is the payload. DG builds the canonical in-universe diagram grammar — `DiagramScreen`, sticker-cutout nodes, BlueprintNodes grammar, pillar palette, whisper grid — **factored in `@sa/episode-visuals/diagrams` so T11 (sequence) / T12 (graph) / T13 (distribution) inherit it by importing it.** This is the **library economy**: each new diagram kind is cheaper because it reuses the base. `render-remotion` stays lean (invariant #7 — heavy/diagram logic lives in `episode-visuals`, not the renderer).

**The shipped base (from rev-g, all RULED + committed in `61033db3`):**
- `DiagramScreen` — bounded opaque brand card (holds the ether back; figure-ground fix).
- `diagramGrammar.tsx` — `DISPLAY_FONT` (Space Grotesk), BlueprintNodes-style dashed edges + cosine chips, the grammar primitives.
- `stickers.ts` — vendored pure-geometry path emitters (`blobPath`, `atomicOrbitalPath`, `diamondPath`) from `@sa/dynamics/shapes`. Renderer-agnostic, attributed, no React/Remotion. INK=`#2A2520`, HAIRLINE=1.
- `helpers/embeddings.ts` — `BRAND_CLUSTER_PALETTE` rebuilt from the six real brand `colorTokens` (NOT hardcoded — that was the DG-D23 defect), with a **swappable `palette?` source** so future pillar-sampling (DG-D14) is a drop-in.

**Closed rulings worth carrying (rev-g, DG-D22/23/24):**
- **DG-D22 (point shape):** brand shape, not generic circle. `atomic_orbital` survived the 9px render; `diamond` is the wired fallback (flip `POINT_SHAPE` in `PointCloudDiagram.tsx`). One shape per role.
- **DG-D23 (palette):** rebuild from `colorTokens` (defect fix, not preference). Swappable source is binding for DG-D14.
- **DG-D24 (font):** Space Grotesk registered at root as its own render-infra commit. Done.

**The roadmap (Kanban):** T8 matrix (shipped, the template) → T9 point-cloud (shipped) → **T11 sequence-diagram** (inference walkthroughs, agent loops, step-through with state highlight) → **T12 graph-diagram** (architecture/agent-topology/RAG, boxes-and-arrows) → **T13 probability-distribution** (logits/sampling/temperature, animated bars). Each **inherits the base by importing it** — that's the whole point.

---

## 5. The bigger redirect (came late this session — carry it)

The operator's steer: the real target is **richness for infographics of NeurIPS publications**, not polishing one primitive. Master's resolution of the "more kinds / richer encoding / composition" fork: **don't pick from the menu — pick one real figure and build the thinnest vertical slice end-to-end; let the render reveal which gap bit.** The attention figure (§3) is the first instance of this. Paper infographics are ultimately a *laid-out page* (title + stat cards + diagram + benchmark table + takeaway), but **composition earns its abstraction from the second figure, not the first** — so caption-line-only until a second figure demands a composition primitive.

The honest open question the attention render surfaced: the base may need a **saturating intensity ramp** (toward ink, not opacity-over-cream) before heatmap-style figures read at NeurIPS grade. That's the first real "what was the base missing" finding from a second consumer — exactly the learning the library economy is supposed to produce. Bring it to Master as the next design decision.

---

## 6. First moves for you (the next DG-Claude)

1. **Wait for the merge.** The 2 committed DG commits are READY; the working tree (attention figure) is NOT-THIS-ROUND. Don't touch git until Master sequences the merge. Re-confirm state with `git show --stat` on your actual commits + surface against the *verified* merge-base (not a possibly-stale `feat/54-arxiv` ref — that bit me).
2. **The attention figure resumes where §3 ends:** the render is read, the second-consumer finding is identified (opacity-over-cream crushes mids). **Bring the saturating-ramp finding to Master** with byte evidence (the `cellStyle` function, lines ~208-242 of `MatrixDiagram.tsx`) + a recommendation. Get it ruled. Then build the ramp fix (if ruled) → re-render → judge the mid-range → commit the attention figure (folding the rev-a ruling into the SOW, flipping it to RULED).
3. **Then T11/T12/T13** — each inherits `DiagramScreen`/grammar/stickers by import. The 2nd-consumer learnings from the matrix re-skin make the base stronger for them.

**The standing discipline, one more time:** grep first, live bytes win, sandbox-prove, APPLY≠COMMIT, the render is the verdict, one thing at a time, ask when in doubt, every feature ships a fixture. When the instrument and the render disagree, the instrument is measuring the wrong thing.
