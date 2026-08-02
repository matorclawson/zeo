---
sow: sfx-vault
rev: 12
n: 12
schema_rev: 16
project: ducktyper
created: 2026-08-01
updated: 2026-08-01
supersedes: 11
status: HELD
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 13adb1e1
last_head_work_repo: efbdb4d4
issue_first: true
held_on: "the operator-directed vocabulary/catalogue fork at section D - two decisions that are not this stream's: (1) does RULING-008 F3's closed-curated-set contract change, (2) is llmals chartered to consume a discovery catalogue"
cites: [RULING-008, RULING-019, RULING-043, RULING-052, RULING-067, RULING-074, RULING-092, RULING-093, RULING-094]
ledger:
  - claim: esm-import-defect-closed-content-gen-loads-the-sfx-vocabulary-for-the-first-time
    state: SHIPPED
    commit: efbdb4d4
    check: "MEASURED DELTA, both sides recorded. BEFORE at 96e95134 (block SFX-ACT1-PRE-07): `npm run typecheck --workspace @sa/episode-ir` rc=0 while `npm run content:gen` rc=1 with 'Cannot find module .../sfx-library.generated'. AFTER at efbdb4d4 (SFX-ACT1-GATE-10): typecheck rc=0, content:gen rc=0 building 15 collections and 132 documents, and `grep -c 'ERR_MODULE_NOT_FOUND|Cannot find module'` on the log = 0. Six consumers each run separately with its own rc: comic-episodes 0, episode-compiler 0, episode-ir 0, episode-materializer 0, apps/preview 0, comic-slides rc=2 (the 7 TS2345s of act 2, pre-existing and unrelated). Drift gate green on the new shape: `make sfx-enum-check` -> 'OK - 12 curated ids, committed == generated' both before and after `git rm` of the orphaned module (SFX-ACT1-COMMIT-13)."
  - claim: the-fix-shape-is-a-marked-generated-block-with-no-import-so-neither-toolchain-can-disagree
    state: SHIPPED
    commit: efbdb4d4
    check: "The generator now writes between `// >>> sfx-library` (constants.ts:163) and `// <<< sfx-library` (:215) instead of emitting an importable module; `grep -c sfx-library.generated packages/episode-ir/src/constants.ts` = 0 and the module is deleted (git diff --cached showed D). Blast radius proven bounded three ways that can disagree: the generator strips the region from before-text and after-text and asserts the remainder BYTE-IDENTICAL (refusing to write otherwise); `git diff --stat` reported +53/-2 on constants.ts alone; and 287 + 51 = 338 reconciles wc -l with the generator's own 288->339 (split-vs-newline convention). Marker-count is asserted exactly-one opener and one closer before any write, because the house precedent (content-collections.ts) proves marker names DO repeat - phase-fx-matrix-diagram appears at :1001 and :1219, phase-dg-point-cloud nests inside another block."
  - claim: the-compile-002-snapshot-red-is-PRE-EXISTING-not-caused-by-this-rev
    state: FINDING
    commit: efbdb4d4
    check: "A/A measured, not inferred - my first hypothesis (that the red was unrelated to the sfx seam) was FALSIFIED by the probe, which named my seam directly. Method (SFX-ACT1-AA-12): copied both working files OUTSIDE the repo, `git checkout --` back to 96e95134, re-ran `npm run test --workspace @sa/episode-compiler` -> rc=1, '1 failed | 108 passed', same compile-002 IR byte-stability test, `grep -c 'audio/sfx/typewriter.mp3'` = 3 in the HEAD log. Restored and re-verified by sha256 (constants.ts 562fb31d..., generator e6ac5b24...), gates re-green. Provenance: 04-resolve.ts last changed at 7df304ca (the resolver fix); compile-002.test.ts untouched since bce0b30e, long pre-vault. The snapshot expects synthesized `audio/sfx/typewriter.mp3` and receives vault `sfx/library/interface-sounds/tick_001.ogg` - the NAME and durationMs are unchanged, only the resolved path. NOT UPDATED IN THIS REV: updating a byte-stability snapshot is the section 6 circular-test hazard (a system blessing its own output) and wants an explicit recorded decision, not a `-u` run folded into unrelated work."
  - claim: the-discovery-catalogue-the-operator-directs-DOES-NOT-EXIST-tags-are-empty-on-every-entry
    state: FINDING
    commit: efbdb4d4
    check: "Read off the live manifest at $SA_MEDIA_ROOT/sfx/manifest.json (SFX-CATALOGUE-RECON-18/19): 590 entries, 12 curated. Every entry carries id, file, pack, tags, durationSec, credit, sourceUrl, license, licenseUrl, uses, curated (590/590); curatedFrom on 4; placeholder on 1. `sum(1 for e in s if e.get('tags'))` = 0 of 590 and distinct-tag count = 0 - THE FIELD EXISTS AND IS EMPTY ON EVERY ENTRY. So a metadata catalogue is a BUILD, not a query. Re-runnable: python3 against that path."
  - claim: SONNISS-IS-ABSENT-FROM-THE-MANIFEST-so-charter-DoD-1s-index-half-is-undischarged
    state: FINDING
    commit: efbdb4d4
    check: "`sum(1 for e in s if 'sonniss' in e['id'].lower())` = 0; the set of non-CC0 licenses is EMPTY - all 590 entries are Kenney CC0-1.0. The charter's DoD-1 required Sonniss INDEXED (Filelist.xlsx + UCS codes -> tags) without bulk extraction; the empty `tags` field is the socket built for exactly that and never filled. Corollary read the same way: `explosion`, one of the four original anchors, carries `placeholder: true` - it is a stand-in glass-impact awaiting Sonniss, so RULING-074 section 4's ear-check on the anchors has a known-provisional member."
  - claim: 138-of-590-ids-carry-NO-semantic-content-so-name-based-selection-cannot-cover-the-library
    state: FINDING
    commit: efbdb4d4
    check: "Ids sampled per pack (SFX-CATALOGUE-RECON-19). Self-describing, 452 entries: casino-audio/card_fan_1, impact-sounds/footstep_carpet_000, interface-sounds/back_001, rpg-audio/bookflip1, ui-audio/click1, digital-audio/laser1. OPAQUE, 138 entries: voiceover-pack (92) is female_1..female_N / male_N, and voiceover-pack-fighter (46) is BARE INTEGERS - voiceover-pack-fighter/1, /2, /10. An LLM selecting by id can serve the 452 today and CANNOT serve the 138 without listening or authored metadata. This is the load-bearing cost line under the operator's directive and it is stated before, not after, a design is chosen."
  - claim: act-2-the-legacy-moment-vocabulary-split-is-verified-in-dry-run-and-NOT-applied
    state: HELD
    commit: efbdb4d4
    check: "Design confirmed at bytes before building (SFX-ACT2-RECON-15): SfxTrackEnum (content-collections.ts:78) feeds BOTH LegacyPanelDataSchema.sfx (:544, deprecated slide/panel format) and MomentSfxSchema.name (:702, live authoring); @sa/core/src/types.ts:10 holds the hand-written 4-name SfxTrack and :136 types `sfx: SfxTrack[]`, which is what all 7 TS2345s fail against. Nothing outside the slide path reads it, so freezing the deprecated format's vocabulary at four clears all seven WITHOUT touching @sa/core and WITHOUT a new dependency edge. Patch delivered as a fingerprinted download (patch-sfx-vocab-split-v1.py, sha256 3d16b7c6f37897e4b9a1e02ec675f4a1f72455e44a1bdb90aa7ecfe08a187714), anchors asserted exactly-once, all edits in memory and written only if ALL succeed. `--dry-run` (SFX-ACT2-DRY-16) reported content-collections.ts 1525->1538 and comic-slides/schemas/index.ts 524->532 with no anchor miss, and `git status --short` after it confirmed NOTHING WRITTEN. Held at the operator's instruction to escalate first; the design is unaffected by the fork either way - see section D.5."
