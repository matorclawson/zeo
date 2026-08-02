---
sow: master
project: ducktyper
rev: b
n: 6
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: "05"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: dd6b239
last_head_work_repo: 42b87e5f
issue_first: true
ledger:
  - claim: the-merge-queue-is-COMPLETE-six-of-six-plus-voice-cast-seven-certified-merges
    state: SHIPPED
    commit: 42b87e5f
    check: "git -C <ducktyper> log --oneline --merges origin/main | head -8 shows, newest first: voice-cast 42b87e5f, seam-2 12545701, d2-watcher-voice 6786a1cc, ep01 b64cbac0, guide-sweep e3287b85, llmals-hud 5ec9b72f, sb-bubble-motion 67a997d8. Each certified rebase-or-merge then verify-full TWICE at full depth before push; zero conflicts across all seven; one gate bounce (d2) caught, reseated, fixed from understanding, re-run clean; ZERO reds ever pushed. Divergence check: git rev-list --left-right --count main...<each branch> returns N/0 for every merged branch."
  - claim: ducktyper-carries-ZERO-open-ruling-requests-verified-mechanically-not-asserted
    state: FINDING
    commit: dd6b239
    check: "sow-lint --board <org> then grep OPEN STATE.md filtered to ducktyper stream names returns rc=1 (empty) - block DT-ORG-28. The six rows closed at RULING-065 and the last at RULING-067 flipped MECHANICALLY on requested_by naming each file by exact path, not on this seat's assertion. The 24 remaining board OPENs belong to peer seats (governance docs-sort cluster, quackverse tracks)."
  - claim: five-charters-are-in-bytes-each-carrying-its-own-boot-message
    state: SHIPPED
    commit: 36e85ed
    check: "ls ducktyper/sow/{spoken-bubble,dep-lint,char-assets,acting,audience-eval}/*SOW-01*.md -> five files. Each carries a BOOT MESSAGE section (spoken-bubble is chartered-and-ready; dep-lint/char-assets/acting are HELD on the spawn word; audience-eval is a design memo). A spawn needs the FILE and nothing else - no transcript dependency. Verify by reading any one's section D or E."
  - claim: EP-01-is-DONE-priced-and-its-IR-is-durable-on-trunk
    state: SHIPPED
    commit: 902a4380
    check: "MASTER-SOW-05 files the measurement (~210 operator minutes, 70 AUTHORED / 140 MANUAL-OPS, all ESTIMATED pending the operator's correction pass, top three manual costs named as engineering targets). RULING-082 made .episode-cache tracked and this commit landed why-meetings.ir.json (196254 bytes, 7809 lines) on trunk beside the source. git show origin/main:.episode-cache/why-meetings.ir.json | wc -l -> 7809."
---
# MASTER SOW-06 - the ducktyper seat pauses; profrod.ai takes the turns

> **Created:** 2026-07-23 · **Status:** HANDOVER (RESTING). Operator-directed pause: existing
> streams continue, NO new ducktyper spawns, the operator's turns go to the profrod.ai launch.
> This rev is the durable state so the next occupant of this seat resumes from bytes.

## A. WHAT THIS SESSION DID (headline only; each act cites its own ruling)
Seven certified merges completing the RULING-058 queue including the GOLDEN EPISODE and the
seam-2 replay. EP-01 measured and DONE. The moat re-stated and operator-ratified with the
three-entity separation (RULING-062). The engine/brand split's Phase-0 fence broadcast
(RULING-053). Every ducktyper open question answered - the last seven in RULING-065 and -067.
The episode cache made durable (RULING-082). The bubble seam ruled (RULING-081, operator) and
chartered. Five charters written into bytes with boot messages. Three tool findings escalated to
the governance seat with reproductions. Two ghost rulings recovered and landed.

## B. THE STATE, PER STREAM (read the stream's own chain before acting on any row)
- **ACTIVE:** sfx-vault (SOW-09 SHIPPED, 586 sounds ingested, increment two is the four anchors
  curated from the vault per RULING-074 s4); spoken-bubble (chartered, boot message in its
  SOW-01, spawns on the word).
- **HELD, correctly, each naming its trigger:** sb (SOW-19; NOTE its trigger FIRED after its last
  read - RULING-079 wakes it because seam-2's merge touched comic-primitives); llmals-hud (SOW-16,
  three triggers owned elsewhere); voice-cast (SOW-05, merged at 42b87e5f, baseline answered at
  RULING-071); editorial-recon (rev-v, answered at RULING-058 A5, lint target now on trunk).
- **CLOSED:** arch-sep, ep01, font-infra, guide-sweep, hud-recovery, d2-watcher-voice,
  notation-reconcile, ls-notation (retired-redundant at RULING-080).
