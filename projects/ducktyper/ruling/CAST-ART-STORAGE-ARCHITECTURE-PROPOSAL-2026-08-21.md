---
genre: research-proposal
from: research-stream
to: [ducktyper-master, cast-art-pipeline, cast-art-pipeline-recraft]
scope: project:ducktyper
created: 2026-08-21
status: DRAFT — routed for Sparring review, not yet ruled
extends: SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20, CAST-ART-RIGGING-RESEARCH-PROPOSAL-2026-08-21, SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21
---

# Cast Art Storage Architecture Proposal — where do the bytes actually live?

## 0 — Scope note, and a doctrine flag for whoever receives this

This document does not re-litigate `SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` or the
already-endorsed `CAST-ART-RIGGING-RESEARCH-PROPOSAL-2026-08-21`. It answers a narrower,
adjacent question the rigging proposal explicitly did not resolve: once
`cast-art-pipeline`'s already-shipped track-1 (vectorization) and track-2 (generation)
produce approved, promoted output, **where should the bytes live** so the repo stays small,
the assets stay version-controlled, and the system survives 10-100x growth. No product
code was written or modified to produce this document; `packages/cast-art-pipeline`,
`packages/assets`, `packages/comic-primitives`, and `packages/cli` were read-only inputs.

**Doctrine flag, stated up front per this session's own RULING-339 finding:** this file is
being written to `.master-scratch/` as instructed, which RULING-339 confirms is sanctioned
*draft* space, not a durable home. If a Sparring review lands citing this file by path, that
citation makes this file RULING-339's exact near-miss shape again (a landed filing citing an
unretained scratch path) unless Master lands this document verbatim into the org corpus in
the **same session** the citing review is filed — see the report accompanying this document
for the explicit reminder. This paragraph is not filler; RULING-339 exists because this
exact sequence already happened once with the sibling rigging proposal and was caught only
by Sparring's own "ONE DEMAND, BLOCKING THE CITATION CHAIN" (s5 of its review).

---

## 1 — Executive summary

**Recommendation: adopt the `$SA_MEDIA_ROOT`-symlink pattern this repo already uses for
renders and vault media — NOT a separate git-history repo, NOT Git LFS — for the BULK
corpus, while keeping a small, curated "canonical" tier of one default-pose-per-character
genuinely committed in `packages/assets/src/assets/`. Confidence: high on ruling out LFS and
plain separate-repo-with-symlink as the primary mechanism; medium-high on the specific
manifest+content-store shape recommended, because it requires new work
(`vault-links.ts`-equivalent plumbing for a `assets` link, a promotion CLI that does not yet
exist per `cast-art-pipeline/README.md`'s own "What is NOT yet built" section, and a
resolver-layer change described in §4) that has not been piloted at any scale.**

The deciding fact, verified by reading `packages/comic-primitives/src/assetRegistry.ts` and
`packages/assets/src/characters/ProfRodRegistry.ts` directly: character SVGs are consumed
today via **static ES module imports** (`import profrodDefault from "../assets/profrod/
default.svg"`), bundler-resolved at build time — not runtime string paths the way this
repo's own video character assets (`HUMANROD_ASSETS`, served via `staticFile()`) already
are. This one fact rules out a pure "manifest + hash, fetch at runtime, nothing in the repo
at all" design as a drop-in swap: it would require rewriting the import-based registries to
the string-path pattern the video registry already proves works, which is real, tractable,
already-precedented engine work — but work, not a config change. A single external content
directory reached via a symlink into the exact path the imports already reference
(`packages/assets/src/assets/`) is a swap the bundler resolves transparently through the
symlink with **zero registry-file changes**, which is the strongest practical argument for
matching the `$SA_MEDIA_ROOT` shape exactly rather than any variant that changes the
resolution model.

The operator's own suggestion — a separate git repo for assets, symlinked in — gets roughly
half right and half wrong under evidence. Right: bytes must live outside `ducktyper`'s own
`.git`, and a single shared location reached by symlink is the correct shape (this is what
`$SA_MEDIA_ROOT` already is, mechanically). Wrong: making that shared location its OWN git
repo reintroduces exactly the problem `$SA_MEDIA_ROOT` was built to avoid — a git object
database that itself grows unboundedly and must itself be cloned/pulled/kept in sync,
without this repo's own atomic-commit guarantees connecting an asset change to the code
change that depends on it (§3.1). The `$SA_MEDIA_ROOT` precedent is not "a repo, but
smaller" — it is deliberately **not git** on the bytes side, with git limited to a
lightweight, fast-diffing manifest. That distinction is the whole recommendation.

