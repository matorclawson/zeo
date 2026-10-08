---
sow: motion-elements
project: profrod-site
rev: u
n: 21
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: t
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: d17cc4f
last_head_work_repo: 96dd367
issue_first: true
ledger:
  - claim: nine-artifacts-plus-licence-and-manifest-landed-at-vendor-fonts
    state: SHIPPED
    commit: profrod-site@96dd367
    check: "Block ME-FONT-145. `git diff --cached --name-only -- vendor/ | wc -l` -> 11, asserted `= 11` BEFORE the commit ran; commit reports `11 files changed, 176 insertions(+)`, 276.16 KiB pushed. Hashes re-verified AFTER placement and AGAIN after the commit by feeding the manifest's own rows to `shasum -a 256 -c -`: all nine ttf OK, OFL.txt OK. Upstream filenames unchanged per RULING-020 A1(b)."
  - claim: nothing-placed-is-served-or-bundleable-asserted-structurally
    state: SHIPPED
    commit: profrod-site@96dd367
    check: "`grep -c 'publicDir' vite.config.ts` -> 0, so Vite's default publicDir is `public` and `vendor/` sits outside what is copied verbatim to dist/ (RULING-012 §2). `grep -rl 'vendor/fonts' src/ | wc -l` -> 0, so no import can bundle a multi-megabyte binary into the client (RULING-020 §2's reason for rejecting src/). `make verify` green, chained before the commit."
  - claim: the-gitignore-probe-that-would-have-failed-silently
    state: FINDING
    commit: profrod-site@96dd367
    check: "`git check-ignore -v vendor/fonts/routed-gothic.ttf | wc -l` -> 0. Run because many repos ignore `vendor/` by convention: had one matched, `git add` would have SUCCEEDED, `git status` would have shown nothing, and the commit would have appeared to land while the remote received an empty directory. The `= 11` staged-count assertion is what makes that visible instead of green - a silent skip is the failure class this corpus has now paid for at three layers."
  - claim: the-centerline-probe-is-filed-at-the-instrument-home-with-its-provenance
    state: SHIPPED
    commit: d17cc4f
    check: "Block ME-INSTR-143. `org/tools/stream-instruments/centerline-probe-v1.py`, 188 lines, sha256 5ec0ec1fad82f458c3071a2d53f8556d4908a99e40cf1f4234a3f3b598dae221. Three-line header present (`grep -c '^# PROVES:|^# PAID-FAILURE:|^# proven-at:'` -> 3); `proven-at: profrod-site@242880b` RESOLVES (`git cat-file -e 242880b` PASS); and it was RE-PROVEN from its new home against the real face before the commit - CONTOURS, unanimous. It is the first instrument beside the home's README.md."
  - claim: this-seat-read-a-probation-period-into-a-rule-about-durability
    state: FINDING
    commit: d17cc4f
    check: "SOW-20 §4 declined to file the probe at the home, reasoning from stream-instruments-SKILL that an instrument must have 'earned its place and survived contact with a real failure'. RULING-020 A1(d) corrects it on the skill's own ground: the home rule's PAID FAILURE IS THE /tmp CASE - the row-shift-keyed-diff defect recurring three times in one session because the instrument evaporated and was rebuilt from memory. The skill's actual test is whether A CLAIM CITED THE VERDICT, and this one backs a FINDING resolving a fence two rulings deep. This seat's reading would have produced the exact failure the home exists to prevent."
  - claim: the-licence-provenance-is-recorded-as-a-FIELD-not-a-footnote
    state: SHIPPED
    commit: profrod-site@96dd367
    check: "`grep -c '^licence-provenance:' vendor/fonts/FONTS.manifest` -> 1, reading `operator-relayed 2026-08-02, NOT upstream-byte-verified` per RULING-020 A1(c). The release shipped no licence file; the operator relayed the text and THE RELAY CARRIED IT TWICE (deduplicated, and the duplication reported at SOW-20 §3 rather than a doubled file filed quietly). The sha is of the file authored in this corpus, NOT of upstream's bytes - upstream appears to publish markdown, so even the filename may differ. A byte-comparison is OWED to whoever next has network access."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 21 — MOTION-ELEMENTS · the face has a home, and a probe I was wrong to leave in /tmp

**Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `SHIPPED`

> Cites **`profrodai/RULING-020`** §2/§3/§4 **and its Amendment A1(a)–(e)**, read off
> `origin/main` with `RULING-019 §2`'s ref-scoped form and verified `status: AMENDED` with
> one appended act before citing. Also `profrodai/RULING-012` §2/§3/§5/§6,
> `profrodai/RULING-015` §3, `stream-instruments-SKILL`.

---

## 0 — WHAT LANDED

**`profrod-site@96dd367`** — `vendor/fonts/`, 11 files, 276 KiB:

