# SEAM-2 — Boundary Doc Skeleton & Governance, Rev2  (SOW / story-of-the-work)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
**Supersedes:** `SEAM-2-Boundary-Doc-Skeleton-Rev1.md` (`SUPERSEDED-BY` this file).
**Filed:** `sow/arch-sep/`. **Base:** `86ceb474`. **Stream:** SEAM-2.
**Pairs with (artifact):** `docs/BRAND-ENGINE-BOUNDARY.md` @ r2 (code-truth, in the
code repo). Pairing rule (§5 below): this SOW and the boundary doc advance in
lockstep; a version gap between them is itself the staleness signal.

> **Why a new file, not an edit:** Rev1 is filed and consumed in the sows repo;
> §5 append-don't-revert forbids editing it in place. This Rev2 carries the same
> content plus the r2 reconciliation, and Rev1 stays in the chain marked
> superseded — the chain stays walkable and dated. (The boundary doc itself was
> still `??` untracked, so its r1→r2 was an allowed in-place draft edit.)

---

## 0. What changed from Rev1 (the r2 reconciliation)
A count discrepancy surfaced during declare-first and was run to ground on bytes
rather than waved through — the §6/§13 discipline applied to SEAM-2's own DoD count:

- **Count reconciled: 65 (Rev1 estimate) → 68 (raw grep) decomposed by byte-enumeration.**
  The true split is **63 functional token imports (N, the conversion count) + 1
  esbuild alias + 2 dead-code lines + 2 comment refs = 68**, all of which must
  clear for the acceptance grep to hit zero. Recorded in the boundary doc §5 table.
- **Two findings Rev1 missed, now bytes-verified (boundary doc §3.5, §3.3):**
  - `image/src/renderer/build-bundle.ts:33` — an esbuild **`@sa/brand` alias**
    (`resolve(REPO_ROOT, "packages/brand/src")`), not a token import. Rev1's
    import-scoped inventory couldn't see it. It is **injection-relevant** (this
    esbuild bundle is the cover-render path's module mechanism — the
    `--brand`-resolved-descriptor wiring plugs in here) AND a **live §1b
    `REPO_ROOT`-fragility instance** — the two converge on one file, as ARCH-SEP
    predicted. Surfaced to Master with the injection recon; not resolved here.
  - `render-remotion/src/tokens.dead/` — deletion is **bytes-verified**: the only
    reference to `tokens.dead` outside the dir is the breadcrumb comment itself;
    nothing imports it. Not comment-trusted — verified.
- **Grep instrument fixed:** §0.1 acceptance grep now uses quoted
  `--include='*.ts'`. Unquoted, interactive zsh glob-expands `*.ts` and the grep
  silently mismatches the scripted result — a verdict instrument must give the
  same answer pasted or scripted.
- **Two Rev1 mistakes named (not buried):** the inventory was import-scoped (missed
  the alias); a throwaway `grep -E "//"` classifier filter misclassified a live
  re-export (`comic-primitives/tokens.ts:1`) as a comment. That is a green proxy
  that lied — the exact failure the boundary doc governs, caught on self. The fix
  was enumerate-and-eye-judge, not a cleverer regex.

## 1. What this SOW governs
`docs/BRAND-ENGINE-BOUNDARY.md` is a **weighted DoD component of SEAM-2** (equal to
the acceptance grep). SEAM-2 is done only when: grep §0.1 = 0 · the boundary doc's
§5 ledger is complete (all 68 cleared, all six packages converted) · the record is
corrected. This SOW is the story of building that artifact.

## 2. Format & placement (ruled)
`docs/BRAND-ENGINE-BOUNDARY.md`, **top-level `docs/`** — code-truth, sibling of
`BRAND-SEAM.md` which it continues; NOT `docs/decisions/` (those are point-in-time
ADRs; this is a living structural-property doc). Placed untracked in the worktree,
uncommitted, pending the first-conversion commit. Living-doc discipline (§13):
`Status: LIVING/ACTIVE`, dated header, completeness ledger, per-entry provenance,
dated changelog — all present at r2.

