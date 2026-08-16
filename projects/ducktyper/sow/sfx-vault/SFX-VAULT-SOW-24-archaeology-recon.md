---
sow: sfx-vault
project: ducktyper
rev: 24
n: 24
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 23
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: df8832f
last_head_work_repo: 65e5f31e
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'THE THREE-WAY SFX SYNC (ledger 4) wants a ruling' projects/ducktyper/sow/sfx-vault/SFX-VAULT-SOW-22-act-2-applied-receipt.md -> hit at L42, confirming the fork this recon traces was raised as a ruling-request and never closed by a numbered RULING; only surfaced as an unchartered Sparring census cluster (projects/ducktyper/ruling/SPARRING-CENSUS-COMPLETION-SYNC-CLASS-2026-08-04.md:31-34)."
    gate: "none — recon citation re-grep, not a project verify gate"
---

# SFX-VAULT-SOW-24 — chain archaeology recon: RULING-241 pass over `sow/sfx-vault/` (24 files, already board-visible RESTING/CLOSEOUT)

## 0. Scope of this filing (tier-2, RECON-ONLY per RULING-241 spawn variant)

This stream is **not dark**. `zeo --locate sfx-vault` shows `n:23 rev:23 status:CLOSEOUT`
(`SFX-VAULT-SOW-23-landed-and-closed.md`, filed by the ducktyper/GOVERNANCE Master 2026-08-03,
last commit touching this dir `4cf947f` 2026-08-07). This filing does **no disposition work** and
changes no existing file's status — it is a RECON-ONLY read of all 24 files (Charter + SOW-01
through SOW-23) to EOF, extracting the sections RULING-241 §3 asks every stream to extract,
cited `file:line`. No stub is filed; SOW-23's `CLOSEOUT` stands unchanged.

## 1. Birth order (git-verified, not filename-assumed)

`git log --diff-filter=A --follow --format='%h %ad %s' --date=short` per file, sorted by first-add
date, matches the filename's numeric order exactly here — no reordering trap. 24 files, all read
to EOF this session; none truncated:

Charter (`5893bb6`, 2026-07-15) → SOW-01 (`dcb4b00`, 07-16) → SOW-02 (`06a0edf`, 07-16) → SOW-03
(`cf8f575`, 07-16) → SOW-04 (`302bb52`, 07-22) → SOW-05 (`0a45c84`, 07-22) → SOW-06 (`3d476ad`,
07-22) → SOW-07 (`9f058ab`, 07-23) → SOW-08 (`4ac39d9`, 07-23) → SOW-09 (`60d7a52`, 07-23) →
SOW-10 (`bdd906f`, 07-24) → SOW-11 (`088a84f`, 08-01) → SOW-12 (`f0bd6fb`, 08-01) → SOW-13
(`2275604`, 08-01, Master-filed reclaim directive, later renumbered from a colliding `n:11`) →
SOW-14 (`f6d8078`, 08-02) → SOW-15 (`501a8a9`, 08-02, Master answer) → SOW-16 (`8bb44e9`, 08-02) →
SOW-17 (`bcde4c1`, 08-03) → SOW-18 (`4a06a9e`, 08-03, Master self-correction, with a same-day
appended correction) → SOW-19 (`72d5cae`, 08-04) → SOW-20 (`90a49f2`, 08-04, Master answer) →
SOW-21 (`bf50d64`, 08-04, Master-filed recon) → SOW-22 (`d136927`, 08-06) → SOW-23 (`4cf947f`,
08-07, Master-filed closeout).

**Cross-check requested at spawn — the merge SHA is NOT orphaned.** `SFX-VAULT-SOW-23...md:22`
(`standdown_ground`) claims "the branch is on trunk at 9890d488." Verified from
`/Users/rodbot/code/zeroemployeeorg/ducktyper`:
`git merge-base --is-ancestor 9890d488 origin/main` → **rc=0, REACHABLE**; `git log -1 9890d488` →
`Merge remote-tracking branch 'origin/feat/sfx-vault-2'`; `git branch -r --contains 9890d488`
lists `origin/main`. Unlike sibling chains this session found rebase-orphaned, this ledger SHA is
live and true today.

## 2. 3a — DoD: first stated vs. last-rev claim