next_three_acts:
  - "IF the fork at section D returns OPEN-THE-VOCABULARY: re-open the act-1 shape question FIRST, before any widening. The marked block is correct at 12 curated names (53 lines in constants.ts) and is probably WRONG at 590 (~1200 generated lines in a shared source file that six packages parse). The alternative already costed in SOW-11 next_three_acts[0] - a './sfx-library' subpath in episode-ir's exports map plus a self-referential @sa/episode-ir/sfx-library import - becomes the better shape at that size, and its one objection (no precedent here) is cheaper than a 1200-line block. MEASURE the parse cost, do not estimate it. Verify with BOTH gates and all six consumers, as act 1 did."
  - "IF the fork returns HOLD-AT-CURATED, or in parallel either way: apply patch-sfx-vocab-split-v1.py (fingerprint above), then `npm run typecheck --workspace @sa/comic-slides` - the 7 TS2345s must go to ZERO - then all six consumers, `npm run content:gen`, `make sfx-enum-check`. Commit in the same block that writes, by explicit pathspec; `git push -u origin feat/sfx-vault-2`, never bare."
  - "THEN THE RENDER - charter DoD-4, still undischarged and the reason this stream exists. BEFORE building the fixture, settle the open question at section C: does the renderer play ResolvedSfx.audioFile (the vault path the compiler now emits) or look up @sa/voice/registries SFX_LIBRARY (the old synthesized keys)? If the latter, the IR can carry perfect vault paths and the video will still play the old sounds - the whole seam would be green and INAUDIBLE. Then content/episodes/932-fixture-sfx-library.md per SOW-10 section C (operator-approved: eight sounds across five packs, the twin female_you_win/male_you_win id-contract beat, plus one MISSING optional sfx beat discharging RULING-043 section 2's silent-render rider), `make episode-render slug=932-fixture-sfx-library`, and the mp4 in front of the operator's eyes AND EARS - which is also RULING-074 section 4's anchor ear-check, noting that `explosion` is a known placeholder."
