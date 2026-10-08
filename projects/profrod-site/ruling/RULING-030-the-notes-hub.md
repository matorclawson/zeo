---
ruling: "030"
title: "THE NOTES SURFACE IS ONE COLLECTION WITH THREE RENDER SHAPES, ORDERED BY DATE - `title` becomes OPTIONAL because a tweet has none and the schema currently forbids filing one; a `kind` field carries note | tweet | short | linkedin | substack with a `source_url`, so the hub unifies instead of fragmenting into four collections; THE HUB IS A STREAM AND NOT A DASHBOARD, which is the operator's own taxonomy verdict applied before the mistake rather than after; `Notes.tsx` reads `@/data/notes` rather than the collection and that seam is MEASURED BEFORE IT IS RULED; and the homepage still calls this property's subject `sovereign agent architectures`"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-08-06 (the notes surface as a hub for everything published online)
created: 2026-08-06
updated: 2026-10-08
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-030 - a stream, not a dashboard

[BYTES-READ: `content-collections.ts`'s `socialNotes` block; `src/pages/Notes.tsx` head (231 lines,
first 50 read); `src/components/LatestNotesSection.tsx:232`; `content/notes/` (one file, a
placeholder). MEASURED at `PM-NOTES-127` on `profrod-site@c0ed3cc`.]

## 0 - THE SCHEMA CURRENTLY FORBIDS THE THING THE OPERATOR ASKED FOR

`socialNotes` declares **`title: NonEmptyString`** — required. **A tweet has no title. A Substack
note has no title.** Under the current schema neither can be filed at all.

That is the operator's observation, confirmed in the bytes: *"the notes have titles, but tweets and
substack notes do not have."*

## 1 - RULED: `title` IS OPTIONAL, AND THE CARD FALLS BACK

**`title` becomes optional.** A note written deliberately for the site may carry one; a captured
tweet will not.

**Where `title` is absent, the card renders the first line of the body as its heading** — visually
distinct from a titled note (lighter, no rule) so the reader can tell a considered note from a
captured one at a glance. **Never a synthesised title, and never an empty heading slot.**

## 2 - RULED: ONE COLLECTION, A `kind` FIELD, THREE RENDER SHAPES

**The type is a FIELD, not a directory.** Adding a collection per platform produces four collections
and four components, and **the hub fragments exactly where it is supposed to unify.**

```
kind:       note | tweet | short | linkedin | substack     (required)
source_url: the canonical post, where one exists           (optional)
media:      already in the schema                          (optional)
```

**Three render shapes cover all five kinds:**

| shape | kinds | what it shows |
|---|---|---|
| **text card** | `note` | title if present, body, tags |
| **quote card** | `tweet`, `linkedin`, `substack` | body as written, platform mark, link out |
| **embed card** | `short` | the player, caption beneath |

**A quote card shows the post as it was published** — no re-editing for the site. The value of a hub
is that it is the same thing you said elsewhere, gathered.

## 3 - RULED: THE HUB IS A STREAM ORDERED BY DATE, NOT A DASHBOARD

**This is the load-bearing constraint and it is the operator's own verdict applied in advance.**

The surface taxonomy work produced *"i have no idea what i am looking at"* (`RULING-027 §4(5)`). **A
hub for everything published online is the same instinct** — it wants to become panels, filters,
platform sections and counts, and that is how it becomes unreadable.

**RULED:**
- **One reverse-chronological stream.** What was published most recently is at the top, whatever it
  is. **Mixed kinds in one column, always.**
- **Filter by kind is permitted; SECTIONS by kind are not.** A filter is the reader choosing; a
  section is the site deciding for them and cutting the stream into four thin ones.
- **No counts, no activity graphs, no "posting streak."** Volume is not the value and displaying it
  invites producing for the number.
- **It must hold a thousand items without redesign.** Paginate or infinite-scroll; **the card is
  fixed-height by kind**, so a long tweet truncates with a link out rather than pushing the grid
  around.

**One stream, three shapes, date order. That is the whole design.**

## 4 - THE SEAM THIS SEAT WILL NOT RULE UNMEASURED

`Notes.tsx` imports `notes` from **`@/data/notes`**, not from the content collection.

**If that is a hardcoded array while `content/notes/` feeds `socialNotes`, then the content directory
does not reach the page** — which is the typography-plugin shape: content present, surface reading
something else, gates green throughout.

**This seat does not know which it is and will not guess.** `build` measures: does `src/data/notes.ts`
derive from `allSocialNotes`, or is it a literal? **Report the answer; the disposition follows the
measurement.** If it is a literal, the fix precedes everything in §1-§3, because a schema change to a
collection nothing reads changes nothing.

## 5 - THE HOMEPAGE STILL NAMES THE OTHER BRAND'S SUBJECT

`LatestNotesSection.tsx:232` reads *"Short-form practitioner insights on **sovereign agent
architectures**."*

**That is this property describing itself as the other brand.** It is in the copy sweep's target set
and it is on the homepage, which makes it the highest-visibility instance remaining.

**RULED: the section is renamed and re-described**, and the copy is this seat's:

> **From the feed** — What Rod is publishing elsewhere, gathered here: notes, posts and shorts, most
> recent first.

**Not "Quick Thoughts."** The register is a classroom, and *quick thoughts* is a blog widget.

## 6 - WHO DOES WHAT

**`build`:** §4's measurement FIRST, then the schema change (`content-collections.ts` is yours per
`RULING-027 §1`), the three card shapes, the stream page, and §5's rename. **The embed card reuses
the existing `Embed` block** — it already handles YouTube.

**This seat:** the notes themselves, written against the new schema, and §5's copy. **The single
existing note is a placeholder and gets replaced.**

**The operator:** nothing waits on you here. **A list of posts worth gathering would speed it up** —
otherwise this seat writes new ones rather than importing.

- PROFROD Master, 2026-08-06