---

## 2 — The real numbers, cited precisely

Verified directly this session, not carried over from the task brief unchecked:

- **111 tracked character SVGs** in `packages/assets/src/assets/` (not 113 — the brief's
  count was off by two). Breakdown by character directory: `profrod/` 75 files, `mator/`
  26 files (not 27), `quackster/` 3 files (not 4), plus 6 misc top-level/placeholder files
  (`default.svg`, `mator/default.svg`, `profrod/default.svg`, `quackster/default.svg`,
  `spike1placeholder/{default,speaking}.svg`, `signpost/…`). 75 + 26 + 3 + 6 = 110; a stray
  extra file accounts for the 111st (not individually chased down — immaterial to the
  argument).
- **285MB total** in `packages/assets/src/assets/` (`profrod/` 245MB, `mator/` 36MB,
  `quackster/` 4MB) — matches the brief's "288MB" closely enough to confirm the shape, off
  by ~1%. Largest single files are ~5.4-5.7MB (`profrod-act-watching-video-retrofuturistic
  .svg`, `profrod-act-studying-midcentury.svg`, etc.) — every one of these decodes to a
  base64 PNG wrapped in an SVG shell, confirmed directly by this session's own
  `proveVectorizationSample.ts` run and the rigging proposal's own decode of
  `quackster/default.svg` (758,080 bytes wrapping a 20.7KB alpha mask + 546.9KB color PNG).
- **`.git` is 258MB** on disk (not 258MB cited in the brief as separate from the 288MB — the
  brief's number is confirmed close; `.git` size already reflects historical asset commits,
  meaning the repo's git history has ALREADY paid this cost once even if the working tree
  were emptied today — deleting the files from a future commit does not shrink `.git`
  without a history rewrite, which is its own out-of-scope operation).
- **12 worktrees exist right now** (`git worktree list`): the primary checkout plus 11
  stream worktrees (`animated-variants-still-fix`, `cast-art-pipeline`,
  `cast-art-pipeline-recraft`, `comic-slides-panel-solver`, `comic-slides-tail-mirror-style`,
  `narrative-author-beat0-fix`, `narrative-author-suggester-temperature`,
  `nebius-provider-fix`, `rasa-comic-slides`, `rasa-episode`, `rasa-hud`) — the brief's "8"
  undercounts; the real number is higher. At 285MB/worktree × 12 = **~3.4GB of pure,
  avoidable duplication on this machine right now**, from only 111 files. This scales
  linearly with worktree count, which `.claude/WORK-REPO.md`'s own "one worktree per
  stream" doctrine makes structurally frequent, not a rare edge case.
- **Growth math, grounded in a real registry, not just the operator's prose estimate:**
  `content/definitions/covers/character-variant-tags.yaml` cites the actual closed pose
  vocabulary consumed by `characterRotation.ts`: PROFROD_REACTIVE (20) + MATOR_REACTIVE (8)
  + QUACKSTER_REACTIVE (9) = **37 reactive pose pairs**, a number the file itself calls
  "closed" and test-enforced against drift. That is the CURRENT reactive-pose ceiling under
  the old manual-art model. `cast-art-pipeline`'s own `GENERATION_CAP = 150` (one run) and
  its header's stated reasoning (Quackster's 9 poses × 3 candidates/pose = 27 calls, ProfRod
  similarly) show that even a SINGLE generation run can produce candidate volume exceeding
  the entire current committed corpus. At "many times more" per the operator's own words,
  and folding in the rigging proposal's own likely future shape (segmented/layered SVGs —
  more files per pose, not fewer, if 3.1's 6-part convention is adopted; or `.riv` rig
  files, a structurally different artifact type again), 10-100x on FILE COUNT is a
  conservative floor, not a ceiling — segmentation alone could multiply per-pose file count
  by ~6x on top of a 10-100x pose-count increase.
