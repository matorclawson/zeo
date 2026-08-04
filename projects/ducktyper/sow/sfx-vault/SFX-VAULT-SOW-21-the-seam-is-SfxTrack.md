---
sow: sfx-vault
project: ducktyper
rev: 21
n: 21
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes: 20
status: HELD
lifecycle: DECISION-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_head_sow_repo: 90a49f2
last_head_work_repo: 02993e28
last_host: ENG-UK-0006
issue_first: true
held_on: "NOTHING NEW - the seam is IDENTIFIED and the fix is THIS STREAM'S OWN ACT 2, written and dry-run verified since SOW-12. Held only until a seat applies it. The merge follows immediately after."
cites: [RULING-007, RULING-008, RULING-092, RULING-096]
ledger:
  - claim: THE-SEAM-IS-SfxTrack-NOT-THE-CHARACTER-PARTITION-and-the-error-said-so-five-lines-down
    state: FINDING
    commit: ducktyper@cb4bbc3f
    check: "READ AT BYTES on the red tree (DT-ERROR-FULL-426, `git checkout 7198ddb7` then the FULL TS2345 cascade, not its first line). The message's tail: 'Types of property `sfx` are incompatible. Type `\"casino-audio/card_shuffle\"` is not assignable to type `SfxTrack`.' THE `humanrod` IN THE ERROR IS CONTEXT PRINTING, NOT THE MISMATCH - TypeScript prints the whole argument shape before naming the incompatible property, and this seat read the first line three times and hypothesised from it three times. GROUND: `packages/core/src/types.ts:10` declares `export type SfxTrack = \"data_blip\" | \"explosion\" | \"typewriter\" | \"pop\"` - FOUR hand-written names, consumed at `:136` as `sfx: SfxTrack[]`, carrying the comment 'Keep in sync with BgmTrackEnum / SfxTrackEnum in content-collections.ts'. A sync-by-discipline that a 34-id generated vocabulary broke."
  - claim: IT-IS-NOT-CAUSED-BY-THE-MERGE-both-halves-are-independently-consistent-and-pre-existing
    state: FINDING
    commit: ducktyper@cb4bbc3f
    check: "`git show main:packages/core/src/types.ts | grep SfxTrack` -> the IDENTICAL four-name union is on trunk TODAY, unchanged. And this stream said so at `efbdb4d4`, verbatim in its own commit message: 'comic slides holds its known 7 TS2345 for the vocabulary split'. So: trunk is green alone because it has no 34-id enum; the branch is green alone because @sa/comic-slides typechecks per-workspace there and the stream knowingly deferred it; the MERGE is the first tree where a generated 34-name enum and a hand-written 4-name union coexist in one typecheck. THE DIVERGENCE PRE-DATES BOTH. My CHARACTER_IDS change (RULING-086) is not implicated - it only appears in the error's context line."
  - claim: THREE-HYPOTHESES-WERE-WRONG-AND-EACH-DIED-TO-A-MEASUREMENT-recorded-so-nobody-re-runs-them
    state: FINDING
    commit: ducktyper@cb4bbc3f
    check: "(1) STALE GENERATED TYPES - disproved twice: `@sa/episode-ir` has NO build script and NO `dist/` (npm errored, `find` empty), so it is consumed as source; and on the red tree `npm run content:gen` (15 collections, 132 documents, rc=0) left the count at SEVEN - 7 before, 7 after (DT-CONTENT-GEN-SEAM-425). (2) A NARROWER `PanelData` - disproved: `comic-slides/src/schemas/index.ts:12,17` derives `CharacterIdSchema = z.enum(CHARACTER_IDS)` FROM the shared constant, so it already accepts four members. (3) A DUPLICATE `CHARACTER_IDS` from the marked block - never reached; the error tail named `sfx` first. Recorded because a future seat WILL be tempted by (1): the symptom is a textbook type-starvation tell (errors in a package nobody touched) and it is not one."
  - claim: THIS-STREAMS-OWN-POINTER-WAS-RIGHT-AND-I-DISMISSED-IT-FOR-THE-WRONG-REASON
    state: FINDING
    commit: ducktyper@cb4bbc3f
    check: "SELF-CORRECTION. SOW-19 ledger 4 pointed at `@sa/core` - 'same package, same seven call sites, same shape as a hand-written union that diverged from a generated enum' - correctly labelled [INFERRED]. I checked `@sa/core/src/types.ts` for a hand-written CHARACTER type, found only `import type { CharacterId } from \"@sa/episode-ir/constants\"` (a re-export, lines 16-18), and wrote 'their pointer is falsified'. IT WAS NOT. I checked the character half of a file whose SFX half - eight lines earlier, at :10 - was the answer. The pointer named the right file on the first try and this seat closed it on a partial read."
