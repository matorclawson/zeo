---
sow: voice-cast
project: ducktyper
rev: a
n: 6
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "5"
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: cb910fb
last_head_work_repo: cb910fb
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'held_on' projects/ducktyper/sow/voice-cast/VOICE-CAST-SOW-05-freshen-and-vault-record.md -> hit at line 22 ('still unanswered'); grep -n 'ASR round-trip\\|duration-ordering\\|real-episode compile gate' projects/ducktyper/sow/voice-cast/VOICE-CAST-SOW-0*.md -> zero hits (dropped from Charter forward)"
    gate: "none - recon filing, no code-landing gate applies"
---
# RECON - voice-cast stream chain archaeology (RULING-241)

**Scope note (variant):** this stream is already board-visible (`zeo --locate voice-cast` shows
`latest VOICE-CAST-SOW-05-freshen-and-vault-record.md, n:5 rev:a status:HELD`; `YOUR NEXT n: 6
supersedes: 5`). `HELD` is a RESTING status (CLAUDE.md Rev 16 s5) - this stream is not dark and
not being reopened. This is a RECON-ONLY filing per the operating Master's variant instruction:
no stub is filed, and this recon does not alter voice-cast's `HELD` status or `held_on` field.

## 0. Corpus and true birth order

7 files, ALL read to EOF. The 2026-08-02 restructure commit `9ea53bc` LIES about order (it is
the `--diff-filter=A` hit for all 7 files identically - a mass container-move, not authorship);
true birth was recovered with `git log --follow --diff-filter=A` per file, disambiguated by
commit timestamp where two files share a date:

1. `VOICE-CAST-ACTIVATION-PACKET-2026-07-19.md` - born `cb0e170` (2026-07-15T20:51:37+01:00),
   "ruling 011 sparring voice casting round..." (the filename date, 2026-07-19, is when the
   packet's CONTENT was authored by Master and handed to the stream; the file's own birth commit
   in this repo is earlier - the packet quotes RULING-011 verbatim, landed 2026-07-15).
2. `Charter-VOICE-CAST-execute-ruling-011.md` - born `8ab5eba` (2026-07-15T23:09:00+01:00),
   "charter voice cast execute ruling 011 coda reachable palette filled..." - 2h18m after the
   packet, same evening.
3. `VOICE-CAST-SOW-01-recon-and-forks.md` - born `8bbf408` (2026-07-20), "voice-cast SOW-01 rev
   b recon and forks..." (filed in-place across revs b-d per RULING-037 s5's later-owned
   ambiguity; disk carries only the final rev-d bytes).
4. `VOICE-CAST-SOW-02-casting-rewire.md` - born `4ffcc04` (2026-07-21T18:39:15+01:00).
5. `VOICE-CAST-SOW-03-handover.md` - born `4b36ef3` (2026-07-21T19:27:44+01:00), 48m after SOW-02
   the same day.
6. `VOICE-CAST-SOW-04-audition-baseline-fork.md` - born `9c609de` (2026-07-22), landed by the
   operator "rescued from the untracked pile" per the commit message.
7. `VOICE-CAST-SOW-05-freshen-and-vault-record.md` - born `c7a0cda` (2026-07-23T17:53:53+01:00).

`zeo --inbox voice-cast`: "9 documents - 5 readable - 4 INVISIBLE (pre-schema...)"; 0 truly open,
1 answered-by-ruling (`SOW-1 <- RULING-036`), 0 resolved, 0 by-supersession. The document count
(9) does not match this dir's file count (7); not resolved here - flagged as a tool-coverage
observation, not a chain fact. `learnings/voice-cast/`: 2 entries, both `kind: gotcha`
(2026-07-21, 2026-07-23) - read in full, neither is `doctrine-candidate`, see the diary note at
the end of this recon for what this session adds.

## 3a. DoD as first stated vs. what the last rev claims

**Charter (`Charter-VOICE-CAST-execute-ruling-011.md:17-50`), first-stated DoD, 9 numbered
items:** (1) Coda reachable (line 18-19); (2) palette filled, all six registers (line 20-22);
(3) recast walnut->egbert, orion->pilaster, astra unchanged, **Rod's Rime config deleted with a
dated note** (line 23-26); (4) R3 disposition stated and chosen (line 27-28); (5) dead-config
sweep of `promptMood` across 5 named surfaces + the stale comment fix (line 29-34); (6)
`002-loops-forever` compiles (line 35-37); (7) the audition kit, filed reference lines only, no
invented canon (line 38-43); (8) **duration-ordering invariant, a red gate** (line 44-47); (9)
**real-episode compile gate, every named real episode, in the STANDING gate run** (line 48-50).