---

# SOW-12 — SFX-VAULT — the ESM defect is closed; the vocabulary scope is escalated

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** HELD (RESTING per RULING-052 §1), held on the section D fork
> Supersedes SOW-11. Act 1 of SOW-11's `next_three_acts` is SHIPPED and pushed. Act 2 is
> verified in dry-run and deliberately unapplied. A new operator directive opens a fork that
> is not this stream's to rule.

## A. What shipped: the seam can be LOADED, for the first time

`content:gen` failed on the pushed branch at `96e95134` because `constants.ts` re-exported
`./sfx-library.generated` with an extensionless specifier: `moduleResolution: "bundler"` let
tsc resolve it, Node's ESM loader could not. **The seam typechecked green across two sessions
and had never once been loaded.**

The fix removes the import rather than accommodating it. The generator now writes a marked
block *inside* `constants.ts` — the `// >>> phase-<name>` / `// <<<` shape `content-collections.ts`
already uses four times. No relative import exists, so the two toolchains have nothing to
disagree about. `content:gen` rc 1 → 0; typecheck stayed 0; five of six consumers green.

Two properties worth stating because they would be easy to lose silently:

- **A fresh clone still builds without the 26GB vault.** SOW-11 §3 chose to commit the generated
  artifact precisely so a clone need not possess `SA_MEDIA_ROOT`. Inlining *preserves* that — the
  block lives in committed source — and the drift gate still polices staleness.
- **The drift gate survived the shape change.** `sfx-enum-check` was whole-file keyed; it is now
  region-keyed, extracting between markers and comparing. Verified green *after* the orphaned
  module was staged for deletion, so the seam is proven to stand without it.

## B. The discipline ledger — every gap a gate caught, including mine

1. **The fingerprint gate caught a stale delivery.** `~/Downloads/generate-sfx-enum.mjs` was
   byte-identical to the INSTALLED v1 (`4d0ec83d…`) because the browser had de-duplicated my new
   file to `generate-sfx-enum-2.mjs`. Had the copy been chained into the preview, I would have
   overwritten the generator with a copy of itself, run `make sfx-enum`, and spent the next block
   debugging a fix I had never applied. **The unstable thing was the PATH, not the bytes** — a
   fingerprint gate must therefore name the file it verified, and the block that installs must
   re-assert the fingerprint *after* the copy, which this one did.
