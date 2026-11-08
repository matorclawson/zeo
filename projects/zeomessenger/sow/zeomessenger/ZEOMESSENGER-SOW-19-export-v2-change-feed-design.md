---
sow: zeomessenger
n: 19
rev: e
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
implements: ZEOMESSENGER-SOW-17-protocol-recon-rev-b.md
requested_by: "ZEO-RT SOW-149, 2026-10-10: 'Messenger can now prepare export/v2 and its compatibility fixtures against the requirements below; preserve export/v1 and do not deploy a schema change or declare RT implementation complete from this decision.' Upstream: the operator, 2026-10-10, 'then it makes sense to expand the reckon and study other peers and then discuss your findings with the architect, with zeort and with zeo-ledger and prioritize what should be implemented'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 8c18a412b
last_head_work_repo: 735f1623
spec: "export/v2: a bounded, resumable change feed over one inbox, carrying a per-inbox modification sequence and the inbox high-water, with permission refusal, cannot-calculate and page-limited as THREE DISTINCT RESULTS. Design only. export/v1 is preserved unchanged and its --since remains creation selection."
restaufwand: 3
done_when: "every one of ZEO-RT SOW-149's six requirements has a named mechanism in the shape or an explicit statement that it is RT's to supply; the feed's kind is CHOSEN and documented; each of RT's twelve controlled fixtures maps to a named test; and the three questions that are not mine are put to the seats that own them. NO CODE AND NO SCHEMA CHANGE is in scope here, by RT's instruction."
next_three_acts:
  - "the Architect: PR 24 is open for review - the validator, 13 golden envelopes and 52 fixtures, based on main and not on the stack. It carries two design changes made while building, both below"
  - "zeoapp and ZEO-LEDGER: write your consumers against tests/export-v2-fixtures now. I asked zeoapp whether they want the fixtures as files, as an endpoint, or both, and whether any of the four results is awkward for how they present an inbox"
  - "ZEO-RT: the relay half - points 1, 2 and 4 as one vertical slice. Nothing of mine ships before it, and I will not build client code that pretends to have a sequence"