**First stated**, `Charter-SFX-VAULT-build-sa-sfx.md:14-24` — five numbered items: (1) vault layout
mirroring music, Kenney landed whole, **Sonniss INDEXED** (Filelist.xlsx + UCS codes → tags)
without bulk extraction, every entry carrying license+sourceUrl; (2) **`@sa/sfx` package** — manifest
loader + resolve-by-id, no runtime picker; (3) the generated-enum seam + drift gate; (4) one
end-to-end proof — a curated sound rendered and audible; (5) **two riders** — music manifest license
backfill, and a one-line link-media preflight message fix.

**What the last rev (SOW-23) claims**, `SFX-VAULT-SOW-23-landed-and-closed.md:50-53` (§A): "WHAT IS
ON TRUNK" lists the 590-entry sidecar, both red fixtures, episode 933, the enum generator/drift
gate, and act 2's vocabulary split — "Fifteen commits, eleven SOWs" — filed `status: CLOSEOUT`,
`standdown_cause: DOD-MET` (`:21`). **This closeout claim covers DoD-3 and DoD-4 only.** DoD-4
(the audible render proof) is genuinely discharged — `SFX-VAULT-SOW-16-dod4-...md:24-27` (ledger 1)
records the operator's verbatim verdict "perfect! it rendered, it was good" on episode 933, the
in-world proof that superseded the isolated-beats fixture 932. DoD-3 (generated enum + drift gate)
shipped incrementally across SOW-09/10/11/12 and is the mechanism SOW-23 cites as landed.

**DoD-1's index half, DoD-2, and DoD-5 are never mentioned again after SOW-12/SOW-10/SOW-01
respectively, and SOW-23's closeout §C ("WHAT REMAINS", `:69-75`) does not name any of them** — it
names only the `compile-002` snapshot, the three-way sfx sync, and the sidecar's consumer read-path.
The closeout's `DOD-MET` stand-down cause is stated against the render (DoD-4) and the enum seam
(DoD-3); it is silent on whether DoD-1/2/5 were met, dropped, or superseded. See §3 below — this is
the chain's largest unacknowledged gap.

## 3. 3b — dropped ideas (raised in some rev, absent from the next and every later rev)

