# Human final touch: the joint design note (v2)

**Status:** PROPOSED, for council design review. Nothing here is built, adopted or authorized to build.
**Requirement:** REQUIREMENT human-final-touch v1 (operator, 2026-10-13; `requirement-human-final-touch-v1.md` beside this note, sha256 `40ab8c887548b755...`).
**Assembly owner:** zeonewsroom. **Section 7 and amendments 1 to 6:** zeoapp (SOW226), kept unchanged in `app-window-contribution-v1.md` (sha256 `bbed29641f3605b4...`).
**Producer input:** ducktyper (SOW-14 message, 2026-10-13), folded in at §2, §3 and §6.
**Base:** v0 (`human-final-touch-design-note-v0.md`, sha256 `6653dfb3627b8827...`) and v1 (`human-final-touch-design-note-v1.md`, sha256 `4f1e08db3acae53b...`) stay in the record unchanged. This note replaces them. v2 makes three wording corrections found by zeoapp's review of v1; none decides a council question.

**What changed from v0, in one paragraph.** zeoapp's review found that v0 mixed up a source commit with the rendered output, put the `EDITED` event before a render existed, said the human edit repeats only some machine passes without saying how that is justified, and left a gap between "merge on READY" and the exact bytes the mark names. Each is accepted below. v0's recommendation to merge on READY is withdrawn.

## 1. What this note decides, and what it asks the council

It proposes the item (§2), the states (§3), the ready mark (§4), how an edit lands (§5), the first slice (§6) and the operator's window (§7). It asks the council five questions (§8). Everything else is a proposal.

## 2. The item, the revision and the artifact are three things

| Name | What it identifies | Changes when |
|---|---|---|
| **item** | the thing to publish; stable across renames | never (an id rule is part of the contract) |
| **revision** | the editable source: producer, repository, source head commit | a source commit, by anyone |
| **artifact** | the exact previewed output: a manifest of the target, its assets and route variants, and the renderer and configuration that produced them, with a canonical digest the producer owns | a rebuild |

Two source commits can render the same artifact, and one source commit can render different artifacts if a dependency changes. So **the source head and the artifact digest are checked separately**, and neither stands in for the other.

Fields of an item:

| Field | Meaning |
|---|---|
| `item_id`, `masthead`, `kind`, `sow`, `due`, `title` | as in v0, plus a display title |
| `scope` | company, project, stream |
| `source` | repository, source head commit, path |
| `artifact` | manifest and digest as above; which target and assets it covers, exactly |
| `preview` | an audience preview resource bound to the artifact (never a mutable URL alone) |
| `editable` | fields the operator may edit, each with a stable id, a source mapping and limits; everything else is shown read-only with a reason |
| `capabilities` | read, write, ready, each with refusal reasons |
| `state` | §3 |
| `receipts` | the machine passes for the current revision and artifact, each with a verdict id and a policy version |
| `coverage` | whether the feed is complete or partial, a cursor bound, tombstones, and unavailable states |

Authority is never inferred from a preview URL or a declared owner. A producer adapter exposes items and accepts edits back. Newsroom judges the output it is given and never reads a producer's repository itself.

**Contributor fields (ducktyper).** Where an item is a comic, animated comic or HUD, it also carries the ordered slides or the timeline, its assets, fonts, voice and timing, and the render configuration. The ready mark binds the previewed adaptation, not only its source script, and a changed dependency invalidates the previous mark. Duck stays a contributor: it keeps no ledger of its own and has no score or approve command. Newsroom keeps the gate state and the exact-byte mark.

## 3. The states

```
DRAFT -> MACHINE_PASSED -> IN_HUMAN_REVIEW -> READY -> RELEASED
              ^                |    |           |
              |                |    v           |
              |                | EDIT_PENDING   |
              |                |  _BUILD <------+   (a source, output or dependency change)
              |                |    |
              +----------------+----+
```

- **MACHINE_PASSED:** every pass the policy requires (§3.2) has run.
- **IN_HUMAN_REVIEW:** the operator has the acknowledged preview open.
- **EDIT_PENDING_BUILD:** the operator's edit is committed and a new artifact does not exist yet. The old artifact is recorded; the new one is empty. A failed build stays here with its reason (preparation failed, revoked, unknown operation). It never invents new bytes and never returns to review.
- **READY:** the operator marked this exact artifact ready. A later source, output or dependency change reopens the item, including when the new output is not yet available.
- **RELEASED:** the effect owner verified the mark at the effect and acted. READY is not RELEASED, and effect receipts are shown separately.

### 3.1 How this maps onto the Desk ledger that exists

