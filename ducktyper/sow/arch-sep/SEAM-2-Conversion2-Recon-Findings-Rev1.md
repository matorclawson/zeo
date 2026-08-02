---
sow: arch-sep
project: ducktyper
rev: j
n: 34                            # NOTE: the arch-sep chain is legacy-named (named-slug + -RevN, predates the Rev-11 <sow>-SOW-<n>-<slug> scheme). n set to the dir's file-count position for continuity; the naming-scheme mismatch is flagged to Master in §F (not mine to unilaterally re-scheme a walkable chain mid-stream).
schema_rev: 12                   # authored against canonical CLAUDE.md Rev 12; the SOW-authoring skill in-repo is synced to Rev 11 (STALE by one rev) — flagged §F.
created: 2026-07-13
updated: 2026-07-13
supersedes: i                    # rev-i handed the decided state; this banks ARCH-SEP-5's recon before the adapter commit + surfaces two opens that gate it.
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: fb30fe2                                   # sows local HEAD (rev-i, PUSHED — origin/main verified at AS5-BOOT-01: a..h pushed, only rev-i local at ⇡1; tripwire passes)
last_head_work_repo: sovereignagents-platform@e860e2d7        # schema commit, local (a valid rebase pause; HEAD sits here, ancestor-verified AS5-BOOT-02)
issue_first: true
ledger:
  - claim: leak-counts-match-gate-table
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "grep -rnE '@sa/brand[\"'/]' packages/{comic-slides,comic-primitives}/src | grep -v @sa/brand-descriptor | wc -l → 8 and 13, matching Scoped-Verify-Gate-Rev2 §2-C table exactly (AS5-RECON-06)"
  - claim: color-read-surface-fully-covered-by-shipped-schema
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "grep -rnoE 'colors\\.[a-zA-Z]+' both pkgs | sort | uniq (AS5-SCHEMA-READ-11 [4]): every distinct read ∈ {roles, ground, comic-slice, foregroundDim(M.4-derived)} — no unaccounted key, no new schema key needed"
  - claim: rebase-held-base-verified
    state: FINDING
    commit: sovereignagents-platform@e860e2d7
    check: "git grep MAIN_FONT origin/main → EMPTY; no origin font branch (AS5-REBASE-CHECK-03). MAIN_FONT not defined ⇒ rev-i §C branch 2: HOLD rebase, build on current base e860e2d7, rebase next pause"
---

# SEAM-2 — Conversion #2, rev j · ARCH-SEP-5 recon banked + two opens that gate the adapter commit

> This is a RECON record, not a landed change (status FINDING). It banks ARCH-SEP-5's orientation and
> byte-recon so the adapter commit is designed against verified ground, and surfaces two open items
> that gate that commit: (E.1) a cross-stream fonts sequencing question for Master, and (E.2) one
> byte-question on `foregroundDim`'s provenance. Nothing is forced; the SA-safe conversion path is
> ready to build the moment E.2 is answered. Read rev-i (the ruling + charter) + rev-g (full resume)
> + rev-d (the paired M.1–M.8 ruling) first; this adds the recon layer on top.

## A. Boot + rebase-check outcome (verified, content-addressed)
- **Base verified, rebase HELD.** `origin/main` content-addressed (AS5-REBASE-CHECK-03): `MAIN_FONT`
  is NOT defined on `origin/main`, no font branch on origin (the local `font-infra` worktree sits at
  `676924e9` = main, freshly cut, zero commits). Per rev-i §C branch 2: **hold the rebase, build the
  conversion on the current base `e860e2d7`, rebase at the next committed pause.** Base cleanliness +
  HEAD-at-pause confirmed (AS5-BOOT-02: ancestor rc=0, clean tree — the prompt's `*2` was p10k cache
  staleness, ground-read clean at AS5-GROUND-04).
- **Durability tripwires pass.** sows: a..h PUSHED since the rev-g handoff (greeting said ⇡10; live
  state is ⇡1, `origin/main = 11efb35` = rev-h, so only rev-i rode local — favorable drift, no loss).
  work: adapter `09d30210` on `origin/feat/seam-2-brand-token-data` confirmed (AS5-BOOT-02 [6]);
  schema `e860e2d7` local as expected.
- **REBASE-COORD-SOW-01 not located in `sow/arch-sep/`** (AS5-GROUND-04) — lives in another stream's
  dir or repo root. Not needed while the rebase is held; will locate before the next pause reopens it.

