---
sow: asset-additions
project: ducktyper
rev: h
n: 8
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 7
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: chain-archaeology
last_head_sow_repo: 282dec3
last_head_work_repo: 282dec3
issue_first: true
cites: [RULING-086, RULING-092, RULING-093, RULING-103]
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'The instrument was right for months and the reader was wrong' ASSET-ADDITIONS-SOW-6-902-disambiguation-and-the-orphan-cache.md -> hit"
---

# SOW-8 — chain archaeology recon (RULING-241), asset-additions

> **Created:** 2026-08-16 · **Status:** FINDING · supersedes rev-g (SOW-7). This stream is already
> board-visible (RESTING, SHIPPED) — this filing is RECON-ONLY per the archaeology program variant
> for a non-dark stream; it does not change status and no stub is filed.

Read to EOF, oldest first: SOW-1 (2026-07-24) -> SOW-2 (07-25) -> SOW-3 (08-01) -> SOW-4 (08-01) ->
SOW-5 (08-01) -> SOW-6 (08-02) -> SOW-7 (08-03). 7 files, none truncated; birth order (via
`git log --follow --diff-filter=A`) matches numeric filename order exactly. Also read: `zeo --inbox
asset-additions`, the learnings diary (`projects/ducktyper/learnings/asset-additions/2026-08-01-asset-additions.md`,
3 entries already filed), `SPARRING-COSIGN-ASSET-ADDITIONS-PARTITION-2026-07-24.md`, and cited
rulings RULING-86, RULING-92, RULING-93 (+A1-A3), RULING-103.

## 3a. DoD: first stated vs. last-rev claim

**First stated** (SOW-1, `ASSET-ADDITIONS-SOW-1-...md:28-33`): rev-a is filed as an ESCALATION, not
a DoD statement — the stream's implicit charter (SOW-1:35-96) is to resolve a 116-file blind
`\brod\b -> profrod` sweep that corrupted four distinct meanings of "rod" (video-human char-def,
contact/legal email, transactional sender, media-vault path) and to partition the cartoon
(`profrod`) from the video-human (`humanrod`) identity, escalating the compiled-IR retarget (§C) for
a co-signed ruling rather than executing it stream-local.