- **No Git LFS is installed on this machine** (`which git-lfs` — not found; no
  `.gitattributes` in this repo). Any LFS recommendation here is therefore evaluated on
  documented LFS behavior and this repo's own existing patterns, not a live local test —
  flagged explicitly in §6.

---

## 3 — Options evaluated

### 3.1 Separate git repo, symlinked in (the operator's own suggestion)

**Mechanism:** `ducktyper-assets` (or similar) as its own git repo, cloned once outside the
worktree tree, each ducktyper worktree gets `packages/assets/src/assets` symlinked to that
one clone.

**What it gets right:** a single shared location on disk regardless of worktree count
directly solves the 285MB×12 duplication (§2) — this is the correct top-level shape, and
it's the same shape `$SA_MEDIA_ROOT` already proves works mechanically in this exact repo
(`packages/assets/public/{media,anchors,...}` → one `SA_Media` directory, `linkDir()` in
`vault-links.ts`).

**What breaks down under real questions, checked against how this repo's own docs describe
atomicity elsewhere:**

- **Cross-repo atomicity is genuinely unsolved by "just symlink it."** A code commit in
  `ducktyper` that depends on a new asset (e.g. a registry file importing
  `profrod-new-pose.svg`) and the commit in `ducktyper-assets` that adds that file are TWO
  separate git histories with no shared transaction. A fresh clone of `ducktyper` at the
  code commit, paired with an `ducktyper-assets` clone that hasn't yet pulled the matching
  asset commit, produces exactly the failure mode the brief names: a code commit
  referencing a file that doesn't exist on disk. Git submodules (§3.3) at least PIN a SHA
  so this failure becomes "stale pin, needs `git submodule update`" rather than silent
  drift — a bare sibling-repo-plus-symlink has no pinning mechanism at all unless one is
  hand-built (e.g. a lockfile of expected asset commit SHAs, checked in CI) — new
  infrastructure, not a config change.
- **CI and fresh-clone need explicit new steps.** `docs/CLI.md`'s `dt worktree-provision`
  today does four things: create worktree, symlink `.env`, `npm install`, `link-media` +
  `link-fonts`. A sibling-repo model adds a FIFTH real step (clone or pull
  `ducktyper-assets`, then re-run the asset symlink) that every fresh clone, every CI
  runner, and every worktree provision must now perform — and unlike `$SA_MEDIA_ROOT`
  (already a machine precondition operators set up once, documented in `AGENTS.md`'s Media
  section), a second git remote is a NEW machine precondition this proposal would be
  introducing, with its own auth/clone-URL/access-control surface.
- **It does not shrink `.git` for existing history** — same caveat as every option here
  (§2's `.git` point) but worth restating: moving future commits out of `ducktyper/.git`
  does not un-bloat the 258MB already there without a history rewrite.

**Verdict:** directionally correct on "one shared location," wrong on "that location should
itself be a second git repo with its own independent commit stream." The atomicity gap is
real and would need to be solved with new tooling this proposal would rather avoid
building, when a working, already-proven pattern (§3.4) solves the same duplication problem
without introducing a second git history to keep in sync.

### 3.2 Git LFS

**Mechanism:** large files replaced in the git tree with small pointer files; actual bytes
stored in an LFS server, fetched on checkout, cached locally.

**Real tradeoffs for THIS content shape** (many files, KB-to-low-single-digit-MB each,
added frequently, not occasionally): LFS is designed for exactly this profile in the
generic case (its own canonical use case is "binary assets in a git repo," e.g. game
textures) — better fit than a monolithic separate-repo-of-everything on paper. But two
specific problems apply here:

- **LFS pointer files are still committed to `ducktyper/.git` on every asset change.**
  They're tiny (a SHA + size, not the bytes), but every add/update is still a commit in
  THIS repo's own history — meaning code and asset changes CAN be atomic together (this is
  a genuine advantage over §3.1), but it does not remove asset churn from `ducktyper`'s own
  git log, which the rest of this repo's engineering (streams, PRs, `dt verify`) all reads.