2. **My causal hypothesis was falsified by my own probe.** I inferred the failing compile-002 test
   was unrelated to the sfx seam. Section [2] of `SFX-ACT1-DIAG-11` named my seam in the diff. I
   then measured it A/A instead of arguing, and the red proved pre-existing. The inference was
   wrong; the probe designed to falsify it did its job. **Recorded as an error, not as a save.**
3. **I failed to baseline the test suite at PRE-07.** I baselined `typecheck` and `content:gen`
   and not `test`, so when tests failed I could not tell regression from pre-existing state and
   had to spend a block reconstructing a baseline I should have captured. Cheap to fix, cheap to
   have prevented.
4. **`source .env` is not a substitute for `--env-file`.** `.env:125` has a `&` that zsh cannot
   parse; a plain `source` aborted and my first manifest probe read an unset variable. The second
   used `set -a; . ./.env; set +a` and worked only because `SA_MEDIA_ROOT` precedes line 125.
   The Makefile's `node --env-file=.env` is the correct reader. Banked in the diary.

## C. Open question that gates the render (act 3's first probe)

`@sa/voice/registries` defines `SFX_LIBRARY` and `SfxTrackKey = keyof typeof SFX_LIBRARY`,
consumed by `Soundscape.tsx:242`. `@sa/core/src/types.ts:7` names it a sync target. **This is a
THIRD sfx vocabulary and it is in none of SOW-11's four sites.** If the renderer resolves sounds
through that registry rather than through `ResolvedSfx.audioFile`, then every layer below can be
correct and the video will still play the old synthesized sounds — green everywhere, and
inaudible. Unverified. It is the first probe of act 3, before any fixture is authored, because
it decides whether the fixture can prove anything.

## D. THE FORK — operator-directed, and not this stream's to rule

**The operator's directive, in his words:** twelve of 586 is insufficient; the library should be
open, with a metadata catalogue over all of it, and LLMaLS selecting sounds top-down by name and
metadata rather than a human pre-curating twelve.

**What RULING-008 F3 says today:** the enum is generated from the `curated: true` set, and *"the
uncurated library stays a searchable index, present but unreferencable."* The directive inverts
that clause. The operator outranks the ruling — but a decision taken in chat is not a decision,
and a stream that widened the vocabulary on a chat reply would leave the next Claude reading a
stream in contradiction with a landed ruling and no record of why. Hence this escalation.

**What the bytes say about the proposal (ledger findings 4–6, all re-runnable):**

- The catalogue **does not exist**: `tags` is present on 590/590 entries and non-empty on **0**.
  This is a build, not a query.
- **Sonniss is entirely absent** from the manifest — all 590 entries are Kenney CC0. The
  charter's DoD-1 required Sonniss *indexed* via `Filelist.xlsx` + UCS codes → **tags**. The empty
  `tags` field is that socket, unfilled. **So the directive is substantially the charter's own
  undischarged DoD-1**, not a new ask — which is the strongest argument for granting it.
- The operator's "names are self-explanatory" premise **holds for 452 entries and fails for 138**:
  `voiceover-pack` is `female_N`/`male_N` and `voiceover-pack-fighter` is bare integers. Name-based
  LLM selection can serve six packs of eight today and cannot serve those two at all.
- Natural divide-and-conquer axes that already exist: **pack** (8 distinct, 46–131 each) and
  **durationSec** (0.01–3.06). `category` is absent on every entry; `license` is uniform (CC0-1.0),
  so licence filtering is a no-op today and becomes real the moment Sonniss lands.

**The three options, with their honest costs:**

| | shape | cost | what it gives up |
|---|---|---|---|
| **A** | flip `curated: true` on all 590 | ~free; no architecture change | "curated" stops meaning anything; no discovery aid for the 138 opaque ids; a ~1200-line generated block (see act 1 consequence below) |
| **B** | widen the enum to the whole library, keep the closed-enum contract | small; generator change only | discovery is still by id alone — serves 452, fails 138 |
| **C** | open vocabulary **+** metadata catalogue for LLM selection | the real build: tag 590 entries, ~138 needing authored metadata or listening; a query contract; an llmals consumer | nothing, if the enum stays the validation contract — but it is the only option that needs another stream |