**Last rev's claim** (SOW-7, `ASSET-ADDITIONS-SOW-7-...md:53-57`, status SHIPPED /
CLOSEOUT-RECORD): twelve new ProfRod act sprites landed wired into a strict mapped type on trunk
(`ecc01e31`), the coffee-mug filename typo corrected, plus two repairs the drop surfaced — a
required `strip-c2pa` script wired to no make target, and five orphaned `.episode-cache` slugs that
had held the 902 variant-coverage gate red for months, now green (`ASSET-ADDITIONS-SOW-7-...md:35-38`).
The identity partition itself (SOW-1's original charter) was confirmed already-complete-by-reading
in SOW-6 (`ASSET-ADDITIONS-SOW-6-...md:22-25`) and formally ruled closed by `RULING-103`
(2026-08-03, `requested_by: ASSET-ADDITIONS-SOW-2`).

## 3b. Dropped ideas (raised, then absent from every later rev)

1. **The `rope-jump` pose defect** (`RULING-091 §7.2`). Last appears `ASSET-ADDITIONS-SOW-3-...md:113`
   ("The `rope-jump` defect (`RULING-091 §7.2`) remains open and is this lane's.") — named as
   this stream's own carry-forward. Grepped every later rev:
   `grep -n "rope-jump" ASSET-ADDITIONS-SOW-{4,5,6,7}-*.md` -> **no hits, any file.** No stated
   reason for the drop; SOW-7's own triage table (§B) covers sprite filenames, video-human refs,
   unrelated examples, and email addresses, but never revisits this named-open item.

2. **`RemotionRod.tsx` dead-file removal.** Last appears `ASSET-ADDITIONS-SOW-5-...md:91-92`
   ("`RemotionRod.tsx` survives beside `RemotionProfRod.tsx`... Dead file, one concern per commit,
   not removed in a trunk-red fix.") Grepped: `grep -n "RemotionRod" ASSET-ADDITIONS-SOW-{6,7}-*.md`
   -> **no hits in either file** (SOW-7 §D discusses only the unrelated `SfxTrack`/sfx-vault
   trunk-red incident). The dead file's removal was never re-raised nor explicitly waived before
   the chain's CLOSEOUT.

3. **The Makefile D4 vault-path fix's third edit** — landed, but not by this chain's own hand.
   SOW-2 §B (`ASSET-ADDITIONS-SOW-2-...md:73-80`) names three independent edits; SOW-7's triage
   claims describe only the sweep-triage set and the strip/pose/orphan/coffee-mug/merge work — the
   third D4 edit (`Makefile:1125`) is absent from SOW-7. `RULING-103 §4` (`RULING-103-...md:60-63`)
   records it was fixed at `ducktyper@f6d586b8` by the ruling-issuing seat itself, not committed by
   asset-additions and never folded back into this stream's own ledger.

## 3c. Claims asserted without a check / later falsified

1. **SOW-5 ledger claim 5** (`ASSET-ADDITIONS-SOW-5-...md:38-41`) states the `VIDEO_ASSETS` key
   was "deliberately left wrong pending the 902 ruling" — a narrative claim with a check field that
   describes the *symptom*, not the *cause*. **Falsified by the stream itself** one rev later:
   `ASSET-ADDITIONS-SOW-6-...md:30-33` (ledger claim 3) shows `git diff -- assetRegistry.ts` is ONE
   change (`rod: ROD_ASSETS` -> `profrod: HUMANROD_ASSETS`), so the seat's own perl rewrote both
   symbol AND key in one substitution, and "the claim was false when written." Named again at
   `ASSET-ADDITIONS-SOW-7-...md:74-77` (§C.1) as a discipline-ledger item.

2. **SOW-2's `RULING-88-style` sequencing lean** (`ASSET-ADDITIONS-SOW-2-...md:100-105`, §D) —
   Master lean stated in prose that a dedicated fixture-disambiguation charter should own the 902
   fixture, "whose scope was the identity partition, not authoring shared episode fixtures" — filed
   as a request, not verified against the eventual outcome. `RULING-103 §5`
   (`RULING-103-...md:65-70`) later rules the charter unnecessary because the work landed inside
   asset-additions itself once correctly read, without ever exercising the ten-branch sequencing
   concern the lean was built on.

## 3d. Open questions answered in prose

1. **Question** (`ASSET-ADDITIONS-SOW-1-...md:83-84`): "`SA_MEDIA_ROOT` was empty in the working
   shell... so the vault dirs (`recordings/humanrod` vs `rod`) could not be read. The path fix is
   pending env-load." **Answered** (`ASSET-ADDITIONS-SOW-2-...md:74-75`, §B): "Vault verified
   (recordings/ under /Users/riverar/Documents/SA_Media): humanrod/ HAS the clips
   (intro/closing/test.mp4); rod/ and profrod/ are EMPTY. So the intended home is humanrod/,
   confirmed."

2. **Question** (`ASSET-ADDITIONS-SOW-2-...md:95-98`, §C.2): "`teach-profrod-01` is `[unresolvable]`
   ... Either the beat is wrongly marked video, or the coverage checker mis-treats a synth beat.
   Resolve before touching the fixture." **Answered in this stream's own prose**
   (`ASSET-ADDITIONS-SOW-6-...md:48-58`, §A): "This seat deferred the 902 disambiguation for a full
   session as a design decision requiring a ruling. It required only a correct reading... A
   duplicate in a readonly tuple is legal TypeScript and the derived union silently dedups to three,
   so `tsc` stayed green while the engine lost a character." Independently corroborated one day
   later by `RULING-103 §2` (`RULING-103-...md:37-49`): "Neither [alternative]... The species
   fallback was the mechanism."

3. **Question, implicit** (`ASSET-ADDITIONS-SOW-2-...md:90-94`, §C item 1): whether the 902 fixture
   edit "ripples fleet-wide on rebase" across its ten branches, needing broad sequencing.
   **Answered in prose** by `RULING-103 §5` (`RULING-103-...md:65-70`): moot — "all thirteen
   `feat/*` branches took main and the fixture landed on trunk at `ecc01e31`."

## 3e. Blocked / held / deferred items, and ruling disposition

| Item | Deferred at | Ruling requested | Landed? |
|---|---|---|---|
| ProfRod/HumanRod identity partition + IR retarget (D6) | SOW-1 §C (HELD) | RULING-86 | **Yes** — `RULING-86`, Sparring co-signed same day (`SPARRING-COSIGN-ASSET-ADDITIONS-PARTITION-2026-07-24.md`), executed SOW-2 §A |
| 902 per-beat disambiguation (D6, re-escalated) | SOW-2 §D (RULING-REQUESTED) | — (Master lean: dedicated charter) | **Yes, but not as escalated** — resolved by the stream's own re-reading (SOW-6 §A) before any charter ruling was needed; formally closed by `RULING-103`, filed 2026-08-03, **10 days after the original 2026-07-24 request** (`RULING-103-...md:18-21`: "Unanswered for ten days... this seat re-derived the stream's diagnosis from scratch... without knowing it had already been filed, correctly, and was waiting.") |
| Git-recovery-as-mutation doctrine adoption | SOW-3 §D | RULING-92 | **Yes**, same day (2026-08-01), `requested_by: ASSET-ADDITIONS-SOW-3` |
| RULING-93 §4 "902 red is FOREIGN" guidance | SOW-6 §B/E (owed as "first act of next session") | — | **Yes** — `RULING-93 A3` (2026-08-02, dated same day as SOW-6) reverses §4: "the 902 red is a TRUE POSITIVE and streams may stop routing around it" |
| **Loop-closing citation** | `zeo --inbox asset-additions` flags SOW-2 as `ANSWERED-BY-RULING <- RULING-103`, "cite it in your next SOW to close the loop" | RULING-103 | **Not closed in this chain**: `ASSET-ADDITIONS-SOW-7` (filed the same day as `RULING-103`, superseding SOW-6) cites `[RULING-082, RULING-086, RULING-090, RULING-091, RULING-092, RULING-093, RULING-094]` in its frontmatter `cites:` list — `RULING-103` is absent, though its own text (`RULING-103-...md:57`) references "`ASSET-ADDITIONS SOW-7` ledger 4." The chain's own record never cites the ruling that answered it. |

## Instrument note (not a finding, recorded for the record)

`zeo --inbox asset-additions` reports "8 documents · 7 readable · 1 INVISIBLE (pre-schema —
migration pending, not counted below)." Only 7 files exist in this stream's SOW dir; the 8th is not
locatable under this stream's name anywhere in the repo (`find . -iname "*asset-additions*"` finds
only the 7 SOWs, the learnings file, and the Sparring co-sign, the last of which carries
`genre: sparring-cosign` frontmatter rather than the SOW schema — plausibly the "invisible"
document, but not confirmed). Recorded, not chased — outside this recon's scope to resolve zeo's own
counting.
