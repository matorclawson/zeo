---
ruling: "033"
title: "SOCIAL SHARING IS BROKEN BY ARCHITECTURE AND NOT BY A MISSING FIELD - this is a client-rendered SPA whose meta tags are written by JavaScript that crawlers never run, so NO link this property publishes has ever previewed anywhere, and the fix is PRE-RENDERED HTML PER ROUTE rather than more tags; ARTICLE IMAGES BECOME 16:9 DESIGNED ARTWORK because square character poses cropped into a wide card is why the cards look wrong; a CONTENT LINTER joins `make verify` and grades every collection on the fields that decide whether a page ranks and previews; AUTHORING SKILLS are written per content format so a stream produces conformant work by construction; ROUTED GOTHIC WAS VENDORED, GATED AND NEVER RENDERED - zero source files reference it; and TWO STREAMS ARE CHARTERED - `copy` and `slides`"
authority: master
scope: "program:profrod-site"
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-07 (social rendering, card images, content linters, skills, the typeface, and the two streams to kickstart)
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [build, copy, slides, master]
genre: ruling
---

# RULING-033 - the link that never previewed, and five things that follow

[BYTES-READ at `PM-AUDIT-161` on `profrod-site@7220daf`: `src/components/PageMeta.tsx` (72 lines) —
it emits `description`, `og:title`, `og:description`, `og:url` **and nothing else**, from inside a
`useEffect`. `git grep -il 'routed' -- src/` → **0**. `Articles.tsx:128` → `aspect-[16/10]` with
`object-cover`. The Makefile's gate targets: `lint`, `check-boundary`, `check-vendor`,
`check-fonts` — **no content target of any kind.**]

## 0 - NO LINK THIS PROPERTY PUBLISHES HAS EVER PREVIEWED, AND THE REASON IS NOT A MISSING TAG

**Two facts, and the second is the one that matters.**

**[BYTES-READ] `PageMeta` emits no `og:image` and no `twitter:` tag at all.** A pasted link has no
image and no card type to render.

**[BYTES-READ] It sets every tag inside a `useEffect`** — meaning the tags exist only after the
browser has downloaded, parsed and executed the application bundle.

**[INFERRED, and `build` VERIFIES IT BEFORE ACTING]: social crawlers do not execute JavaScript**, so
they receive `index.html`'s static head and never see anything `PageMeta` wrote. **Adding `og:image`
to that component would change nothing.**

**The verification, and it is one command:**

    curl -s https://profrod.ai/articles/<any-slug> | grep -c 'og:image'

**If that returns 0 against the deployed site, the diagnosis holds.** If it returns 1, this section
is wrong and `build` says so — **this seat has not run it and will not claim a result it did not
measure.**

**RULED, conditional on that check: the fix is PRE-RENDERED HTML PER ROUTE.** Static generation at
build time, or a prerender step over the route list, so each URL ships a real `<head>` with its own
title, description and image **in the bytes the server returns.** Meta components that mutate the DOM
are for the browser; **crawlers read the response.**

**This outranks everything else in `build`'s queue.** A property whose entire strategy is being
findable and shareable has been publishing links that render as bare grey rectangles, and **nobody
noticed because the site looks correct in a browser.** That is the presence-versus-behaviour class
again — the third instance today, after the typography plugin and the font below.

## 1 - THE FIELDS THAT MUST SHIP IN THE PRE-RENDERED HEAD

Per route, in the HTML the server returns:

    <title>            <meta name="description">
    og:title  og:description  og:image  og:url  og:type  og:site_name
    twitter:card = summary_large_image   twitter:title  twitter:description  twitter:image

**`og:image` is an ABSOLUTE URL.** Relative paths are the single most common reason a preview
silently fails.

**A per-page image is required and a site-wide default is the fallback**, never the norm.

## 2 - ARTICLE IMAGES BECOME 16:9 DESIGNED ARTWORK

**The cards are not narrow — they are `aspect-[16/10]`. The images are.**

**The poses are square-ish character illustrations being `object-cover`-cropped into a wide box**,
which is why they read as badly fitted. **The card is fine; the source art is the wrong shape for
it.**

**RULED:**
- **Every article carries a 16:9 image made for the slot** — Prof Rod within a composed scene in the
  classroom vocabulary, not a character on transparency.
- **`image:` remains required in frontmatter**, and the linter at §3 fails an article whose image is
  missing or not 16:9.
- **The same asset serves `og:image`**, which is why the ratio matters twice: 1.91:1 is the social
  standard and 16:9 crops to it cleanly, while a square does not.
- **Weight is a gate condition.** The vendored poses run ~2.4MB each — **raster inside an SVG
  wrapper** — and the listing loads nine. **The linter fails an image over a stated budget.**

**Authoring the artwork is an operator or design act, not a stream's.** Until it exists, the poses
stay and this is recorded as known debt rather than silently accepted.

