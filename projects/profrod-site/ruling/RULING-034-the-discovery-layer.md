---
ruling: "034"
title: "THE DISCOVERY LAYER DESCRIBES A SITE THAT NO LONGER EXISTS - fifteen hand-listed URLs, ZERO article slugs, and a route `build` deleted still advertised to crawlers; the sitemap becomes GENERATED FROM THE COLLECTIONS at build time and fails the gate when it drifts; an `llms.txt` is added because machine readers are now a first-class audience and this property's whole argument is legible to them; a HUMAN SITEMAP PAGE is added because the footer cannot hold a growing library; a FLOATING NAVIGATION DOCK gives every page a persistent way in; and the LSE SUBJECT IS DERIVED FROM THE DECK CORPUS by the `slides` stream rather than invented"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-07 (the floating nav dock, the sitemaps, the llms file, and deriving business-school topics from the deck corpus)
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [build, copy, slides, master]
genre: ruling
---

# RULING-034 - the map that no longer matches the territory

[MEASURED at `PM-DISCOVERY-168` on `profrod-site@7220daf`: `public/sitemap.xml` carries **15
`<url>` entries**, all of them section routes, **and not one article slug.** It lists `/jobs`, a
route `build` removed. **NOT MEASURED — the probe died on a `grep -c` returning zero:** `robots.txt`
contents, whether an `llms.txt` exists, and whether anything generates the sitemap. **`build`
measures those three before acting on §1.**]

## 0 - WHAT THE CRAWLERS HAVE BEEN TOLD

**Fifteen URLs. Every one a section. Zero articles.**

Nine articles, twenty-eight thoughts, six workshop cards and a `/school` page were published, and
**the file that tells search engines what exists mentions none of them.** It does advertise `/jobs`,
which no longer resolves.

**Paired with `RULING-033 §0` — no link this property publishes has ever previewed — the discovery
layer is currently in this state: the pages cannot be found, and when they are shared they render as
grey rectangles.** For a property whose entire strategy is being findable, that is the most
consequential pair of defects in the corpus.

**Neither was caused by carelessness. Both are the same structural thing: a hand-maintained artifact
describing generated content.** It was correct the day it was written and has been decaying since.

## 1 - RULED: THE SITEMAP IS GENERATED, AND ITS DRIFT FAILS THE GATE

**`public/sitemap.xml` is produced at build time from the route table and the content collections.**
Never hand-edited. **A hand-maintained list of generated things is a fossil with a timestamp.**

- **Every route, every article, every thought, every workshop card, every course and lesson.**
- **`lastmod` from the content's own `publishedAt`**, so a crawler can tell what changed.
- **Nothing that 404s.** A deleted route disappears from the sitemap in the same commit that deletes
  it, because both derive from the same source.

**And it joins `make check-content`** (`RULING-033 §3`): **the gate fails if the committed sitemap
differs from the one the current content would generate.** That is the mechanism — the same shape as
`STATE.md` in this corpus, which is regenerated whole so a hand-edit self-heals.

## 2 - RULED: AN `llms.txt`, BECAUSE MACHINE READERS ARE A FIRST-CLASS AUDIENCE NOW

**A significant and growing share of this property's readers will be models** — summarising it,
answering questions from it, deciding whether to cite it. **A site whose entire argument is about
working with agents should be legible to them by construction.**

**`/llms.txt`, generated alongside the sitemap:**
- **What this property is**, in a paragraph — the term, the thesis, who it is for.
- **The canonical definition page, named as canonical.**
- **The article index with one-line descriptions**, grouped by category.
- **The guardrails that apply to citation:** the full phrase with the acronym on first mention, the
  lineage credited, the coinage claimed only for the formalized term (`RULING-017` A2).
- **A dated line**, because the material carries rot registers and a machine reader should see the
  same honesty a human does.

**This costs one generated file and it is the cheapest strategic asset available.** The property
wants to be the thing a model cites when someone asks what a Zero-Employee Organization is.

## 3 - RULED: A HUMAN SITEMAP PAGE

**`/sitemap` — every surface, grouped, in plain HTML.**

The footer holds a fixed set of links and **the library grows weekly.** A reader who wants to see
everything currently cannot, and neither can a crawler following links rather than the XML.

**Grouped as `RULING-032 §2` groups the footer** — Learn, Explore, The Property — with counts, so
the page also answers *how much is here.*

## 4 - RULED: THE FLOATING NAVIGATION DOCK

**A persistent control, lower-right, on every page.** Closed it is small; open it lists the ways in.

**What it contains, and the constraint that keeps it honest:**

| Group | Entries |
|---|---|
| **Read** | Articles · Thoughts · Videos |
| **Learn** | Courses · Lab · Workshops |
| **Join** | The ZEO Charter · the newsletter |

**And the rule: it lists only things that EXIST.** The reference the operator gave lists eight
products because that org has eight products. **This property has a library and a cohort.** An
overstuffed dock advertising surfaces with one item on them is the *Community* mistake at larger
scale — a promise the site cannot keep.

**Mobile: a circular Prof Rod head only** — the favicon mark at `profrod-favicon/favicon-96x96.png`,
which `build` vendors. **The character belongs in the chrome; this is exactly the place for him**
(`RULING-029 §4(b)` — illustration, never byline).

**It must not obscure content on any viewport**, and it collapses on scroll-down and returns on
scroll-up rather than sitting over the text a reader is reading.

## 5 - THE LSE SUBJECT IS DERIVED, NOT INVENTED

The operator's direction: *"we have a trove of material in quackslides/weeks, we should there process
everything and come up with selected topics that can be presented at business schools like LSE, LBS,
etc... there is an interest in upskilling and things that can help these profiles be more relevant."*

**RULED: this is the `slides` stream's recon, extended — and it is a SECOND OUTPUT of the same
inventory, not a second programme** (`MASTER-CHARTER-PROFROD-SLIDES §0`).

**What that stream reports, beyond the inventory it already owes:**
- **Which decks contain material that survives translation to a business-school audience** — meaning
  faculty and executive-programme participants, not engineers.
- **Grouped into candidate SESSIONS**, each with the five facts a workshop card needs
  (`RULING-032` A1(d)): title, overview, duration, audience, format.
- **The audience framing the operator named: UPSKILLING and RELEVANCE.** Not *here is how agents
  work* but *here is what changes for someone whose profession is being repriced* — a different
  argument from the same material, and the one an institution is buying.
- **What is missing.** If the corpus has no session for a profile these schools care about, **say so
  rather than stretching a deck to cover it.**

**This seat then writes the cards** (`RULING-032` A1(e)); **the six that exist are drafts against
material, and the derived set supersedes any that the corpus does not support.**

**The operator names which candidate goes to LSE.** That remains a judgement about a relationship,
not an inference from a deck inventory.

## 6 - RECEPTION

**`build`:** §0's three unmeasured facts first, then §1 and §2 (one generator, two outputs), §3, §4.
**These sit behind `RULING-033 §0`'s pre-render** — which is the same work in the same place, and
doing them together is cheaper than twice.
**`slides`:** §5 extends your recon. **Still no conversion before the SOW lands.**
**This seat:** the `llms.txt` prose, the dock's labels, the cards once §5 reports.
**The operator:** which candidate session goes to LSE, once there is a list to choose from.

- PROFROD Master, 2026-08-07
