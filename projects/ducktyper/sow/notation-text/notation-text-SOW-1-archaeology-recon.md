---
sow: notation-text
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: SOW-phase-fx-fixture-coverage-Rev-A.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb3
last_head_work_repo: 87703cb3
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Supersedes Rev 3' projects/ducktyper/sow/notation-text/phase-fx-905-906-notation-text-SOW-Rev4.md → hit at line 3; ls projects/ducktyper/sow/notation-text/*Rev3* → no such file, confirming the referenced Rev 3 is absent from this corpus"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — notation-text (`phase-fx-905-906-notation-text` · FX-905/906 Notation + Text-Layout Episode Mount & Fixture Coverage)

RULING-241 chain-archaeology program. This stream was DARK on `zeo --board` (pre-schema, confirmed
`zeo --inbox notation-text` → "COVERAGE: 5 documents · 0 readable · 5 INVISIBLE (pre-schema)"). 5 files
on disk, read to EOF this session — count matches disk: `phase-fx-905-906-notation-text-SOW.md`,
`phase-fx-905-906-notation-text-SOW-Rev2.md`, `phase-fx-905-906-notation-text-SOW-Rev4.md`,
`phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md`, `SOW-phase-fx-fixture-coverage-Rev-A.md`. No
`learnings/notation-text/` dir exists (checked via `find`).

## Birth order (content-established, git birth-commit order LIES)

`git log --diff-filter=A` for all 5 files resolves to the **same** commit,
`9ea53bc 2026-08-02` (a project-restructure bulk move), and `git log --follow` for all 5 resolves to
the **same** earlier commit, `2995b5d 2026-06-16 "adding all the sows that were before there"` — a bulk
historical import. Git gives zero ordering signal; content is the only reliable order, via explicit
self-declared `Supersedes` lines:

1. `phase-fx-905-906-notation-text-SOW.md` — unlabeled "Rev 1" (confirmed by Rev2's own reference
   below); Phase-0-recon-only, no build.
2. `phase-fx-905-906-notation-text-SOW-Rev2.md:3` — "**Supersedes Rev 1.**"
3. **[MISSING] "Rev 3"** — `phase-fx-905-906-notation-text-SOW-Rev4.md:3` states "Supersedes Rev 3" and
   `:5` has a section header "Changed since Rev 3 — verified against the source files," but
   `ls projects/ducktyper/sow/notation-text/*Rev3*` finds **no such file** anywhere in this dir or
   corpus (`find . -iname '*notation-text*Rev3*'` — empty). Rev 3 is either lost, never filed as its
   own artifact, or lived only in chat/paste and was never committed — this fact-finder can only
   report the gap, not its cause. Recorded per RULING-241 §3b framing (a referenced-but-absent
   predecessor).
4. `phase-fx-905-906-notation-text-SOW-Rev4.md`.
5. `phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md:3` — "Supersedes Rev 1–4 and both Gemma drafts."
6. `SOW-phase-fx-fixture-coverage-Rev-A.md:4-7` — "Supersedes every prior FX-905/906 draft (Rev 1,
   Rev 2, Rev 4, Rev 5)... that work shipped and the workstream has since expanded..." — note this
   file's own supersede line also skips "Rev 3," consistent with 3 above.

**"Gemma's draft(s)"** are referenced repeatedly (Rev2:9, Rev2:23, Rev2:33, Rev4:20, Rev5:3, Rev5:21-22)
as an external competing document this chain corrects against, but no Gemma-authored file exists in
this dir — it is cross-referenced, not part of this corpus, the same traceability shape fx-6's recon
found for `speechbubble/reply-to-RevB-four-amendments.md`.

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD (`phase-fx-905-906-notation-text-SOW.md:6`): "Ship the two fixtures that finally
guard the features that shipped without a regression net — **T4 KaTeX/notation + `\term{}` +
term-binding** and the **T2 animated-text primitives** — as living documentation + byte-deterministic
baselines, per the §V.7 convention proven by fixtures 900–904." That same file (`:8`) explicitly warns:
"Do not author a single field shape before R1/R5/R6 come back" — the DoD was gated on whether a fixture
could be a plain `.md` or needed new engine wiring.

Last rev's claim (`SOW-phase-fx-fixture-coverage-Rev-A.md:3`): "🟢 LIVE — reflects what is shipped +
rendered as of 2026-06-09." The corpus-state table (`:47-63`) marks **905 `fixture-notation-text-coverage`
✅** and **906 `fixture-text-effects-coverage` ✅**, and the closer (`:202-205`) states: "The
notation/text-layout mount that the old 905/906 SOWs planned is shipped; the workstream now spans
900–912... the standing rule that earned its keep twice this arc: recon before building, and 'renders
correctly' — not 'compiles' — is the bar." The DoD, as last stated, is claimed met and the scope has
grown into a wider fixture-coverage program (900–912) that this original chain seeded.

## 3b — Ideas / directions / proposals raised then dropped