## 3 - THE CONTENT LINTER, AND IT JOINS `make verify`

**There is no content gate. Everything ruled about content this session is currently enforced by
whoever remembers it** — which `RULING-031 §4` already established is not enforcement.

**RULED: `make check-content`, inside `make verify`, failing the build.**

**What it grades, per collection:**

| Check | Why |
|---|---|
| `title` ≤ 60 characters | truncation in results and previews |
| `excerpt` / description 120–160 characters | the snippet a search engine and a social card both use |
| `slug` is subject-first, lowercase, hyphenated, no dates or campaign words | `RULING-005` A1 |
| `image` present, 16:9, under the weight budget | §2 |
| `publishedAt` present and parseable | ordering, and `CLAUDE.md §13` |
| no duplicate `slug`, no duplicate `image` across a collection | the identical-cards defect (`RULING-029 §4`) |
| every internal link resolves to a live route | **`/school` 404'd from four articles for a day** (`RULING-032 §0`) |
| first mention of the term is the full phrase with the acronym | `RULING-017` A2 guardrail 1 |
| body word count within the collection's band | a note is not an article |

**The last three are the interesting ones** — they mechanise three rulings that were otherwise prose,
and **each one has already been violated at least once.**

**The link check earns its place on its own:** it would have caught the missing `/school` route the
moment the first CTA was written.

## 4 - AUTHORING SKILLS, ONE PER FORMAT

**RULED: a skill per content format, in `authoring/`, in the fleet's own skill shape** — the same
form as `sow-authoring-SKILL.md`: what the genre is FOR, the required frontmatter, the register,
worked examples from the live corpus, and a **before-you-file checklist that mirrors the linter.**

**Formats:** article · thought · course and lesson · workshop card · handout.

**The rule that makes them worth writing: the skill teaches what the linter enforces, and the linter
enforces what the skill teaches.** Two artifacts, one contract. **A skill that drifts from the gate
is worse than no skill** — the currency headers exist for exactly that (`CLAUDE.md §5`).

**These are `authoring/` in the org repo, fleet-wide, and they are this seat's to write.**

## 5 - ROUTED GOTHIC WAS VENDORED, GATED, AND NEVER RENDERED

**MEASURED: zero source files reference it.** Nine TTFs, a licence file, a manifest and a passing
`make check-fonts` — **and no `@font-face`, no Tailwind family, no glyph on any surface.**

**`RULING-016` approved the face and `RULING-020` settled its mechanics. Neither ruled where it is
USED**, and no stream carried that from there to a stylesheet.

**RULED: `build` wires it** — `@font-face` over the vendored files, a named family, and applied to
the surfaces the visual identity assigns it: **schematic and technical settings — diagram labels,
data callouts, the chalkboard bands, code and command chrome.** **Not body text and not headings**,
which are already assigned.

**And the operator's eyes are the verdict.** A technical face at body size can read as either precise
or illegible, and only the render decides.

**`typeface` is NOT reopened.** That stream is relieved (`RULING-031 §3`); this is `build`'s wiring
work, not a new design question.

## 6 - THE `Thoughts` SURFACE IS STILL AS THE OPERATOR SAW IT

`RULING-032 §3` ruled the 9:16 carousel and `A2` named the surface **Thoughts**. **Neither is
built.** The operator's verdict stands unchanged and the work is unstarted — recorded so it is not
mistaken for a disagreement.

## 7 - TWO STREAMS ARE CHARTERED

**(a) `copy`** — chartered at `RULING-017` and never spawned. **Its charter is re-affirmed and
narrowed by what has changed since:** the library exists, so `copy`'s job is no longer *write the
site* but **fill the collections against the skills at §4 and the linter at §3.** First work: the
LSE-facing workshop card once the operator names its subject, and the course pages the ITAM material
implies.

**(b) `slides` — NEW.** Migrate the Marp markdown decks — long courses, masterclasses, standalone
presentations — into the site's course and lesson collections.

**Its first act is RECON, not migration:** how many decks, what shapes, which are course-length
versus a single session, and **what is lost in translation from a slide to a lesson page** — because
a deck is a spoken artifact and a page is a read one, and a migration that ignores that ships
transcripts of talks nobody attended.

**It files a SOW with that measurement before converting anything.**

## 8 - THE ORDER

**`build`:** §0 first — **verify the crawler diagnosis, then pre-render.** Then §1's tags, §3's
linter, §5's font wiring, §6's carousel. **§2's card images wait on the artwork.**
**This seat:** §4's skills, then `/school`'s copy and the block test page.
**`copy` and `slides`:** charters follow this ruling as separate artifacts.
**The operator:** the LSE card's subject; the artwork at §2; the render verdicts at §5 and §6.

- PROFROD Master, 2026-08-07
