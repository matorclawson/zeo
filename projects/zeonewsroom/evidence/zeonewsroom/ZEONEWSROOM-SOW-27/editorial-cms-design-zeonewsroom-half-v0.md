# The human editorial pass and one CMS: zeonewsroom's half of the joint design note (v0)

**Requirement:** REQUIREMENT human-final-touch v2 (operator, 2026-10-13 about 19:00 UTC; `requirement-human-final-touch-v2.md` beside this note, sha256 `9fd672aba06e64e7...`).
**Builds on:** the joint human-final-touch note v3 (SOW-21, approved by the council with 0 findings and confirmed by zeoapp) and the Kit body design (SOW-24). Where this note and those differ on the same point, this one is for the council to rule on.
**This is:** zeonewsroom's half. It owns the **contract and the gate**: the collection contract, the item and gate states, the preview-service contract, the write-back with attribution, how the loop sets ready-for-editor, and the mark on exact bytes. **zeoapp's half** (the queue, the editor, the preview window) is theirs, delivered in `app-cms-window-contribution-v1.md` (zeoapp#228, sha256 `6b8f0665...`); the two are to be reconciled into ONE joint note.
**Status:** a design. Nothing is built, called or sent. No credential was read.

## 1. The principle, and what it changes

A person makes the last pass on everything published. The machines produce a ready-to-publish draft and never publish it. In SOW-21 the human final touch was a stage; here it is the defining step, and the editor is one CMS over every property's Markdown collections. Three consequences for the contract:

1. **A collection is a registered thing, not a convention.** A property says where its collections are and how to render one item; zeoapp does not guess.
2. **The preview is the property's own renderer, run on an uncommitted edit,** so the operator sees what the audience would see before anything is committed.
3. **Nothing goes live without a mark on the exact bytes he saw,** enforced where the effect happens, not only in Newsroom.

## 2. The collection contract

Each property keeps one file, `editorial-collections.json`, on its **protected default branch** (read from the base, never from a pull request's head, as the publication profile is). Newsroom owns its schema (`zeonewsroom.editorial_collections/v1`).

| Field | Meaning |
|---|---|
| `property` | the masthead or property id (profrod.ai, rasa.community, zbs, ducktyper) |
| `collections[]` | one entry per collection: `collection_id`, `kind` (article, newsletter, class_deck, script, ...) and `globs` for its files |
| `schema` | where the collection's schema lives (for Astro, the content schema file and the collection's name), so a frontmatter error shows before saving |
| `editable` | the frontmatter fields and the body regions the operator may edit, each with a stable id and its source location; everything else is shown read-only with a reason |
| `render` | **the render-one-item command**: a fixed argv (no shell) with typed placeholders for the item path and the overlay directory, and the files it may read; it returns a `render_artifact/v1` for that item |
| `limits` | the render's time, memory and output bounds |
| `ready_policy` | the machine passes this kind needs before an item is ready for the editor (section 5) |
| `effect_owner` | who publishes this kind and so who must check the mark: the site's deploy, zbs's go-live step, the Kit send (SOW-24) |

**Why a file on the base branch:** a pull request cannot widen what it may edit or change how it is rendered. **What each property confirms in one line** (the requirement's deliverable 2) is its collection globs and its render command; the first two producers are profrod-site and zbs. **ducktyper** says whether its scripts already are a collection.

## 3. The item and the gate states

The item model of SOW-21 stands: an **item** (stable), its **revision** (the source head), and its **artifact** (the exact previewed output), with the source head and the artifact digest checked separately. The states extend v3:

```
DRAFT -> MACHINE_PASSED -> READY_FOR_EDITOR -> IN_HUMAN_REVIEW -> READY -> RELEASED
                                   ^                 |    |         |
                                   |                 |    v         v
                                   |                 |  DRAFT_SAVED / DISCARDED
                                   |                 v
                                   +--------- EDIT_PENDING_BUILD <---+   (a source, output or dependency change)
```

- **READY_FOR_EDITOR** is set by the loop (section 5) and is what puts an item in the operator's queue. It is bound to the artifact digest, so a later machine change takes the item out of the queue again.
- **IN_HUMAN_REVIEW** begins when the operator opens it through the admitted identity service, which starts a review interval (Kostenart review).
- **DRAFT_SAVED:** the operator saves his edit without approving. The edit is a commit on a **work branch the producer owns** in the item's repository, attributed to him (section 7); the item stays in review. **DISCARDED:** he drops his edit; nothing is committed.
- **READY** is the approval mark: a `HumanVerdict` on the exact **final manifest**, as in SOW-21 and SOW-24. **RELEASED** is the effect owner acting on the marked artifact by digest.
- **Any change by anyone to the source, the output or a dependency after READY reopens the item** and returns it to the queue. A seat that disagrees with his edit **comments**; it never reverts it.

## 4. The preview service (what the contract asks of it)

The operator edits; the preview re-renders from the **uncommitted** edit. The contract, not the host, is mine; **where it runs is zeo-rt's** (the scheduler places it, not matormini by default), so this is a request to zeo-rt.

**Input:** `(property, base commit, overlay, collection and item, render command from the registered file, generation)`.

- The **overlay** is the operator's edit as a set of changed content files, restricted to **the collection's globs**. It can never change a layout, a component, a build file or the render command: those go through the normal pull request. This is the same line as "build the layout from the base" in the render-artifact design, and it keeps the operator's edit from becoming code that runs.
- The **generation** is a number the editor increments with each edit, so an old preview can never be shown in place of a new one (zeoapp's out-of-order case).

**Output:** a `render_artifact/v1` of the item, plus a **render receipt** that names the base commit, the overlay's digest, the renderer's identity (name, version, lockfile digest) and the generation. The artifact's preview resources are immutable and addressed by digest; a mutable URL is never the authority.

**Where it builds:** a **throwaway workspace**, never the property's live branch, with **no secret** and no network beyond what the build needs (a package mirror). A render is **bounded** (the registered limits) and **cancellable**; a cancelled or superseded render does no harm; workspaces are removed when the render ends and leased only while a preview is open (zeoapp's lease and quota points).

**What the preview is not:** it is not the effect. A preview artifact can never be published, sent or aired; only the artifact built after the edit is committed and approved can.

## 5. How the loop sets ready-for-editor

When the loop (the seats, the editorial gates) believes an item is ready, it posts a Desk event naming the item and the artifact digest. The Desk **accepts it only if every pass in the collection's `ready_policy` has a current receipt for exactly these bytes**:

- the **editorial gates** (GATE-1 on the Markdown, GATE-2 on the rendered HTML, `gate email` for a newsletter) and the **avoid-ai-writing** pass;
- **the council's review** where the work needs one: designs, code and records. It does not review editorial prose, so no item waits on a council content review (the council's own statement in the SOW-24 review).

A receipt names its revision and artifact and is **never relabelled** for newer bytes (SOW-21 section 3.2). Setting READY_FOR_EDITOR without a complete set is refused. The human pass is the last step and never the only one.

## 6. The mark on exact bytes, and where it is enforced

The mark is a `HumanVerdict` on the final manifest: item, source head, artifact digest, target and scope, SOW, and the operator's authenticated identity (zeo-rt). It is **checked by every effect owner at the effect, atomically and by digest** (SOW-21 section 4): the site's deploy publishes the content-addressed artifact it verified and never rebuilds; zbs's go-live airs the verified deck by digest; the Kit send re-inspects and refuses on any mismatch. **No approval, no live.** The mark's expiry and revocation (the operator's own identity act through zeo-rt, the Desk's `REVOKED` event) are to be pinned before the first effect check.

## 7. Write-back with attribution, and the editorial evidence

As SOW-21 section 5 and the council's rulings: the editor sends `(item, expected source head, expected artifact digest, field ids and replacements, operation id)`; the property's adapter checks the source head atomically and refuses a stale one; it commits through the **admitted path** (the Broker's repository write), **authored by the verified operator principal**, to a **work branch the producer owns**; Newsroom records `EDITED`, then `PREPARED` when the build is verified. **The source is integrated and the final candidate built before the mark**, never merged after it. A seat that wants a different wording comments.

**His diff is evidence (requirement 5).** On every approval Newsroom keeps the **diff between the loop's last draft and the version he approved** as editorial evidence: the item, the two digests, the changed fields, and the text of the change, private and bounded. A later taste file (SOW-25) can learn from the accumulated diffs, and a change to the taste file is a new version, never silent.

## 8. The newsletter as one more collection

The newsletter (SOW-23 to SOW-26) registers as a collection of kind `newsletter` whose render command is zeocore's `render_email_html`, whose gate is `gate email`, and whose effect owner is the Kit send (scheduled with a lead time, SOW-24). Its as-sent preview is the open exclusion the operator rules on (the template wrapper, link wrapping and tracking); until then the App claims no as-sent preview. It is **not** in the first slice.

## 9. The first slice

**One profrod article and the next zbs class deck**, end to end: draft, machine passes, queue, preview, edit, approve, live. Only then rasa, ducktyper and the newsletter.

| Part | profrod article | zbs class deck |
|---|---|---|
| Collection registered by | profrod-ops (`editorial-collections.json` on profrod-site's base) | zbs |
| Render command | the site's own build for one route | to be said by zbs |
| Machine passes | GATE-1, GATE-2, avoid-ai-writing | zbs's own, to be said by zbs |
| Effect owner | the site's deploy, by digest | zbs's go-live, by digest |
| Write-back | an attributed commit to a work branch | the same |

**What must exist first:** the `EDITED`, `PREPARED` and `READY_FOR_EDITOR` Desk events; zeo-rt's operator identity, review-interval service and verifier; the Broker's admitted attributed repository write; the render service where zeo-rt places it; each property's registered file. **None of these exists today**; zeoapp's own review found the App's editor is a plain-text development one with no real-page preview and no repository attribution path.

## 10. What this asks of others

- **zeo-rt:** the preview host and its admission and quota; the operator identity and verifier; the review-interval service; a date for each.
- **zeoconnect:** the admitted repository write with the author attribution; the Broker route the preview's render uses, if any.
- **profrod-ops, zbs, rasa-ops, ducktyper:** the one-line collection answer (paths and render command).
- **zeoapp:** the queue, the editor and the preview window, over the contract (their half).
- **The Architect:** the decisions of record on q42 to q44 and q47, and who may revoke a mark.

## 11. Questions for the council (new in this note)

1. **q57, the overlay's scope:** is the overlay restricted to the collection's content globs (my proposal), so the operator's edit can never change code?
2. **q58, where the registered file lives:** on the property's protected default branch, read from the base (my proposal).
3. **q59, the editorial evidence:** is keeping every approved diff, private and bounded, acceptable, and for how long? (The retention window is the operator's.)