**Last rev (`VOICE-CAST-SOW-05...md`), what it claims about the DoD now:** status `HELD`,
section F (line 233-245) states plainly: engine `feat/voice-cast` is durable at `c77b4c38`, the
three increment-1 commits (Coda-enum-widen, adapter-branch, palette-fill/recast) are "intact and
durable - still correct-as-written and still HOLLOW until SOW-02's rewire lands" (line 237),
media is out of the repo (partial item 7), and "FENCED (not built while open): resolving
referencesDir to its new location - increment 0's code change. SOW-02 increments 1-6 sit
downstream of it" (line 241-243). Read plainly: of the Charter's 9 DoD items, **zero are
complete** as of the chain's tail - (1) Coda is structurally unreachable per SOW-01's own finding
(`TTSRequest` carries no `modelId`, never fixed since); (2)/(3) the palette/recast commit is
filed but produces no audio change (SOW-01 rev-d finding, restated as still-hollow in SOW-05);
(4) R3 disposition is only a PLANNED increment (SOW-02 inc4, `state: PLANNED`, never shipped);
(6) 002 compiling is PLANNED as SOW-02 inc5, never shipped; (7) the audition kit has only the
vault-relocation half done, no manifest, no operator sitting; (5), (8), (9) do not appear in any
later rev at all - see 3b.

**The DoD itself changed shape mid-chain, and that is where 3b's drops happened.** SOW-02
section C (line 74-79) replaces the Charter's 9-item list wholesale with "RULING-037 §2's
verification bar" - a 5-part behavioral test (resolution assertion, audition re-run, 002 rc=0,
byte-identical HUD/narrator, verify-full x2). RULING-037 itself (`ducktyper/RULING-037...md:55-
63`) states this bar as the gate for "the rewire," not as a superseding replacement of the
Charter's full DoD - it never mentions items 5/8/9 at all, so their disappearance from the
enumerated bar is silent, not a ruled drop.

## 3b. Dropped ideas (raised in one rev, absent from every later rev)

Grepped every distinctive phrase from the Charter/packet against all 5 numbered SOWs; commands
re-run at self-check below.

- **The ASR round-trip probe (R5)** (`VOICE-CAST-ACTIVATION-PACKET-2026-07-19.md:86-90,139`):
  "every vendor-boundary adapter runs its contract probe on adoption AND on vendor model-version
  change." Present in the packet (RULING-011 R5, restated at packet item 7 as one of the "gates,
  chartered separately"). The Charter's own DoD (`Charter...md:17-50`) never lists it as an item
  at all - dropped between the packet (2026-07-15) and the Charter (2026-07-15, same evening,
  2h18m later) with no note. `grep -n "ASR round-trip\|round-trip probe" VOICE-CAST-SOW-0*.md` ->
  zero hits across all 5 SOWs.
- **The duration-ordering invariant (R4's probe)** (`Charter...md:44-47`), Charter DoD item 8: "a
  red gate, not vigilance... mechanically impossible to get subtly wrong." `grep -n
  "duration-ordering\|durationOrdering" VOICE-CAST-SOW-0*.md` -> zero hits. Present in the
  Charter, absent from SOW-01 through SOW-05; no rev states it was superseded, descoped, or
  routed elsewhere.
- **The real-episode standing compile gate (R7)** (`Charter...md:48-50`), Charter DoD item 9:
  "every named REAL (non-fixture) episode compiles in the standing gate run... 002 would have
  screamed in May instead of whispering in July." Distinct from the one-off "002 compiles" fix
  (Charter item 6, carried forward as SOW-02 increment 5 / RULING-037 s3's E305 lane grant).
  `grep -n "real-episode compile gate\|standing gate run" VOICE-CAST-SOW-0*.md` -> zero hits. The
  standing-gate MECHANISM (as opposed to the single 002 fix) never appears again.
- **Rod's Rime config deletion, with a dated note** (`Charter...md:25-26`: "Rod is HUMAN: DELETE
  his Rime config (`characters/rod/voice.yaml`...) with a dated note saying why, so the next
  Claude does not read it as configuration"). `grep -n "rod.*[Rr]ime config\|characters/rod/
  voice" VOICE-CAST-SOW-0*.md` -> zero hits. Never mentioned again; SOW-02's build plan (which
  otherwise itemizes every other Charter deliverable as an increment) has no increment for it.
- **The `promptMood` dead-config sweep** (`Charter...md:29-34`, citing 5 exact file:line
  surfaces + the stale `synth-or-cache.ts:14` comment). `grep -n "promptMood" VOICE-CAST-SOW-0*.
  md` -> **zero hits in every SOW, including SOW-01** - this item was dropped before the first
  working SOW was even filed, not lost mid-chain.