**i. The "it's just an `.md`, no wiring needed" hypothesis — raised Rev 1, falsified by Rev 2, never
recurs.** `phase-fx-905-906-notation-text-SOW.md:20`: "If true, **905 needs no schema change and no
tarball — just an `.md`**." Grepped every later rev for that phrase-family
(`needs no schema change|pure \`.md\`|just an .md`): only Rev2 itself references it, and only to
overturn it — `phase-fx-905-906-notation-text-SOW-Rev2.md:32`: "Agree (Gemma + Rev 2, against Rev 1's
'probably just an .md')... schema + IR + dispatcher must land first," and Rev2's own closer (`:155`):
"the recon overturned 'it's just an .md' — there is a mount program first." Absent from Rev4, Rev5,
and Rev-A entirely (grepped, no hits). This is a **falsification**, not a silent drop — Rev 2 names why
in the same rev it disappears (`Rev2:12-25`, the recon-findings table).

**ii. Gemma's extended text-layout props — raised Rev 5, tagged unverified, never resurface.**
`phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md:172-176`: "Gemma's proposed extended props
(weight/textCase/density/numberStyle/labelAlign/prompt/showSuccess/decimals/badgeStyle/side/
content-nesting) are PLAUSIBLE BUT UNVERIFIED. Confirm each against the primitive Props interface..."
Grepped `SOW-phase-fx-fixture-coverage-Rev-A.md` for every one of those tokens
(`weight|textCase|density|numberStyle|labelAlign|showSuccess|decimals|badgeStyle`): **zero hits**. The
final vocabulary (`Rev-A:142-143`) lists only the 10 kind names (tagline, keyValueGrid, bulletReveal,
numberedList, quotePull, codeSnippet, locationCard, valueCounter, badgeRow, sidebar) with no per-prop
detail — whether those extended props were confirmed, renamed, or simply dropped is not recorded
anywhere in this chain.

**iii. Gemma's wrong T2 primitive inventory — raised and rejected same-rev, does not recur.**
`phase-fx-905-906-notation-text-SOW-Rev2.md:23`: "Gemma's draft invented `SectionHeading` and dropped
`ValueCounter`, `CodeSnippet`, `LocationCard`, `NumberedList` — do not use that list." The corrected
10-name canonical set (`Rev2:23`) is exactly what ships in `Rev-A:142-143`. Not a chain-idea dropped —
an external error corrected on sight — recorded because RULING-241 flags anything "raised in some rev
and absent from later revs," and this technically qualifies even though the rejection is deliberate
and same-rev.

**iv. T14 IR-consolidation coordination — raised twice, silently absent from the closeout.**
`phase-fx-905-906-notation-text-SOW-Rev2.md:61`: "If G-IX forces a bump, this becomes an IR-schema
change that **T14** (the consolidator) and MS-08 must be told about before it lands." Repeated
`Rev2:149` ("escalate to MS/RT/E6/**T14**") and `phase-fx-905-906-notation-text-SOW-Rev5-FINAL.md:229`:
"**T14 coordination:** T14 consolidates the IR and 'formalizes the furniture-track dispatcher
schema'... note them for the T14 freeze." Grepped `SOW-phase-fx-fixture-coverage-Rev-A.md` for `T14`:
**zero hits**. No IR bump occurred (see 3d), so the coordination trigger never fired on this chain's own
logic — but the chain also never records whether T14 was told about the additive fields anyway, as
Rev5:229 says should happen regardless of a bump ("note them for the T14 freeze").

**v. RT's "notation fold fixture" (§V.5) — promised as a 905 deliverable, ends as an open backlog
item, not a closed handoff.** `phase-fx-905-906-notation-text-SOW.md:171`, `Rev2:98`, and
`Rev5-FINAL:216` all state, near-verbatim, that 905 "hands RT (§V.5) its notation fold fixture."
`SOW-phase-fx-fixture-coverage-Rev-A.md:196` still lists it as backlog: "Opportunistic StageEvent
coverage fixture... doubles as **RT-00 fold input**," and `Rev-A:200` lists "RT-00 recon" under
"Out-of-lane/blocked." The fixture itself shipped (905 ✅), but this chain never records RT actually
consuming it — the "hands RT" claim is a stated intent across three revs, not a verified handoff.

## 3c — Claims asserted without a check

**The entire `SOW-phase-fx-fixture-coverage-Rev-A.md` shipped-state table is unchecked by this chain's
own bytes.** Grepped the whole file for any commit SHA (`\b[0-9a-f]{7,40}\b`): **zero hits**. The
corpus-state table (`:47-63`, fourteen rows, all ✅) and the "Shipped tarballs" list (`:70-84`, six
seam-building + two drop-only tarballs, described as "applied + committed") name no commit, no PR, no
`make verify-full` invocation, and no render-eyeball note anywhere in this document. Per CLAUDE.md §6a
and the SOW schema's keystone rule, a SHIPPED-shaped claim needs a `commit:` + a `check:` that proves
behavior, not presence — this document (pre-schema, no `ledger:`) asserts fourteen shipped surfaces
with none.