**The act-1 consequence I owe plainly:** the marked block is right at 12 names and probably wrong
at 590. Twelve names is 53 lines in a file six packages parse; 590 is roughly 1200. If the fork
opens the vocabulary, the exports-map alternative I rejected this morning likely becomes correct,
and re-opening that is act 1 of the next rev — **a consequence of the reframe, not a defect in it.**

**My lean, offered as a lean:** **B now, C next, and neither before the render.** B is a small
generator change that makes the whole library referencable and closes the operator's core
objection. C is the durable answer and is mostly DoD-1's undischarged index — it wants tags from
Sonniss's UCS codes, which is the same work. But the pipeline has **never once produced an audible
sound**, and until it does, 590 names and 12 names are equally silent. The render is the cheapest
possible falsification of everything upstream of it.

**The two decisions requested, neither of them mine:**

1. **Does RULING-008 F3's closed-curated-set clause change** — and if so, to B or to C?
2. **Is LLMaLS chartered to consume a discovery catalogue** — a cross-stream contract, so a
   charter or a ruling, not an sfx-vault design note. I can build the catalogue and the contract
   it reads; I cannot charter another stream.

**A sub-question for Sparring specifically:** if the enum opens to 590, the compiler's
"did-you-mean" Levenshtein suggestion pool grows 49×. Is a closed enum still the right validation
contract at that size, or does validation move to a manifest-membership check at load
(RULING-067 §3c's fail-closed registry already points that way)?

**What is fenced while this is open:** widening the vocabulary, tagging the manifest, and the
act-1 shape question. **What is not:** act 2 and act 3, both unaffected — the deprecated
slide/panel format freezes at four names under every option, and the render proves the path
regardless of how many names exist.

## E. Resume pointer

- Three literal acts in the frontmatter. Act 2's patch is delivered and fingerprinted; act 3's
  first move is the §C renderer probe, **before** authoring the fixture.
- Work: `feat/sfx-vault-2` @ `efbdb4d4`, pushed, `origin/feat/sfx-vault-2` contains it
  (`merge-base --is-ancestor` rc=0). Tree clean except `?? packages/assets/public/sfx`, the
  per-machine symlink, deliberately unstaged.
- **Stale hazard corrected:** the handoff warned this branch tracks `origin/main`. Measured
  before pushing: `@{u}` is `origin/feat/sfx-vault-2`. An earlier seat discharged it. The
  explicit `git push -u origin feat/sfx-vault-2` remains correct; the warning is obsolete.
- **Warts recorded, not fixed (circle of control):** `Makefile:1268` `sfx-generate` invokes
  `scripts/generate-sfx-library.mjs`, which does not exist — the target dies in under a second
  with no output `[INFERRED pre-existing: scripts/ holds only generate-sfx-enum.mjs, dated
  Jul 23; my Makefile edits were at :1119–1129]`. And
  `packages/episode-compiler/src/stages/02-validate.ts.presplit-bak` is a 2400-line stray backup
  carrying dead SFX_NAMES references.
- **Chain hygiene finding, not mine to fix:** `n: 11` is occupied TWICE — this SOW's predecessor
  (`rev: 11`, `supersedes: 10`) and the Master-filed reclaim directive (`rev: k`, `supersedes: j`),
  which also disagree on rev convention and on `sow_repo` spelling (`org` vs `sovereignagents/org`).
  Not renamed: a rename breaks every citation pointing at them (RULING-016 §5).
- **Routing note for the next incarnation:** org-scope rulings (052, 059, 075) live at
  `org/ruling/`, NOT `org/ducktyper/ruling/`. There are four ruling dirs. A handoff naming
  ducktyper paths for org-scope rulings sends you hunting.

**Channel audit:** all decisions, findings, the operator's directive, and the escalation are filed
in this SOW chain. Exceptions: none. The operator's directive was given in chat and is recorded
here as §D's ground rather than acted on unfiled.
