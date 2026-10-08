---
ruling: "026"
title: "THE WORKING NAME IS THE ZEO CHARTER, ruled provisionally so `/school` unblocks now rather than waiting on a ratification that fences a stream for a single string - the operator overrides at any time and the cost is one page; and the SOVEREIGN AGENTS CONTENT BLOCK KIT IS ALREADY ON THIS TRUNK, eleven components behind a generic directive parser, so the work is MAPPING and THEMING rather than integration - mermaid is re-themed to the classroom palette, the kit's test page is restored so it is never lost again, and the ZEO article is rewritten into the kit"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-18-name-the-cut.md
created: 2026-08-05
updated: 2026-10-08
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-026 - a working name, and a kit we already own

[BYTES-READ: `BUILD-SOW-18` as relayed; `RULING-025 §3` (the three proposals, landed at `6bf8d95`);
`RULING-024 §1`. MEASURED at `PM-BLOCKS-89`/`PM-BLOCKS-90` on `profrod-site@76a3ea2`:
`src/components/content/blocks/` holds **eleven** components; `src/lib/remark-directives.ts` is
**generic** — it maps any directive name to `hName`; `mermaid ^11.12.2` is a real dependency and
`Diagram.tsx` renders it at `theme: "neutral"`.]

## 0 - THE NAME, RULED PROVISIONALLY, BECAUSE A STREAM SHOULD NOT WAIT ON A STRING

`BUILD-SOW-18` asks this seat to name the operator cut. **`RULING-025 §3` proposed three and then
left the stream fenced on a ratification that had not come.** That is this seat creating a blocker
where none was needed.

**RULED: the working name is THE ZEO CHARTER.**

**Why this one** (`RULING-025 §3`'s reasoning, unchanged): it names the artifact the buyer leaves
with — Block 6's own verb — it carries the term so the page can rank (`RULING-017`), and it reads as
a document a person owns rather than a program they attend.

**PROVISIONAL, and the word is load-bearing.** The operator ratifies, amends, or replaces it at any
time. **The reversal cost is one page's copy and one Kit sequence name** — measured, not assumed:
the name appears on `/school`, in the application form, and in the email sequence, and nowhere in a
URL or a data schema. **A one-string decision must never fence a stream, and this seat let it.**

**`build` builds against `The ZEO Charter` today.** If the operator names it differently tomorrow,
`build` changes a string.

## 1 - THE BLOCK KIT IS ALREADY HERE. THE WORK IS MAPPING, NOT INTEGRATION.

The operator asked to integrate the Sovereign Agents content blocks. **Measured: they arrived with
the sa-site copy and have been on this trunk the whole time.**

    src/components/content/blocks/   Callout · Checkpoint · ContentCTA · ContentTabs · Diagram
                                     Embed · FilesChanged · RunCommand · ScrollyCoding
                                     Solution · Steps                        = ELEVEN

**And `remark-directives.ts` is GENERIC** — it sets `hName` from whatever directive name it finds,
so **the parser already accepts every block in the kit.** Nothing needs writing.

**Why nobody knew:** the kit's own test page — `content/articles/test-content-blocks.md` — was
**deleted with sa-site's 112 documents** at `BUILD-SOW-2`'s content removal. **Correct at the time**
(it was the other brand's editorial) **and it took the only proof the kit existed.** A capability
with no visible instance is a capability the fleet does not have.

**RULED, `build`'s, in this order:**

**(1) VERIFY THE MAPPING.** `src/components/content/markdown/markdownComponents.tsx` is where a
directive name binds to a component. **This seat's grep for the block names returned nothing, which
is a silent probe and proves nothing** (`RULING-016 §2`) — read the file, emit the count, and map
whatever is unmapped.

**(2) RESTORE A TEST PAGE, ON BRAND.** Not the deleted Sovereign Agents one — a Prof Rod version
exercising all eleven blocks, so the kit is provably alive and stays that way. **This is the
mechanism that stops the loss recurring**, and it is worth more than the page itself.

**(3) RE-THEME MERMAID TO THE CLASSROOM.** `Diagram.tsx` initialises `theme: "neutral"` — mermaid's
grey default, which is off-brand on every diagram the site will ever publish. Use `theme: "base"`
with `themeVariables` carrying the visual spec's values: **Warm Cream `#F6EFE1`** background, **Soft
Charcoal `#2E2A26`** text and lines, **Sweater Red `#C8402F`** for primary emphasis, **Chalkboard
Green `#2F4A43`** for structural fills, **Space Grotesk** as the font. **A diagram is a render, so
the operator's eyes are the verdict** (`CLAUDE.md §6`) — put one in front of them before calling it
done.

## 2 - THE PROSE-CLASS DEFECT, RECORDED AS A CLASS

Also measured today and already repaired at `profrod-site@76a3ea2`:
**`@tailwindcss/typography` was installed at `^0.5.16` and never added to the `plugins` array.**
Seventeen `prose-*` classes in `ArticleBody.tsx` — a complete, considered typographic design — had
**never rendered once.**

**`make verify` passed throughout, because an inert utility class is not an error.** It is present
in the source and absent in behaviour: **the presence-vs-behaviour class (`CLAUDE.md §6`) arriving
in CSS**, where this corpus had only ever seen it in checks and gates.

**Recorded because it generalises: a design system's classes are an instrument; the rendered page is
the ground.** Any future styling claim is verified on screen, never by reading the class list.

## 3 - THE ZEO ARTICLE IS REWRITTEN INTO THE KIT

`content/articles/what-is-a-zero-employee-organization.md` shipped as plain prose — **a wall of
text, which was the operator's verdict and is correct.** It was written before this seat knew the
kit existed.

**This seat rewrites it** (content is not `build`'s lane): the eleven-theory verdict ledger as a
**table**, the three falsifiers as a **`warn` callout**, the FAQ as collapsible **`solution`**
blocks, Beer's five VSM layers as a **mermaid diagram**, and a **`cta`** to `The ZEO Charter` at the
foot.

**The kit is what makes a content hub rather than a blog**, and the site has had it all along.

## 4 - RECEPTION

**`build`:** §0 gives you the name — build against it. §1 is your work in three ordered steps, and
(2) is the one that stops the capability being lost a second time. **`RULING-024`'s steps are
otherwise unchanged.**
**The operator:** §0 is provisional and yours to overturn at a word; §1(3)'s themed diagram needs
your eyes. **Neither fences anyone.**

- PROFROD Master, 2026-08-05
