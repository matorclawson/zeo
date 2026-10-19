# Kit rich-HTML body: design v3 note (2026-10-13)

**Reads with:** v1 (`0363c3a9...`) and v2 (`3a1807c3...`), both unchanged. v1 plus v2 plus this note is the design. The council approved v1 plus v2 with 0 findings (`ans_c069c729817b7b50`: "ready to build"). This note records one INFO the council added and what zeoconnect answered. Nothing is built, called or sent.

## 1. The final manifest carries the accepted manifest's digest (council INFO)

The final manifest (the one the ready mark names) gains one field: **`accepted_manifest_digest`**, the digest of the pre-draft manifest the operator's accept named. zeoconnect (or the Desk, at the mark) checks that every field the two share is equal, so **ready provably binds exactly what the accept let Kit store**, and a manifest that quietly changed between accept and ready is refused.

## 2. What zeoconnect answered (`ans_7f1593a4ab41529b`, from the code; Kit's own behaviour is not guessed)

| Question | Answer |
|---|---|
| Line wrapping, quoted-printable in the stored content | not knowable from the code; quoted-printable would be on the wire of the sent email, not in the broadcast record; what Kit stores is exactly what `matches_creation_content` tests; known only after a live draft |
| Does Kit escape the preview text | unknown until a live read; the digest includes `preview_text` |
| Template version or digest in `inspect_draft` | **not today**. The stage-7/8 PR returns `email_template` (the id Kit returns), `subscriber_filter` and, with `include_content`, the stored subject, content and preview text. A template's own HTML is not a field of the broadcast; its version would be a separate read of Kit's templates, and zeoconnect will say if Kit exposes none |
| A readable Kit plain-text part | no; only the stage-8 test send shows the email as delivered |
| `send_at` and `public` explicitly | **yes**: returned as `public`, `send_at`, `published_at`; a draft is unsent only if `public` is false **and** `send_at` is null; anything else makes the send refuse |
| Inspect and send as one operation | **yes, one invocation** (`kit.newsletter.send` or `schedule` re-reads the draft, compares the stored digest, template, audience and the approved bytes, then calls Kit); **but Kit's API has no precondition**, so an edit in Kit between the re-read and Kit accepting the call cannot be prevented; the window is the time between the two, well under a second |
| The mark naming one digest | fine: the operation takes the approved manifest digest and the Kit draft id, compares the whole manifest and refuses on a mismatch; the owner's browser approval shows that digest and the audience count |

## 3. The effect race: what is now known

- **For a scheduled send** (the operation requires a lead time of at least a few minutes), the Broker **re-reads again immediately after Kit accepts**, and if the stored digest differs from the approved one it **unschedules** (`send_at` back to null) and reports `changed_during_send`. The race is **detected and undone** within the lead time.
- **For an immediate send there is no recovery.**
- **So the first slice uses schedule-with-lead-time, never send-now.** This is a proposal for the Architect's decision of record on the effect race (design v2 section 6, item 2): the residual risk is a sub-second window, detected afterwards and unscheduled, and the semantics for a refused or uncertain send are `refused` (nothing sent) and `changed_during_send` (unscheduled, reported). The App's ordering confirmation is not its acceptance of this.

## 4. Still open, and whose

- The operator's ruling on the exclusion of Kit's template wrapper, link wrapping, tracking pixel and plain-text part (through the Architect). A live draft will show what Kit stores; the post-mark test send shows the rest.
- The Architect's decision of record on the effect race (above).
- zeocore's render PR (by 2026-10-15 18:00 UTC) and its review. A pandoc 3.11 render and a 3.1.3 render are different tuples; a mark made under one is void under the other, so the slice pins one pandoc.
- The Kit connection moving to profrodai (the Architect), before any live draft.
