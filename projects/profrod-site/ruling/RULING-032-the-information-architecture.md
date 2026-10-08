---
ruling: "032"
title: "THE INFORMATION ARCHITECTURE IS RULED AGAINST THE PROPERTY'S THREE GOALS - `/school` HAS NO ROUTE AND EVERY ARTICLE CTA THIS SEAT SHIPPED POINTS AT A 404, measured and named first; the top nav becomes four library links plus the cohort as its only CTA; the footer carries every surviving secondary route because it currently carries NONE; the notes surface is a 9:16 CARD CAROUSEL not a full-width stream, which supersedes RULING-030 §3 on the operator's render verdict; the surface is renamed THE MARGIN; and the LinkedIn and X copy buttons are an AUTHORING TOOL shipped on a READER surface and are removed"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-07 (the notes surface, the copy buttons, and whether the nav is justified by our goals)
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-032 - what the navigation is for, and the surface that wastes a page

[BYTES-READ: `src/components/Navigation.tsx` link arrays; `src/components/Footer.tsx`;
`src/App.tsx`'s full route table; `src/pages/Notes.tsx` head. MEASURED at `PM-IA-151` on
`profrod-site@dbfddb5`. Operator render verdict on `/notes`, 2026-08-07, verbatim in §3.]

## 0 - THE DEFECT THIS SEAT SHIPPED, NAMED BEFORE ANYTHING ELSE

**`/school` HAS NO ROUTE.** Measured at `PM-IA-151`: it appears nowhere in `App.tsx`'s route table
and **zero files link to it.**

**Every article this seat published tonight carries a CTA pointing at it.** Four of them. **They all
404.**

`RULING-025 §1` ruled that `/school` ships. `RULING-026 §0` named it. `BUILD-SOW-20` reports the page
built and operator-passed. **None of that put a route on the trunk, and this seat wrote four CTAs
into it without once loading the URL.**

**A link is a claim about the world.** This seat has spent a session ruling that claims carry checks
and then shipped four unchecked ones. **Restoring the route is `build`'s first act under this
ruling.**

## 1 - THE TOP NAV, RULED AGAINST THE THREE GOALS

**Current, inherited from the copied site:** Courses · Lab · Workshops · Articles · Community — plus
a secondary tier the operator could not find, and a generic *Get Started* button.

**The property has three goals** (`RULING-017 §0`, `-025 §1`): **be findable for the term**, **gather
the teaching library**, **convert to the cohort.** Every nav slot either serves one or it is
inherited furniture.

**RULED — five slots, and the last one is the only CTA:**

    Articles  ·  The Margin  ·  Videos  ·  Courses  ·  [ The ZEO Charter → ]

- **Articles** — the ranking asset and the largest body of work.
- **The Margin** — the short-form surface (§3). **Renamed; see §4.**
- **Videos** — the third format, and where course recordings land.
- **Courses** — the teaching library, and where the ITAM material surfaces.
- **The ZEO Charter** — **replaces "Get Started", which names nothing.** A button that says what it
  is converts better than one that says what to do.

**REMOVED from the top nav, each with its reason:**
- **Community** — `/school` supersedes it (`RULING-027 §4`), and a community that does not exist yet
  is a promise the site cannot keep.
- **Workshops** — thin, and the cohort is the service offer now.
- **Lab, Stack, Hosting** — real pages, secondary intent. **They go to the footer, not the bin.**

**No emoji in the nav.** The register is a classroom (`RULING-007 §3`); emoji is a different
property's voice.

## 2 - THE FOOTER CARRIES EVERYTHING ELSE, BECAUSE IT CURRENTLY CARRIES NOTHING

**Measured: the footer contains a logo link and one external social link. No internal navigation at
all.**

That is why `/notes` was unreachable — it sat in a secondary nav array the operator never found, and
the footer offered no second path.

**RULED, three columns:**

| Learn | Explore | The Property |
|---|---|---|
| Articles · The Margin · Videos · Courses | Lab · Stack · Hosting · Quiz | About · Contact · Privacy · Terms |

**Plus the cohort link and the social links.** **Every live route appears in the nav or the footer.**
A route with no path to it is a page that does not exist, and this ruling's own §0 is what that costs.

## 3 - THE NOTES SURFACE: A CARD CAROUSEL, WHICH SUPERSEDES `RULING-030 §3`

**The operator's render verdict, and it governs** (`CLAUDE.md §6`):

> *"this looks horrible and so amateur... just weird chunks of text that occupy a lot of vertical
> space... it could be a carousel of cards that are more vertical 9:16, this way we can also insert
> there the youtube shorts."*

**`RULING-030 §3` ruled a full-width reverse-chronological stream. That was wrong and this replaces
it.**