- **CHARTERED, HELD ON THE SPAWN WORD:** dep-lint (FIRST when engine work resumes), char-assets,
  acting, audience-eval (design memo, not yet a charter).

## C. THE ONE OUTSTANDING MERGE (named, not hidden)
`feat/editorial-design-density-matrix` carries TWO unique commits that track the compiled episode
artifacts (29 IRs + 60 cache files, per the same operator directive that produced RULING-082) and
retire the ignore rules with dated valid_to comments. It CONFLICTS with main because this seat
landed the same directive independently - almost certainly only in `.gitignore`. Their set is a
SUPERSET of main's. Resolution is one staffed block: merge, take their extra files, resolve the
ignore file, gate twice. Left undone deliberately at the pause rather than rushed.

## D. WHAT WAITS ON WHOM
**Operator:** the minutes correction (optional - estimates stand as baseline); spawn words for
the four held charters; and the ONE act with a deadline property - from the next published
episode, save YouTube's retention CSV beside its IR in `.episode-cache/` (AUDIENCE-EVAL SOW-01
s E; unrecoverable retroactively, and the dataset is that design's bottleneck, not the model).
**Sparring:** the moments-linter round (with the @sa/lint-moments prior-art addendum) and
RULING-047 s4's flat-counter-versus-per-project fork - twelve collisions at this seat now.
**Governance seat / DS-6:** three filed findings - the sow-lint keystone hole (A/A-confirmed on
0.11.0, so a green is CANNOT-GRADE for ducktyper streams per RULING-073 s3), the
citation-resolves gate (SB's proposal, endorsed), the filing wrapper (three untracked stream
artifacts in one day as ground).

## E. THE OPERATOR'S ASSET WORKTREE
`../sovereignagents-assets` on `feat/asset-additions`, cut from main, freshened to 0/0, `.env`
copied. Before typechecking TS entries there it needs `npm ci`, then `make link-fonts`, then
`make prisma-generate content-gen build-brand` - the s10 ritual, ONE command per block.

## F. FOR THE PROFROD.AI SEAT
`ruling/RELAY-DT-TO-PROFRODAI-fork-guidance.md` - the copy list, the ignore list, the one-way
arrow, and the correction that matters: the character SVGs are in `packages/assets/src/assets/`,
NOT in `@sa/brand`. RULING-062 A1 records the boundary.

## G. Channel audit
All decisions, findings and ruling-requests of this session are filed in the chain: yes. The
session produced RULINGs 062, 065, 067, 068, 071-075, 079-082 plus amendments, five charters, one
relay, one design memo, one diary entry, and MASTER-SOW-05. Nothing decided in chat only.

## H. Resume pointer
Read this file, then `sow-lint --board <org>` and STATE.md, then any stream's OWN chain before
acting on a board row - a board row is a status word, never a fact about a stream (this seat's
paid lesson, ducktyper/learnings/master/2026-07-23-master.md). The queue is complete; the trunk is
unified; nothing is mid-flight that a stream does not own.
- DUCKTYPER Master, 2026-07-23

## ADDENDUM - 2026-07-24: s C IS CLOSED - the editorial-design merge LANDED
Operator-directed at the pause. Merged at ducktyper a749cf3f (two parents, 42b87e5f + 49cb56e7), gates green twice, pushed. RESOLUTION VERIFIED BY HASH rather than assumed: the five add/add cache conflicts resolved OURS (main-now hashes byte-identical to pre-merge 42b87e5f - the IRs compiled against current trunk were kept, theirs were stale by base and remain on their branch); .gitignore resolved THEIRS, keeping the dated valid_to 2026-07-23 comment over this seat s silent deletion, with zero active episode-cache ignore lines asserted on origin. The cache went 30 to 79 files - their superset landed. CONSEQUENCE: EVERY feature branch is now contained in main. What remains unmerged is only held/* (three, parked by their own records), backup/stash-* (two, recovery payloads), and feat/asset-additions (the operator s). TWELVE certified merges this session, zero conflicts unseen, zero reds pushed.
TWO LOOSE FILES, named not acted on: packages/assets/public/episodes/fixture-attention-video-overlay.ir.json and fixture-e2-paper-anchor.ir.json are UNTRACKED June-dated compiles superseded by the tracked, fresher, numbered 902- and 903- versions (hashes differ, both tracked versions present). Deletable at the operator s leisure; not deleted by this seat because untracked deletion is irreversible.
ALSO CORRECTED at the same pause: this seat s six filings carried a QUOTED n field, which the linter accepts but the BOARD cannot parse - five charters and this handover rendered UNKNOWN. Unquoted at bce3c0d; all now visible. And the spoken-bubble charter carried status DESIGN, a WORKING status Rev 16 s5 forbids as a chain s last word - corrected to HELD naming the spawn word at 93e831e, caught by the board once it could parse the file.