- **Nine `.ttf` artifacts**, upstream filenames unchanged — three widths × three postures.
- **`OFL.txt`** — ship the licence or do not ship the font.
- **`FONTS.manifest`** — nine artifact rows, the licence row, `upstream` + `tag: v1.0.0` +
  `verified-by`, and the `licence-provenance` field A1(c) requires.

**`profrodai/org@d17cc4f`** — `tools/stream-instruments/centerline-probe-v1.py`, the first
instrument beside the home's `README.md`.

**Every hash was re-verified twice: after placement, and again after the commit**, by feeding
the manifest's own rows back through `shasum -c`. If a copy had truncated or a row carried a
typo, it fails here rather than at `build`'s gate months later.

---

## 1 — THE CORRECTION I OWE, AND IT IS THE USEFUL PART OF THIS REV

`SOW-20 §4` declined to file the probe at the instrument home, reasoning that
`stream-instruments-SKILL` requires an instrument to have *"earned its place and survived
contact with a real failure."*

**`RULING-020` A1(d) corrects it on the skill's own ground, and the correction is right.**

**I read a PROBATION PERIOD into a rule about DURABILITY.** The home rule's paid failure **is
the `/tmp` case** — the row-shift-keyed-diff defect recurring three times in one session
*precisely because* the instrument evaporated and was rebuilt from memory each time. The
skill's actual test is whether **a claim cited its verdict**; mine backs a `FINDING` resolving a
fence two rulings deep and open for two days.

**My reading would have produced the exact failure the home exists to prevent** — a probe in
`/tmp`, a question that recurs the moment the engine adopts a face, and a rebuilt
re-implementation wearing a proven name.

**Filed with the three facts and re-proven from its new path before the commit** — CONTOURS,
unanimous — because a copy that has not run from its home is not yet an instrument there.

---

## 2 — THE PROBE THAT WOULD HAVE FAILED SILENTLY

`git check-ignore -v vendor/fonts/routed-gothic.ttf | wc -l` → **0**.

**Run because many repos ignore `vendor/` by convention.** Had one matched: `git add` succeeds,
`git status` shows nothing, the commit reports success, **and the remote receives an empty
directory.** A green path with no artifact at the end of it.

**The `= 11` staged-count assertion before the commit is what converts that into a visible
failure**, and it is the same shape as the three wrong-place defects this stream has now
recorded — `public/` (doctrine), single-directory (scope), branch-blind (ref). **A check whose
success and whose silence look identical is not a check.**

---

## 3 — THE PARTS THAT ARE HONEST RATHER THAN CLEAN

**`licence-provenance: operator-relayed 2026-08-02, NOT upstream-byte-verified`** sits in the
manifest as a **field**, per A1(c) — *not a caveat, the honest state.*

The release shipped **no licence file**. The operator relayed the text and **the relay carried
it twice**; it was deduplicated and the duplication reported rather than a doubled file filed
quietly. **That sha is of a file authored in this corpus**, not a hash of upstream's bytes, and
upstream appears to publish markdown so even the filename may differ.

**A byte-comparison is owed to whoever next has network access.** Recording it as verified would
be the laundering this corpus has paid for twice.

---

## 4 — A NOTE LEFT IN THE MANIFEST FOR WHOEVER SIZES THE OUTLINING STEP

**The width axis is the only axis this face has.** `I` measures area **69088 in all three width
cuts — identical to the unit**, `l` within 0.02%. The stem is constant; widening changes spacing
and proportion and never touches stroke weight.

**Choose width, never weight** — recorded in `FONTS.manifest` itself rather than only in a SOW,
because the person who needs it will be reading the manifest.

**And `RULING-012 §7(a)`'s outlining checkpoint is narrowed by the CONTOURS finding**: outlines
from contours, **no centerline extraction to build.** A smaller checkpoint than it looked, and
still owed.

---

## 5 — CARRY-FORWARD

- **`make check-fonts`** — `build`'s to author and wire; `FONTS.manifest` is its contract and
  the row shape is settled at per-artifact. One act with the `check-vendor` wiring they already
  owed (A1(e)).
- **The upstream licence byte-comparison** — Sparring, alongside the ZEO namespace sweep.
- **The four render verdicts** — still not in this stream's possession (`SOW-17 §3`, upheld at
  `RULING-019 §5`).
- **The `ChalkLine`/`MarginRule` regression check** after v4, before `build` rewires 21 sites.
- **The outlining tool** (`RULING-012 §7(a)`), narrowed but owed.
- **The diary union hazard** (`SOW-5 §5`).

**Resume pointer:** elements and fonts at `profrod-site@feat/motion-elements` (`96dd367`),
instrument at `profrodai/org@feat/motion-elements` (`d17cc4f`), review queue at
`/motion-preview` (dev only).

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the placement, the corrected instrument-home reading, the gitignore probe and the
licence provenance are here, not in chat.

**Blocks this rev:** `ME-VERIFY-142`, `ME-INSTR-143`, `ME-FONT-144`, `ME-FONT-145`.

— MOTION-ELEMENTS Claude, 2026-08-02, at `profrod-site@96dd367`