## B. FINDING 1 — the color-read surface is fully covered by the shipped schema (no new keys)
Beyond the 21 import lines, both packages read `colors.*` at more sites than the comic slice
(AS5-SCHEMA-READ-11 [4]). Cross-referenced against the shipped schema (`e860e2d7`):
- **ground roles** — `background`, `foregroundMid`, `border` (checkGroundRefs-validated).
- **roles slice** — `primary` (and foreground/secondary/accent) — checkRolesRefs-validated.
- **comic slice** — `panelBorder`, `captionBg`, `captionText`, `narratorBg`, `narratorText`, `bubbleBg`,
  `bubbleText` (the 9th, shipped), `thoughtBg`, `shoutBg`.
- **M.4 adapter-derived** — `foregroundDim` (NOT a descriptor key — the adapter derives it; see E.2).
**Consequence:** `buildBrandColors` must expose roles + ground; `buildComicColors` already covers
`panelBorder`; `foregroundDim` derives in-adapter. Every read is accounted for by the shipped schema —
**no new schema key is needed**, the conversion is fully typed by what `e860e2d7` already landed.

## C. FINDING 2 — the proof harness inverts under rev-i (banked so it isn't a surprise at commit)
The shipped `descriptor.proof.ts` (test 2) asserts `buildComicColors(AIPE)` **THROWS** "no comic
surface" as its PASS. Rev-i Option 1 reverses this: AIPE now HAS a comic slice and must RESOLVE. So
the 8/8→9/9 extension is necessary-not-sufficient: **test 2 must invert** from "AIPE fails closed" to
"AIPE resolves 9/9, visibly distinct from SA." This is the rev-i delta landing exactly at the
byte-grounded contract — expected, not a regression. The adapter-commit ships the inverted proof.

## D. FINDING 3 — comic refs have NO schema-level ref-check by design (A2 is the only static guard)
The schema (AS5-SCHEMA-READ-11 [1]) validates `ground`/`roles`/`accentMap`/`format` refs via
superRefine, but there is **no `checkComicRefs`** — the shipped adapter's comment states this is
by-design (Layer 1 carries no comic-ref superRefine; `colorOf` in `buildComicColors` IS the
fail-closed guard). **Consequence for AIPE:** `parseBrandDescriptor(AIPE)` will NOT statically
validate AIPE's new comic refs; only the Part-A2 resolve-matrix will. So A2 is not redundant with the
schema for the comic slice — it is the ONLY static check that AIPE's comic refs resolve. The next
Claude should not expect schema-level comic validation.

## E. TWO OPENS that gate the adapter commit

### E.1 — RULING-REQUEST (cross-stream, open-ended): AIPE `fonts.display` sequencing
**The route is decided and mine** (a `buildBrandFonts` accessor over `d.fonts`; `fonts` is
schema-required core, resolves for both brands, zero schema change). **The VALUE is not mine.** AIPE's
`fonts.display` is currently the dummy's SA font; the operator's Quackster PNG names **Press Start 2P**
(rev-i §B authorizes it); but `fonts` is **brand-global, not comic-scoped** — setting AIPE
`fonts.display: Press Start 2P` repaints AIPE's font identity across **~25+ render sites on every AIPE
surface** (AS5-SCHEMA-READ-11 [2]: OutroSlide alone reads `fonts.display` 20+ times), which is the
re-palette blast-radius Master carved into a SEPARATE charter (rev-i §A). Not setting it renders AIPE
comics in SA's font, cutting against the visible-difference intent.
**This is a cross-stream sequencing question, surfaced open-ended per operator steer (2026-07-13):**
does AIPE's font identity (Press Start 2P) land via (a) the dedicated **font-infra stream** (a
candidate owner — it already owns the LLMaLS-HUD TweetSpotlight Inter bug per rev-g §5; AIPE's pixel
font may be adjacent to its charter), (b) the **AIPE re-palette charter** (rev-i §A), or (c) **ride
conversion #2** as a scoped fonts fill? Master sequences; I do not assert the owner. **Non-blocking:**
the conversion proceeds on AIPE's existing (dummy) font values, which resolve fine; the
visible-difference gap on FONTS specifically becomes a named, deferred, cross-stream item — not a
silent omission and not an out-of-scope grab.

