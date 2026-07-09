> **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SEAM-2-Boundary-Doc-Skeleton-Rev2.md`
> _(§13 dated status header — backfilled 2026-07-09 per CLAUDE.md Rev 6; source of Created: (mtime). Header-only: content below is unchanged from the original.)_

# SEAM-2 — Boundary Doc Skeleton & Governance, Rev1  (SOW / story-of-the-work)
**Filed:** `sow/arch-sep/`. **Authored:** 2026-07-09 · base `86ceb474`. **Stream:** SEAM-2.
**Pairs with (artifact):** `docs/BRAND-ENGINE-BOUNDARY.md` (code-truth, in the
code repo). This SOW is the *story* of making that artifact; the artifact is the
code-truth. Per Master's ruling: artifact-of-the-code stays in `docs/`;
story-of-the-work goes to the sows repo.

---

## 1. What this SOW governs
`docs/BRAND-ENGINE-BOUNDARY.md` is a **weighted DoD component of SEAM-2** (equal
to the acceptance grep): SEAM-2 is not done when the grep hits zero — it is done
when the grep is zero AND the boundary doc classifies every converted module AND
the record is corrected. This SOW records why the boundary doc exists, where it
lives and why, the corrected §4 correction-pointers, and the rule that keeps the
two documents from drifting.

## 2. Format & placement decision (for Master's ruling)
- **Placement:** `docs/BRAND-ENGINE-BOUNDARY.md`, **top-level `docs/`** — sibling
  of `BRAND-SEAM.md`, which it explicitly continues. **Not** `docs/decisions/00NN`:
  the ADRs are point-in-time *decisions* (KaTeX engine, viz house-style); the
  boundary doc is a *living structural property of the code* (class of
  `BRAND-SEAM.md`/`IR_SPEC.md`), which grows as the cut proceeds. Recommend
  top-level; Master to confirm.
- **Living-doc discipline (operator's binding instruction):** the doc carries a
  `Status: LIVING`, a completeness ledger (the staleness detector), per-entry
  timestamp+commit+ruled-by provenance, and a dated changelog — so a reader can
  always tell *when it was last touched, what changed, what's missing, and
  whether it is self-consistent*. Built in at r1, not retrofitted.

## 3. §4 correction-pointers — CORRECTED after byte-read (divergence from charter reported)
The re-charter assumed `BRAND-SEAM.md` carries an "engine knows nothing"
overclaim to retract. **Full byte-read refutes that** — reported, not papered
over (repo wins over a stale instruction):
- **`docs/BRAND-SEAM.md` — EXTEND, do not retract.** Its full text is the leak
  *cautionary tale* (the `series` field leak; "only a second brand on screen
  exposed it") and it already states the content-vs-brand test. It even files its
  own open edges under **"Remaining surface (recorded, not owed)"** — base chrome
  + the `@sa/brand` barrel `colors.*`/`fonts.*` in render templates. **That
  remaining surface is exactly what SEAM-2 converts.** Correction = a forward
  pointer: mark that surface *now owed and closed by SEAM-2*, pointing at
  `BRAND-ENGINE-BOUNDARY.md`. No retraction; the doc was accurate.
- **`docs/decisions/0001-sow-revision-6-delta.md` — NOT a target.** It is the
  KaTeX/LaTeX Revision-6 delta; it matched the recon grep on the word "delta"
  only. No brand-separation claim. Charter's assumed "brand Delta" does not exist
  in these bytes.
- **`docs/phase-wp/WP-00-CENSUS.md`, `docs/V1_COMPARISON.md` — NOT targets.**
  CENSUS's hits are unrelated `brand/src/primitives/world/` debt; V1_COMPARISON is
  an empty template ("fill in once renders complete"). Neither overclaims.
- **Net §4 target list:** `BRAND-SEAM.md` (extend) + the SEAM SOW chain's
  completion note (Rev-10 equivalent, in the sows repo) + the Delta of
  partial→complete (a NEW record, not the KaTeX delta). Line-cited pointers land
  with each correction commit.

## 4. FORK-COLORS folded into conversion (not a separate stream)
`BRAND-SEAM.md` filed FORK-COLORS as a chartered wart; ARCH-SEP/SEAM-2 recon
independently found the same fork (`colors.ts` deprecated/drifted vs
`designTokens.ts` canon; `designTokens` shadows `colors.ts` at the barrel).
Conversion standardizes every engine consumer on the `designTokens` canon as it
converts — so the leak-fix and the fork-kill are one cut, not two. **Render
caution (recorded in the boundary doc §3.3):** forked consumers' values differ,
so some renders legitimately change → eye-judged, not byte-identical, and called
out per render so a legitimate change is not misread as a regression.

## 5. The pairing rule (staleness across the two documents)
The boundary doc and this SOW **advance together**. Every boundary-doc changelog
revision is mirrored by a changelog entry here (date · boundary-doc rev · case
added). **A gap between them is itself the staleness signal** — if the boundary
doc is at r5 and this SOW's last mirror-note is r3, the record is stale by
construction and the inconsistency is visible. Binding self-rule: the boundary-doc
edit, its changelog line, and this SOW's mirror-note land in the **same block** —
atomic, like the `cp`-and-verify pattern — or none do.

## 6. Changelog
- **r1 — 2026-07-09 · base `86ceb474`:** SOW created. Boundary doc r1 drafted
  (test + value-vs-mechanism principle + R1/R2/FORK-COLORS seeded + atmospherics
  STOP-for-Master + ledger). Format/placement decided (top-level `docs/`, pending
  Master's confirmation). §4 target list corrected from charter after byte-read
  (BRAND-SEAM extends-not-retracts; Delta/CENSUS/V1 are not targets). Pairing rule
  set. No module converted yet.

## 7. Sequence (unchanged by this SOW; recorded for the chain)
boundary doc placed in `docs/` (Master confirms placement + seeded classes) →
declare-first hygiene (5 undeclared packages, one commit) → injection recon to
Master (lean: resolved-descriptor-on-`--brand`-entry) → per-consumer conversion
(each: convert + boundary-doc entry + changelog + this-SOW mirror, atomic;
render-verified SA byte-identical / AIPE second-brand; FORK-COLORS consumers
eye-judged) → `@sa/atmospherics` STOP-for-Master when reached → `tokens.dead/`
disposition per its `git log` breadcrumb → §4 record corrections. **Done when:**
grep §0.1 = 0 · ledger §5 complete · record corrected. Then the physical split is
chartered against §4's repo-assignment view.