- **The `referenceLines`-missing escalation duty** (`Charter...md:39,68`: "if a character lacks
  them, escalate, do not author canon"). `grep -n "referenceLines" VOICE-CAST-SOW-0*.md` -> zero
  hits. SOW-05's own open item (`VOICE-CAST-SOW-05...md:248`, the unverified `pilaster` catalog
  id) is a different, narrower checkpoint (voiceId-catalog verification, not the
  referenceLines-completeness check the Charter named).

## 3c. Claims asserted without a check

- **`VOICE-CAST-SOW-02-casting-rewire.md:22-25`**, `claim:
  ruling-037-option-B-is-the-charter-for-this-build`, `state: FINDING`, `check`: "RULING-037 §1
  ruled Option B... §2 sets the behavioral bar; §3 grants the E305 lane. This SOW carries the
  build; increments below ship against the §2 bar." This names no runnable command and is not in
  the `check: "none - <reason>"` form the schema requires for a non-runnable check - it is a
  narrative pointer to three ruling sections, not something a fresh Claude or a linter can run
  unattended.
- **All 7 `PLANNED` ledger claims in SOW-02** (`VOICE-CAST-SOW-02...md:26-53`, inc0 through inc6)
  carry `commit: pending` and a prose description of the future check, not a run. This is
  schema-correct for `PLANNED` (not `SHIPPED`), flagged only because SOW-03/04/05 each still
  describe SOW-02 as "the active build plan" / "the live build plan" without any increment ever
  moving off `PLANNED` in this chain's own files - i.e., a design memo the chain treats as live
  guidance for 3 further revs (SOW-03, SOW-04, SOW-05) without a single increment shipping.

## 3d. Open questions answered in prose