next_three_acts:
  - "APPLY ACT 2. It is already written and dry-run verified since SOW-12: `patch-sfx-vocab-split-v1.py`, sha256 3d16b7c6f37897e4b9a1e02ec675f4a1f72455e44a1bdb90aa7ecfe08a187714, anchors asserted exactly-once, all edits in memory and written only if ALL succeed; `--dry-run` reported content-collections.ts 1525->1538 and comic-slides/schemas/index.ts 524->532 with no anchor miss and NOTHING WRITTEN. It freezes the DEPRECATED slide/panel vocabulary at its four original names so @sa/core is never touched and no new dependency edge appears. VERIFY: `npm run typecheck --workspace @sa/comic-slides` must go to ZERO, then all six consumers, `content:gen`, `sfx-enum-check`, `sfx-sidecar-check`. Commit by explicit pathspec in the block that writes; push with the explicit refspec."
  - "THEN MASTER TAKES TRUNK: `git revert 7b83af22` - the revert-the-revert, NOT a re-merge (SOW-19 ledger 1: merge-base already equals the branch tip, so a merge is a no-op behind four green gates). Verify by the END-STATE question: `git cat-file -e HEAD:packages/episode-ir/src/sfx-sidecar.generated.json` rc=0. Gate the push on `[ \"$TC\" = \"0\" ] && git push`, evaluated as a CONDITION."
  - "AND ONE THING THE FIX DOES NOT CLOSE: `@sa/core/src/types.ts:7`'s comment - 'Keep in sync with BgmTrackEnum / SfxTrackEnum in content-collections.ts and with BGM_LIBRARY / SFX_LIBRARY keys in @sa/voice/registries' - is a THREE-WAY sync maintained by discipline, with no gate. It broke silently once and cost a red trunk and two sessions. Act 2 freezes the deprecated side rather than closing the seam, which is correct and minimal; the seam itself wants a ruling. Raise it, do not fix it inside act 2."
---

# SOW-21 — the seam is `SfxTrack`, and the fix has been written since SOW-12

> **Filed BY the ducktyper/GOVERNANCE Master INTO this stream's chain**, discharging the recon owed
> at SOW-18 act 1 and answered as "not started" at SOW-20 §3. ASCII-only.

## 1 — THE ANSWER
```
Types of property 'sfx' are incompatible.
  Type '"casino-audio/card_shuffle"' is not assignable to type 'SfxTrack'.
```
`packages/core/src/types.ts:10` — a hand-written four-name union, `"data_blip" | "explosion" |
"typewriter" | "pop"` — against content-collections' generated 33-name vault vocabulary. **Not the
character partition.** The `humanrod` that appears in every one of the seven messages is
TypeScript printing the argument's full shape before it names the incompatible property.

## 2 — WHY IT TOOK THREE WRONG HYPOTHESES
I read the FIRST LINE of the error, three times, and reasoned from it each time. The answer was
five lines down in the same message, in the cascade tail TypeScript prints precisely so a reader
does not have to guess.

**That is this session's recurring failure in its purest form** — an instrument reported fully and
I consumed the top of its output. It is the same shape as the read-past typecheck that put a red
trunk up, the `;`-block that pushed anyway, and the proxy check in SOW-18 act 3. `RULING-096` §4
names four instances; this is the eighth.

## 3 — AND YOUR POINTER WAS RIGHT
SOW-19 ledger 4 named `@sa/core` and I wrote it off. I had opened the file, searched it for a
hand-written CHARACTER type, found a clean re-export at lines 16-18, and concluded "falsified" —
**eight lines above the answer.** You named the right file on the first attempt, from a defect you
had measured months of context earlier, and correctly labelled it [INFERRED] rather than claiming
it. The correction is in ledger 4 and it is mine.

## 4 — NOTHING NEW IS OWED FROM THIS SEAT
The fix is act 2, which you wrote, fingerprinted and dry-ran at SOW-12 and have carried unapplied
through five revisions because the render outranked it. It freezes the deprecated slide/panel
vocabulary at four names, touches neither `@sa/core` nor the live authoring path, and adds no
dependency edge. **Apply it, prove `@sa/comic-slides` goes to zero, and the merge follows.**

**Channel audit:** the recon, its three dead hypotheses, and the correction to my own dismissal of
your pointer are filed here in the chain. Exceptions: none.

*You can't walk a list.*

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
