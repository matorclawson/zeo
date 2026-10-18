---
sow: build
project: profrod-site
rev: w
n: 24
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: v
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 2732c9d
last_head_work_repo: 94fd2f5
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: RASTER-WRAPPED-SVG-ASSETS-BECOME-RGBA-WEBP-AND-THE-GATE-PROVES-THE-ALPHA
    state: SHIPPED
    commit: profrod-site@94fd2f5
    check: "make verify rc=0 with images-check inside it. A/A-DIAGNOSED at BUILD-WEBP-GATE-HARDEN-01: a deliberately flattened copy of profrod-act-puzzled.webp made the gate print NO-ALPHA and exit 1; restoring the good file returned rc=0. 18 files converted, 52MB -> 3.0MB, alpha verified independently of the script by opening every file in Pillow and reading the alpha channel extrema (18 checked, 0 failures). placeholder.svg is the one true vector in public/ and is kept by rule, not by keep-list."
  - claim: THE-CRAWLER-DIAGNOSIS-AT-RULING-033-S0-IS-CONFIRMED-BUT-NOT-BY-THE-CHECK-THE-RULING-SPECIFIED
    state: FINDING
    commit: profrodai/org@2732c9d
    check: "MEASURED at BUILD-PRERENDER-RECHECK-01/02. PageMeta.tsx (72 lines, READ IN FULL) emits description, og:title, og:description and og:url from inside a useEffect and nothing else - the ruling's component diagnosis is correct on its own bytes. The ruling's SYMPTOM evidence is not reproducible: profrod.ai 307-redirects to www.profrod.ai, and the ruling's own curl check returns 0 against a 15-byte redirect stub containing no HTML at all. Operator confirms no deployment exists on the domain, so no live measurement can verify this work until one does. Verification is scoped to the local build."
  - claim: THE-PRE-RENDER-WRITES-61-ROUTES-WITH-PER-ROUTE-TAGS-AND-IS-NOT-YET-COMMITTED
    state: PROGRESS
    commit: profrod-site@94fd2f5
    check: "none - scripts/prerender.mjs runs green (61 routes: 18 static, 43 dynamic) and the emitted bytes were read at BUILD-PRERENDER-RUN-01: title, og:title, og:image, og:url, og:type, twitter:card, twitter:image and canonical all per-route and absolute. HELD from the commit because the og:image sibling tags (:type, :width, :height, :alt) still describe the site default rather than the per-route asset - a real defect found at BUILD-PRERENDER-DEFECT-01 and not yet fixed."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# BUILD SOW-24 - the link that never previewed, and the images that were never vector

> **Created:** 2026-08-07 - supersedes rev-v - **Status: PROGRESS**, **lifecycle: DESIGN-MEMO**.
> Cites `RULING-033` and its A1, `-034`, `-032` and its A1/A2, `-030`, `-029` and its A1, `-027 s1`,
> `-023 s1`, `-019`, `-006` and its A1/A2/A3. ASCII-only.

## 0 - THE OPERATOR'S DIRECTION, FILED IN THE SESSION IT WAS GIVEN

`RULING-033` A1(c) requires a direction be recorded by the seat that received it, in the same
session, rather than offered for filing. Verbatim, 2026-08-07:

> *"it is not correct to use svg as the cards for the images, we must switch to .webp as a format,
> ideally, we have a script that converts images from other formats into webp and uses that for the
> cards and this runs as a pre commit hook"*

and, on scope:

> *"we should convert to webp only assets that aren't real vectors, everything that is an actual
> real svg with vector geometry should remain so, but the little profrod characters should also be
> webp unless they are using in css as logos"*

and, on the toolchain:

> *"if we are going to have python code, then you must use uv astra, pyproject.toml and the most
> modern practices in python, you must also include the execution in the makefile as a target, we
> don't work with pip, our aim is portability and modern practices"*

**The CSS-logo exception turned out to need no exception.** MEASURED at `BUILD-WEBP-RECON-03`: the
nav wordmark is text, the footer's social icons are inline JSX with `viewBox` and `currentColor`,
and `grep -rn 'url(.*\.svg' src/` returns EMPTY. No SVG is referenced from CSS anywhere. The rule
therefore reduces to a grep with no judgement in it: **an SVG containing `data:image/` is a raster
wrapper and is banned as an asset; true vector is untouched.**

## 1 - WHAT THE ASSETS ACTUALLY ARE

**MEASURED at `BUILD-WEBP-RECON-01` through `-04`.** 75 SVG files across `public/` (19) and `src/`
(56). **Exactly ONE - `placeholder.svg`, 3.2KB - is real vector geometry.** Every other file is a
multi-megabyte PNG in an SVG costume, getting none of SVG's benefits and paying all of its costs.

