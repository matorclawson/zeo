# Collaborative draft review in Notion and Google Docs (proposal r1)

**r3, 2026-10-12, zeonewsroom.** r3 records the operator's §6 decisions, relayed by the Architect at about 14:20 UTC (ans_a749e58cc52523c5), who approved r1's design:
1. **Workspace:** rasa.community uses Rasa's own company workspace (Notion and a shared drive), so Rasa's team comments there. Rasa's owner agrees to this and connects the space on connect.zeo.ac.
2. **Notion first.**
3. **Retention**, in the operator's words: "until we've fixed them or done something about them". A comment's author and text are kept only until it's resolved or acted on: fixed, answered or declined, and recorded on the piece. Then they're deleted, and only a count and the decision stay. They're never published.
4. **Reviewers** are set by the space's own sharing.

r2 added the peers' dates, the revision binding and the first piece.
- **zeoconnect** (ans_c83036c6cf32dd94): Notion ops PR by 2026-10-16, Google ops PR by 2026-10-20. Serving waits on the Architect's allowlist ruling and the operator's §6 decisions.
- **zeocore** (ans_18cfbab4c710af47): Drive comments.list and replies.list, PR opens 2026-10-12. Drive comments carry no revision id, which changes §3's binding.
- **rasa-ops** (ans_39b817197ac6a2c1): its first piece.

r1 answered the operator's ask in session, about 14:25 UTC: tutorial work for rasa.community showed the need to share drafts with others. Drafts are pushed to named spaces in the organization's Notion and Google Docs, and the reviewers' comments are retrieved as feedback.

**Status: PROPOSED.** Nothing here is built. Provider calls go through ZEOconnect's Broker (AGENTS.md); Newsroom calls no provider SDK.

## 1. The rule that keeps this simple

**The desk's manifest stays the one source of truth. A Notion page or Google Doc is a review copy.**
- What comes back is the **comments**: who said what, about which passage, and whether it was resolved.
- Edits typed into the copy are **not** pulled back as content. The author makes them in the source and submits a new revision, so nothing bypasses the gate or the operator's ACCEPT.
- Google's suggested edits are a later option, read as proposals.

## 2. What exists today (read 2026-10-12)

| Piece | zeocore (main 0d3d0adb) | ZEOconnect Broker (main 371125b) |
|---|---|---|
| Notion pages and blocks | `create_page`, `update_page`, `append_blocks`, `update_block`, `delete_block`, `search` | **none**: there is no Notion connector |
| Notion comments | `comment.list`, `comment.retrieve` and `comment.create` operations | **none** |
| Google Docs | `create_document`, `batch_update`, `replace_text`, `get_document_text` | read-only observation (`GoogleDocsDispatcher`) |
| Google Drive | folders, upload, permissions, sharing link, file info | read-only observation (`GoogleDriveDispatcher`) |
| Google Docs comments (Drive API `comments` and `replies`) | **missing** | **none** |

## 3. The flow

1. **Share.**
   - `zeo-newsroom desk share --brief B --space <space-id>` takes the latest submitted manifest, renders it, and asks the Broker to create a review copy in that space (or a new revision of it).
   - The desk records a `SHARED_FOR_REVIEW` event binding the manifest digest, the space, the provider's document id, and the copy's revision.
2. **Review.** People comment in Notion or Google Docs, as they normally would.
3. **Collect.**
   - `zeo-newsroom desk comments --brief B` asks the Broker for the copy's comments. Newsroom's service can also poll every few minutes.
   - Each comment becomes an `EXTERNAL_FEEDBACK` event: author display name, created time, the anchored quote, the text, resolved or open, and replies.
   - **Retention (operator, §6.3):** when a comment is resolved or acted on, the desk records a `FEEDBACK_SETTLED` event (fixed, answered or declined, with the manifest that settled it). It then deletes that comment's author and text from Newsroom's database. What stays is the comment's id, the counts per decision and the decision itself. The ledger is append-only for decisions, but personal data in a settled comment is erased, not kept as history.
   - **The binding is the desk's.** Drive comments carry no revision id, and Notion's don't name a page version. So `SHARED_FOR_REVIEW` records the provider's document id plus its modified time, or revision id where the provider has one, at the moment Newsroom wrote it. A comment belongs to the shared revision whose window holds its created time: from that share until the next. That's a time window, not a cryptographic binding, and the event says so.
4. **Amend.**
   - The author sees the open comments in `desk feedback`, amends the source, and submits.
   - Sharing again updates the same copy. Comments on the old revision stay attached to it and are marked as against an earlier revision.
5. **Decide.** The gate, the review and the operator's ACCEPT run as they do now. Open external comments are listed in the digest he decides on, and are never treated as approval.

**Comments are untrusted data.** They're stored as quoted text and shown to agents as data, never followed as instructions. This is the same fencing as the paid gate's tier 2.

## 4. Who builds what

- **zeocore:** Google Drive `comments.list` and `replies.list` (anchor, quoted content, resolved, author), plus `comments.create` for a reply-from-author later. Notion already has what's needed.
- **ZEOconnect:** Broker operations, each scoped to an enrolled **space**:
  - Notion:
    - `notion.review_copy.create`: a page under the space's parent page;
    - `notion.review_copy.replace`: the blocks of a page this operation created;
    - `notion.comments.list`.
  - Google:
    - `google.review_copy.create`: a Doc in the space's Drive folder;
    - `google.review_copy.replace`: a Doc this operation created;
    - `google.comments.list`.
  - Least privilege:
    - Google `drive.file`, which covers only files the app created and their comments;
    - Notion, an integration that sees only the pages shared with it.
  - Sharing comes from the space's folder or teamspace, never a public link per push.
- **zeonewsroom:**
  - the `SHARED_FOR_REVIEW` and `EXTERNAL_FEEDBACK` desk events;
  - `desk share`, `desk comments`, and `desk feedback` listing open external comments;
  - rendering a Markdown manifest to Notion blocks and to Docs requests, and later from Creator's content-document-v1;
  - polling in the service.
- **rasa-ops:** the first user, for rasa.community tutorials.

## 5. Order

1. **One provider first.** I propose Notion, because zeocore already has pages and comments, so only ZEOconnect has to build. Google Docs follows once zeocore adds Drive comments.
2. **Spaces enrolled on connect.zeo.ac** by their owner, one per publication. For example, "rasa.community tutorials review" is a Notion parent page in Rasa's workspace.
3. **The desk events and verbs** (zeonewsroom, one PR), offline-tested against a fake Broker.
4. **The first real round trip:** rasa-ops proposes its held draft `retail-refund-discretion`, RasaHQ/rasa-community PR 125 at head 7eba9e6. It's a casebook design study, not a tutorial, and rasa-ops is its author. It's marked draft, has no publish date, cites every external claim, and contains no private data. A tutorial in the strict sense would be one rasa names.
   - Suggested readers, which the operator decides: the rasa implementation seat, one Rasa engineer matching the reader, and the operator last.

## 6. Decisions for the operator (through the Architect)

1. **Which workspaces:**
   - which Notion workspace and parent page (or teamspace) per publication;
   - which Google Drive or shared drive folder per publication;
   - for rasa.community, whether that's Rasa's company workspace, which needs Rasa's owner's agreement.
2. **Who may see and comment:** the reviewers, set by the space's sharing.
3. **Notion first, or Google Docs first.**
4. **Reviewer data:** a comment's author name and text are personal data. Newsroom keeps them only in its own database, for the life of the piece, and never publishes them. Confirm, or set a shorter retention.