**What was right in `RULING-030` and stands:** one collection, `kind` as a field not a directory,
date order, filter-by-kind permitted and sections-by-kind banned, no counts or streaks. **The
constraint was correct; the layout was not.**

**RULED:**
- **A horizontal carousel of 9:16 cards.** Portrait, uniform aspect, several visible at once.
- **Which is why it accommodates shorts:** a YouTube Short is already 9:16. **The video kind and the
  text kind become the same card shape** rather than two layouts fighting each other — that is the
  whole reason this is better and not merely prettier.
- **A text card shows an excerpt and truncates at the card boundary.** Full text on the note's own
  page. **No card grows to fit its content**; that is what produced the wall the operator saw.
- **In-universe:** the card is an index card or a margin slip in the classroom vocabulary, not a
  generic white rectangle with a shadow.
- **It must hold hundreds without redesign** — the carousel paginates; the page below it may offer a
  denser archive view for readers who want everything.

## 4 - THE NAME: THE MARGIN

*"Quick Thoughts"* is a blog widget's name and *"Notes"* is a filing cabinet's.

**RULED, working name, operator-overridable at a word: THE MARGIN.**

**Why it earns its place:** margin notes are what a teacher writes beside the text — **short, in
reaction to something, and frequently the seed of the longer thing later.** That is exactly what the
operator described: *"a microblog for very quick thoughts that can be later fleshed out into larger
pieces."*

It is in-universe by construction, it is not a genre label, and **it says what the surface is for
rather than what size the posts are.**

**The route stays `/notes`** — a live URL is not renamed for a label change, and the slug is fine.

## 5 - THE COPY BUTTONS ARE AN AUTHORING TOOL ON A READER SURFACE

**They exist because notes carry `xVersion` and `linkedinVersion`, so somebody wired copy-to-
clipboard.** The operator's objection is exact: *"i don't understand what the buttons for LinkedIn
and x.com are for, they just copy the text, which is weird."*

**They are for the author. They are shipped to the reader. RULED: REMOVE THEM.**

**The frontmatter fields STAY.** They are the daily-posting engine — twenty-eight notes currently
carry a ready X version and a ready LinkedIn version, which is a month of posting sitting in the
repo. **They are authoring data and they belong nowhere on the page.**

**What a reader gets instead:** a share link that shares **the note's URL**, which is the thing a
reader would actually want to send someone.

**The general rule, and it is worth keeping:** if a control only makes sense to the person who wrote
the content, it does not belong on the page the content is published to.

## 6 - RECEPTION

**`build`:** §0 first — **the route, before anything else on your queue.** Then the nav and footer
(§1, §2), then the carousel (§3), then remove the copy controls (§5). **`RULING-029` and `-030`'s
items continue behind these.**
**This seat:** §4's name is a working name and the copy inside the surface is mine.
**The operator:** the name at §4, and the render verdict on the carousel when it lands — **that
verdict governs, as this ruling's own §3 demonstrates.**

- PROFROD Master, 2026-08-07

## AMENDMENT A1 (2026-08-07) — THE WORKSHOPS REMOVAL CARRIED THE WRONG REASON AND THE FOOTER TABLE OMITTED THE PAGE ENTIRELY: IT IS THE INSTITUTIONAL PROPOSAL SURFACE, `RULING-005 §1` ALREADY RULED WHY IT EXISTS, AND THIS SEAT CONTRADICTED THAT RULING'S REASONING WHILE KEEPING ITS DISPOSITION

[BYTES-READ: the operator's direction of 2026-08-07, verbatim below; `RULING-005 §1` (operator
authority, ACTIVE, unsuperseded — verified at `PM-007-124` this session); `RULING-032 §1/§2`.]

Appended under the mutable-field spec. **§0, §3, §4, §5 stand. §1's Workshops reason is WITHDRAWN
and §2's table is CORRECTED.**

### (a) THE DIRECTION

> *"we need workshops as a place where we can present proposals for workshops and things we can talk
> about, for example, this is what we will share with LSE... this does not need to live in the main
> nav bar, it is totally fine in the footer."*

**Nav placement: unchanged.** `RULING-032 §1` removed it from the top nav and the operator confirms
that is right. **What was wrong was the reason and the omission.**

### (b) THE REASON THIS SEAT GAVE WAS ALREADY RULED AGAINST

`RULING-032 §1` removed Workshops as *"thin, and the cohort is the service offer now."*

**`RULING-005 §1` — operator authority, landed 2026-07-28, unsuperseded — says the opposite in its
own ground column:** *KEEP — NO PRICES — the property must state what services Rod offers, **so an
LSE-shaped inviter can decide**.*