**(i) Sonniss indexing — DoD-1's second clause.** Charter's own words, `Charter:15-16`: "Sonniss
INDEXED (Filelist.xlsx + UCS codes → tags) without bulk extraction." Present as live design in
SOW-01 through SOW-03 (the id-length recon, the filelist URL-column finding). Last substantive
appearance: `SFX-VAULT-SOW-12-catalogue-escalation.md:40` (ledger claim
`SONNISS-IS-ABSENT-FROM-THE-MANIFEST...`) and `:134` ("Sonniss is entirely absent from the
manifest — all 590 entries are Kenney CC0... the charter's DoD-1 required Sonniss indexed... The
empty tags field is that socket, unfilled"). `grep -c Sonniss` on every SOW from 14 through 23 →
**0 in every file** (verified this session, all ten files). No later rev declares Sonniss
out-of-scope, supersedes the clause, or routes it elsewhere — it simply stops being written about.
The vault manifest is still 590 Kenney-only entries at closeout (`SFX-VAULT-SOW-17...md:123`,
`SFX-VAULT-SOW-23...md:29`).

**(ii) The `@sa/sfx` package — DoD-2.** Designed in detail at `SFX-VAULT-SOW-01...md:173-176`
(§D.4: "a barrel over types.ts + manifest.ts... no picker.ts"). Confirmed still unbuilt at
`SFX-VAULT-SOW-10-handover-and-self-correction.md:152-155` (§E): "`@sa/sfx` does not exist yet...
The generator currently reads the manifest directly; that is the interim shape, and `@sa/sfx` is
where it belongs once the seam is green." `grep -c '@sa/sfx'` on SOW-11 through SOW-23 → **0 in
every file**. The "interim shape" from SOW-10 is what shipped to trunk at `9890d488` — the
generator reading the manifest directly, never wrapped in the designed package. No later rev notes
this as a deliberate simplification or asks a ruling about it.

**(iii) DoD-5's two riders.** `Charter:23-24`: music manifest license backfill from pack bytes,
and a one-line link-media preflight message fix. SOW-01 records the backfill's actual state
(`:58`, "rider-a-is-a-null-backfill-of-3-of-6-entries-not-a-rewrite") and explicitly disclaims the
message-fix rider as split from an adjacent scaffold gap that is "explicitly not mine" (`:225-227`
— "Only the message fix is mine"). Neither rider is mentioned again in any of SOW-02 through
SOW-23 (`grep -l 'rider'` on the whole chain → only the Charter and SOW-01). Whether the one-line
message fix was ever delivered is unrecorded.

**(iv) Contrast — a properly-recorded drop, for calibration.** The sidecar's fourth flag,
`single_shot_needs_sequence`, was built, measured at 88% false-positive spill, and explicitly
dropped with its reasoning kept in the generator's header — `SFX-VAULT-SOW-17...md:47-50`
(ledger 6: "A-FOURTH-FLAG-WAS-BUILT-MEASURED-AT-88-PERCENT-SPILL-AND-DROPPED... AN HONEST NUMBER
BEATS A CONFIDENT LABEL"). This is the pattern (i)–(iii) should have followed and did not: a
disposition stated at the point of abandonment, not silence.

## 4. 3c — claims asserted without a check

**(i) SOW-09's flagship overclaim, self-corrected one rev later.** `SFX-VAULT-SOW-09-increment...md:28-31`
(ledger 1) filed `state: SHIPPED` bound to 590 manifest entries all resolving to real files on
disk — presence. `SFX-VAULT-SOW-10...md:46-49` (ledger 1) names it directly: "SOW-09 claimed
SHIPPED on presence when the charter DoD demands a render... Increment one is NOT shipped: it is
INGESTED and INDEXED." The charter's own DoD-4 (`Charter:21-22`) had been on disk since 2026-07-15
and was not read at bytes until SOW-10.

**(ii) The sidecar's own v1 design repeated the identical class of error against itself.**
`SFX-VAULT-SOW-17...md:81-87` (§B): the v1 `audible_in_isolation` flag — built specifically to
catch an inaudible curated anchor — **passed `typewriter`** ("peak −0.8 dB, flag TRUE, and the
operator could not hear it. The sidecar built to catch that defect did not catch it."). A
presence-shaped check (peak level) stood in for a behavior claim (audible) and the artifact built
to prevent exactly this repeated it one layer up.

## 5. 3d — open questions answered in prose (not by formal ruling)

**(i) The renderer path question.** Posed at `SFX-VAULT-SOW-12-catalogue-escalation.md:108-116`
(§C): "If the renderer resolves sounds through [the old `SFX_LIBRARY`] registry rather than
through `ResolvedSfx.audioFile`... green everywhere, and inaudible. Unverified." No later rev
answers this with an explicit "Q resolved: A." It is instead subsumed into the successful-render
narrative at `SFX-VAULT-SOW-14-render-heard...md:71-74` (§A): "content-collections validates the
name → `04-resolve.ts:707` maps it through `SFX_FILES` fail-closed → the IR carries `audioFile` →
preflight confirms the bytes → `SfxDispatcher` plays it through `SafeAudio` → `staticFile`... Every
hop... is now proven." The open question from SOW-12 is answered by the fact of a working render,
never cited back to SOW-12 by number.

**(ii) The `card_shuffle` "does it cut" question.** `SFX-VAULT-SOW-14...md` ledger claim
`the-2000ms-dispatcher-cap-truncates...` (lines 36-39): the operator was asked whether a 2-second
truncation was audible and answered "I don't think it cuts, but I am not super sure" — an
unanswerable listening task by the stream's own admission ("I MIS-SPECIFIED THIS TEST"). Rather
than re-asking, the stream measured the source with `ffmpeg volumedetect` and declared in prose
"NOT A BLOCKER for this sound; a RECORDED CHARACTERISTIC of the library" — closing a perceptual
question with an instrument reading rather than a verdict, honestly labelled as a substitution but
never re-routed back to the operator for a real answer.

## 6. 3e — blocked/held/deferred items, and whether a ruling landed

Resolved by a numbered ruling (confirmed via `zeo --inbox sfx-vault` and direct reads):
- **Fork 1, the id-collision scheme** (`SOW-01/02/03`) → `RULING-019` → sharpened by `RULING-074`.
  Landed; cited as receipts at `SFX-VAULT-SOW-04...md:26` and `SFX-VAULT-SOW-09...md:36-39`.
- **The `seat:` schema field** (`SOW-06`) → `RULING-059`. Landed; receipted at
  `SFX-VAULT-SOW-07...md:23-26`.
- **The SOW-12 vocabulary fork** (open vs. closed curated-set) → `RULING-096`, explicit at
  `projects/ducktyper/ruling/RULING-096-the-sidecar-is-measured-not-authored.md:47-48`
  ("THIS CLOSES THE SOW-12 FORK... The answer is neither of [the proposed options]" — the sidecar
  is built instead). Landed.

Routed, not ruled, by design (checkpoint-1 territory, not checkpoint-3):
- **The story-fixture plot** (`SOW-14 §D`) → `SFX-VAULT-SOW-15...md` (Master's answer) declines to
  rule it and routes it to the operator as a content act (`:54-63`, "DECLINED, AND ROUTED. NOT MINE
  TO BLESS"). Episode 933 was subsequently built and rendered (`SOW-16`), implying operator
  approval, but no SOW in this chain records an explicit operator sign-off on the plot itself —
  the approval is inferred from the render proceeding, not filed.
- **The speech-bubble drift** (`SOW-16 §E.2`, confirmed persisting after the spoken-bubble merge at
  `SFX-VAULT-SOW-17...md:27-30`) → routed to Master for the spoken-bubble seat, correctly outside
  this stream's circle of control. No resolution appears anywhere in this chain (expected — it is
  foreign scope) and no ruling citing it was found in `projects/ducktyper/ruling/`.

**Still open at closeout, one of them the specific cross-check requested at spawn:**

- **The three-way sfx sync — NOT ruled.** First named as a ruling-owed item at
  `SFX-VAULT-SOW-21-the-seam-is-SfxTrack.md:43` (act 3: "Raise it, do not fix it inside act 2");
  raised formally at `SFX-VAULT-SOW-22-act-2-applied-receipt.md:35-38` (ledger 4) and again at
  `:42` (next_three_acts: "THE THREE-WAY SFX SYNC (ledger 4) wants a ruling... Not this stream's
  to design"); still listed as owed at closeout, `SFX-VAULT-SOW-23-landed-and-closed.md:23`
  (`next_three_acts`) and `:72-74` (§C, "WHAT REMAINS"). **`grep -rli "three.way.sfx.sync"
  projects/ducktyper/ruling/*.md ruling/*.md` → zero hits for a ruling that names or closes it.**
  The only landed artifact that touches it is
  `projects/ducktyper/ruling/SPARRING-CENSUS-COMPLETION-SYNC-CLASS-2026-08-04.md:31-34`, which
  classifies it as "Cluster A" of a twelve-cluster census of unchecked cross-file syncs fleet-wide
  and calls it "THE PAID ONE (SOW-21, red trunk, two sessions). Its check is already named and
  chartered" — but the document's own disposition (`:69-92`) states the enrollment mechanism is
  "offered not ruled," sequencing left to "the Master when priced," and `grep -rln
  "sync-contracts\|Cluster A\|palette-fourway" projects/ducktyper/ruling/*.md ruling/*.md` outside
  the census document and SOW-23's own citation of it returns **nothing** — no charter, no ruling
  number, has landed for it as of this recon (9 days after SOW-23, same as at spawn).
  `RULING-107-the-music-sidecar.md` cites the sfx three-way sync as precedent for the *music*
  sidecar ruling ("SFX-VAULT SOW-22 ledger 4 already named both as legs of one three-way sync") but
  does not rule the sfx-side fix itself.
  **Mechanical note:** this ask is invisible to `zeo --inbox sfx-vault` (which shows 0 open, 4
  answered-by-ruling) because it was never filed under a `status: RULING-REQUESTED` SOW — every SOW
  that names it (`SOW-21` Master-filed `DECISION-RECORD`, `SOW-22` `status: SHIPPED`, `SOW-23`
  `status: CLOSEOUT`) carries a RESTING status with the ask embedded in ledger prose or
  `next_three_acts`, not the frontmatter status field the inbox tool tracks.
- **The `compile-002` snapshot decision** — declined five times across the chain (first at
  `SOW-12`, A/A-proven pre-existing), "still owed a Master ruling" per
  `SFX-VAULT-SOW-23...md:22` (`next_three_acts[0]`). Not ruled.
- **The sidecar's consumer read-path / LLMaLS charter** — `RULING-096 §3d` explicitly withholds
  granting it ("that stream has no live seat"); still listed as owed at
  `SFX-VAULT-SOW-23...md:23,75`. Not ruled.

## 7. Self-check

Every citation above was re-grepped against the files on disk this session before filing (see the
ledger's `check:` line for one representative example; all others were verified the same way in
the read/grep transcript this recon was built from). Status of the chain's most recent existing
rev (`SFX-VAULT-SOW-23-landed-and-closed.md`, `status: CLOSEOUT`) is **unchanged** by this filing.