None found within the chain's own bytes. `grep -n "?" Charter-VOICE-CAST-execute-ruling-011.md
VOICE-CAST-SOW-0*.md` returns only rhetorical or self-contained instances (e.g. SOW-04's own
posed fork, "Where does the audition regression baseline live once audio leaves the repo?" at
`VOICE-CAST-SOW-04...md:84`, is explicitly answered OUTSIDE the chain, by RULING-071 - not in
later chain prose - see 3e). The activation packet's R2 sitting question ("nothing about voices
is settled until the sitting") is never answered in prose either; SOW-05 F states the sitting has
not yet happened (`VOICE-CAST-SOW-05...md:254-256`, "batched, not piecemeal... this stream will
NOT press for the sitting piecemeal").

## 3e. Blocked / held / deferred, and ruling status

- **SOW-04's ruling-request (baseline persistence, section C) is the chain's live fence, and a
  ruling DID land, but no chain rev acknowledges it.** SOW-04 (`...md:21`, `held_on`) requests a
  ruling on where the audition regression baseline lives. SOW-05 (`...md:22`, `held_on`) restates
  it "still unanswered" as of `c7a0cda` (2026-07-23T17:53:53+01:00). `RULING-071-audition-
  baseline-vault-and-manifest.md` rules it (Option B + a manifest rider) and its own frontmatter
  states `requested_by: ...VOICE-CAST-SOW-04...`. Its landing commit is `162960e`
  (2026-07-23T20:41:41+01:00) - **2h48m AFTER SOW-05 was filed.** RULING-071 section 5 (line
  62-63) explicitly instructs: "voice-cast's next rev cites RULING-071 with a resting status per
  Rev 16 s5." **No such rev exists in this dir** - SOW-05 (n:5) remains the chain's last filed
  word, and `zeo --locate voice-cast` confirms it is still the `latest` / `HELD`. The ruling that
  answers the open fence has landed; the chain has not yet recorded receiving it.
- **A companion note inside RULING-071 itself documents a prior failure on this exact question**
  (`RULING-071...md:70-71`, "GHOST-RECOVERY NOTE"): the ruling was originally drafted 2026-07-22
  as "RULING-056" and relayed to voice-cast "AS LANDED," but the landing block's output was never
  verified and it never actually landed - "voice-cast has been HELD on this answer for a day."
  This is Master's own finding, not this recon's inference; it corroborates SOW-05's `held_on`
  text ("still unanswered" as of the next day) and explains why SOW-05, filed a full day after
  the ghost draft, still shows the fork open.
- **`zeo --inbox voice-cast` does not surface either the open fence or its answer.** The tool's
  own output (quoted in section 0) shows "0 truly open" and lists only `SOW-1 <- RULING-036` under
  answered-by-ruling; SOW-04's `held_on` -> RULING-071 pairing appears in neither list. Recorded
  as a tool-coverage gap, not adjudicated here.
- **The `pilaster` voiceId is deferred to the operator's own catalog check, unresolved as of the
  tail.** `VOICE-CAST-SOW-05...md:247-252`: "the slate id 'pilaster' (mator's recast target) has
  not been verified against Rime's live catalog... credentials never pass to this stream... An
  absent id is a SUBSTITUTION at the R2 sitting, never a re-round." No later rev exists to show
  this resolved.
- **Two observations are recorded for Master but explicitly not fixed by this stream**
  (`VOICE-CAST-SOW-05...md:218-231`, section E, "circle of control"): `package-lock.json`
  modified by the merge/gate run, unstaged and untouched; the engine worktree's branch upstream
  is set to `origin/main` instead of `origin/feat/voice-cast` (the push-scope guard "happened to
  return the correct answer... but that was luck"). Both are named as open, neither ruled nor
  reversed in this chain.
- **The A2.5 brand-scoping fork (PROMOTE vs ADD-ALONGSIDE for Quackster's brand-keyed archetype)**
  (`VOICE-CAST-ACTIVATION-PACKET-2026-07-19.md:230-244`) is explicitly routed to Sparring and
  named as NOT gating voice-cast (Charter line 69 repeats this). Correctly out of this chain's
  scope; not tracked further here.

## Self-check: every citation re-grepped

- `Charter-VOICE-CAST-execute-ruling-011.md:17-50` (9-item DoD) -> read in full this session,
  confirmed present at these lines; items 8/9 confirmed at lines 44-47/48-50.
- `Charter-VOICE-CAST-execute-ruling-011.md:25-26` (Rod's Rime config) and `:29-34` (promptMood
  sweep) and `:39,68` (referenceLines escalation) -> all read in full, confirmed present.
- `VOICE-CAST-ACTIVATION-PACKET-2026-07-19.md:86-90,139` (R5 ASR round-trip probe) -> confirmed
  present at both locations.
- `grep -n "ASR round-trip\|round-trip probe" VOICE-CAST-SOW-0*.md` -> zero hits, re-run this
  session, confirmed absent.
- `grep -n "duration-ordering\|durationOrdering" VOICE-CAST-SOW-0*.md` -> zero hits, re-run,
  confirmed absent.
- `grep -n "real-episode compile gate\|standing gate run" VOICE-CAST-SOW-0*.md` -> zero hits,
  re-run, confirmed absent.
- `grep -n "rod.*[Rr]ime config\|characters/rod/voice" VOICE-CAST-SOW-0*.md` -> zero hits,
  re-run, confirmed absent.
- `grep -n "promptMood" VOICE-CAST-SOW-0*.md` -> zero hits, re-run, confirmed absent (including
  SOW-01).
- `grep -n "referenceLines" VOICE-CAST-SOW-0*.md` -> zero hits, re-run, confirmed absent.
- `VOICE-CAST-SOW-02-casting-rewire.md:22-25` (the narrative, non-runnable check) -> read in
  full, confirmed present verbatim.
- `VOICE-CAST-SOW-04-audition-baseline-fork.md:21` and `VOICE-CAST-SOW-05-freshen-and-vault-
  record.md:22` (`held_on` fields) -> both read in full, confirmed present.
- `projects/ducktyper/ruling/RULING-071-audition-baseline-vault-and-manifest.md:8` (`requested_by:
  ...VOICE-CAST-SOW-04...`), `:62-63` (Reception, "next rev cites RULING-071"), `:70-71`
  (GHOST-RECOVERY NOTE) -> all exist and resolve, confirmed present at these lines.
- Commit timestamps re-run this session: `c7a0cda` (SOW-05) = `2026-07-23T17:53:53+01:00` via
  `git log --format='%H %ad' --date=iso-strict -1 c7a0cda`; RULING-071's landing commit `162960e`
  = `2026-07-23T20:41:41+01:00` via `git log --follow --format='%h %ad %s' --date=iso-strict --
  projects/ducktyper/ruling/RULING-071-audition-baseline-vault-and-manifest.md`. Both re-runnable.
- `zeo --locate voice-cast` and `zeo --inbox voice-cast` outputs quoted above are live tool
  output from this session, re-runnable.
- `VOICE-CAST-SOW-05...md:247-252` (pilaster), `:218-231` (package-lock/upstream observations),
  `:254-256` (batched sitting) -> all read in full, confirmed present at these lines.

## Diary note

One `kind: doctrine-candidate` entry is filed to `learnings/voice-cast/2026-08-16-voice-cast.md`
alongside this recon: the Charter-DoD-shrinkage pattern found in 3a/3b (a 9-item chartered DoD
silently narrows to a 5-part ruling bar with 4 items - promptMood sweep, Rod's config deletion,
the duration-ordering gate, the real-episode standing gate - never individually dropped, ruled,
or superseded, just absent from the design memo that replaced the Charter's own list).

*— voice-cast chain-archaeology, 2026-08-16. Recorded, not judged; the stream stays HELD exactly
where its own last rev left it.*