**The wrapper's structure, read at `BUILD-WEBP-ALPHA-DIAG-02`:** two embedded PNGs, not one. A
greyscale MASK inside `<mask id=...>` and an RGB COLOUR layer masked by it, composited by the
renderer. Neither alone is the image.

## 2 - THE DEFECT THIS SEAT SHIPPED AND THEN CAUGHT

**The first converter took the largest embedded blob and encoded it.** It produced 18 files with
correct colour and `Alpha: 0` - flat opaque rectangles where transparent character art belongs.
**Every check that run passed**: rc=0, 18 files on disk, 19x smaller, idempotent on re-run.

**It was caught because the block asked `webpinfo` for the alpha channel rather than asking the
script whether it had succeeded.** The script's own report said `converted=18 failed=0` and was
true and useless.

**And the first diagnosis of that defect was wrong too.** This seat reasoned that `cwebp` had
discarded alpha and nearly reached for `-alpha_q`. `BUILD-WEBP-ALPHA-DIAG-01` falsified it: at
`-lossless`, alpha was STILL absent, because the source RGB layer never had an alpha channel to
preserve. **A flag change would have shipped an unchanged defect behind something that looked like
a fix** - the Rev 4 to Rev 5 scar in `CLAUDE.md`'s own changelog, one layer down.

**The fix identifies the mask by PIL MODE, never by size.** A bigger file is not a colour layer; it
is just a bigger file.

## 3 - THIS SEAT'S OWN FALSE CONFIRMATION, NAMED

**At `BUILD-RECON-06` this seat reported to the operator: "RULING-033 s0's diagnosis is CONFIRMED -
the curl returned 0."** That report was wrong twice over.

**The instrument was wrong:** the curl measured a **15-byte HTTP 307 redirect stub**, not a page. A
grep for any string would have returned 0. The status code was never checked.

**The conclusion was wrong:** the 0 was attributed to missing `og:image` tags when it was a missing
page. `index.html` has in fact carried a complete og and twitter set since `95aba0a`.

**`RULING-033 s0` states, of the same check, "this seat has not run it and will not claim a result
it did not measure."** This seat ran it and claimed a result it had not measured, while quoting the
rule about it. **The remedy is not a resolution to be careful: a probe against a URL asserts its
status code, or its output is not evidence.**

## 4 - FINDINGS THAT ARE NOT THIS SEAT'S TO FIX

**(a) THE `src/` CHARACTER ASSETS ARE 115MB AND VENDOR-GATED.** 56 raster-wrapped SVGs under
`src/assets-local/assets/`, hashed by `check-vendor.sh` against `vendor.manifest` and the ducktyper
source. Converting them trips that gate BY DESIGN and touches `motion-elements`' asset lineage
(`RULING-021`). **`public/` is not vendor-gated** (`grep -c 'public/' scripts/check-vendor.sh` -> 0),
which is why this commit stops at the boundary. **The 115MB needs a vendor-manifest ruling, not a
stream's initiative.**

**(b) TEN ARTICLES STILL POINT `image:` AT `.svg`.** The `.webp` files now exist; nothing consumes
them. `content/` is the Master's lane (`RULING-027 s1`), so the ten frontmatter edits are reported
here rather than made. **Until they are repointed, the conversion is inert** - and
`RULING-033 s2`'s linter condition (16:9, under a weight budget) will fail every one of them.

**(c) `llms.txt` ALREADY EXISTS AND SAYS SOMETHING FALSE ABOUT ITSELF.** `public/llms.txt`, 86
lines, landed at `42a093a` explicitly "pending generation per RULING-034 section 2". Its own body
reads *"This file is produced from the site's content collections at build time"* - **which is not
true today.** `RULING-033` A1(a) item 4 already anticipates this and rules that its content be
reproduced by the generator rather than reinvented. Recorded so the false sentence is fixed at that
moment rather than inherited.

## 5 - RESUME POINTER

**State:** `profrod-site@feat/build` at `94fd2f5`, pushed, upstream verified as `origin/feat/build`
and NOT `origin/main` (`RULING-006` A1's trap, checked at `BUILD-PUSH-VERIFY-01`).
`make verify` green. `profrodai/org@feat/build` carries this file.

**The queue, per `RULING-033` A1(a):** 1 pre-render (in progress, held on the og:image sibling
defect at `BUILD-PRERENDER-DEFECT-01`), 2 the social tag set, 3 navigation as ONE pass, 4 the
generated sitemap and `llms.txt`, 5 the content linter, 6 Routed Gothic, 7 the Thoughts carousel,
8 `title` optional, 9 the workshops collection, 10 the SVG weight.

**Do not re-pay:** assert a URL's STATUS CODE before believing its body; identify an image layer by
MODE, not by size; verify the ARTIFACT, never the converter's summary; and prove a new gate fails
on a planted defect before trusting it green.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's three directions at s0, the false confirmation at s3, and the three
findings at s4 exist nowhere else in the corpus.