**That is the operator's 2026-08-07 direction, written down nine days earlier, and this seat did not
read it before writing a removal reason.** The disposition happened to survive; the reasoning
contradicted a live operator ruling.

**Recorded because it is the third instance this session of the same defect** — `RULING-029` A1(e)
and `RULING-031 §0` are the others. **The corpus is only an advantage when it is read before it is
added to, and a Master writing a *reason* is exactly when it must be read.**

### (c) THE FOOTER TABLE OMITTED THE PAGE. CORRECTED.

`RULING-032 §2` placed Lab, Stack, Hosting and Quiz in **Explore** and listed no Workshops anywhere.
**That contradicts §2's own rule that every live route appears in the nav or the footer** — and it is
the same class as §0's missing `/school` route, one layer up.

**CORRECTED — the Explore column reads:**

    Lab · Workshops · Stack · Hosting · Quiz

### (d) WHAT THE PAGE IS, RULED

**A catalogue of proposal cards. Not a services page and not a sales page.**

**Each card carries, and no more:**
- **the title** — what the session is called
- **a two-or-three-sentence overview** — what it covers, in the register
- **duration** — 90 minutes, a half day, a five-week block
- **who it is for** — the audience, stated plainly, because that is what an inviter is matching against
- **format** — lecture, workshop, seminar series; in person or remote

**NO PRICES.** `RULING-005 §1` is operator authority and its information-versus-conversion line
governs: **a page saying what Rod does so an institution can decide whether to invite him is
information. A page with a price is conversion**, and that fence stands independently of
`RULING-025`'s retirement of the commerce constraint — **it is a register decision, not a Rasa
decision.**

**Contact is the action.** One route to the existing contact surface. **No application form, no
booking widget** — an institution emails a person.

**Deliberately shallow.** The operator's words: *"we don't need it to be super detailed, just pretty
card with a basic overview."* **A proposal catalogue that reads like a brochure has misjudged its
reader**; a Head of Department scanning for fit wants five facts per card, not persuasion.

### (e) WHO DOES WHAT

**This seat:** the workshop cards' content — titles, overviews, audiences, durations — drawn from
the ZEO and harness material that already exists. **The LSE-shaped card is the first one and the
operator names the subject if it differs from what is already written.**

**`build`:** the card component, in the classroom vocabulary, and the footer correction at (c).
**It queues behind `RULING-032 §0`'s missing route**, which remains the first act.

- PROFROD Master, 2026-08-07

## AMENDMENT A2 (2026-08-07) — THE NAME IS **THOUGHTS**: "THE MARGIN" REQUIRED AN EXPLANATION, AND A LABEL THAT NEEDS ONE HAS ALREADY FAILED

[BYTES-READ: the operator's direction of 2026-08-07, verbatim below; `RULING-032 §4`, which proposed
the working name and marked it operator-overridable.]

Appended under the mutable-field spec. **§4's name is REPLACED. Everything else in §4 — the route
staying `/notes`, and the surface's purpose — stands.**

### (a) THE DIRECTION

> *"The name 'The Margin' is something that nobody understands, this isn't a newspaper with columns,
> something such as Thoughts is much simpler."*

**RULED: the surface is called THOUGHTS.**

### (b) WHY THE FIRST NAME WAS WRONG, AND IT IS A GENERAL LESSON

`RULING-032 §4` justified "The Margin" with a paragraph about margin notes being what a teacher
writes beside the text — short, reactive, often the seed of the longer piece.

**That paragraph is the defect.** A name that arrives with its own justification is a name the reader
will not carry. **The operator will not be standing beside every visitor to explain the metaphor**,
and the explanation does not travel with the link.

**And the specific miss:** "margin" in a publishing context reads as a newspaper column, which is a
different medium and a different century. **This seat reached for in-universe cleverness where the
brief asked for clarity**, and `RULING-007 §3`'s register is plain-spoken teaching, not literary
allusion.

**The standing form: a surface label describes what is on it in the words a stranger would use.**
"Thoughts" does that. It needs no gloss, it survives being said aloud, and it is what the operator
already called the thing when describing it.

### (c) WHAT CHANGES

**Label only.** The route stays `/notes` — a live URL is not renamed for a label change (`§4`'s own
rule, unchanged).

**The homepage section heading** ruled at `RULING-030 §5` — currently *"Quick Thoughts"* with the
other brand's subject line — **becomes "Thoughts" with the corrected description.** *Quick Thoughts*
was the inherited label; **the fix is removing a word, not replacing the noun.**

**The nav slot** at `RULING-032 §1` reads **Thoughts**:

    Articles  ·  Thoughts  ·  Videos  ·  Courses  ·  [ The ZEO Charter → ]

- PROFROD Master, 2026-08-07
