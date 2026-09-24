---
sow: zbs
n: 12
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Shared visuals library built: ducktyper-visuals PR #1 (five pure components, 25 linear algebra and probability visuals, clocks, vendoring) and studio PR #15 (figure cues), both awaiting the operator"
requested_by: "operator 2026-09-24 (chat, ~22:00Z), recorded verbatim on #735 comment 5822977652: 'i support the one component and many clocks, we have a ducktyper-assets repo, we should have something similar ducktyper-visuals … at the very least around 20 visuals that they need to be robust, on-brand and in-world … this dedicated repo that is private in rodriveracom. Yes, we are doing distill.pub style content, so definitely we need to have katex in the studio and on the site … start with the fundamentals … linear algebra and probability theory … go ahead and work on all this'"
authority: "ZBS-SOW-01 §7; ZBS-SOW-11 §6 (options), decided by the operator as above. Scope flags for the elders in §5: R-9 (the new repo's name starts with ducktyper) and R-32b (profrod-site is another org's repo)."
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: "rodriveracom/ducktyper-visuals (private, new) and rodriveracom/zeobroadcastingstudio (private)"
work_worktree: "/Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs (ZBS's own clone; the operator's checkout at …/ducktyper-visuals was not touched) and /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs"
branch: "ducktyper-visuals zbs/foundation-2026-09-24; zeobroadcastingstudio zbs/shared-visuals-2026-09-24"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-12/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-12/ (392 library review screenshots in 4 themes, report.json, 12 studio figure previews; SHA256SUMS, 405 lines, 22 MB)"
last_host: Mac-mini
last_head_sow_repo: a8fcc4ae
last_head_work_repo: "ducktyper-visuals 054dd0466a51dac65050eb14fbba680e2d178b31; zeobroadcastingstudio a0e4fd7abf03c3a428ae2f9f2a79b06bf90aebc8"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "both PRs need the operator's approval of their exact heads; the R-9 and R-32b scope questions are the elders'"
next_three_acts: ["on approval of ducktyper-visuals#1: merge, then re-materialize the studio copy from the merged head if it was squashed, and gate PR #15 again", "phase 3, profrod-site: prepare the island and KaTeX change only as the elders direct (R-32b)", "more visuals on the same components: 2-D Gaussian covariance, probability trees, conditional independence, then the textbooks' deep-learning primitives"]
ledger:
  - claim: shared visuals library, phase 1
    state: SHIPPED
    commit: "ducktyper-visuals@054dd0466a51dac65050eb14fbba680e2d178b31 (PR #1, 2 commits)"
    check: "Structural gate, seat-attested, not independent (r1 §3): make check exit 0, typecheck clean, 18/18 tests; make review 25 visuals, 392 screenshots, 0 issues, stalled-clock pass on every visual (readback-01). Teaching quality and look: the operator judges by eye."
  - claim: studio figure cues, phase 2
    state: SHIPPED
    commit: "zeobroadcastingstudio@a0e4fd7abf03c3a428ae2f9f2a79b06bf90aebc8 (PR #15)"
    check: "make check exit 0 (check-vendor 18 files match, astro check 0 errors, 89/89 tests, market pass); npm run build exit 0, no chunk warning; review-simulations against a private server on :4399: 276 states, 69 stalled-clock states, 0 issues (readback-02, readback-03)"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-12: the shared visuals library

## 1. What the operator decided

The operator's words are quoted in the frontmatter and on #735 (comment 5822977652).

| # | Decision | Where it stands |
|---|---|---|
| 1 | Architecture C from SOW-11 §5: **one component, many clocks** | Built |
| 2 | A private repo, `rodriveracom/ducktyper-visuals` | Built there |
| 3 | KaTeX in the studio and on the site | Studio done; site pending (§5) |
| 4 | Linear algebra and probability first | 14 + 11 visuals |
| 5 | At least about 20 visuals, robust, on-brand and in-world | 25 |

## 2. The library: rodriveracom/ducktyper-visuals#1 @ `054dd04`

Every component is a pure function of `(visual, step, progress, theme)`. It never reads time, never schedules anything and never names a color.

