# SOW — Phase BR: Speech-Bubble Redesign (Organic Balloons) — Rev P · VAULT-RESOLUTION FIX (env-or-.env, matching repo convention)

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev O (immutable).
**Status:** A small but instructive correction. Rev O's `-10` made `SA_MEDIA_ROOT` strictly required from the
process environment to stop the repo-pollution fallback — but that **broke a correctly-configured machine**:
the operator's vault is defined in `.env` and symlinked via `make link-media` (both working), yet a bare
`npx tsx` shell doesn't load `.env`, so the harness errored "SA_MEDIA_ROOT not set" on a setup that was fine.
`-11` resolves the vault the way the repo actually does — **read `SA_MEDIA_ROOT` from the environment if
exported, else parse it from `.env`** (the single source of truth) — erroring only if neither provides it,
never falling back into the repo. The glyph-advance measurement pass (the actual (N-ii) work) is unchanged
and still pending its validation run.

---

## 0. LINEAGE (carried from Rev O §0; appended)

… → N (affine ruled conditional) → O (affine FAILED validation; (N-ii) triggered; glyph-measurement pass
added; SA_MEDIA_ROOT made strictly-required) → **P (the strict requirement over-corrected and broke a
working symlinked vault; -11 resolves env-or-.env per the real repo convention)**. Rev D–O immutable.

**Artifacts:** BR-01 committed + data-gate-clean (`make verify-full` confirmed passing this session).
`phase-br-organic-render-harness-11` applied. **Next to build:** `phase-br-organic-body-viewbox-1` (Z) — on
the MEASURED glyph table, once the glyph-measurement run validates < 2.5px.

---

## 1. THE OVER-CORRECTION AND ITS FIX (the vault-resolution bug)

**What -10 did:** to stop the repo-pollution fallback (renders written into `<repoRoot>/render-diagnostics/`
when `SA_MEDIA_ROOT` was unset), -10 required `process.env.SA_MEDIA_ROOT` and errored hard if absent.

**Why that broke a working machine:** the operator surfaced the real convention (probe M1–M4):
- `.env` defines `SA_MEDIA_ROOT=/Users/<user>/Documents/SA_Media` (`.env` line 82) — the SINGLE SOURCE OF
  TRUTH. `make link-media` requires it and symlinks `packages/assets/public/media → $SA_MEDIA_ROOT`.
- **`make` loads `.env`; a bare `npx tsx` shell does NOT.** So when the operator ran the harness directly
  (not through a make target), `process.env.SA_MEDIA_ROOT` was empty — even though `.env` defined it, `make
  link-media` had succeeded ("✓ Media vault connected"), and the symlink was live. The harness errored on a
  correctly-configured setup.
- The existing `scripts/` convention (M4: `music-extract.mjs` etc.) also reads `process.env.SA_MEDIA_ROOT` —
  but those run via `make` targets that source `.env`. The harness must work under a bare `tsx` invocation,
  so it has to load `.env` itself.

**What -11 does:** `resolveMediaRoot()` returns `process.env.SA_MEDIA_ROOT` if exported, else parses
`SA_MEDIA_ROOT` from `.env` (the exact value `make` uses), else errors. Env var takes precedence (explicit
override); `.env` is the fallback (the repo default); neither → error, never the repo-source fallback.
Verified: resolves from `.env` with no env var set (the operator's exact failure mode), env var overrides,
empty/absent → null → error. `render-diagnostics/` is already gitignored (`.gitignore` line 168), so vault
output stays out of git regardless.

**LESSON (banked):** a fix that hard-fails to prevent a bad path must not also reject the GOOD paths. -10
correctly identified "never write into the repo" but encoded the vault location as "must be in the process
env," which is only one of the repo's two working mechanisms (env-export OR `.env`+symlink). The corrected
rule resolves the vault through the repo's actual source of truth, not through one incidental access method.
Generalizes: when hardening against a failure mode, enumerate the LEGITIMATE configurations first so the
guard doesn't false-positive on them — the repo already told us the convention (`.env` + Makefile), and the
fix should match it rather than impose a stricter one.

---

## 2. WHERE (N-ii) STANDS — the glyph-measurement run is still pending (unchanged from Rev O)

The substance of the (N-ii) work is unchanged by this vault fix. The affine FAILED machine validation
(Rev O §1: validate-7 +7.1px, validate-18 −29px, both over the 2.5px bar) because character COUNT is the
wrong independent variable (Rev O §2: px/char swings 7.29→9.56 by glyph identity). The harness now MEASURES
the per-glyph advance table (renders runs of each glyph in Space Grotesk 600 @18px, advance = width(20) −
width(19) to isolate from side-bearing), validates the measured table reproduces all five fixtures < 2.5px,
and emits `glyph-advances-space-grotesk-600-18px.json` — the frozen font-coupled constant (Z) embeds. With
-11's vault fix, this run can finally execute against the live vault. PENDING: operator runs `-11`, reports
whether the measured glyph-sum reproduces all five fixtures < 2.5px → (N-ii) confirmed → FX builds (Z).

---

## 3. STANDING DOCTRINE (carried + appended)

- **Harden against the bad path without rejecting the good ones (NEW, Rev P §1):** a guard that hard-fails
  must enumerate the legitimate configurations first; match the repo's actual convention (`.env` + symlink),
  don't impose a stricter access method that false-positives on a working setup.
- **Probe the machine, don't reconstruct (Rev N §1, paramount):** this fix came from probing the real
  Makefile/.env/symlink (M1–M4), not from reasoning about how the vault "should" work.
- **The validation discipline is load-bearing** (Rev O §5): fit on two, validate on a third; it caught the
  affine's 29px miss.
- **Measure the table too, don't guess it** (Rev O §5); **the glyph table's font-coupling is an accepted §0.1
  liability** (Rev O §3) — re-measure if the font ever changes.
- **SA_MEDIA_ROOT from env-or-.env; renders never in the repo** (Rev P §1, refines Rev O §4).
- **Render is the only verdict** (Rev K §0.1); appearance-changing cuts include their harness (Rev M §1).
- **Immutable revision letters AND tarball numbers** (Rev H §7 / Rev N §5); program-wide to WP/LS — a name is
  as immutable as its content.
- **Stage specific files, never `git add -A`** (re-affirmed this session): the operator's working tree holds
  other tracks' uncommitted work (FurnitureDispatcher, core/index, depthTransform, narrative-author, the LS
  SOW rev-u); the harness commit stages ONLY `scripts/render-organic-baseline.mjs`,
  `scripts/_harness_support`, and `.sa-applied-tarballs.log`.

---

## 4. Build order — current

✅ BR-T → ✅ BR-01 (committed; baseline EXACT; affine FAILED; vault resolution fixed) →
**`phase-br-organic-body-viewbox-1` (Z) — on the MEASURED glyph table (N-ii), pending its < 2.5px
validation run** → BR-02 (A) → BR-04 → BR-03 → BR-05.

---

**For master, in one line:** Rev O's strict `SA_MEDIA_ROOT`-required fix over-corrected and broke a
correctly-configured machine (vault defined in `.env` + live symlink, but a bare `tsx` shell doesn't load
`.env`); `-11` resolves the vault from env-or-`.env` matching the repo's real convention (Makefile + `.env`
single source of truth), erroring only if neither provides it and never falling into the repo — the (N-ii)
glyph-measurement work is otherwise unchanged and its validation run is the next gate before (Z).
