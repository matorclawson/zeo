---
sow: doctrine-recon
project: ducktyper
rev: f
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: e
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: cb910fb87839ea68f3d7561b8698491f24884275
last_head_work_repo: cb910fb87839ea68f3d7561b8698491f24884275
issue_first: true
ledger:
  - claim: "chain-archaeology-recorded — doctrine-recon's full 7-file chain (Charter + SOW-01..06, true birth order 2026-07-14 to 2026-08-07) read to EOF; DoD-vs-tail, dropped ideas, unchecked claims, prose-answered questions, and blocked/deferred items extracted, each cited <file>:<line> and re-grepped true at filing time (RULING-241 s1/s2, stream already board-visible per spawn variant — RECON only, no stub)"
    state: FINDING
    commit: self
    check: "grep -n 'H2/H3 hygiene pass routed' projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-02-disposition-held.md → hit at line 50; grep -n 'since cured' projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-04-closeout.md → hit at line 57; every other citation below re-greps identically as of this filing"
    gate: "none — read-only archaeology recon; the citations are the ground"
---

# DOCTRINE-RECON SOW-07 — chain archaeology: the full doctrine-recon chain, read to EOF

**Created:** 2026-08-16 · **Last-updated:** 2026-08-16 · **Status:** FINDING (RULING-241 fact-finder pass; this stream was already board-visible, RESTING, FINDING before this filing — no stub filed, per the spawning Master's variant instructions)

7 files read to EOF, true birth order established via `git log --follow --diff-filter=A` (the `9ea53bc` restructure commit lies — it re-adds every pre-move file on the same hash; `--follow` recovers the real dates):

1. `Charter-DOCTRINE-RECON-prior-art-recon.md` — 2026-07-14 (f432102-adjacent, no frontmatter — genre-first, RULING-098: body records a chartered DoD, treated as a SOW)
2. `DOCTRINE-RECON-SOW-01-prior-art-finding.md` — 2026-07-14, rev a
3. `DOCTRINE-RECON-SOW-02-disposition-held.md` — 2026-07-14, rev a
4. `DOCTRINE-RECON-SOW-03-adjudication-recorded.md` — 2026-07-14, rev b
5. `DOCTRINE-RECON-SOW-04-closeout.md` — 2026-07-15, rev c (filed by Master for a despawned stream)
6. `DOCTRINE-RECON-SOW-05-freshen-contact-reclose.md` — 2026-07-23, rev d
7. `DOCTRINE-RECON-SOW-06-board-truth-tail-and-diary-defects.md` — 2026-08-07, rev e (unrelated recharter — see 3a)

`zeo --inbox doctrine-recon`: 7 documents, 6 readable, 1 INVISIBLE (pre-schema, the Charter — no frontmatter; counted and read anyway per genre-first). 0 open / 0 answered-by-ruling / 0 resolved. No `learnings/doctrine-recon/` directory exists on disk (checked both `learnings/doctrine-recon/` and `projects/ducktyper/learnings/doctrine-recon/` — neither present); no diary entries to read.

## 3a — DoD as first stated vs. what the last rev claims

**First stated (Charter:21-29):** "A byte-grounded FINDING document that, for each of the three concepts [Loopy Louie, the Narration Engine, worldprops], states what the SOW chain already DECIDED, PROPOSED, and where it got STUCK … so Directive 2 can be checked against it rather than silently overwriting it."

**What SOW-03 (the rev that closes that DoD) claims (SOW-03:22, ledger; SOW-03:60):** "The charter's DoD is COMPLETE: prior art documented (SOW-01), disposition recorded (SOW-02), adjudication recorded against verified bytes with every row RULED (this file)… No open triggers remain for this stream." SOW-04:41 (Master, filed one day later) independently confirms: "SOW-01 rev-a — prior art documented… SOW-03 rev-b — the adjudication recorded against VERIFIED directive bytes: every X row RULED."

**What the LAST rev (SOW-06, the actual tail) claims about that DoD: nothing.** SOW-06 does not mention Loopy Louie, the Narration Engine, worldprops, RULING-002, or the original charter anywhere (`grep -c "Louie\|Narration Engine\|worldprops" DOCTRINE-RECON-SOW-06*.md` → 0). SOW-06 states its own, different charter inline (SOW-06:53): "Chartered as BOARD-TRUTH RECON, reproducing (or falsifying) two defects Master already measured against editorial-recon." **This is a stream-identity reuse, not a continuation**: the `doctrine-recon` stream id and its `n`/`rev` sequence were reused three weeks after two independent CLOSEOUTs (SOW-04, SOW-05) for a wholly unrelated recon (sow-lint tail-selection and diary-detection defects), with no charter file for the new work ever added to this dir (contrast the original Charter file, which exists for concepts 1-3). The board today (`zeo --board` → `doctrine-recon 6 FINDING 2026-08-07`) reflects the SOW-06 topic, not the original DoD — a reader landing on the board row has no way to know the stream did two unrelated things under one id without reading the whole chain, which is exactly the failure this archaeology pass exists to surface.

## 3b — Ideas raised in some rev, absent from every later rev (the dropped set)

- **D-1: Louie's chat-only design residue (converge-or-surrender, episodic-memory-as-loss-signal, the two-return-paths design).** Raised SOW-01:52-53 (P1) and SOW-01:109 (H4). Routed SOW-02:50 ("H4's cure pairs with finding 0: when Directive 2/2a land, the chat-developed Louie design … get SOW homes too"). Last appears SOW-03:55: "H4: PARTIALLY CURED … residue routed as named inputs to the future Louie charter … still chat-only; the charter must give them SOW homes or drop them knowingly." **Absent from SOW-04, SOW-05, SOW-06** — `grep -n "converge-or-surrender\|episodic.memory\|two-return-paths\|two return paths" DOCTRINE-RECON-SOW-0[4-6]*.md` → no hits. No Louie charter exists anywhere in the `ducktyper` sow tree as of this filing (`find . -iname "*louie*charter*"` → nothing under `projects/ducktyper/sow/`), so the "SOW homes or drop them knowingly" fork SOW-03 itself named was never resolved either way — it just stopped being mentioned.
- **D-2: the render-geometry instrument proposal.** Raised once, SOW-01:92: "PROPOSED: the render-geometry instrument as a shared cross-track tool ('re-surfaced, now PROVEN') — rev-k:108 … still unruled as far as this recon found." **Absent from every later rev**, including SOW-02's disposition, which routes H2/H3/H4/S1/A4/X4/X5 explicitly but never mentions this proposal at all — it was not even carried forward to be routed, let alone ruled.
- **D-3: worldprops S2/S3 (the stash + the three owed smaller items).** Raised SOW-01:96-97: S2 (rng-partition + PatchPanel work stashed on `feat/wp-world-props`, `stash@{0}`, backup branch `wp-prerebase-backup-2d6cd6bd`) and S3 (office CeilingGrid re-cut, marketplace skyline-depth float, R3 cropped-atom clamp re-judge). SOW-02's disposition (point 4, SOW-02:49) explicitly routes **S1 only** ("worldprops merge LANDED-BUT-HELD… banked as an independent open blocker… NOT this stream's to run") — S2 and S3 are never named again anywhere in the chain. Dropped silently, one rev after being raised, with no routing statement at all (unlike S1, which at least got an explicit "not ours" disposition).
- **D-4: the A4/X3 rulings as SOW-03 recorded them, vs. RULING-002 as later amended.** SOW-03:43 records A4 "RULED: DISAMBIGUATED BY DECREE" and SOW-03:41 records X3 with the "~50 episodes" first-of-kind figure. `ruling/RULING-002-directive-2-adjudication.md` (git history: landed 03e93e0 on 2026-07-14, then commit `abfa4f7` on **2026-07-15** — the same day SOW-04 was filed — appended two Sparring AMENDMENTs, lines 89-90: A4 is re-opened to "AT CHARTER TIME by the mandatory collision grep… candidates {Showrunner, Narration Engine + package restrictions}… no charter treats either name as settled" (not "disambiguated by decree" as SOW-03 states), and X3's "~50 episodes" is clarified as "D2a §0's narration-spine horizon, not a first-of-kind duration… No stream reads ~50 as a countdown to autonomy." **Neither amendment is mentioned anywhere in SOW-04, SOW-05, or SOW-06** — `grep -n "AMENDMENT\|naming harmonization\|not a countdown" DOCTRINE-RECON-SOW-0[4-6]*.md` → no hits. SOW-04 (filed the same day the amendment landed) restates the pre-amendment SOW-03 language verbatim ("A4 name-collision disambiguated by decree", SOW-04:56) without checking `ruling/` for a same-day update. The chain's last word on A4/X3 is now stale relative to the ruling it cites as its own authority.
- **D-5: SOW-04's own proposed mechanism, "SUSPECT-DORMANT."** Raised SOW-04:76-79 as a candidate lint rule ("the linter can flag a chain whose head is FINDING/PROGRESS and whose updated: is older than N days as SUSPECT-DORMANT… routed to DOCS-SORT with the v2 lint, not decreed here"). Never mentioned again in SOW-05 or SOW-06, and no `SUSPECT-DORMANT` string exists in the current `sow-lint` core (`grep -rn "SUSPECT-DORMANT" /Users/rodbot/code/zeroemployeeorg/sow-lint/src/` → no hits at filing time) — proposed and, as far as this chain or the tool shows, never landed.
- **D-6: SOW-05's own proposed mechanism, "a broadcast directive carries a roster."** Raised SOW-05:108-109 as a candidate for future FRESHEN-style directives ("a stream's disposition line is what closes its row"). Not mentioned again in SOW-06 (topically unrelated) and no roster mechanism is visible in this chain or `ruling/RULING-058-merge-session-opens.md`'s own text beyond the original A3 amendment. Unconfirmed whether it landed anywhere else; absent from this chain past the rev that proposed it.

## 3c — Claims asserted without a check

- **SOW-04:57, "H2/H3 routed to Master's queue (both since cured)."** No commit, no citation, no grep given in that sentence or its ledger (SOW-04's ledger has two claims, neither names a commit curing H2/H3 — both ledger `commit:` fields read `self`, referring to SOW-04's own filing, not to whatever cured H2/H3). **Independently verified by this recon** (not by the chain): commit `f432102`, 2026-07-14 — "land engine vision v0.1 and v0.2 curing H2 chain root and add superseded-by headers to three stale rev-39 variants per ruling 002 H3 rev4 editorial adoption stays active" — landed `projects/ducktyper/sow/master/DuckTyper-Engine-Doctrine-v0.2.md` (H2) and added `SUPERSEDED-BY` headers to three of the four Rev-39 variants (H3; confirmed live: `SOW-Rev-39-Master-Document.md:1` reads `> **SUPERSEDED-BY:** SOW-Rev-39-Master-Document-Rev4-editorial-adoption.md · marked 2026-07-14 per RULING-002 H3`). The claim happens to be TRUE, but the chain shipped it without the check the format requires — a reader trusting SOW-04's prose alone had no way to verify it without doing this recon's own search.
- **SOW-04:47, "worldprops' held integration merge is LANDED-BUT-HELD at platform seam cc37df4c" carried forward from SOW-01:95 without re-verification.** SOW-01:95 itself flags this: "STATUS AS-WRITTEN in Rev U — verify against the live platform repo before building on it (this recon did not)." SOW-02:49 repeats the caveat ("needs a live-repo verification (is cc37df4c still unpushed? is 19-red current?)"). SOW-05:62-65 cites the same SHA a third time, again without running the verification either SOW asked for — three revs across nine days cite `cc37df4c` as a live fact and none of them checks it. Correctly routed as "not this stream's to run" each time, but the claim itself is never checked inside this chain.

## 3d — Open questions answered in prose

- **X2 (SOW-01:62): "whether 'render loop' means pre-freeze staging iteration… or post-freeze re-render churn… is ambiguous IN THE PARAPHRASE; quoted as ambiguous, not resolved."** Answered — legitimately, by ruling, not by bare prose — at SOW-03:39: "RULED: COMPATIBLE READING ADOPTED, BINDING… the render loop sits at L4 pre-freeze; frames are instruments, frozen IR is ground… My SOW-01 ambiguity … resolved to the compatible reading, now bound." This one is NOT a violation (cites `RULING-002` and `D2:33`/`D2:58` directly) — recorded here only because it is the chain's one clean example of the correct pattern, for contrast with the next item.
- **SOW-05's F3, self-corrected in the same filing.** The rev's own body states its draft read "three answers to what is canonical, inferring conflict" from a directory listing, then: "The self-lint run before this filing falsified it: sow-lint v0.4 reports canonical Rev 16 and grades all seven governance docs CURRENT at Rev 16… The real, narrower finding is a SNAPSHOT GAP" (SOW-05:80-89). This is the chain checking its own prose-derived answer against a live gate before filing — the opposite failure mode from an unchecked prose answer, and the only self-correction in the chain (`lifecycle: RECON`/`SELF-CORRECTION`-shaped even though the frontmatter still reads `lifecycle: CLOSEOUT-RECORD`).

## 3e — Blocked / held / deferred items, and whether a ruling landed

- **Finding 0 (Directive 2/2a absent from the corpus)** — SOW-01:35-37, blocking every X-row adjudication. Deferred to Master landing the directive bytes (SOW-02:41). **Ruling landed:** `ruling/LANDING-NOTE-Directives-2-2a-provisional-2026-07-14.md`, verification addendum lifts the provisional mark same day; SOW-03:33 confirms "Finding 0 is CURED." Clean resolution, cited correctly.
- **X1-X5, A4 (the five divergences + the naming collision)** — HELD at SOW-02 pending finding 0 (SOW-02:22, `status: HELD`). **Ruling landed:** `ruling/RULING-002-directive-2-adjudication.md`, 2026-07-14, recorded RULED at SOW-03. Two of the five rulings (A4, X3) were then **amended the next day** (`abfa4f7`, 2026-07-15) and the chain never recorded the amendment — see D-4 above; this is the sharpest finding in this pass, because it means "whether a ruling landed" is not a yes/no here: a ruling landed, was recorded, and then quietly drifted out from under the record that cited it.
- **H2 (Engine-Doctrine v0.2 missing), H3 (no SUPERSEDED-BY headers)** — flagged SOW-01:107-108, routed "to a hygiene pass" (SOW-02:50), "assigned to Master's queue — not this stream's" (SOW-03:54). **Landed:** commit `f432102`, 2026-07-14 (see 3c) — same day as RULING-002, cited in its own commit message as "per ruling 002 H3." Resolved, but the chain's SOW-04 claim of resolution (3c above) is unchecked even though the ground truth is confirmable and positive.
- **S1 (worldprops merge held at `cc37df4c`, 19-vs-7 red baseline dispute)** — flagged SOW-01:95, banked as "an independent open blocker… NOT this stream's to run" (SOW-02:49), re-cited SOW-05:62-65 as still-live and still not this chain's to resolve. **No ruling on S1 is cited anywhere in this chain**, and this recon did not search the worldprops chain or `ruling/` for one (out of scope — S1 belongs to worldprops, per this chain's own repeated disposition). Status as far as doctrine-recon's own bytes show: open, unresolved, correctly not self-adjudicated.
- **The `project:` backfill for `sow/doctrine-recon/`** — flagged SOW-02:56, carried SOW-03:56, SOW-04's sole carry-forward (SOW-04:65-68: "the ONE carry-forward, re-routed so it does not die with the stream… belongs to DOCS-SORT's migration work"). **Resolved without a ruling**, by the migration itself: SOW-05:97-98, "This rev carries `project: ducktyper` itself — no longer a guess, read off the migrated path." Confirmed live: every rev from SOW-01 onward now carries `project: ducktyper` in frontmatter (the field exists in all 6 numbered SOWs read this pass). This is the one clean, fully-closed carry-forward in the chain.
- **RULING-058 AMENDMENT A3 (the FRESHEN directive)** — reached this already-closed chain 2026-07-23 (SOW-05). Disposed inline, no further ruling requested: `work_repo: same-as-sow_repo` on every rev (verified: greps true across revs a-e) means steps 2/3 of the directive (branch-current, re-prove-gate) have no referent, correctly stated as such rather than skipped silently (SOW-05:53-59).

## Findings not otherwise categorized (corpus hygiene, carried from SOW-01/05, still unresolved as far as this chain shows)

- SOW-01's H2/H3 are cured (see above); SOW-05's F1 (stale `sow_worktree`/`work_worktree` values in revs a-c naming a since-deleted `sovereignagents-sows` directory) is a permanent feature of those filed revs by design (append-don't-revert) — not a defect to fix, flagged again here only so a future reader does not re-discover it as new.
- SOW-05's F2 (the doctrine-recon postmortem living in `_legacy/postmortem/`, the frozen tier, instead of `learnings/`) is not re-checked this pass — out of this recon's scope (no `_legacy/` read per the fact-finder method unless the chain points there for a cited claim under examination; SOW-05 already routed F2 to DOCS-SORT/the diary owner).

## Resume pointer

None owed by this recon. `doctrine-recon` was already board-visible (RESTING, FINDING) before this filing and remains so — no stub filed, per RULING-241's variant for already-visible streams. The two live threads this pass surfaces for Master: (1) D-4 — RULING-002's two 2026-07-15 amendments (A4, X3) are unreflected anywhere in this chain and should be checked against any downstream charter that cited SOW-03's pre-amendment language; (2) D-1 — the Louie chat-only design residue (converge-or-surrender, episodic-memory-as-loss-signal, two-return-paths) has neither a SOW home nor a recorded "dropped knowingly," and no Louie charter exists yet to receive it.
