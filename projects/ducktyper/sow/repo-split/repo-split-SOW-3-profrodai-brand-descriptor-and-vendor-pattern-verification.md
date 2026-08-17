---
sow: repo-split
project: ducktyper
rev: a
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session (2026-08-17): 'create the descriptor and assets
  for the profrodai brand', reconciled against zeroemployeeorg/RULING-062 sec3 (three-entity
  separation), zeroemployeeorg/RULING-091 sec3a (vendor-with-provenance standing pattern),
  and zeroemployeeorg/RULING-291 sec1(c) (shared-character-component question NOT reopened,
  RULING-091 sec3a applied a third time)"
landing_commit: PLACEHOLDER_COMMIT
restaufwand: 1
done_when: "profrodai's own Master/seat reviews and lands content/config/profrod.brand.yaml
  in profrod-site (this stream had direct write access for the vendor-pattern half of this
  work per RULING-091's own design, but the descriptor content itself is profrodai's own
  brand data and that repo's own seat is the right reviewer of record, per this SOW's own
  scope note in sec2)"
ledger:
  - claim: profrod-brand-descriptor-authored-in-profrodai-owned-location-not-ducktyper
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED-pending-profrodai-seat-review
    check: "file exists at /Users/rodbot/code/profrodai/profrod-site/content/config/profrod.brand.yaml
      (profrodai's OWN repo, profrodai's OWN content/config/ convention -- confirmed live by
      direct listing: content/config/stack-builder.yaml and content/config/stack-categories.yaml
      already establish this as the repo's real structured-YAML-config location, not an invented
      one). ducktyper's own content/definitions/brand/ directory is UNTOUCHED: git status --short
      on /Users/rodbot/code/zeroemployeeorg/ducktyper-profrodai-brand-descriptor-assets (fresh
      worktree off origin/main@e7a21534) shows zero diff after this session's work, confirmed
      directly."
    gate: "none — this is a placement/architecture claim, verified by direct directory listing
      and git status on both repos, not a runnable test"
  - claim: profrod-brand-descriptor-schema-valid-against-real-engine-schema
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED-pending-profrodai-seat-review
    check: "ran the REAL, unmodified packages/brand-descriptor/src/node.ts loadBrandDescriptor
      and packages/brand-descriptor/src/manifest.ts buildCapabilityManifest from ducktyper's own
      worktree (ducktyper@e7a21534), pointed at the absolute path of profrod-site's new
      content/config/profrod.brand.yaml -- a cross-repo READ-ONLY validation act, not a live
      import or package link (the validation script lived inside ducktyper's own worktree, was
      deleted after the run, and left zero diff in ducktyper; profrod-site's package.json gained
      no ducktyper dependency). Result: 'PARSE+VALIDATE: OK', 16 palette keys, watermark
      {kind:character,ref:profrod}, ground refs present and ref-checked OK, roles refs present
      and ref-checked OK, chrome 4 elements, comic slice present, capability manifest reports
      canBuild:true for BOTH 'comic' and 'comic-roles' with an empty missing[] on each. Full
      transcript captured this session."
    gate: "npx tsx <scratch-validation-script>.mts <path-to-profrod.brand.yaml>, run from
      ducktyper-profrodai-brand-descriptor-assets worktree against real, unmodified schema.ts /
      node.ts / manifest.ts — not a hand-simulated check"
  - claim: brand-descriptor-loader-is-already-path-agnostic-no-engine-fix-needed
    state: FINDING
    commit: ducktyper@e7a21534
    check: "read packages/brand-descriptor/src/node.ts:22-32 (loadBrandDescriptor(filePath):
      readFileSync(filePath) with NO default-path chain, NO env fallback -- its own docstring:
      'the caller passes the path explicitly') and src/index.ts (parseBrandDescriptor(raw,
      sourceLabel): pure, no node built-ins, no path assumptions at all). Confirmed genuinely
      path-agnostic by DIRECT USE, not by reading the docstring alone: the validation ledger
      claim above ran loadBrandDescriptor against a path entirely outside ducktyper's own
      directory tree (/Users/rodbot/code/profrodai/profrod-site/content/config/profrod.brand.yaml)
      and it worked with zero modification to node.ts. The ONLY directory-scoped mechanism in
      the package is select.ts's resolveActiveBrand(), which is deliberately, by its own
      docstring, ducktyper's OWN internal tenant-brand-selection resolver (BRAND_DIR hardcoded
      to content/definitions/brand/, SA_ACTIVE_BRAND env var) -- this is correctly scoped to
      ducktyper's own content library and is NOT a general cross-repo descriptor loader; it has
      no bearing on profrodai's descriptor, which per RULING-062 must never live in that
      directory in the first place. No engine-side change is warranted or was made."
    gate: "none — recon finding proven by direct successful use in the claim above, not a
      separate runnable check"
  - claim: retroshapes-dead-weight-confirmed-not-included-in-descriptor
    state: FINDING
    commit: profrod-site@f7217142953ecec45a5cd621de5f79432820bdd5
    check: "grep -rl ChalkShapes src --include=*.tsx --include=*.ts | grep -v ChalkShapes.tsx$
      | wc -l -> 17 (real consumer imports). grep -rl RetroShapes src --include=*.tsx
      --include=*.ts | grep -v RetroShapes.tsx$ | wc -l -> 1, and that single hit is
      src/brand-local/index.ts's own re-export (export { Starburst, Boomerang, AtomicOrbital }
      from './primitives/RetroShapes') -- confirmed by direct grep that NOTHING downstream
      imports from src/brand-local/index.ts's RetroShapes re-export; it is a self-referential
      dead re-export, not a real consumer. profrod.brand.yaml's chrome slice is built entirely
      from ChalkShapes.tsx's five primitives (ChalkAtom/ChalkOrbit/ChalkStarburst/
      ChalkBoomerang/ChalkArc); zero RetroShapes-derived content appears in the descriptor.
      The dead re-export itself was left untouched (circle-of-control -- fixing an unrelated
      leak this stream merely noticed is scope creep outside this SOW's chartered work;
      recorded here for profrod-site's own seat to action)."
    gate: "none — recon finding, the grep counts above are the check"
  - claim: vendor-pattern-already-fully-live-in-profrod-site-not-built-this-session
    state: FINDING
    commit: profrod-site@f7217142953ecec45a5cd621de5f79432820bdd5
    check: "scripts/check-vendor.sh exists and, run live this session (DUCKTYPER_PATH=
      /Users/rodbot/code/zeroemployeeorg/ducktyper make check-vendor), printed 'check-vendor:
      source files - 1 verified, 0 skipped' / 'check-vendor: OK - 27 artifacts match their
      pinned blobs' -- a REAL, PASSING gate, not a stub. src/assets-local/assets/profrod/
      vendor.manifest carries 26 SVG pose-asset rows each with SOURCE:/blob-sha provenance,
      spanning two vendor acts (ducktyper@be004a6d, ducktyper@1d17af62). src/brand-local/
      motion/vendor/rng.ts carries a full SOURCE:/proven-at: header
      (ducktyper@a749cf3f96d315dfb21dd6d654f1fcb932f2022c) plus a neutral-at-freeze assertion
      dated 2026-07-30, and src/brand-local/motion/vendor/vendor-sync.sh implements RULING-091
      sec3a's full four-part standard (provenance header, drift gate, standing visibility gate,
      freeze-time neutrality) verbatim in its own comments citing the ruling by name. `make
      check-vendor` is wired into the `gates` and `verify` Makefile targets (grep confirmed,
      Makefile:401-402,478-480). git log confirms this was built 2026-07-29/30 and consolidated
      2026-08-0x (commits 0191aff, c003896, cb660d7, 7122521), well before this session --
      RULING-091 Amendment A1's 'sa-site's vendor pattern still owed as of 2026-07-29' note
      named a DIFFERENT site (sa-site); profrod-site's own pattern was already complete by
      that same date and remains live and passing today. This session's ONLY actual Part-B
      act was VERIFYING this (re-running the real gate) -- no new vendor infrastructure was
      built because none was missing. Also re-confirmed profrod-site's own repo visibility
      live this session via `gh repo view profrodai/profrod-site --json visibility` -> PRIVATE,
      satisfying RULING-091 Amendment A1's standing visibility gate as of today, 2026-08-17,
      not merely as of the 2026-07-29 record."
    gate: "make check-vendor, run for real this session against the live ducktyper checkout;
      exit 0, output captured above"