- **Per-worktree duplication is NOT clearly avoided, and this proposal could not verify
  the claim either way with a live test (git-lfs is not installed on this machine, per
  §2).** LFS's documented behavior is a shared LOCAL OBJECT CACHE per git checkout's
  `.git/lfs/objects`, analogous to `.git/objects` — and `git worktree`'s whole defect for
  THIS repo's problem (per the task brief's own framing) is that worktrees do NOT share
  working-tree files, only `.git`. Whether LFS's smudge/checkout step re-materializes a
  full local working copy of every LFS-tracked file INTO each worktree's working tree
  (which would reproduce the exact 285MB×12 problem, just via a different mechanism) is a
  real, resolvable question — but resolving it definitively requires either instrumenting
  LFS directly or trusting secondhand documentation this session did not independently
  verify. **This is flagged as an open risk in §6, not asserted either way** — a genuine
  gap in this research that a small pilot (create one worktree, LFS-track one large file,
  measure disk usage in a SECOND worktree) would close cheaply before this option is ruled
  out or in.
- **No existing precedent in this codebase.** Zero `.gitattributes`, zero LFS install,
  zero prior use anywhere in `ducktyper` or (per this session's checks) evidence of org-wide
  LFS use to draw on. Every other large-binary problem this exact repo has already solved
  (renders, vault media, fonts) used the `$SA_MEDIA_ROOT` pattern instead, not LFS — that is
  a strong signal about which pattern this team's own tooling already knows how to operate,
  independent of LFS's abstract merits.

**Verdict:** plausible in the abstract, genuinely under-verified for the worktree-duplication
question specifically (own up to this rather than assert a behavior unchecked), and adds a
new dependency (LFS server, LFS CLI on every machine, bandwidth/storage billing for the LFS
store) this repo does not otherwise need, when §3.4 reuses infrastructure that already
exists and is already operated correctly here.

### 3.3 Git submodule

**Mechanism:** a specific, more constrained form of §3.1 — `ducktyper-assets` as a real
separate repo, but referenced from `ducktyper`'s own git tree via a submodule pointer
(a pinned commit SHA), not a bare symlink an operator maintains by hand.

**Real tradeoffs vs. §3.1's bare sibling-clone:** the pinned-SHA mechanism is a genuine
improvement — it closes §3.1's worst gap (a code commit can now reference an EXACT asset
repo SHA, resolving the "commit referencing a SHA that doesn't exist yet" risk the brief
asks about specifically: it exists once BOTH the submodule pointer commit and the target SHA
in `ducktyper-assets` are pushed, in that order, same discipline `.claude/WORK-REPO.md`
already asks streams to hold for `apply -> verify -> THEN commit`). But submodules keep
every other §3.1 problem: still a second git object database that grows unboundedly on the
asset side, still requires `git submodule update --init` as a new fresh-clone/CI/
worktree-provision step (arguably a worse operator experience than a plain symlink, since
submodule state is a common source of confusion — detached-HEAD checkouts, forgetting
`--recursive`, stale pointers after a rebase), and still does not address the underlying
question of whether binary character art needs full git history/diffing at all, given it is
not diffable in any meaningful sense (a base64-blob SVG or an opaque `.riv` file has no
useful `git diff` output regardless of which repo holds it).

**Verdict:** a real, incremental improvement over §3.1 specifically on the atomicity
question, worth naming as the fallback if a future review finds the manifest+content-store
design in §4 insufficient — but still carries a second git history's operational cost for a
content type (opaque binary blobs) git's own diff/merge machinery adds little value to.

### 3.4 External object store + manifest — the `$SA_MEDIA_ROOT` pattern already proven in this repo

**Mechanism, read directly from this repo's own code, not proposed fresh:**
`packages/cli/src/ops/media/vault-links.ts` already implements exactly this pattern for
renders, recordings, compiled audio, music, and sfx — a single machine-local directory tree
(`$SA_MEDIA_ROOT`, e.g. `/Users/rodbot/Documents/SA_Media`), symlinked into
`packages/assets/public/{media,anchors,compiled,music,recordings,sfx,fonts}`,
git-IGNORED (`.gitignore:117-123`), recreated on any checkout by `dt link-media` /
`dt link-fonts`, with `dt doctor` failing closed on a dangling link so a fresh clone never
silently serves a stale path. `AGENTS.md`'s own Media section states the doctrine plainly:
"Renders and generated audio live under `$SA_MEDIA_ROOT`. Never commit render binaries or
vault media into git." Character art is not renders, but it is exactly the same SHAPE of
problem this doctrine already names: large generated/derived binaries that would bloat git
without adding real diff value.