| State | Existing event |
|---|---|
| MACHINE_PASSED | `SUBMITTED`, then `REVIEWED` |
| READY | `ACCEPTED` with a `HumanVerdict`, then `PUBLICATION_AUTHORIZED` |
| RELEASED | `PUBLISHED` |
| reopened | `CORRECTED` |

The Desk judges an acceptance against the piece's latest manifest, so a new submission after an edit needs a new acceptance. **One new kind is missing: `EDITED`.** Its order is fixed by §5: it is written when the source commit succeeds, with the old artifact and the new source head; the new artifact digest is added by a separate `PREPARED` record when a verified build completes. If the build fails there is an `EDITED` without a `PREPARED`, and the item stays in EDIT_PENDING_BUILD.

### 3.2 Which machine passes a human edit needs (a decision, §8 q44)

v0 said the operator's edit repeats only the deterministic gates and keeps the earlier council and model passes. zeoapp is right that this is not the same as "every pass is bound to exact bytes": a receipt for old bytes cannot be relabelled as a current exact-byte PASS.

Proposal for the council to decide:

- A receipt always names the revision and artifact it judged. A receipt from older bytes is never shown as passing the new ones.
- For a human-only revision, the policy may name which passes are **re-run** (GATE-1, GATE-2, which are deterministic and cheap) and which are **inherited**. An inherited pass is a separate, scoped receipt that names its ancestor and the policy version that allows it, so the record says "inherited from X under policy P" and never "passed".
- A change made by a machine after the human reviewed always reopens the human stage.
- The alternative is to re-run every pass on every edit. That is simpler to explain and slower for the operator fixing a comma.

## 4. The ready mark

The mark is a `HumanVerdict` on `ACCEPTED`, bound to `(item_id, source head, artifact digest, target and scope, sow)` and made by the operator's authenticated identity. Four points:

1. **It is exact.** It names the revision and artifact the operator saw. A rebuilt artifact with a different digest does not carry it.
2. **Ready is a separate act from Save and from Publish.** It does not deploy, send, air or render final, and it grants no provider permission. The effect owner still holds every approval it needs.
3. **The effect owner enforces it, atomically.** ZEO Runtime and ZEOconnect own provider writes. The publisher (the Broker operation, the site's deploy, zbs's go-live step) checks that the artifact it is about to act on equals a READY mark's artifact, that the mark is unexpired and unrevoked, and that the mark covers the **target**. It does so in one atomic check at the effect, so a change between check and act cannot slip through. A second, partial publish needs its own target coverage and does not consume the approval of a target nobody reviewed. The effect owner also checks that the current **source head equals the marked source head** and that the covered dependency and target scope is unchanged; identical output does not excuse a changed source revision. The actual effect adapters are to be named by their owners (§6).
4. **It needs zeo-rt.** The Desk refuses a `HumanVerdict` until zeo-rt injects its identity verifier. The mark is a zeo-rt identity act, and Runtime verifies the principal. An author string such as "Rod", a seat name or a shared user id is not enough.

The operator's ACCEPT of newsletter issue 1 is waiting on exactly this, and would be the first real use.

## 5. How an edit lands, and who it is attributed to