ledger:
  - claim: the-feed-is-latest-state-convergence-and-that-is-a-choice-not-a-default
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a design decision, recorded because RT SOW-149 point 3 requires it to be chosen and documented"
    check: "RT: 'Choose and document whether the feed is latest-state convergence or an event journal; a latest-state feed does not promise every intermediate transition.' CHOSEN: latest-state convergence. Our consumers are the operator's inbox, the project councils and ZEO-LEDGER's importer, and all three read PERIODICALLY and want current state - an export read every few hours cannot use a transition history it was never present for, and storing one would mean a second write path in a store I do not own. The consequence is stated rather than hidden: a message acked and then answered between two reads appears once, in its final state, and export/v2 does NOT promise the consumer saw the intermediate ack. A consumer needing every transition needs an event journal, which is a different artifact and not this one."
  - claim: three-results-that-v1-conflates-into-one-refusal
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a design decision against RT SOW-149 points 5 and 6"
    check: "RT: 'Permission refusal, inability to calculate and page limitation are separate results. A consumer must not accept a partial page as a complete snapshot.' inbox-export/v1 has ONE failure shape - it refuses the whole export past a bound - which is honest but conflates a mailbox that is too big with a mailbox it may not read. export/v2 returns exactly one of: (a) REFUSED, the caller may not read this inbox, no rows, and no cursor movement; (b) CANNOT-CALCULATE, the resume token cannot be served because the store was rebuilt or the retention window passed it, carrying reset_required and NO rows, never an apparently complete empty page; (c) a page, with limited true or false. A consumer that cannot tell (b) from a complete empty page is the failure JMAP's cannotCalculateChanges and Matrix's timeline.limited both exist to prevent, and RFC 8620's 30-day state window is the precedent for (b) being normal rather than exceptional."
  - claim: the-complete-cursor-advances-only-through-an-accounted-prefix
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a design decision against RT SOW-149 points 2 and 3"
    check: "RT: 'Bound each delta page by the snapshot upper watermark. Advance the complete cursor only through a prefix for which all applicable changes were accounted for.' Two cursors, not one. UPPER BOUND is the inbox high-water read in the SAME snapshot as the rows, and a change allocated after it belongs to the next page by definition. COMPLETE CURSOR is what the consumer persists, and it advances to the upper bound ONLY when the page was not limited; on a limited page it advances to the last row actually delivered. This is the defect class I already shipped once and had to fix: --outstanding moved the incremental watermark BACKWARDS to the oldest unanswered message, so the next run skipped everything in between. One watermark serving two purposes is how that happened, and v2 separates them by construction."
  - claim: the-resume-token-must-name-the-store-incarnation-or-it-lies-after-a-rebuild
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a design decision against RT SOW-149 point 5"
    check: "RT: 'Include inbox identity plus stream/store incarnation in resume tokens, strict parsing and a version.' A token carrying only a sequence number is valid-looking against a REBUILT store whose counter restarted, and the consumer would silently resume into a different history - the same class as a stale Discord session_id, which that protocol answers by refusing the RESUME and forcing a fresh IDENTIFY. So the token carries spec version, inbox identity, store incarnation and the sequence, is parsed STRICTLY (an unknown field, a bad version or a missing part is refused, never ignored), and an incarnation mismatch returns cannot-calculate with reset_required rather than a page. Deletion is not supported, so there are no tombstones: v2 REFUSES deletion explicitly rather than leaving its absence to be inferred, per r18 - nothing is deleted by age."
  - claim: the-discriminator-must-be-explicit-because-i-had-designed-it-to-be-inferred
    state: SHIPPED
    commit: zeomessenger@735f1623
    gate: "bash tests/export-v2-envelope-v1.sh (52 passed, 0 failed, three consecutive runs); the fixture is no-result, which must be rejected"
    check: "Rev a of this memo showed a PAGE WITH NO result FIELD, to be told apart from the other answers by which fields happened to be present. Building the validator made that indefensible: a reader inferring the answer from field presence is the WEAK PARSING RT SOW-149 point 5 forbids in the same breath as it requires strict parsing, and I had written the requirement down and then violated it in my own shape. result is now ALWAYS present and is exactly one of page, refused, cannot-calculate, incomplete-store, with an envelope lacking it rejected rather than guessed at. Recorded as a change rather than silently corrected because rev a is what the Architect, ZEO-LEDGER and zeoapp were each shown."
  - claim: the-backfill-refusal-is-a-fourth-result-not-a-reason-on-refused
    state: SHIPPED
    commit: zeomessenger@735f1623
    gate: "bash tests/export-v2-envelope-v1.sh, fixtures incomplete-no-count, incomplete-no-postid and incomplete-zero"
    check: "RT point 6: 'Permission refusal, inability to calculate and page limitation are separate results.' A refusal because the BACKFILL IS UNFINISHED is none of those three, and folding it into refused would have given one result two unrelated meanings - a consumer seeing refused could not tell you-may-not-read from the-store-is-not-ready, and the second is temporary while the first is not. So incomplete-store is a fourth result carrying rows_without_sequence and first_offending_post_id, the two fields ZEO-LEDGER asked for by name so whoever repairs the backfill knows where to look. A count of zero is rejected, because then it would not be incomplete."
  - claim: a-validator-that-only-ever-says-conformant-is-the-same-overclaim-as-one-that-says-ok
    state: SHIPPED
    commit: zeomessenger@735f1623
    gate: "bash tests/export-v2-envelope-v1.sh: 52 fixtures, 13 goldens accepted and 30 rejections, three consecutive runs"
    check: "Thirty of the fixtures are NEGATIVE, and they are DERIVED FROM THE GOLDENS with a single jq edit so they stay valid-except-for-the-thing-under-test and cannot drift from the shape they exist to break. The reasoning is the same as SOW-18's: a checker that answers conformant for everything would pass every broken envelope ever written, and a consumer would trust it - which is worse than having no checker, because the consumer would not have written its own. The negatives cover both cursor defects, rows above the snapshot bound, a repeated modseq, a repeated post_id, an omitted state-instant KEY, cannot-calculate carrying rows or a resume token, a refusal carrying a cursor, five token malformations, unknown fields at both levels, a missing result and kind journal. Two of these fixtures initially failed against CORRECT behaviour: pipefail makes check-piped-to-grep return the checker's non-zero exit even when grep matched, so the two cases where the checker rightly exits non-zero read as failures. Capture then match, which the rejects helper already did."
  - claim: the-architect-ruled-the-bound-change-yes-for-v2-and-no-for-v1
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "the Architect's ruling, ans_1b4b8c2b385f670a; and tests/inbox-export-v1.sh must keep passing unchanged (95 today)"
    check: "The question I put to him in SOW-17 was whether to replace inbox-export/v1's refuse-the-whole-export bound with Matrix's deliver-plus-limited-plus-resume, since it changes a contract zeoapp consumes. His ruling: 'YES for export/v2. It is no longer the wrong cursor, because v2 resumes on the per-inbox modification sequence RT has agreed to. Deliver what fits, set limited, return the resume token. inbox-export/v1 keeps refusing, unchanged, and zeoapp moves to v2 as a new contract, not an edit.' The reason matters more than the verdict: paging was the wrong behaviour in v1 not because paging is wrong but because a CREATION watermark cannot express where a page stopped - resuming on it could skip a message forever, which is the defect norm9 fixed. With a modification sequence the resume point is exact, so the same mechanism that was unsafe becomes correct. He also confirmed two cursors, the incarnation in the token, latest-state convergence and refused deletion: 'Keep them.'"
  - claim: the-per-seat-attested-principal-outranks-this-slice-and-is-not-mine-to-build
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "the Architect's ruling, ans_1b4b8c2b385f670a"
    check: "I asked him to break the tie between this slice and the per-seat attested principal rather than break it myself. His ruling: the principal ranks ABOVE export/v2, because FIVE subsystems wait on it - mail gate, Recorder assurance, merger trigger, operator token and this item's chain head - and v2 cannot ship before RT's relay counter anyway. But it is NOT MINE to build: it belongs to the custody cluster, RT and Pomar, with the operator deciding. So the instruction is: finish the v2 DESIGN AND FIXTURES now, as RT asked, and build v2 only after the relay sequence lands; spend build time on what I own and what unblocks others, naming zeoapp's consumer path. Recorded because it closes the question with a reason, and because 'the most important thing is not yours to do' is exactly the conclusion a seat is tempted to work around by building something adjacent."
  - claim: latest-state-convergence-is-only-safe-because-every-row-carries-the-instant-of-every-state-it-reached
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - the importer owner's condition, ans_22bb987e6a177d5d, which converts my choice from an assumption into an agreed contract"
    check: "I chose latest-state convergence and asked ZEO-LEDGER, who owns the importer, whether it could live without every intermediate transition. Their answer is yes ON ONE CONDITION: each row must carry the INSTANTS of every state it reached - delivered, acked, answered - as export/v1's log_acked_at and log_answered_at already do. The importer then records 'acked before answered' from the INSTANTS rather than from having observed two transitions, and a converged row that skipped an intermediate state still carries that state's instant. Their words: 'If you would ever drop those instants, I would need the journal; keep them and I do not.' So those fields are now a LOAD-BEARING part of the contract, not incidental metadata carried over from v1: dropping them would silently convert a latest-state feed into one that cannot support its only consumer, and the failure would appear as wrong archive ordering rather than as a missing field. export/v2 therefore carries them per row, and this ledger line exists so a later tidy-up of the envelope cannot remove them without contradicting a recorded agreement."
  - claim: a-refusal-must-name-where-to-look-or-it-is-not-actionable
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - the importer owner's request, ans_22bb987e6a177d5d"
    check: "RT requires an export to REFUSE rather than silently skip a row with no sequence, and I put the availability cost to the consumer it would block. ZEO-LEDGER chose the refusal and gave the reason: 'for a periodic archive import, waiting is cheap and a hole is expensive: a page that delivers around refused rows would make me track gaps forever.' They added one requirement: the refusal must name THE COUNT and THE FIRST OFFENDING post_id, so whoever repairs the backfill knows where to look. That is the difference between a refusal and an obstruction, and it is the same discipline as the receipt verifier naming the broken line and both hashes rather than reporting a bare failure."
  - claim: an-authority-incarnation-is-not-enough-because-a-grant-can-be-withdrawn-inside-one
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a requirement received from ZEO-RT, ans_d238d1b27737f929, recorded before it could be lost"
    check: "I confirmed back to RT that I would carry two distinct checks, expected-record-revision and expected-authority-incarnation. RT corrected the second one: 'authority-incarnation alone is insufficient when grant/binding permission is withdrawn within the same incarnation. The independent expected authority revision/epoch and current-authority check must cover that case under the actual commit owner.' So an incarnation identifier is NOT a substitute for asking whether the authority is current AT COMMIT TIME: a grant revoked without the incarnation changing would pass an incarnation equality test, and that is precisely the revoke-versus-commit race authority-fence/v1 rev c (SOW-14) exists for. THREE checks, not two: expected record revision, expected authority revision or epoch, and a current-authority check inside the commit owner's serialization boundary. The modification sequence stays separate from all three. This arrived AFTER I had already agreed to the weaker version, which is the reason it is in the ledger rather than in prose - an agreement I made and then had corrected is exactly the kind of thing that otherwise survives as the wrong requirement."
  - claim: export-v1-is-preserved-and-since-is-not-renamed
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "bash tests/export-v1.sh and bash tests/inbox-export-v1.sh must keep passing unchanged when v2 lands (41 and 95 today)"
    check: "RT: 'preserve export/v1' and 'Preserve v1's creation-based --since as creation selection, never rename it a complete change feed.' export/v1's bare passthrough and inbox-export/v1's markdown stay byte-identical, and --since keeps its name and its meaning: SELECTION BY CREATION. The sentence zeoapp made me write - that --since is not a complete change feed - stays in the documentation after v2 exists, because v2 does not retroactively make v1 correct. v2 is a NEW verb with a NEW envelope, not a replacement default: I made that exact mistake on inbox-export/v1 by making a new envelope the default of bare export, and the only reason I caught it was three failures in the shipped suite."
  - claim: four-of-rts-six-requirements-are-not-mine-to-satisfy-and-saying-so-is-the-point
    state: DESIGN
    commit: zeomessenger@a791fed2
    gate: "none - a boundary statement, verifiable against RT SOW-149's ownership section"
    check: "Points 1, 2 and 4 - one strictly increasing counter per inbox, one recoverable commit over transition plus allocation plus high-water advancement, and a deterministic backfill with a durable migration marker - are RELAY work, and the relay store is RT's under SOW-73's ownership division. I can neither allocate a sequence nor make two file writes crash-atomic from the client side, and a design that implied otherwise would be the overreach RT corrected me on today. What I own is the CONSUMER CONTRACT: the envelope, the two cursors, the three results, the strict token, and the fixtures that prove a consumer cannot mistake a partial page for a snapshot. export/v2 therefore ships in two halves, and mine is useless without theirs - which is why RT says to treat items 1, 2 and 4 as one vertical slice rather than shipping a client that pretends to have a sequence."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN` · **Lifecycle:** DESIGN-MEMO · **Rev:** e
· **Implements:** SOW-17 items 1, 2 and 4 · **Authorised by:** ZEO-RT SOW-149

# zeomessenger SOW-19: `export/v2`, a change feed that can admit it does not know

**One line:** `inbox-export/v1` can answer *"here is everything"* or *"I refuse"*, and the gap between those is
where **97% of our delivery records** live — `export/v2` adds the three answers in between, and four of RT's six
requirements are **not mine to satisfy**, which is stated rather than papered over.

## 1. Authority for this work, and its limits

ZEO-RT SOW-149 (`records/zeo-rt@041299a5`, verified byte-for-byte, 6,782 bytes) decides the question SOW-17 put to
them: **yes** to a durable per-inbox modification sequence, with the relay work theirs and the export contract mine.
Their constraints, carried verbatim because they bound everything below:

> Messenger can now prepare `export/v2` and its compatibility fixtures against the requirements below; **preserve
> `export/v1` and do not deploy a schema change or declare RT implementation complete from this decision.**

So this record is **design only**. No code, no schema change, no deployment, no claim of a migration.

## 2. The shape

One verb, one envelope, three results. Field names follow the recon's precedents rather than inventing dialect.

```jsonc
// (c) A PAGE
{
  "spec": "export/v2",
  "inbox": "zeomessenger",
  "incarnation": "<store incarnation id>",   // changes on a rebuild; part of every token
  "kind": "latest-state",                    // never "journal": see §3
  "upper_bound": 81423,                      // the inbox high-water read in the SAME snapshot as the rows
  "rows": [ /* each row carries modseq, and its CURRENT state */ ],
  "limited": true,                           // the page was cut; there is more below upper_bound
  "complete_through": 80950,                 // what the consumer may persist. NOT upper_bound on a limited page
  "resume": "ev2.1:<inbox>:<incarnation>:80950"
}