### E.2 — BYTE-QUESTION (blocks the adapter commit): `foregroundDim` provenance
The two comic packages read `colors.foregroundDim` as a barrel value (AS5-SCHEMA-READ-11 [4]). Rev-f
M.4 established `foregroundDim` is adapter-DERIVED (not a descriptor key), but I have NOT read what the
`@sa/brand` barrel's `colors.foregroundDim` actually resolves to — so I cannot yet write a
byte-identity-preserving derivation. Writing one on an ASSUMED formula (e.g. "foreground @ 55% alpha")
would be a presence-vs-behavior violation: the D-proxy would catch a wrong derivation, but I should
GROUND it, not guess. **Next block (AS5-DIM-RECON):** read the barrel's `foregroundDim` definition
(`packages/brand/src/**` colors/tokens) + how each read-site consumes it, so `dimOf` is byte-exact.
This is a one-read gate, not an escalation — resolved next block, then the adapter commit lands.

## F. Governance findings (for Master — §7 circle-of-control, flagged not fixed)
- **The SOW-authoring skill is STALE by one rev.** In-repo skill header reads "Teaches CLAUDE.md
  Rev 11 · synced 2026-07-11"; canonical is Rev 12. Rev 12's folds are process (governance-docs-first
  staleness, self-lint-before-file, channel-discipline), not schema — so the frontmatter format is
  unaffected and this SOW is authored `schema_rev: 12` safely. But per §13 governance-docs-first, the
  skill (a governance artifact) going stale is exactly the currency disease the doctrine says to flag.
  Re-sync is the governance stream's, not mine.
- **The arch-sep chain is legacy-named.** Every file is named-slug + `-RevN` (e.g.
  `...-Ruling-Rev2.md`), NOT the Rev-11 `<sow>-SOW-<n>-<slug>.md` scheme with no `-RevN` suffix. The
  Rev-11 linter would flag the whole dir. I matched the existing convention for chain-continuity
  (append-don't-revert / walkable-chain outranks imposing a new scheme mid-stream from a work
  stream) and set `n: 34` positionally. Whether/how to migrate the chain to the `n:`-scheme is a
  naming/§5-ledger item already noted "with Master" (rev-g §5) — surfaced here with the concrete
  mismatch.

## G. Resume pointer (for the next Claude, or me next block)
Work worktree `sovereignagents-seam-2` @ `e860e2d7` (LOCAL, base verified, rebase HELD). Immediate
next action: **AS5-DIM-RECON** (E.2 — ground `foregroundDim`), then run `patch-adapter-v1.py`
(authored, held pending E.2: extends the adapter with buildBrandColors + buildBrandFonts +
buildPillarAccents/buildSlideTypeAccents + buildComicColors bubbleText, idempotent/anchored) + the
inverted+extended proof (C) + the Part-A2 resolve-matrix harness → adapter commit gated Parts
A/A2/B/C SA-green. Then AIPE comic-cluster fills from the Quackster PNG (charter step 3 — needs the
PNG; NOT on disk, AS5-RECON-06 [3] — operator checkpoint). Then the 21 import swaps (comic-slides 8 →
comic-primitives 13), each atomic, gated + bundle-completes D-proxy, alias KEPT, PIXEL VERDICT
DEFERRED to the comic-cluster D-verdict behind the E.7 retrofit.
Gate: `SEAM-2-Scoped-Verify-Gate-Rev2.md`. Design: rev-d (M.1–M.8) + rev-f (schema) + rev-i (AIPE
scope). E.1 (fonts) awaits Master sequencing; E.2 (foregroundDim) resolves next block.
Blocks this session: AS5-BOOT-01 · -BOOT-02 · -REBASE-CHECK-03 · -GROUND-04 · -CHAIN-READ-05 ·
-RECON-06 · -RECON-07 · -FONTS-RECON-08 · -RULING-READ-09 · -DESIGN-READ-10 · -SCHEMA-READ-11.

## H. Changelog
- **rev j — 2026-07-13:** ARCH-SEP-5 recon banked (base verified + rebase HELD per rev-i §C branch 2;
  durability tripwires pass). Three findings: (B) the full color-read surface is covered by the
  shipped schema, no new key; (C) the proof harness inverts under rev-i (AIPE resolves, not
  fail-close); (D) comic refs have no schema ref-check by design, so A2 is the only static comic
  guard. Two opens gating the adapter commit: (E.1) AIPE `fonts.display` is a cross-stream sequencing
  question surfaced open-ended for Master (font-infra a candidate owner, not asserted); (E.2)
  `foregroundDim` provenance is a one-read byte-question resolved next block. Governance findings
  flagged (F): skill STALE by one rev; chain legacy-named vs the Rev-11 `n:`-scheme. Status FINDING /
  lifecycle RECON — a verified observation, no code landed. Supersedes rev-i.