1. zeoapp sends an edit intent: item, **expected source head**, expected artifact digest, stable field ids with their replacements, and an operation id.
2. The producer adapter resolves each field to its source location, checks the allowed fields and the **source head atomically**, and refuses a stale head. The artifact digest is not a stand-in for the source head.
3. It commits through the **admitted path** (the Broker's repository write, never a seat's own push or the App's), authored by the verified operator principal, with the service as committer, and a message naming the item and SOW. Runtime must confirm that this principal-to-author link exists. The legacy development editorial API is not this path.
4. Newsroom records `EDITED` (§3.1). The item is in EDIT_PENDING_BUILD.
5. The producer builds. When the build is verified, Newsroom records `PREPARED` with the new artifact digest. `PREPARED` itself is not MACHINE_PASSED: the item becomes eligible for IN_HUMAN_REVIEW only after the current policy-required re-run passes and inherited scoped receipts (§3.2) have been verified for the new source and artifact. Pending or failed required passes keep Ready unavailable.

**Conflict.** On a stale head the draft is kept, the changed blocks are shown, and the operator compares and rebases by choice. Nothing merges silently.
**Uncertain save.** The same operation is reconciled before another write is allowed.
**No overwriting.** A machine never replaces the accepted human source. It proposes a new revision or a comment. Keeping the human commit does not by itself prevent a later revert, so the adapters need an enforced ownership and revision policy, with a conflict receipt when a machine tries to overwrite a human edit. This is an owner dependency.
**Review time.** Each IN_HUMAN_REVIEW interval is started through the admitted identity service. It pauses on leaving the item, locking, going idle or disconnecting, as the agreed ledger contract says, and it carries the item, the SOW and Kostenart review. Opening an offline saved copy emits no authoritative review event, and cached reading time or time after a lock is not billable. The work ledger owns the account; no parallel ledger is introduced.

### 5.1 Where the edit lands and when it is integrated (a decision, §8 q42)

v0 recommended a work branch merged on READY. That is withdrawn: merging after the mark can change the source and the render after the operator marked them. Instead:

- The edit lands in the item's own repository on a work branch the producer owns.
- **The source is integrated and the final candidate is built first**, then the operator marks that candidate ready. The mark names the post-integration artifact.
- If a producer insists on marking before integrating, then at the effect the integrated, rebuilt artifact must be proved byte-identical to the marked one, or a new preview and a new mark are required.
- Either way, nothing merges silently. The existing admitted gold merge authority and Architect routing remain in force, and this design grants no App or producer automatic merge authority. The council or the Architect chooses.

## 6. The first slice, and what each owner provides

One profrod article and the next zbs class deck, end to end. **No build until the council approves this note and each dependency below has a named owner.**

| Part | Article (profrod) | Class deck (zbs) |
|---|---|---|
| Exposes | the site's render artifact (`render_artifact/v1`) with stable field ids | to be said by zbs: ordered cards, a script, stable fields |
| Preview | the built page, type, layout, images, links and shell | the cards as on air, as an ordered set |
| Editable | prose blocks the producer supports | a card's lines, a script line |
| Machine passes | per §3.2 | zbs's own, to be said by zbs |
| Effect owner that enforces the mark | the site's deploy | zbs's go-live step |
| Write-back | admitted repository commit attributed to the operator | the same |

Owner dependencies (each is a decision or a thing to supply, not an endpoint that exists):

- **zeo-rt:** the operator identity, the principal-to-author link, and the review-interval service.
- **The Broker (zeoconnect):** the admitted repository write with attribution.
- **profrod, zbs:** the adapter, stable field ids, the audience preview, the effect check.
- **Newsroom:** the item model, the `EDITED` and `PREPARED` records, the gate.
- **zeoapp:** the window (§7).

The end-to-end proof needs a real authenticated operator, an audience-real preview, an admitted attributed commit, the ledger interval, and **a refused stale or unmarked effect at the actual publisher**. Shared fixtures (zeoapp's list, kept in `app-window-contribution-v1.md`): an article and a multi-card deck with stable fields; edit, commit, rebuild, ready receipt; a source that moved with unchanged output; a lost save and a lost ready response; a malformed or oversized item; an incomplete feed and an offline cache; a revoked identity; an unavailable build; an edit after ready; a wrong artifact or target at the effect; an integration that changes the output; an attempt to overwrite a human edit. Native tests and simulated screenshots are prerequisites, not proof that the pipeline exists. All heavy verification, build and render work uses the authorized ENG route.

## 7. The operator's window (zeoapp)

zeoapp's section is kept in full and unchanged in `app-window-contribution-v1.md`. In short:

- One "Ready for review" destination, with scope inherited from company, project and stream; a partial feed is shown as partial, never as an empty queue.
- A list and then one full-width reading and editing canvas; the producer-built preview, structured in-place editing, never source Markdown.
- Unsaved changes are labelled as such; only the acknowledged producer preview for a saved revision can become the review target; **Ready is a separate action with a visible reason whenever it is unavailable.**
- A lost response becomes "Checking readiness" and reconciles the same operation; only the authoritative receipt changes the state to Ready; a later change shows "Changed since review".
- A local cache gives a fast "saved copy" and never authorizes Ready; drafts and uncertain operations survive eviction.
- Today's App has only a development plain-text newsletter editor, no real-page preview and no repository attribution path. We reuse its recovery and conflict ideas and do not claim the adapters exist.

## 8. Questions for the council

1. **q42, where an edit lands and when it is integrated.** Recommended: the item's repository, on a work branch the producer owns; integrate and build the final candidate **before** the mark (§5.1).
2. **q43, may a producer rebuild a READY item?** Recommended: not until the operator releases it. Any rebuild with different bytes reopens it.
3. **q44, which machine passes a human edit needs** (§3.2). Recommended: re-run the deterministic gates, allow named inherited passes as separate scoped receipts, and reopen the human stage after any later machine change.
4. **q45, preview against final render.** Where the audience preview and a prohibited final render must be told apart (for ducktyper video and for the newsletter as sent), how final-byte identity is shown, and which preview generation stays allowed while READY blocks the final one. The article and deck slice does not settle this.
5. **q46, the window's place and name** in the App's navigation, as zeoapp proposes.

## 9. What this note does not settle

The ducktyper video frame and the newsletter "as sent" preview, which need the sender's rendering (q45). What the operator sees when two items depend on each other. These are for the second slice.