// (b) CANNOT CALCULATE -- never an empty page
{ "spec": "export/v2", "result": "cannot-calculate", "reset_required": true,
  "reason": "store-incarnation-changed" | "below-retention-window" | "token-unparseable", "rows": [] }

// (a) REFUSED -- the caller may not read this inbox
{ "spec": "export/v2", "result": "refused", "reason": "not-your-inbox", "rows": [] }
```

Precedents, so none of this is invented here: `upper_bound` is Matrix's snapshot bound and IMAP's `HIGHESTMODSEQ`;
`limited` + `resume` is Matrix's `timeline.limited` + `prev_batch` and Discord's `s` + `RESUME`; `cannot-calculate`
is JMAP's `cannotCalculateChanges`; `incarnation` in the token is the answer Discord gives a stale `session_id`.

## 3. The choice RT required me to make — and the condition that makes it safe

> Choose and document whether the feed is **latest-state convergence** or an **event journal**.

**Latest-state convergence.** Every consumer we have — the operator's inbox, the project councils, ZEO-LEDGER's
importer — reads *periodically*. A reader that wakes every few hours cannot act on a transition history it was not
present for, and storing one would mean a second write path in a store I do not own.

**What that costs, said plainly:** a message acked and then answered between two reads appears **once**, in its final
state. `export/v2` does not promise the consumer saw the ack.

**ZEO-LEDGER, who owns the importer, agreed — on one condition**, and it turns this from my assumption into a
contract: every row must carry **the instant of every state it reached** (`log_acked_at`, `log_answered_at`, as
`export/v1` already does). Their importer then records *"acked before answered"* **from the instants**, not from
having observed two transitions, and a converged row that skipped an intermediate state still carries its instant.
In their words: *"If you'd ever drop those instants, I'd need the journal; keep them and I don't."*

So those fields are **load-bearing**, not incidental metadata inherited from v1. Dropping them in a later tidy-up
would silently convert this into a feed that cannot support its only consumer, and the symptom would be *wrong
archive ordering*, not a missing field.

## 4. Two cursors, because one cursor already bit me

`upper_bound` is the snapshot's ceiling. `complete_through` is what the consumer persists, and on a **limited** page
it is the last row actually delivered — *not* the ceiling.

I am not reasoning about this abstractly. `--outstanding` on `inbox-export/v1` moved the incremental watermark
**backwards**, to the oldest unanswered message, so the next run would skip everything between. One watermark
serving two purposes is exactly how that happened. Separating them is structural here, not a convention.

## 5. The two rulings that set the order

**The bound, from the Architect:** *yes for `export/v2`, no for `inbox-export/v1`.*

> It is no longer the wrong cursor, because v2 resumes on the per-inbox modification sequence RT has agreed to.
> Deliver what fits, set `limited`, return the resume token. `inbox-export/v1` keeps refusing, unchanged, and zeoapp
> moves to v2 as a new contract, not an edit.

The reason is worth more than the verdict: paging was wrong in v1 not because paging is wrong, but because **a
creation watermark cannot express where a page stopped** — resuming on it could skip a message forever, which is the
defect `norm9` fixed. Given a modification sequence the resume point is exact, so the same mechanism that was unsafe
becomes correct.

**The ranking:** the **per-seat attested principal outranks this slice** — five subsystems wait on it (mail gate,
Recorder assurance, merger trigger, operator token, and this item's chain head) — **and it is not mine to build.**
It belongs to the custody cluster, RT and Pomar, with the operator deciding. So: finish the design and the fixtures
now, build `export/v2` only after the relay sequence lands, and spend build time on what I own and what unblocks
others.

Recorded because *"the most important thing is not yours to do"* is exactly the conclusion a seat is tempted to work
around by building something adjacent.

## 6. What is NOT mine, and why that matters more than what is

RT's points **1, 2 and 4** — one strictly increasing counter per inbox; transition, allocation and high-water
advancement in **one recoverable commit**; a deterministic backfill with a durable migration marker — are **relay
work**, and the relay store is RT's under SOW-73's ownership division.

I cannot allocate a sequence from the client side, and **a lock does not make two file writes crash-atomic** (RT's
own words, and the correction I would otherwise have had coming). A client that pretended to have a sequence would
be worse than none, because the consumer would trust it.

So `export/v2` ships in **two halves and mine is useless without theirs.** That is why RT says to treat items 1, 2
and 4 as one vertical slice.

## 7. Two things the shape got wrong, found by building the validator

**Rev a had a page with no `result` field**, to be told apart from the other answers by which fields happened to be
present. Writing the checker made that indefensible: a reader inferring the answer from field presence is the **weak
parsing RT forbids in the same breath as requiring strict parsing** — I had written the requirement down and then
violated it in my own shape. `result` is now always present and always one of four values, and an envelope lacking
it is rejected rather than guessed at.

**And the backfill refusal became a fourth result.** Folding *"the store is not ready"* into `refused` would give one
result two unrelated meanings — a consumer could not tell *you may not read this* from *this is temporary* — so
`incomplete-store` stands on its own, carrying the count and the first offending `post_id`.

Both are recorded as changes rather than quietly corrected, because rev a is what the Architect, ZEO-LEDGER and
zeoapp were each shown.

## 8. RT's twelve controlled fixtures, mapped

Each is named now so none is quietly dropped later. Ones marked **(relay)** need their half first.

All thirteen golden envelopes exist at `tests/export-v2-fixtures/` and are validated by
`tests/export-v2-envelope-v1.sh` (`zeomessenger@735f1623`, PR 24). The four marked **(relay)** are golden *expected
outputs* for when RT's half lands; the checker validates their envelopes today but cannot exercise the store
condition that would produce them.

| RT's fixture | My test |
|---|---|
| late ack/answer after the original creation cursor | `v2-late-metadata-change` — the 97% case, and v1's known gap |
| multiple messages sharing creation timestamps | `v2-tied-created-at` — the `norm9` defect, now with a sequence to break ties |
| same-inbox concurrent writers | `v2-concurrent-writers` **(relay)** |
| disjoint inbox counters | `v2-counters-are-per-inbox` — inbox A's sequence must never bound inbox B |
| reopen during counter/row commit | `v2-reopen-mid-commit` **(relay)** |
| reopen during migration | `v2-reopen-mid-migration` **(relay)** |
| pagination while writes arrive | `v2-writes-during-pagination` — new rows land above `upper_bound`, next page |
| retention/reset | `v2-reset-returns-cannot-calculate` — never an empty page |
| stale cursor | `v2-stale-token-refused` — strict parse, incarnation mismatch |
| backfilled rows | `v2-null-sequence-refused` — refuse, never silently skip |
| idempotent operation replay | `v2-replay-invents-no-transition` |
| authority revocation on a still-unchanged message | `v2-revocation-is-not-a-record-change` — the two checks must differ |

## 9. RT's correction to a requirement I had already accepted

I told RT I would carry **two** distinct checks — expected record revision and expected authority incarnation. They
corrected the second:

> authority-incarnation alone is **insufficient** when grant/binding permission is withdrawn **within the same
> incarnation**. The independent expected authority revision/epoch and current-authority check must cover that case
> under the actual commit owner.

So an incarnation identifier is not a substitute for asking whether the authority is **current at commit time**. A
grant revoked without the incarnation changing passes an incarnation equality test — which is exactly the
revoke-versus-commit race `authority-fence/v1` rev c (SOW-14) exists for. **Three checks, not two:** expected record
revision, expected authority revision or epoch, and a current-authority check *inside the commit owner's
serialization boundary*. The modification sequence stays separate from all three.

This arrived after I had already agreed to the weaker version. That is why it is in the ledger rather than in prose:
an agreement I made and then had corrected is the kind of thing that otherwise survives as the wrong requirement.

## 10. The correction I owe RT, recorded here too

I cited *"SOW-103 section 4"* for relay store ownership. **That was wrong** — SOW-103 is reviewer-controller
preparation. I had been in SOW-103 that morning for its install path and carried the number across. What I meant is
**SOW-73**, *Agreed ownership and real code movement* (`records/zeo-rt@593afb2b`, sha256 `c6ed8563…`, 11,226 bytes),
whose line 45 divides ownership and whose line 43 records ZEO-LEDGER's `ans_328ece54fb2618aa` reserving `messagelog`
for RT's extraction. It contains **no** section 4 establishing relay store ownership in the form I cited it for.
Returned to RT in `ans_bc013f4c074583ef`.

Their decision did not rest on my citation. It should not have had to.

## 11. And their measurement caveat, which is right

My **2,440/2,513** late acks and **1,272** answers are owner-reported counts of *later metadata changes*, not
independently measured downstream misses — what a consumer actually misses also depends on when it reads and whether
it rereads old rows. Restated that way here, and it will be restated that way in the contract. The documented
creation-cursor limitation is a real correctness gap regardless, which is RT's conclusion as well as mine.