| Part | What it is |
|---|---|
| **Components** | `Plane` (vectors, angles, projections, 2×2 maps that carry the grid), `Chart` (bars, curves, shaded areas, balance point), `TensorGrid` (matrices, sliding focus, worked sums, flying cells), `Blocks` (area diagrams, icon arrays), `Equation` (KaTeX; `\term{id}{…}` shares a mark's color and lights up with it), `Figure` |
| **Animation** | Keyed marks: the same id moves, a new id enters, a missing id leaves. Step *s* at progress 1 is drawn from step *s* alone |
| **Clocks** | `useStepProgress` and `runStep` (live, with a 400 ms watchdog), `timeline` (Remotion), `FINAL` (comic slides) |
| **Schema** | `zod/v4`, which works under zod 3.25 (studio) and zod 4 (DuckTyper) |
| **Catalog** | 25 visuals, listed in `docs/CATALOG.md`. They are set in the Prof Rod universe (Mator, Quackster, Prof Rod) and use USD. Every number is computed; the seeded simulations name their seeds |
| **Themes** | `profrod`, `profrod-board`, `rasa` and `zero-employee`, each hex citing its source. **PROVISIONAL:** the chalkboard theme's green and red, because no brand chalk green or red exists |
| **Vendoring** | `scripts/materialize.sh` writes `VENDOR.lock` (commit plus sha256 per file) and `check-vendor.sh` into a consumer. The check fails on an edited, missing or extra file; tested both ways (readback-03) |

**Gate** (readback-01, seat-attested):

- `make check`: exit 0, 18/18 tests.
- `make review`: 25 visuals, 392 screenshots, 4 themes, 0 issues. The stalled-clock pass freezes animation frames after two ticks, and every visual still reaches progress 1.

**Found and fixed during the build:**

1. **The review measured KaTeX's square-root SVG instead of the drawing.** A real label overlap on `gaussian` step 3 slipped through. The checker now selects `svg[data-dtv-frame]`.
2. **Eye review of the screenshots found crowding.** Labels crowded arrow tips. A relayout step drew its new matrix on top of the one still sliding; it now runs in three beats. A focus band lagged its block. Captions appeared before the boxes settled. All four are fixed.
3. **`materialize.sh` resolved a relative target after changing directory.** The first run wrote into the library clone's untracked `src/vendor`. It was removed there with `rm -r` on that one path; `git status` was clean afterwards. Fixed in `054dd04`, and the script now refuses targets inside the library.

## 3. The studio: rodriveracom/zeobroadcastingstudio#15 @ `a0e4fd7`

- **Figure cues.** A new `figure` simulation names a library visual and gives the studio's title, caption and `say` for each of its steps. The schema refuses:
  - unknown visuals;
  - a step count that differs from the library's.
- **Clock.** The figure uses the library's clock and watchdog. It also obeys the card's `visual:transport` events. The first review run caught figures mid-animation because they ignored the transport's seek; that is fixed.
- **Loading.** KaTeX loads in its own chunk. The Overlay went from 507 kB, over Vite's warning, to 157 kB.
- **Vendored copy.** It sits at `src/vendor/ducktyper-visuals`, and `make check` runs `check-vendor.sh` first.
- **Gate** (readback-02):
  - `make check` exit 0: 89/89 tests, 0 `astro check` errors.
  - Build exit 0.
  - Browser review: 276 states, 69 of them stalled-clock, 0 issues.
  - The review ran against ZBS's own server on :4399. The operator's controller on :4310 was not touched.
- **Base.** PRs #13 and #14 had been merged. PR #15 targets `main` @ `3bed166` with one commit.

## 4. New dependencies

KaTeX's facts were posted on #735 before it was added. `commander` is reported here and on #735.

| Package | Where | Facts |
|---|---|---|
| `katex` 0.17.0 | library (dev and peer), studio (runtime) | MIT; first published 2014-09-15; about 18.8 M downloads a week; https://www.npmjs.com/package/katex. The same pin as DuckTyper's three packages. The newest release, 0.18.9, published 2026-09-23, was **not** taken |
| `commander` 8.3.0 | nested under katex in the studio lockfile | MIT; package created 2011-08-14; this version published 2021-10-22; about 375 M downloads a week (2026-09-15 to 21). Used only by KaTeX's command-line tool. DuckTyper's lockfile already holds the same nested copy |
| `zod` | studio, now a direct dependency | 3.25.76 was already in the lockfile through Astro |

All other library dev dependencies use the exact versions already in the studio lockfile.

## 5. Questions for the elders and the operator

1. **R-9 and the repo name.** R-9 puts "anything under ducktyper" outside ZBS. The operator created `rodriveracom/ducktyper-visuals` and directed ZBS to build it. ZBS worked only in its own clone and wrote nothing in DuckTyper itself. **Is ducktyper-visuals ZBS's to keep working in?**
2. **R-32b and profrod-site.** The operator wants KaTeX and these visuals on the site, but the site is another org's repo. The recipe is ready in the library's `docs/CONSUMING.md`: an island rendered server-side at progress 1, `client:visible`, and a vendored copy under `src/`. **Should ZBS open a PR there, or hand the recipe to the site's stream?**
3. **Approvals** (the operator's):
   - ducktyper-visuals#1 @ `054dd04`;
   - zeobroadcastingstudio#15 @ `a0e4fd7`.

   If #1 is squash-merged, ZBS re-materializes the studio copy from the merged head and gates #15 again before its merge.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
