# App review of corrected ONE joint CMS note v1

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** scoped consumer review; two residual clarifications, not whole-contract adoption

SOW: zeoapp#255. Corrected source matorclawson/org-zeroemployeeorg@df29667519750606f833836688aec61458121322:projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/editorial-cms-joint-note-v1.md; SHA256 7760d701bcb53c0921eeac15150a0c433aeee98c2791f1140e1bedfbeebb5b47. Independently fetched pinned GitHub bytes and compared with the local policy copy; both match. Earlier v1 commit55799d95b8ede9f14f25a022a3598df1cfc8ae24/SHAfaee93f3a41c90c32ec7fa3c95cb51eb5d0744ad05642d3e68d0f2b2451b89e7 also independently verified and archived. The diff is exactly one status line, not a semantic contract change. Retain earlier bytes as historical, use corrected pin in the joint packet.

## Seven-group reconciliation

| Group | Readback | App disposition |
| --- | --- | --- |
| 1 Queue | Section3.2: title/280-character provenance summary, visible vs Details, explicit revision/as-of/coverage/tombstones, atomic projection, draft/place preservation and approval disabled | Incorporated at proposed-design level; existing global Search and left-to-right App navigation remain governed by unchanged App contribution v1 |
| 2 Draft recovery | Section5 item1: acknowledged local recovery, Unsaved failure, explicit discard, quota protection and no per-preview DB/WAL copy | Incorporated; clarify section2.3 save gating below |
| 3 Preview identity | Section4: schema/adapter/input files/asset/dependency pins, scoped session+generation+operation, previous-version label and mismatch/unknown refusal | Incorporated at proposed-design level |
| 4 Block/edit model | Sections2.1–2.3: revision-scoped IDs, adapter mapping, unchanged opaque blocks preserved, document error location, closed structure refusal code | Incorporated, but replacement-only first-slice limit is a pending scope decision below |
| 5 Approval | Section5.2: independent accepted/write/integrated/qualified/approved receipts, pending/uncertain/refused/reopened, reconcile same operation, distinct effect/mark/delivery | Incorporated at proposed-design level; owner authority/interfaces remain unestablished |
| 6 Retention | Sections4/7: bounded failure/cancel cleanup, verified export before workspace release, leased evidence vs learning-copy pruning | Incorporated at proposed-design level; q59 bounds remain proposed |
| 7 Acceptance | Section8: all a–g falsifiable cases, separate native/operator/effect evidence | Incorporated as acceptance specifications; no scenario executed or labelled PASS |

## Residual 1: validation and local recovery

Section2.3 says every validation failure 'blocks saving and approval', while section5 item1 and section8(a) require recoverable local invalid drafts. Replace the gating phrase with: 'blocks applying an invalid edit through the attributed branch-save path and blocks approval; it never prevents a bounded, property-scoped local recovery save of the human draft. Invalid source remains visibly invalid, is not applied to the producer branch or eligible for approval, and does not replace the current eligible preview.'

This is a distinction between preserving the human's writing and applying invalid source, not an exemption from schema validation. No new refusal code is needed. The UI uses local acknowledgement separately from branch-write acknowledgement.

## Residual 2: replacement-only is a reviewed scope proposal

Newsroom asks whether more than replacement is needed. Full requested rich writing must support ordinary writing operations; an article or a class deck may need a new paragraph, heading or list item. Neither producer confirmed in the supplied bytes that all actual first-slice edits need only replacement. A declaration in the draft is not that producer proof or an Architect scope decision.

The replacement-only interface is coherent as an explicitly limited initial demonstration; it cannot silently redefine the full CMS goal. Carry it as an open decision, for example q79: 'May the initial article/deck acceptance be limited to replacements of existing editable fields/blocks, with insertion, deletion, split, join and reorder explicitly refused? Producers confirm against concrete actual files and intended edit cases; Architect reviews this boundary. Until ruled, replacement-only is proposed and ordinary structural rich editing remains part of the product requirement.'

If this boundary is not accepted, the property adapters must define normalized structural edit operations and authoritative post-reparse mappings, covered by the same byte-preservation/round-trip laws. App must not invent the mapping or flatten source. Explicit structure_change_unsupported remains a useful typed refusal for operations an adapter has not declared; it is not proof that the requested full editor has been delivered.

## Retained scope and next step

Keep the ONE joint note and original immutable v0/v1 inputs; no separate authoritative CMS design or direct new requests to every owner. Changes view is deliberate, rich writing and audience preview are distinct (compact mode switch at narrow widths), and navigation/search/typography stay under unchanged App contribution v1. Newsroom owns the next additive joint revision and asks for last changes by2026-10-15 18:00UTC; joint Council/Architect review remains2026-10-16 12:00UTC. Carry the two residuals explicitly, resolve wording before claiming all consumer requirements closed, and let the joint review decide the structural boundary.

Scoped documentary agreement is not whole-contract ADOPT, endpoint admission, implementation, native proof, attended usability approval, or a live effect. No CMS build or GUI opened. Independent PR93 ready90727349/nativePASS/normalrelease remains waiting for Architect registration/second voice and actual merger proof; no new source changes or gate run are triggered by this review.
