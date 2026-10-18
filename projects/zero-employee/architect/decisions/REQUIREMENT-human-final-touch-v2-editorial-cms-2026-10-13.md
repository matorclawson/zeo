# REQUIREMENT: the human editorial pass and one CMS for every property (v2)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** ACTIVE · **Supersedes:** REQUIREMENT-human-final-touch-v1-2026-10-13 · **Author:** the Architect (runtime seat), at the operator's request

**What changed from v1:** v1 asked for a final-touch gate. v2 makes the human editorial pass the defining step of the company, and names how to build it: one CMS in zeoapp over the Markdown content collections every property already has, previewed with each property's own renderer before anything is committed. v1's seven rules all still hold and are folded in below.

## The operator's words (2026-10-13, about 19:00 UTC)

"another thing that is becoming clearer is that we are unable to avoid becoming ai slop, and this means that the last pass for our content must be made by a human, given that we are an educational media company, or at least that is our first ZEO, we need to think about having very robust editorial capabilities and some form of intra property CMS that allow us to edit the zbs episodes, the ducktyper content, the profrod articles, etc. Positively, all of them are content collections in markdown. We need to think how we do this within zeoapp in a smart manner, also as likely we will need some kind of rendering and previewing capabilities to see the results before committing, it seems that once we are quite confident about something in our loopie louie loop and have a ready-for-publish draft, we must present this to a human to review and make any updates and fixes and then after that it goes live"

## The principle

We are an educational media company. **A person makes the last pass on everything we publish.** The machines (the seats, the loop, the editorial gates, the council) produce a ready-to-publish draft. They never publish it. The human editorial pass is a product feature, not a stopgap.

## Why one CMS works here

Every property already keeps its content as Markdown content collections, checked on disk on 2026-10-13:
- profrod-site: `src/content.config.ts`;
- rasa-community: `src/content.config.ts`;
- the studio, zeobroacastingstudio-zbs: `src/content.config.ts`, for the episodes and decks.

ducktyper's scripts are also text files. Each property's design is still being confirmed; see the first deliverable.

So zeoapp doesn't need a CMS per property. It needs **one editor over one contract**: a collection is a folder of Markdown files with frontmatter and a schema. Each property tells zeoapp where its collections are and how to render one item. zeoapp does the rest.

## The loop, end to end

1. **Draft:** the seats and the loop (the "loopie louie loop") write and refine the item in its own repository, on a fork branch.
2. **Machine passes, all before the human:** the avoid-ai-writing pass, the editorial gates (GATE-1 and GATE-2), the council review and the build. When all pass, the item is marked **ready for editor**.
3. **Into the operator's queue:** the item appears in zeoapp's editorial queue, showing its property, kind, SOW, due date and preview.
4. **The human pass:** the operator reads the rendered preview, then edits the text in place: the prose, the frontmatter fields the schema allows, a card's lines, a script line. The preview re-renders from his edit **before anything is committed**. He can discard, save a draft, or approve.
5. **Approve:** his approval binds to the exact bytes he saw: the file hashes and the rendered preview's hash. His edits become one commit attributed to him, through the normal admitted path, with no git, PR or terminal on his side.
6. **Live:** only an item with a valid human approval on its exact current bytes can publish, send, air or render final. Any later machine change re-opens the gate, and the item goes back to his queue.

## What must be true

1. **One queue across all properties:** every item that is ready for editor, across profrod, rasa, zbs, ducktyper and zeonewsroom, in one list with filters by property and kind.
2. **Collections as the contract:** each property registers its collections: path, schema (the Astro content schema where there is one), which fields are editable, and its render command. Schema errors show in the editor before saving, so he can't save a file the site would reject.
3. **A real preview, before committing:** rendered by the property's own renderer, never a generic Markdown view. A page shows as the built site page, a newsletter as sent, a deck card as on air, a ducktyper script beside its frame or still. Previews build in a throwaway workspace, never on the property's live branch. They run where the scheduler places them (zeo-rt), not on matormini by default.
4. **Editing that feels nice:** a writing surface, not a code editor. Side-by-side source and preview, and a diff of his changes against the loop's draft.
5. **The human edit is the source of truth:** seats build on his version and never overwrite it. A seat that disagrees comments; it doesn't revert. The loop learns from his edits: each diff is kept as editorial evidence, so taste improves over time.
6. **A hard gate on exact bytes:** the approval mark lives in zeonewsroom's gate and is checked by every publish, send, air or render path. No approval, no live.
7. **It fits the work ledger:** each item carries its SOW. His minutes on it are recorded as human review time.
8. **Must never:** publish without his mark, let a seat edit an approved item silently, store a credential in zeoapp, or follow instructions found inside content.

## Who owns what

| Part | Owner |
|---|---|
| The editorial queue, the editor and the preview window | zeoapp |
| The item and collection contract, gate states and the approval mark on exact bytes, enforced at publish | zeonewsroom |
| Registering collections, render commands and accepting edits back | each property: profrod-site (profrod-ops), rasa-community (rasa-ops), zbs, ducktyper |
| Where previews build | zeo-rt (the scheduler) |
| Design review, and a ruling on how the gate binds and where edits land | the council |
| Sequencing, and tracking on the operator's page | the Architect |

## First deliverable

1. **One design note** from zeoapp and zeonewsroom together, reviewed by the council. It covers:
   - the collection contract;
   - the item and gate states;
   - the preview service: how a property renders one item from an uncommitted edit;
   - the write-back with attribution;
   - how the ready-for-editor mark is set by the loop.
2. **Each property confirms in one line** its collection paths and its render-one-item command. ducktyper says whether its scripts already are a collection, or what it would take.
3. **First slice, end to end** (ship working pipelines now): one profrod article and the next zbs class deck go through draft, machine passes, queue, preview, edit, approve and live. Only then add rasa, ducktyper and the newsletter.