**`SCHEMA_VERSION` moved from 7 to 8 with no explanation in this chain of what bumped it.**
`phase-fx-905-906-notation-text-SOW-Rev2.md:16` and `Rev5-FINAL:5`: "`SCHEMA_VERSION` = **7** —
frozen (§IX)." `SOW-phase-fx-fixture-coverage-Rev-A.md:9-10`: "`SCHEMA_VERSION` = **8** (frozen;
additive optional `CompiledMoment` fields do NOT bump it — proven repeatedly across this workstream)."
Every mount in this chain (furniture, notation, text-layout) is asserted additive/non-bumping — so by
the chain's own logic none of *this* work should have moved the number, yet it moved. Rev-A never
identifies which change (of the six shipped tarballs, including the diagram/container/sidebar mounts
outside this chain's original scope) caused the 7→8 bump, or whether it was coordinated with
MS/RT/E6/T14 per the G-IX gate every prior rev insisted on (`Rev2:149`, `Rev5-FINAL:228`).

**The `‹PENDING›` recon items in Rev 5 are never shown resolved.** `Rev5-FINAL:230` flags
`TheoremBox`/`DefinitionBox`/`ProofStep` as "the highest-uncertainty `‹PENDING›`... confirm carefully
in P1 or scope them to a follow-up if the props are richer than expected." `Rev-A:140-141` lists all
three as shipped notation kinds with no caveat and no citation of the P1 recon output that would have
confirmed their real prop shapes — the confirmation step (§2 of Rev5-FINAL) is never itself recorded
as having run inside this corpus.

## 3d — Open questions answered in prose

- **G-IX ("does the mount bump `SCHEMA_VERSION`?")** — opened `Rev2:37-45` ("Two mount shapes... (B)
  recommended... Hard gate G-IX"), progressively confirmed: `Rev4:13` "**CONFIRMED + correct reason**
  — `codeBlockVisual` is a StageEvent (bumped 5→6); `furniture` is a `CompiledMoment` field (no
  bump)," locked at `Rev5-FINAL:32` "No `SCHEMA_VERSION` bump: add `notation`/`textLayout`/`furniture`
  as optional additive `CompiledMoment` fields." (See 3c above — the version moved anyway, later,
  unexplained.)
- **D1 (notation block shape: discriminated-union vs shorts-style multi-field)** — opened
  `Rev4:83-84` ("Recommend the discriminated union for clean per-beat diffs"), locked
  `Rev5-FINAL:29`: "D1 — notation block shape: **discriminated-union-per-element**."
- **D2 (Thing-3 ASR→term mapping: implicit word==termId vs explicit `termBindings`)** — opened
  `Rev4:85` ("Recommend (b)"), locked `Rev5-FINAL:30`: "D2 — Thing 3 term binding: explicit
  `termBindings: [{ anchor, termId, state }]`."
- **`NotationDispatcher` layer placement (camera-transform vs stable overlay)** — Rev2 placed it
  ambiguously; `Rev4:10` states "Gemma reversed it" and settles it from bytes: "**STABLE OVERLAY**
  (Gemma reversed; bytes + §V.3 resolve it)," locked again at `Rev5-FINAL:31`.
- **Furniture's authoring gate being "DOA"** — `Rev4:16-17` discovers mid-chain (not asked as a
  question, answered as a new finding) that `EpisodeComposition.tsx` reads `activeMoment.furniture`
  but `content-collections.ts`'s `.strict()` schema has no `furniture` key, so fixture 901 "cannot
  currently build." Answered by `Rev5-FINAL:73-85` (§3a), a dedicated `phase-fx-furniture-authoring-*`
  tarball shipped first; `Rev-A:51` marks 901 ✅.

## 3e — Blocked / held / deferred to a ruling

`zeo --inbox notation-text` returns 0 open, 0 answered-by-ruling, 0 resolved, 0 by-supersession — no
ruling ever engaged this stream by name.

- **G-IX's own escalation clause never fired.** `Rev2:149`: "If bump → escalate to MS/RT/E6/T14 before
  any build." `Rev5-FINAL:228` repeats it: "if the IR convention bumps `SCHEMA_VERSION` on *any*
  `CompiledMoment` field... STOP and coordinate with MS/RT/E6/T14 before flipping." Per the chain's own
  telling the answer was always "no bump" (3d above), so this clause is stated three times and never
  triggered — consistent with the zero-ruling-traffic inbox result.
- **`SOW-phase-fx-fixture-coverage-Rev-A.md:177-185` (§7.1) — "not started," decision left open.** The
  `getSceneComponent` reveal components (Shelves, Pipeline, Graph, Inventory, ZoomStack, SplitReveal)
  are found live in `@sa/render-remotion/src/scenes` but "unwired into comic-episodes," with three
  named options ("(a) they render in `@sa/comic-slides`... (b) wire them into comic-episodes...
  (c) deprecate") and the line "Decision still open." This is inside this chain's final document but
  is explicitly deferred to the operator, unresolved as of the chain's last word — not phrased as a
  ruling-request, and `zeo --inbox` confirms no ruling traffic picked it up.