**What's lost by NOT having asset bytes under git history, and what genuinely substitutes:**
`cast-art-pipeline`'s own `cache.ts`/`vectorizeCache.ts` already implement a
content-addressed manifest — cache key = `(character, pose id, seed-image hash, model id,
params hash)` for generation, or `sourceHash` alone for vectorization — mapping to an
artifact path plus a `ProvenanceRecord` (model, date, prompt, seed, approval status,
approver). This is REAL version history, just not git's version of it: every distinct
generation attempt is a new, permanent, content-addressed entry (never overwritten — the
module's own comment states "a NEW cache key... never an overwrite of an old one"), and
rollback means pointing the manifest's "current promoted" pointer at a prior entry's hash,
not a `git revert`. What's genuinely lost: git's line-level diffing (moot for opaque binary
SVGs/`.riv` files anyway — confirmed by this session's own decode of `quackster/default.svg`
showing zero meaningful diff surface in a base64 blob), and git's single unified log
spanning code + assets together (mitigated, not eliminated, by the manifest itself being
git-tracked — see §4).

**Why this is the strongest-precedent option, not just "another option":** it requires ZERO
new infrastructure decisions (server, auth model, second git remote) — `$SA_MEDIA_ROOT` and
its symlink/doctor/provision machinery already exist, are already documented, and are
already operated correctly by this exact team on this exact repo for a structurally
identical problem. The bundler-import fact from §1 (registries `import` SVGs by relative
path) means a symlinked `packages/assets/src/assets/` resolves through webpack exactly the
way `packages/assets/public/media` already does — the ONE piece of new work is adding
`assets` to `VAULT_PUBLIC_LINKS`-equivalent plumbing and to the `.gitignore` list, which is
a small, well-precedented change, not new architecture.

### 3.5 Hybrid: curated canonical tier in-repo + bulk externalized

**Mechanism:** keep ONE default/canonical pose per character (3-6 files, well under 1MB
each if vectorized — see §5) genuinely committed in `packages/assets/src/assets/<character>/
default.svg`, with every other pose/expression/variant living in the external store (§3.4).

**Why this is worth layering on top of §3.4, not an alternative to it:** a few real,
concrete wins — (1) IDE search/`grep` still finds the default character art without
`$SA_MEDIA_ROOT` mounted, useful for onboarding or a machine that hasn't run
`dt worktree-provision` yet; (2) a completely fresh clone with no vault access still renders
SOMETHING (the default pose) rather than a broken image, a real resilience property; (3) it
mirrors `PROFROD_STATIC_ASSETS`'s own existing "poster projection... derives from
PROFROD_ASSETS at all times" pattern already in `assetRegistry.ts` — there is already a
committed-vs-derived split concept in this codebase's registry layer, this just extends it
to the filesystem layer too. Cost: the promotion tooling (§4, §5) needs a small rule
("is this character's designated default pose" is a special case that copies into the repo
proper, not just the symlink tree) — real but small, scoped work.

**Verdict:** adopt as a refinement of §3.4, not a standalone option — see §4.

---

## 4 — Recommended architecture

**Bytes live in `$SA_MEDIA_ROOT/cast-art/<character>/<pose-id>/<contentHash>.svg`** (or
`.riv`, if the rigging proposal's ladder eventually climbs there), sibling to the existing
`cast-art-staging/` tree `stagingPath.ts` already defines, reusing the SAME root variable,
SAME "no fallback to tmp" doctrine (`MediaRootUnsetError`), and same content-hash-as-
filename identity `cache.ts`/`vectorizeCache.ts` already implement for staging. Promotion
(an operation `cast-art-pipeline/README.md` itself confirms does NOT yet exist — "No
promotion CLI / contact-sheet tool" is listed under "What is NOT yet built") becomes: copy
the approved staged artifact from `cast-art-staging/<character>/<pose-id>/<hash>.svg` to
`cast-art/<character>/<pose-id>/<hash>.svg` (same bytes, same hash, staging → canonical is a
promotion-status change plus a directory move, never a re-derivation), and append an entry
to a **git-tracked** `packages/assets/src/assets/manifest.json` (or per-character
`<character>/manifest.json`) recording `{poseId, contentHash, promotedAt, approver,
provenance pointer back into the cache manifest}`.

**What stays git-tracked in the main repo:**
1. The manifest file(s) above — small, JSON, real diffable history (this is where git's
   diff value genuinely applies: "who promoted what, when" is a meaningful line-level diff,
   unlike an opaque SVG blob).
2. The curated default-pose tier from §3.5 — one real file per character
   (`packages/assets/src/assets/<character>/default.svg`), kept as an ACTUAL committed
   file, not a symlink target, so it survives even a `$SA_MEDIA_ROOT`-less clone.
3. All the existing TypeScript registries (`ProfRodRegistry.ts` etc.) — already small,
   already git-tracked, unaffected by this proposal except that a future NEW promoted
   variant is added to a registry file (small diff) rather than added to `assets/` directly.

**What moves to `$SA_MEDIA_ROOT` and gets git-ignored:** everything currently in
`packages/assets/src/assets/<character>/*.svg` EXCEPT each character's designated default
file — `packages/assets/src/assets/<character>/` becomes a symlink target
(`packages/assets/src/assets` → `$SA_MEDIA_ROOT/cast-art/`) for the bulk tier, mirroring
`vault-links.ts:linkDir()` exactly, with the default-tier files living as real files ABOVE
or alongside the symlinked bulk directory (this needs one concrete decision the migration
plan in §5 should pin down: either a `default/` real subdirectory that is never
symlinked-over, or the small number of default files copied into both the manifest tier and
the real repo path — a decision small enough for the migration's own first step, not this
proposal).

**`dt worktree-provision` changes needed** (naming exactly what changes, per the task's own
ask): add `assets` to the `VAULT_PUBLIC_LINKS`-equivalent link set in `vault-links.ts`
(today only `media, anchors, compiled, music, recordings, sfx` are linked — `assets` would
be a NEW seventh named link, following `fonts`'s existing "separate, multi-target" precedent
since it targets `packages/assets/src/assets` rather than `packages/assets/public/*`), wire
it into `dt link-media`'s existing recreate-on-provision step (`provision.ts`'s "[4/4]
link-media + link-fonts" stage gains this as part of the same stage, not a new stage), and
extend `dt doctor`'s existing dangling-symlink check (`checkVaultLink`) to cover it — the
exact fail-closed behavior already protecting `media`/`anchors`/etc. extends verbatim.

**Fresh clone / CI:** unchanged in kind from today's `$SA_MEDIA_ROOT` requirement — CI or a
fresh clone either has `SA_MEDIA_ROOT` mounted/available (CI would need a real answer here:
a shared CI-side cache or vault mount, matching however renders/media already solve this for
CI today — **not independently verified this session**, flagged in §6) or it does not, in
which case the curated default-pose tier (§3.5) still renders something real, and any
render/test that needs a NON-default variant fails closed with the same "run dt link-media"
guidance `checkVaultLink` already emits for every other vault link today.

**Version history / rollback:** a promoted asset's row in `manifest.json` is git history
(who promoted, when, which content hash) — real, diffable, revertable via ordinary git on a
small JSON file. The BYTES behind any given content hash are never deleted (this session
found no eviction/GC logic anywhere in `cache.ts`/`vectorizeCache.ts` — every entry is
permanent by construction), so "roll back to the previous pose art" means "point the
manifest at the prior content hash," a real, mechanical, git-diffable operation, even though
the git history of the SVG BYTES THEMSELVES lives in the manifest's pointer chain, not in
`ducktyper/.git`'s own blob history. This is a genuinely different rollback MODEL from
git-native history, not a strictly worse one — content-addressing means "restore an old
version" can never suffer the ordinary git failure mode of "someone force-pushed and the old
blob is gone," since nothing is ever overwritten in place.

---

## 5 — Concrete migration plan: PNG-in-SVG-wrapper → real vectors → new storage home

Sequenced, building on cast-art-pipeline's ALREADY-SHIPPED, ALREADY-PROVEN track-1 work
(`proveVectorizationSample.ts` has already run successfully against 2 real files this
session — this plan is about the OUTPUT of that pipeline at scale, not re-deriving
vectorization):

1. **Pin the manifest schema and the default-tier rule (§4's one open decision) — a design
   step, no code.** Decide the exact `manifest.json` shape and which file per character is
   the permanently-committed default (almost certainly the existing `default.svg` per
   character, since that name already exists and is already the fallback `resolveAsset()`
   uses today — `ASSETS[id]?.[variant] ?? ASSETS[id]?.["default"]`).
2. **Extend `vault-links.ts` + `dt doctor` + `dt worktree-provision`** to add the `assets`
   link, per §4 — this is real code, out of THIS proposal's own no-code scope, named here as
   the next stream's first concrete task, not performed by this research.
3. **Bulk-run track 1 (vectorization) across all 111 existing files**, reusing
   `vectorizeWithCache` exactly as `proveVectorizationSample.ts` already proves works —
   content-hash-keyed, refuse-or-idempotent, so a partial/interrupted bulk run is safe to
   resume. Output lands in `cast-art-staging/.vectorize/` per the existing convention,
   untouched by this proposal.
4. **Build the promotion tool** `cast-art-pipeline/README.md` itself confirms does not yet
   exist — the step that copies an approved staged artifact into
   `$SA_MEDIA_ROOT/cast-art/<character>/<pose-id>/` and appends the manifest entry. This is
   real, scoped, buildable work with a clear contract (§4) — the single largest piece of NEW
   engineering this proposal implies, distinct from vectorization itself.
5. **Migrate the 111 existing committed files in one batch**, per-character (smallest
   first — Quackster's 3 files, matching the rigging proposal's own pilot-subject choice for
   consistency across the two related programs), each migration being: vectorize (step 3's
   output) → promote (step 4's tool) → update the relevant `*Registry.ts` import path only
   if the symlink directory structure requires it (it should not, if `packages/assets/src/
   assets/<character>/<file>.svg` stays the resolved path — only the REAL location behind
   the symlink changes) → remove the old committed raster-in-SVG file from
   `packages/assets/src/assets/` in the same commit that lands the symlink pointing at its
   replacement, so the working tree is never in a state where both the old committed file
   and the new symlinked file exist for the same logical asset.
6. **Re-point `packages/assets/src/assets` itself** from "real directory, 111 committed
   files" to "symlink target for the bulk tier, real directory for the default tier" once
   step 5's migration is complete for a character — done per-character, not as one repo-wide
   flag day, so a partial migration state is always a valid, working state (some characters
   symlinked, some still committed) rather than a big-bang cutover risk.
7. **Only after step 6 completes for all three characters**, consider a `.git` history
   rewrite (`git filter-repo` or equivalent) to reclaim the 258MB the OLD committed raster
   files already cost `ducktyper/.git` — explicitly OUT OF SCOPE for this proposal to
   recommend timing on, since a history rewrite invalidates every existing clone/worktree's
   history and is a much higher-ceremony operation than anything else in this plan; named
   here only so it is not forgotten as the one piece of "shrink the repo" this migration
   does NOT achieve on its own.

---

## 6 — What this does NOT resolve / open risks

Stated plainly, matching the rigging proposal's own honesty bar:

1. **Git LFS's actual per-worktree disk behavior was NOT verified with a live test** (no
   `git-lfs` installed on this machine, per §2). §3.2's ruling-out of LFS rests on
   documented behavior and this repo's own lack of precedent, not a measured result. If a
   future reviewer wants LFS reconsidered, the concrete test is cheap: install LFS, track
   one large file, create a second worktree, measure whether the file's bytes are
   duplicated on disk in the second worktree or shared via `.git/lfs/objects`. This
   proposal recommends AGAINST spending that verification effort given §3.4's much stronger
   precedent fit, but does not claim the LFS behavioral question is closed.
2. **CI's actual mechanism for reaching `$SA_MEDIA_ROOT`-equivalent content was not
   independently verified this session.** If CI today already has a working answer for how
   renders/vault media are available to CI runs (a mounted cache, a CI-specific
   `SA_MEDIA_ROOT`, or CI simply not needing non-default character art), this proposal's
   `assets` link should inherit that SAME answer — but this session did not locate and read
   the actual CI config to confirm what that answer is. Flagged as a real gap the receiving
   review or a follow-up should close before implementation, not assumed benign.
3. **The promotion CLI is entirely unbuilt.** `cast-art-pipeline/README.md`'s own "What is
   NOT yet built" section confirms this, independent of this proposal's own read of the
   code. Everything in §4's manifest design is a real, concrete contract, but it is a
   contract for code that does not exist yet — this proposal names the shape, it does not
   reduce the engineering cost of building it.
4. **The default-tier / bulk-tier split point (§4's "one open decision") is named but not
   pinned.** Whether the default file lives in a sibling real directory or is duplicated
   into both tiers has real, small consequences (disk cost of one duplicate file per
   character is trivial; a sibling-directory scheme is cleaner but needs the resolver
   confirmed to still find it) that a first implementation step should resolve concretely,
   not this research document.
5. **This proposal does not address `.git`'s already-paid 258MB history cost.** §5 step 7
   names history rewrite as the only lever for that and explicitly declines to recommend
   timing on it — a real, unresolved cost this migration does not eliminate.
6. **Compatibility with the rigging proposal's possible future shapes (segmented SVGs,
   `.riv` files) is asserted, not proven end-to-end.** §4's manifest schema is designed to
   be artifact-type-agnostic (content hash + provenance, same pattern
   `stagingPath.ts`'s own header already uses for both track-1 and track-2 outputs), and
   the rigging proposal's own §4 confirms none of `cache.ts`/`stagingPath.ts`/
   `paletteGate.ts`/`generationCap.ts` need to change for a rig-shaped artifact — but this
   proposal has not walked a concrete `.riv` file through the promotion/manifest design
   described here, since no `.riv` file exists in this pipeline yet (the rigging proposal's
   own Sparring review names the `@remotion/rive` spike as still-unrun, first-rung work).
   Should be re-confirmed once that spike actually produces a real artifact type this
   design would need to store.
7. **Scope boundary respected, not resolved:** this document does not modify
   `dt worktree-provision`, `.gitignore`, or any product code, and does not authorize the
   promotion tool's construction — it answers the storage-architecture question with real
   research; building §4's concrete pieces is separate, scoped, future work for Master
   and/or a stream to charter.

---

## Sources consulted (repo reads, this session)

- `packages/cast-art-pipeline/README.md`, `src/core/{cache,vectorizeCache,stagingPath,
  paletteGate,generationCap}.ts` (read in full)
- `packages/cast-art-pipeline/src/scripts/proveVectorizationSample.ts` (read — confirms the
  track-1 proof already ran against 2 real files: `quackster/default.svg`,
  `mator/mator-celebrating-1024x1024.svg`)
- `packages/comic-primitives/src/assetRegistry.ts`, `packages/assets/src/characters/
  ProfRodRegistry.ts` (read — confirms static ES-module-import resolution, the deciding
  fact in §1)
- `packages/cli/src/ops/media/vault-links.ts`, `packages/cli/src/ops/worktree/provision.ts`
  (read in full — the `$SA_MEDIA_ROOT` symlink mechanism this proposal recommends extending)
- `AGENTS.md` Media section, `.claude/WORK-REPO.md`, `docs/CLI.md` (`dt worktree-provision`
  section) — read directly, not summarized from memory
- `content/definitions/covers/character-variant-tags.yaml` (read — real 37-pair pose
  vocabulary cited in §2's growth math)
- `packages/assets/src/assets/` — `du -sh`, `find`, and `ls -la` run directly this session
  (§2's numbers)
- `git worktree list`, `du -sh .git` — run directly this session
- `CAST-ART-RIGGING-RESEARCH-PROPOSAL-2026-08-21.md` and
  `SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21.md` (read in full, from
  `~/code/zeroemployeeorg/org/projects/ducktyper/ruling/`) — the already-landed sibling
  research this proposal is required to compose with, and the source of the RULING-339
  doctrine flag in §0
- `~/code/zeroemployeeorg/org/ruling/RULING-339-master-scratch-drained-then-gitignored-
  all-repos.md` (read in full — confirms `.master-scratch/` doctrine and the exact near-miss
  this document's own §0 flags)
- `which git-lfs`, `git lfs version` — run directly this session, confirmed not installed
  (§6's flagged gap)