genre: sow
---

# repo-split — SOW-3: the profrodai brand descriptor and assets, filed in profrodai's own
space, and the vendor-pattern's already-live state verified

## 0 — provenance and scope, and why this stream ran under `repo-split`

Stream id `profrodai-brand-descriptor-assets`. `sow-lint --locate` and `--inbox` both ran
first, from inside `zeroemployeeorg/org` (ref `main@691bb49`): NO chain dir existed for this
stream name (fresh stream, first filing creates it) and the inbox was empty (0 open
questions, 0 binding rulings beyond what this SOW cites directly). Filed under the
`repo-split` chain (not a new `profrodai-brand-descriptor-assets` chain dir) per this
session's own spawn instruction: "this work is a direct consequence of RULING-291's own
scope" — `RULING-291 sec1(c)` names the shared-character-component vendor pattern, applied a
third time, as exactly this ruling's own scope, and the operator's live instruction to
"create the descriptor and assets for the profrodai brand" is the concrete third application.

**Authorizing rulings, read in full before any code was written**, per this session's own
mandatory reading order:
- **`zeroemployeeorg/RULING-062`** (moat restatement, three-entity separation) — sec3's
  binding text: ducktyper (engine) / sovereignagents (brand, tenant #1) / profrodai (owning
  identity) are "never conflated in a repo a package a descriptor or a document." This is the
  ruling that makes `content/definitions/brand/profrod.brand.yaml` inside ducktyper WRONG —
  it would conflate profrodai's own descriptor data into the engine repo, the exact thing
  boundary (ii) ("ARTIFACTS ... engine repo / tenant repo / owner-level material live in
  separate trees") forbids.
- **`zeroemployeeorg/RULING-091`** (brand-neutral package clarification) — sec3a's
  operator-ratified (2026-07-29) generalized vendor pattern: every brand site VENDORS what it
  needs from ducktyper with a `SOURCE:`/`proven-at:` header, a `make check-vendor` drift gate,
  and a freeze-time neutrality assertion. Explicitly NO live cross-repo import, explicitly NO
  third shared-brand repo (rejected by name, sec3a: "a structure that would have to be
  DISMANTLED"). Amendment A1 makes the private-repo visibility precondition STANDING, not
  one-time.
- **`zeroemployeeorg/RULING-291`** (three-repo split, sequenced and bounded) — sec1(c): "The
  shared-character-component question is not reopened; it is `RULING-091 sec3a` applied a
  third time." This SOW is that third application, executed against profrod-site specifically
  (the zeroemployeeorg-repo application is `repo-split-SOW-2`'s and its successors' own lane,
  out of scope here).

**Scope boundary respected**: did not touch `packages/image/src/covers/`,
`packages/comic-primitives`'s `ComicCover.tsx`/`EpisodeCover.tsx`, or `packages/render-remotion/`
— confirmed by `git status --short` on the ducktyper worktree showing zero diff anywhere,
let alone in those paths (concurrent streams `covers-package-unification` and
`repo-split-render-remotion-burndown` own those). Never ran `git push --no-verify`. Cut a
fresh worktree (`ducktyper-profrodai-brand-descriptor-assets`, branch
`feat/profrodai-brand-descriptor-assets`, off `origin/main@e7a21534`) per instruction, rather
than working in the shared primary worktree — used it only for a read-only cross-repo
validation act (sec2 below), left it byte-clean.

## 1 — the boundary decision, stated explicitly (the most important thing to get right)

**The profrodai brand descriptor is filed at
`/Users/rodbot/code/profrodai/profrod-site/content/config/profrod.brand.yaml` — inside
profrod-site, profrodai's OWN repo — never inside ducktyper's `content/definitions/brand/`.**

This satisfies, rather than violates, the three-entity separation:
- **Entity test.** The file's content (palette, fonts, watermark, chrome, comic slice) is
  PROFRODAI's own brand data — the exact category RULING-062 sec3 assigns to "SOVEREIGNAGENTS
  - THE BRAND / TENANT #1"'s own equivalent artifact (`sovereign-agents.brand.yaml`), here
  applied to profrodai's OWN equivalent property, in profrodai's OWN repo. It is not engine
  data (no rig schema, no acting verb, no pipeline logic) and ducktyper's engine imports
  nothing from it.
- **Location test.** `content/definitions/brand/` inside ducktyper is populated exclusively by
  `select.ts`'s `resolveActiveBrand()` — read directly this session
  (`packages/brand-descriptor/src/select.ts:36-43`) — which hardcodes `BRAND_DIR` to that path
  and is documented as ducktyper's OWN internal tenant-brand-selection mechanism, driven by
  `SA_ACTIVE_BRAND`. Placing profrodai's descriptor there would silently enroll it in a
  selection mechanism that is sovereignagents/ducktyper machinery, and would physically nest
  profrodai's owning-identity data inside the engine repo — precisely what boundary (ii)
  forbids ("engine repo / tenant repo / owner-level material live in separate trees").
- **Consumption path, stated so it does not get invented wrong later.** If ducktyper's engine
  is ever asked to render profrodai-branded content, the correct mechanism is
  `@sa/brand-descriptor/node`'s `loadBrandDescriptor(filePath)` — called with an EXPLICIT path
  into profrod-site's own checkout, the same way this SOW's own validation act called it this
  session. That function takes an arbitrary path and does no directory discovery of its own
  (verified sec2/ledger below) — it is NOT `resolveActiveBrand()`, and nothing routes through
  `SA_ACTIVE_BRAND` or `content/definitions/brand/`. No live import, no package link: the path
  is handed in at invocation time by whatever render job needs it, exactly the shape
  `RULING-091 sec3a` and `RULING-062`'s one-way-arrow (Amendment A1: "owner consumes brand
  consumes engine") both anticipate.
- **Physical placement inside profrod-site.** `content/definitions/brand/` (ducktyper's own
  directory NAME) was deliberately NOT mirrored inside profrod-site — doing so would import a
  small piece of ducktyper's own internal path vocabulary into profrodai's tree, a minor but
  real instance of the naming-bleed boundary (i) warns against ("no tenant asset carries an
  engine-internal name"). Instead the file lands at `content/config/profrod.brand.yaml`,
  profrod-site's OWN, already-live, already-precedented location for structured YAML config —
  confirmed by direct listing before authoring: `content/config/stack-builder.yaml` and
  `content/config/stack-categories.yaml` already establish this as the repo's real convention,
  not an invented one. This stream judged that following profrod-site's own existing
  convention was less presumptuous than importing ducktyper's directory shape wholesale, per
  this session's own discretion clause ("your call on which is more appropriate").

## 2 — Part A: the descriptor itself, and how it was schema-validated

Read, directly and in full, before authoring:
`content/definitions/brand/sovereign-agents.brand.yaml` (the real shape to match) and
`packages/brand-descriptor/src/schema.ts` (the real Zod schema) from ducktyper, plus
`aipe-quackster.brand.yaml` as a second worked example. Read
`/Users/rodbot/code/profrodai/profrod-site/src/brand-local/tokens.ts` directly for real
values — every palette entry in the new descriptor transcribes an HSL triple that appears
verbatim in `tokens.ts`'s own `colorTokens`/`WARM_CREAM`/`SOFT_CHARCOAL`/`SWEATER_RED`/
`CHALKBOARD_GREEN`/`GOLDEN_BRASS`/`PROJECTOR_BLUE` constants (Sweater Red `7 62% 48%`,
Chalkboard Green `164 22% 24%`, Golden Brass `38 57% 51%`, Projector Blue `206 33% 67%`, per
the operator's own brief) — none guessed. Read `ChalkShapes.tsx` in full; the descriptor's
`chrome.elements` list names four SVG placeholders keyed to its five primitives
(`ChalkAtom`/`ChalkOrbit`/`ChalkStarburst`/`ChalkBoomerang`; `ChalkArc` left unmapped as a
fifth, smaller accent not chosen for the four cardinal chrome slots this pass) — the actual
static SVG EXPORT of those React primitives to `public/brand-chrome/profrod/*.svg` files is
real follow-up asset work, explicitly not fabricated sight-unseen in this SOW (the descriptor
references the intended paths; a later pass renders and drops the actual SVG bytes there,
which is normal for this schema — `aipe-quackster.brand.yaml`'s own chrome slice is
documented as "SEAM-generated PLACEHOLDERS" for exactly this reason).

**Schema conformance was proven, not assumed.** A validation script (temporary, deleted after
the run — see ledger) ran ducktyper's real, unmodified `loadBrandDescriptor` and
`buildCapabilityManifest` against the new file's absolute path from inside the fresh ducktyper
worktree. Full output is in the ledger's second claim: parse succeeds, every `ground`/`roles`
ref resolves against `palette`, the `comic` capability and `comic-roles` capability both
report `canBuild: true` with an empty `missing[]`. This is a real, mechanical, adversarial
check (Zod's `superRefine` ref-checking, not a hand-written assertion) — not a claim taken on
faith.

**No RetroShapes content.** Confirmed by direct grep before authoring: 17 real downstream
imports of `ChalkShapes` vs. exactly 1 hit for `RetroShapes`, and that one hit is
`src/brand-local/index.ts`'s own dead re-export with no further consumer — recorded as a
`FINDING` in the ledger for profrod-site's own seat, not fixed here (circle-of-control; an
unrelated leak this stream merely noticed during recon is scope creep to fix in this SOW).

## 3 — Part B: the vendor pattern was found ALREADY FULLY LIVE, not built this session

The brief's own premise ("Amendment A1 named sa-site's pattern as still owed as of
2026-07-29 — verify current state, don't assume it's still missing") was followed literally,
and the verification found **profrod-site's own vendor pattern has been complete and live
since 2026-07-29/30**, well before this session:
- `scripts/check-vendor.sh` — a real, working drift gate covering THREE distinct artifact
  classes (blob-hash manifest rows for SVG assets, body-diff-against-git-ref for vendored TS
  source, content-hash for vendored fonts), consolidated into one entry point per its own
  header comment.
- `src/assets-local/assets/profrod/vendor.manifest` — 26 real pinned SVG pose-asset rows,
  provenance-headed per-section (`ducktyper@be004a6d`, `ducktyper@1d17af62`), plus a
  documented freeze-time neutrality note for the static-SVG class.
- `src/brand-local/motion/vendor/rng.ts` — a real vendored TS file with a complete
  `SOURCE:`/`proven-at:`/`neutral-at-freeze:` header block, matching `RULING-091 sec3a.1`'s
  exact format.
- `src/brand-local/motion/vendor/vendor-sync.sh` — the reconciliation script, its own header
  comments citing `RULING-091 sec3a` by name and mapping each of its four sub-requirements
  (provenance header / check-vendor gate / visibility gate / freeze-time neutrality) to where
  each is implemented.
- `make check-vendor` is wired into both the `gates` and `verify` Makefile targets
  (`Makefile:401-402,478-480`).

**Run for real this session** (`DUCKTYPER_PATH=/Users/rodbot/code/zeroemployeeorg/ducktyper
make check-vendor`): exit 0, `check-vendor: OK - 27 artifacts match their pinned blobs`. This
is the session's actual Part-B contribution — a live re-verification against the current
ducktyper checkout, not a stale assumption that Amendment A1's 2026-07-29 note still holds.
It does. Also re-confirmed `profrod-site`'s own repo visibility live
(`gh repo view profrodai/profrod-site --json visibility` → `PRIVATE`), satisfying
`RULING-091` Amendment A1's STANDING visibility gate as of today, not merely as of its
original 2026-07-29 record.

**Nothing new was built for Part B** because nothing was missing. This stream's new
`content/config/profrod.brand.yaml` is itself NOT a vendored file (it is profrodai's own
authored brand data, not a copy of anything from ducktyper) and correctly carries no
`SOURCE:`/`proven-at:` header and sits outside `check-vendor`'s scope, matching the same
distinction `sovereign-agents.brand.yaml` draws inside ducktyper (a brand's own descriptor is
authored, not vendored).

## 4 — engine-side finding: `packages/brand-descriptor` needs no fix

Verified directly, not assumed: `loadBrandDescriptor(filePath)`
(`packages/brand-descriptor/src/node.ts:22-32`) takes an explicit path, has no default-path
chain, no env fallback, and its own docstring says so ("§3 rule 1 preserved: the caller passes
the path explicitly"). `parseBrandDescriptor` in the pure core (`index.ts`) has zero path
awareness at all. The ONLY directory-scoped code in the package is `select.ts`'s
`resolveActiveBrand()`, which is — by its own docstring and by direct inspection — ducktyper's
own internal tenant-brand-selection resolver (`BRAND_DIR` hardcoded to
`content/definitions/brand/`, driven by `SA_ACTIVE_BRAND`), correctly scoped to ducktyper's
own content library and irrelevant to loading an EXTERNAL descriptor. **This was proven by
direct use, not by reading the docstring alone**: this session's own validation act
(sec2/ledger) called `loadBrandDescriptor` against a path entirely outside ducktyper's tree
and it worked with zero modification. No fix was made to `packages/brand-descriptor` because
none is needed. Per the gate instruction ("only if you find it genuinely needs a fix"), the
four standard ducktyper gates (`make hygiene-check`, `npm run typecheck`, `make lint-ci`,
`make test`) were correctly NOT run — this stream made zero ducktyper-side code changes.

## 5 — discipline ledger

- The `n:` two work-repo question (§15's "ONE work_repo per SOW" hard rule) was resolved by
  fact, not by splitting: ducktyper's worktree received a temporary validation script that was
  deleted before this SOW was filed, leaving `git status --short` byte-clean there. The only
  repo with a real, landing change is `profrod-site`. `work_repo: profrod-site` reflects that
  honestly; the ducktyper-side validation is recorded as a `FINDING`-class ledger claim citing
  `ducktyper@e7a21534` (the worktree's unchanged HEAD) rather than manufacturing a second SOW
  for a repo that received no diff.
- `landing_commit: PLACEHOLDER_COMMIT` per instruction — no Master merge ritual has run.
  `content/config/profrod.brand.yaml` is UNCOMMITTED in `profrod-site` as of this filing
  (confirmed: `git status --short` shows it `??`) — deliberately left for profrod-site's own
  Master/seat to review and commit, per this session's own guidance that this stream had
  direct write access for the vendor-pattern verification work, not as the reviewing seat of
  record for profrodai's own brand data.
- Channel audit: all decisions and findings this session are filed in this SOW; none were left
  in chat prose only.

## 6 — carry-forward / resume pointer

1. **profrodai's own Master/seat** reviews `content/config/profrod.brand.yaml` in
   `profrod-site` (currently uncommitted at that repo's `HEAD f7217142953ecec45a5cd621de5f79432820bdd5`)
   and lands it via that repo's own commit ritual.
2. **Chrome SVG export** — the four `brand-chrome/profrod/*.svg` paths the descriptor's
   `chrome.elements` reference are placeholders naming the intended files; a follow-up act
   renders `ChalkAtom`/`ChalkOrbit`/`ChalkStarburst`/`ChalkBoomerang` to static SVG and drops
   the bytes at those `public/`-relative paths (matching `aipe-quackster.brand.yaml`'s own
   documented placeholder pattern).
3. **RetroShapes dead re-export** (`src/brand-local/index.ts:4-5`) — recorded as a `FINDING`
   for profrod-site's own seat; out of this stream's circle of control to fix.
4. **`restaufwand: 1`** — the one remaining unit of work is exactly item 1: a human/seat
   review-and-land act this stream cannot itself perform (it is not profrod-site's owning
   seat), matching `done_when`'s stated predicate.

**Status is `SHIPPED`/`DECISION-RECORD`** (a resting state, not a working one) because this
stream's own chartered work — author the descriptor, prove it schema-valid, verify the vendor
pattern's live state — is complete and verified; what remains is explicitly handed off, not
left open-ended.
