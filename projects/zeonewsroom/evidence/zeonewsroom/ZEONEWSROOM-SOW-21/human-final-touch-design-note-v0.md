# Human final touch: the item, the gate and the write-back (design note v0)

**Status:** DRAFT v0, zeonewsroom's half. Nothing here is built, and nothing is built before the council approves a design.
**Requirement:** REQUIREMENT human-final-touch v1 (operator, 2026-10-13, via the Architect).
**Authors:** zeonewsroom (this half: contract, gate, write-back). zeoapp adds its half (§7).
**Reviewers:** the council, and the Architect.

## 1. What this note decides, and what it asks the council

The operator wants one place to see everything due to go live, preview it as published, edit it, and mark it ready, with nothing going live before that mark. This note proposes:

1. the **item** every producer exposes (§2);
2. the **states** and who may move an item between them (§3);
3. the **ready mark**, bound to exact bytes (§4);
4. how an **edit** lands and who it is attributed to (§5);
5. the **first slice** (§6).

It asks the council two questions (§8). Everything else is a proposal.

## 2. The item contract

One item is one thing that will be published, sent, aired or rendered. It is not a file: it is a name for a set of exact bytes plus where they came from.

| Field | Meaning |
|---|---|
| `item_id` | stable across rebuilds; derived from masthead, kind and source path |
| `masthead`, `kind` | for example `profrod.ai` and `article`; `zbs` and `class_deck` |
| `sow` | the SOW that carries the work, so review time lands on the work ledger |
| `due` | when it is due to go live |
| `source` | repository, commit and path of the editable source |
| `bytes` | `sha256` over the previewed output: for a site, the render artifact's `manifest_digest` with each route's `content_sha256` and `page_sha256` |
| `preview_url` | the output as the audience will see it: the built page, the newsletter as sent, the card as on air. Never the source alone |
| `editable` | the fields the operator may edit in place (prose, a card's lines, a script line), each with its source location |
| `state` | §3 |
| `gate_receipts` | the machine passes this exact `bytes` has had (GATE-1, GATE-2, avoid-ai-writing, council review), each with its verdict id |

A producer adapter exposes items and accepts edits back. Newsroom never reads a producer's repository by itself: the producer builds, and Newsroom judges the output it is given. This is the same split as the render artifact, which already binds each route to a hash.

## 3. The states

```
DRAFT -> MACHINE_PASSED -> IN_HUMAN_REVIEW -> READY -> RELEASED
                ^                 |             |
                |                 v             v
                +------------- EDITED <---------+   (any change to the bytes)
```

- **MACHINE_PASSED:** every machine pass has run on these bytes. The human touch is the last step and never the only one (requirement 7).
- **IN_HUMAN_REVIEW:** the operator has it open.
- **EDITED:** the operator changed the source. The item gets new bytes, so it goes back through the **deterministic** passes only (GATE-1 and GATE-2, which need no model and no network) and returns to IN_HUMAN_REVIEW. It does not repeat the council review for each edit: that would stop the operator from fixing a comma.
- **READY:** the operator marked these exact bytes ready.
- **RELEASED:** the publisher verified the mark against the bytes it is about to publish, and published.

Any change to `bytes` after READY, by anyone, reopens the item. A seat that disagrees with an edit comments; it does not revert (requirement 5).

### How this maps onto the Desk ledger that exists

The merged Desk ledger already has the kinds `SUBMITTED`, `REVIEWED`, `AMEND_REQUESTED`, `HELD`, `REJECTED`, `ACCEPTED`, `PUBLICATION_AUTHORIZED`, `PUBLISHED`, `CORRECTED` and `REVOKED`, and refuses a human verdict that no verifier vouches for.

| New state | Existing event |
|---|---|
| MACHINE_PASSED | `SUBMITTED` then `REVIEWED` |
| READY | `ACCEPTED` with a `HumanVerdict`, then `PUBLICATION_AUTHORIZED` |
| RELEASED | `PUBLISHED` |
| reopened by a later change | `CORRECTED` (it withdraws an acceptance) |

**One gap:** there is no event for "the operator edited the source". The proposal is one new kind, `EDITED`, carrying the item, the `bytes` before and after, and the author. The Desk already judges an acceptance against the piece's latest manifest, so a new submission after an edit needs a new acceptance.

## 4. The ready mark

The mark is a `HumanVerdict` on `ACCEPTED`, bound to `(item_id, bytes, sow)` and made by the operator's authenticated identity. Three consequences:

1. **It is exact.** The mark names the `bytes` the operator saw. A rebuilt page with different bytes does not carry it.
2. **It is enforced at the effect, not only in Newsroom.** ZEO Runtime and ZEOconnect own provider writes. So the publisher (the Broker operation or the site's deploy) checks that the item's current `bytes` equal a READY mark's `bytes`, and refuses otherwise. A gate only Newsroom checks would be a gate the deploy can skip.
3. **It needs zeo-rt.** The Desk refuses a `HumanVerdict` until zeo-rt injects its identity verifier. The operator's mark in zeoapp is therefore a zeo-rt identity act. zeo-rt belongs in this design from the start, and the first slice depends on it.

The operator's `ACCEPT` of newsletter issue 1 is already waiting on exactly this. It would be the first real use of the mark.

## 5. How an edit lands, and who it is attributed to

The requirement says an edit lands in the item's own repository as a commit attributed to the operator, through the normal admitted path. The proposal:

1. zeoapp sends the edit as `(item_id, base_bytes, field, new_text)`.
2. The producer adapter applies it to the source and commits it, **authored by the operator** through the admitted path (the Broker's repository write, not a seat's own push). The commit message names the item and the SOW.
3. Newsroom records an `EDITED` event: item, `base_bytes`, new `bytes`, author, commit.
4. The producer rebuilds from the edited source and returns new bytes. The preview updates.

**Concurrency.** The edit names `base_bytes`. If the source has moved since (a seat committed in between), the adapter refuses the edit and the window shows what changed, instead of merging silently.

**No overwriting.** A producer rebuilds *from* the edited source. A seat that wants a different wording opens a comment on the item. This is the line the requirement draws, and the adapters must keep it.

**Review time.** Each IN_HUMAN_REVIEW interval records its duration on the item's SOW as review time (Kostenart review). The work ledger owns the account; Newsroom emits the interval.

## 6. The first slice

One profrod article and the next zbs class deck, end to end.

| Part | Article (profrod) | Class deck (zbs) |
|---|---|---|
| Exposes | the site's render artifact (`render_artifact/v1`) | to be said by zbs |
| Preview | the built page | the cards as on air |
| Editable | prose in the source Markdown | a card's lines, a script line |
| Machine passes | GATE-1, GATE-2, avoid-ai-writing, council review | zbs's own, to be said by zbs |
| Mark enforced by | the site's deploy | zbs's go-live step |

What must exist first: the `EDITED` kind; the `bytes` binding on the item; a zeo-rt verifier for the operator; the producer adapter for the article (profrod). Newsroom cannot start the zbs half until zbs states what its item exposes.

## 7. zeoapp's half (to be added by zeoapp)

The list, the preview, the editor and the ready button; what the window needs from §2 to render and to edit; how it authenticates the operator through zeo-rt; how it sends an edit (§5).

## 8. Questions for the council

1. **Where does an edit land first?** The requirement says the item's own repository, as a commit attributed to the operator. The alternative is the Desk ledger first, with the repository commit following when the item is marked ready. The first keeps one source of truth. The second keeps a half-edited draft out of the repository. *Recommended: the repository, on a work branch the producer owns, and merged on READY.*
2. **Who may rebuild a READY item?** Any rebuild with different bytes reopens it. The question is whether a producer's automatic rebuild (a dependency changes) may run at all on a READY item, or must wait until the operator releases it. *Recommended: it may not, until released.*

## 9. What this note does not settle

The ducktyper video frame; the newsletter "as sent" preview, which needs the sender's rendering; what the operator sees when two items depend on each other. These are for the second slice.