## 3. §4 correction-pointers — corrected from charter after byte-read (unchanged from Rev1, restated)
- **`docs/BRAND-SEAM.md` — EXTEND, do not retract.** Full byte-read shows it is
  the leak *cautionary tale*, already accurate, and files the very surface SEAM-2
  converts under "Remaining surface (recorded, not owed)." Correction = mark that
  surface now-owed-and-closed, pointing at `BRAND-ENGINE-BOUNDARY.md`.
- **`docs/decisions/0001-sow-revision-6-delta.md` — NOT a target** (KaTeX delta;
  matched "delta" only). **CENSUS / V1_COMPARISON — NOT targets.**
- Reported as a divergence from the charter's "engine knows nothing" assumption,
  not silently executed.

## 4. FORK-COLORS folded into conversion (unchanged from Rev1)
Conversion standardizes engine consumers on the `designTokens` canon, killing the
`colors.ts` deep-import fork as it goes. Forked consumers' values differ → some
renders legitimately change → eye-judged, called out per render so a legitimate
change is not misread as a regression.

## 5. The pairing rule (staleness across the two docs)
Boundary doc and this SOW advance together; every boundary-doc changelog revision
is mirrored here (date · boundary-doc rev · what changed). A gap between them is
the staleness signal. Binding self-rule: boundary-doc edit + its changelog line +
this SOW's mirror land in the same block or none do. **Mirror log:**
- boundary doc **r1** ↔ SOW **Rev1** (2026-07-09): doc created, seeded classes.
- boundary doc **r2** ↔ SOW **Rev2** (2026-07-09): count reconciled to 68=63+1+2+2;
  §3.5 alias + §3.3 tokens.dead findings; grep quoting fixed; §5/§13 headers added.

## 6. Rev-6 compliance note (this stream's backfill obligation)
Master shared `CLAUDE.md` Rev 6 (2026-07-09) mid-stream. Its binding additions and
SEAM-2's response:
- **§5/§13 dated status header on every SOW/decision doc** — added to the boundary
  doc (r2) and this SOW. The already-filed SEAM-2 chain (Leak Inventory, Descriptor
  Proposal, Boundary Skeleton Rev1) + earlier ARCH-SEP decision docs lack it →
  **backfilled as their own dated revision files** (append-don't-revert), a
  separate batched step so it doesn't tangle with conversion.
- **§10 step 5 type-producers** — provisioning ran the old 5-step ritual; whether
  `make prisma-generate content-gen build-brand` ran inside `verify-full`'s chain
  is resolved by the declare-first `verify-full` gate: green = baseline held; a
  `no-unsafe-*` flood = the type-starvation tell → escalate, do not grind (Rev 6).

## 7. Changelog
- **Rev2 — 2026-07-09:** created superseding Rev1. Folded r2 reconciliation (count
  68=63+1+2+2; build-bundle alias §3.5; tokens.dead bytes-verified; grep quoting).
  Added §5/§13 dated header + §6 Rev-6 compliance note. Pairing mirror log started.
- **Rev1 — 2026-07-09:** (see `SEAM-2-Boundary-Doc-Skeleton-Rev1.md`, now
  `SUPERSEDED-BY` this file) — boundary doc r1 drafted; format/§4/pairing set.

## 8. Sequence (Rev-6-compliant)
boundary doc r2 placed (replaces the untracked r1 in the worktree `docs/`) →
declare-first `verify-full` gate (= §10-step-5 check) → Master commit clearance on
declare-first → §13 header backfill onto the filed SOW chain (batched) → injection
recon to Master (the `build-bundle.ts` alias IS the wiring point + §1b crossover)
→ per-consumer conversion (atomic: convert + boundary entry + changelog + SOW
mirror; render-verified SA byte-identical / AIPE second-brand; FORK-COLORS
consumers eye-judged) → `@sa/atmospherics` STOP-for-Master → `tokens.dead` delete
(bytes-verified) → §4 record corrections. **Done when:** grep §0.1 = 0 · ledger §5
complete · record corrected. Then the physical split is chartered against §4.
