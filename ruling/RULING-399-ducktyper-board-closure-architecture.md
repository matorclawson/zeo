---
ruling: 399
title: "DuckTyper stale-board closure and architecture consolidation"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master]
genre: ruling
created: 2026-08-29
updated: 2026-08-29
requested_by: "operator directive 2026-08-29 to review every DuckTyper FINDING and HELD board row against hard bytes, close stale chains honestly, and reduce Master work to bounded execution packets"
conformance: "Master preserves RULING-383 and the RULING-398 D1-D9 queue as the first gate; after that queue, or after an explicit operator reorder, Master files append-only successor CLOSEOUT records for the 41 historical rows classified here in five bounded batches, never representing stale or unaccepted evidence as shipped, while production-verification-census remains the single canonical active recovery chain until D9 closes."
---

# RULING-399 — DuckTyper stale-board closure and architecture consolidation

## 0 — Disposition

**THE 42-ROW `FINDING`/`HELD` BACKLOG IS NOT 42 ACTIVE PRODUCTS. IT IS ONE
ACTIVE RULING-383 RECOVERY, SIX CONSOLIDATED POST-RELEASE PROGRAMS, AND 41
HISTORICAL CHAINS OWED APPEND-ONLY CLOSEOUT RECORDS.**

Master must stop treating old recon, design, rejected render, superseded pilot,
and already-integrated component tails as independently dispatchable work. The
board is navigation, not evidence. This ruling walks every DuckTyper row whose
live status on 2026-08-29 was `FINDING` or `HELD`, classifies its exact tail
against current repository and remote bytes, and fixes the execution boundary.

This ruling does **not** declare an unaccepted render accepted, does not promote
an abandoned pilot, does not waive a missing implementation, and does not
close RULING-383. `production-verification-census` remains the sole canonical
active recovery chain under RULING-398 items D1 through D9. Its Fixture 994
packet remains rejected under RULING-397.

## 1 — Exact census ground

The census was taken from clean org `main` at
`6a41cd3a500cbdb95a6c22082209c7565068c902`. The generated board contained
exactly 42 DuckTyper rows in scope: 29 `HELD`, 13 `FINDING`. Each row was
resolved to its tail file, frontmatter, goal/restaufwand, Git provenance,
named work head, remote containment, PR state and current DuckTyper bytes.

DuckTyper ground was:

- `origin/main` = `0d5dca02ec074f09138dba3216f5844f325d4b84`, the merge of
  DuckTyper PR #83;
- local and live remote
  `master/ducktyper-production-platform-20260827` =
  `2f2de9e47d5f52004af45ad78b80ba14641c72aa`;
- the Master worktree was clean; and
- the published Master session had a recorded exact-head `make verify` exit
  zero, but its subsequent Fixture 994 render was perceptually rejected and
  therefore cannot certify visual closure.

The descent found one board-tool defect: `zeo work
covers-palette-quackster-f1 --json` resolves to the unrelated
`covers-palette-SOW-9` tail because both chains share one directory. The board
itself correctly selects
`covers-palette-quackster-f1-SOW-6-closed-triage-tool-gap-sow1-2-3-already-superseded.md`
from its `sow:` identity. Master must resolve every batch row by exact path and
frontmatter, not trust `zeo work <stream>` when multiple chains share a
directory. The ZEO resolver defect belongs in a separate org tooling packet;
it is not a reason to keep the DuckTyper chain open.

## 2 — Closure vocabulary

The table below uses four outcomes. All four require a new append-only
successor SOW with `status: CLOSEOUT` and `lifecycle: CLOSEOUT-RECORD`; no
existing SOW is edited in place.

- **C1 — component represented:** the current Master session contains the
  component or an evolved stronger version and the relevant focused tests.
  Close the old stream while transferring any fresh perceptual proof to the
  governing production packet. This does not mean its old render was accepted.
- **C2 — evidence retired:** the old head, pilot, or packet is closed,
  unmerged, rejected, or no longer exact-head evidence. Preserve it as
  diagnostic/history; do not ask the operator to accept stale output.
- **C3 — design delivered:** the recon/design/census deliverable is complete.
  Its unimplemented product obligation is owned by the consolidated ruling DAG
  in section 4, not by a permanently `HELD` research tail.
- **C4 — work already complete or out of scope:** the tail itself reports zero
  remaining work, an already-landed branch, or a DuckTyper scope exclusion.
  File the missing closeout record; perform no implementation.

## 3 — Every live `FINDING` and `HELD` row

| Stream | Exact tail ground | Outcome | Binding successor statement |
| --- | --- | --- | --- |
| `adaptive-music-ducking` | SOW-02; PR #75 merged at `618db058`; old head `c51e6eb4` was squash-integrated | C1 | Shared ducking implementation shipped; retire the old three-surface ears request and re-prove audio only in fresh accepted production packets. |
| `booster-jet-tv-prop` | SOW-02; `8aa0b684` remotely archived; its staging script is byte-identical in `2f2de9e4`; current registry, renderer and tests contain four deterministic TV states | C1 | Component represented; old contact-sheet permission gate is superseded by current registered/tested implementation, while final visual use remains operator evidence. |
| `cast-svg-animation-architecture` | SOW-08; PR #79 closed unmerged; five changed paths differ and four no longer exist on the Master session | C2 | Close the facial-idle pilot as not promoted; do not resurrect PR #79 or call its old proof current. |
| `cast-variant-animation-bundles` | SOW-07; old rendered parity proof only, explicitly awaiting eyes | C2 | Close stale blink evidence without acceptance; any future animation bundle needs a fresh catalog head and proof. |
| `character-agent-prototype-contract-census` | SOW-01 at org `6844e063`; census head archived; no replacement implementation claimed | C3 | Census delivered; RULING-389 owns the TypeScript replacement/retirement program after RULING-383. |
| `comic-flagship-evidence` | SOW-01; preflight branch archived; static deck contract fixture later represented in the Master session | C3 | Preflight delivered; RULING-390 owns real two-story deck evidence after engine release. |
| `comic-motion-harvest-retirement` | SOW-01; caller/retirement design archived; static comic contract later represented | C3 | Design delivered; RULING-390 owns shared-kernel extraction and legacy video-adapter retirement. |
| `comic-premium-editorial-grammar` | SOW-01; pre-freeze design archived; screenwriter catalog contracts later represented | C3 | Design delivered; RULING-386/RULING-390 own executable grammar/evaluation. |
| `comic-premium-visual-catalog` | SOW-01; catalog census archived | C3 | Census delivered; RULING-390 owns approved catalog, failure corpus and operator goldens. |
| `covers-palette-quackster-f1` | true tail is SOW-06, not the `zeo work` result; old identity fork was overtaken by RULING-335 and later genuine-vector/variant work | C3 | Close the historical palette fork; no threshold relaxation is authorized and current Quackster art is governed by the live catalog paths. |
| `determinism-identity-audit` | SOW-01; design branch archived; RULING-382 still owns production identity | C3 | Audit delivered; deterministic RunSpec/source identity is part of the consolidated ProductionRun program. |
| `ducktyper-agent-operator-ux-research` | SOW-02; `restaufwand: 0` | C4 | Research completed; later Studio/CLI work must cite RULING-384/RULING-385 rather than keep this finding live. |
| `ducktyper-cold-start` | partial 2026-08-27 finding; `restaufwand: 0`; its repo counts and stack claims are stale against current bytes | C4 | Close as a dated partial snapshot superseded by this census; do not run cold-start merely to create another finding. |
| `ducktyper-runspec-production-kernel` | SOW-03 says bootstrap shipped/handover; remote head exists but two of three changed files differ from the current session | C3 | Close the bootstrap stream; RULING-382/RULING-384 own the canonical ProductionRun implementation, with no cherry-pick of stale boot bytes. |
| `e04-integrated-packet` | SOW-02 diagnostic packet; old source head `5233dfd4`; current RULING-397 sequence forbids E04 before accepted Fixture 994 | C2 | Close as stale diagnostic evidence; D9 alone owns the next E04 packet. |
| `editorial-recon` | SOW-04 says no work owed and `restaufwand: 0`; its EP01 dependency is already a `CLOSEOUT` board row | C4 | File the missing closeout and stop carrying the dead hold. |
| `episode-music-release` | SOW-02 old head `337ae52e` is not remote-contained/current; adaptive ducking PR #75 is merged | C2 | Retire the old transition probe; fresh E04 audio under D9 is the only current ears gate. |
| `episode-zeppelin-infoprop` | SOW-08 old proof; current session contains `c335f9e0` zeppelin reintegration and later stage-label repair | C2 | Close old CRT/E04 proof as superseded; D9 must visually grade the current integrated zeppelin. |
| `falsegreen-production-gates` | SOW-01 audit; current session contains readiness/artifact fail-closed commits, but RULING-397 exposed a remaining perceptual blind spot | C3 | Audit delivered; D7 and RULING-396 own current full-gate/verification closure. |
| `fixture994-integrated-packet` | SOW-01 diagnostic packet from `5233dfd4`; later packet at `2f2de9e4` is explicitly rejected by RULING-397 | C2 | Close historical packet chain as rejected diagnostic evidence; D8 alone owns the next candidate. |
| `hud-shortform-narration-recon` | SOW-01 asked for a RULING-343 amendment; RULING-395 now owns the pure-video daily AI-library HUD contract | C3 | Close the old ruling request as superseded; no PDF or individual-image output is authorized, and HUD video implementation follows RULING-395 after RULING-383. |
| `hud-variation-system` | SOW-03; PR #77 merged at `993d1dac` | C1 | Foundation shipped; close its old paired-pilot hold and move real bundle proof to RULING-384/RULING-395. |
| `information-display-props` | SOW-03 evidence still exists; RULING-393 answered the taxonomy/conversion gates; old six-view perceptual verdict was never recorded | C3 | Close design/ingress chain without claiming visual acceptance; future catalog promotion requires fresh exact-asset operator evidence under RULING-393. |
| `merge-prep-acting-flinch-verb-rescue` | SOW-01 says already landed, `restaufwand: 0`; base `43ffedb0` is an ancestor of current main/session | C4 | File closeout; no merge or branch work. |
| `merge-prep-cli-lint-v2-r2` | SOW-01 says superseded, `restaufwand: 0`; base `43ffedb0` is an ancestor | C4 | File closeout; no merge or branch work. |
| `merge-prep-covers-derive-from-ir` | SOW-01 says already merged/rebase-identical, `restaufwand: 0` | C4 | File closeout; no merge or branch work. |
| `merge-prep-gate-cli-r2` | SOW-01 says already landed, `restaufwand: 0`; base `43ffedb0` is an ancestor | C4 | File closeout; no merge or branch work. |
| `merge-prep-voice-cast-002-r2` | SOW-01 says already merged/nothing to land; base `43ffedb0` is an ancestor | C4 | File closeout; any remote-ref retirement belongs to the already-governed archive process. |
| `production-baked-cover-contract` | SOW-04 old head `575fbc04`; 8 of 13 changed files are exact in the session and 5 have evolved | C3 | Close stale branch handover; ProductionRun/artifact contracts own current poster-chapter qualification, not a blind cherry-pick. |
| `production-verification-census` | SOW-02 records RULING-397 rejection; RULING-398 D1 is active at exact `2f2de9e4` | A1 | **Do not close.** D1 files SOW-03, then D2-D9 remain the sole current production recovery. |
| `productionrun-lifecycle-design` | SOW-01 design complete; implementation not claimed | C3 | Design delivered; RULING-382/RULING-384 own one shared lifecycle after RULING-383. |
| `profrod-site` | SOW-04 is an old DuckTyper sequencing hold behind covers; covers are already shipped and RULING-395 owns current ProfRod HUD chrome | C3 | Close the stale cross-repo charter; any website work belongs to its own repo/project, any video chrome to RULING-395. |
| `prop-variation-grammar` | SOW-12 old head `5ef46e33`; current session contains Archivist/Periscope assets, frozen data regions, dispatch and behavioral tests | C1 | Tranche represented; close the old eyes/merge hold and grade current use only in fresh production packets. |
| `quackster-variant-ingress` | SOW-22 old head `4af627d2`; PR #80 closed; 7 changed files are exact and 6 evolved in the current session | C2 | Close the old PR/proof chain as superseded by reconciled current bytes; D9 must grade current Quackster speech, not the old contact sheet. |
| `rasa-episode` | SOW-30 head `65971f97`; all three changed files are byte-identical in the Master session, which also records `01c8ee56` Rasa reconciliation | C1 | Outro implementation represented; close the old render wait and obtain fresh whole-E04 acceptance only under D9. |
| `rasa-hud` | SOW-15 explicitly retires the 58.848-second narration path; old `f9128c55` is unmerged and largely absent/evolved | C2 | Close rejected prototype; RULING-395 owns the new pure-video daily HUD. |
| `recraft-character-identity` | SOW-06 old blink contact sheets exist; pilot head is not integrated and one of two changed scripts has evolved | C2 | Close old evidence without promotion; future identity work starts from current approved catalog bytes. |
| `runtime-obstacle-geometry` | SOW-01 design complete; current session landed runtime-emitter/cast repair, but RULING-397 proves world-prop projection remains uncovered | C3 | Design delivered; D5 owns the exact remaining shared projection/painted-envelope repair. |
| `sa-media-restructure-recon` | SOW-01 historical taxonomy recon; `sa-media-restructure` is already `CLOSEOUT` and doctor symlink work is `SHIPPED` | C4 | File closeout; do not reopen media migration. |
| `sa-site` | SOW-04 is explicitly out of scope for a DuckTyper-seated build | C4 | File closeout; route any real site work to the correct project. |
| `sfx-vault` | SOW-26 Phase-0 head `0ca22216`; all nine changed files are byte-identical in the Master session | C1 | Phase 0 shipped; close this chain and leave semantic SFX intent/bus work to RULING-387 after RULING-383. |
| `six-output-acceptance` | SOW-01 inventory/packet design; no six accepted outputs claimed | C3 | Design delivered; RULING-382 owns the actual 2+2+2 acceptance after engine release. |

## 4 — Consolidated architecture DAG

Closing a research or historical chain does not erase its valid product
requirement. Those requirements have exactly these durable homes:

1. **Current release recovery:** RULING-383 → RULING-397 → RULING-398 D1–D9.
2. **Production kernel and cadence:** RULING-382 and RULING-384 — one
   ProductionRun, released engine/content-plane split, StoryPackage bundle and
   2+2+2 then ten-bundle qualification.
3. **Writers room and character system:** RULING-385, RULING-386,
   RULING-388 and RULING-389 — one TypeScript creative owner, governed story
   grammar, character participation/memory and prototype retirement.
4. **Sound:** RULING-387 — shipped Phase-0 catalog first, semantic intent and
   one shared episode/HUD bus only after the engine gate.
5. **Static comic flagship:** RULING-390 — shared production-owned static
   kernel, grammar/catalog and two real accepted decks.
6. **Daily AI-library HUD video:** RULING-395 — video only, no PDF or
   individual-image product, using the released engine and shared production
   lifecycle.
7. **Verification:** RULING-396 — the future canonical manifest/lane contract,
   including the RULING-397 skyline and viewport historical REDs after
   RULING-383 closes.

No closed historical row is independently redispatched. A future
implementation packet cites its owning ruling above and current code bytes,
not the old stream branch.

## 5 — Master grunt-work packets

RULING-398 remains first and forbids item switching. Master therefore performs
no board-closeout batch during D1–D9 unless the operator explicitly reorders
the active packet. Once authorized, Master executes exactly one batch at a
time under the same 60/90/120-minute evidence clock:

1. **B1 — zero-work closeouts:** all C4 rows.
2. **B2 — represented-component closeouts:** all C1 rows.
3. **B3 — retired-evidence closeouts:** all C2 rows.
4. **B4 — delivered-design closeouts:** RULING-381/382/383-related C3 rows.
5. **B5 — delivered-design closeouts:** RULING-384–395-related C3 rows.

For every row Master must:

1. resolve the exact predecessor path from section 3, not an ambiguous alias;
2. re-fetch org and DuckTyper and verify the cited SHA/PR/current-byte claim;
3. mint a new uniquely named successor SOW; never rewrite a predecessor;
4. set `status: CLOSEOUT`, `lifecycle: CLOSEOUT-RECORD`,
   `requested_by: "ruling: RULING-399"`, and
   `resolved_by: "ruling: RULING-399"` through ZEO-owned authoring verbs;
5. state whether the outcome was represented, retired-unaccepted,
   design-delivered, already-complete, or out-of-scope;
6. state the durable ruling that owns any transferred product obligation;
7. self-lint every file, then run the corpus collision/open-tail gate;
8. commit only the explicit batch paths with flat prose and correct Master
   trailers; and
9. publish through the normal gate and verify trusted-remote containment.

A closeout file must never say an operator accepted an artifact unless an
explicit recorded verdict exists. A component may be called represented only
where section 3 names current-byte proof. No old stream code is cherry-picked
merely because its closeout is being filed.

## 6 — Board and accountability acceptance

This ruling is complete when:

- the 41 C1–C4 rows each have one linted, remotely durable append-only
  `CLOSEOUT` successor matching section 3;
- `production-verification-census` alone carries the active D1–D9 recovery
  until RULING-383 closes;
- the regenerated board has zero DuckTyper `FINDING` or `HELD` rows from this
  census;
- any genuinely new implementation work appears only under one of the seven
  architecture homes in section 4; and
- Master supplies per-batch HEAD/status/receipt/remote evidence under
  RULING-398 rather than narrative completion claims.

**DISPOSITION: 41 HISTORICAL FINDING/HELD CHAINS ORDERED TO APPEND-ONLY
CLOSEOUT; ONE ACTIVE RULING-383 RECOVERY RETAINED; POST-RELEASE WORK
CONSOLIDATED INTO SIX PRODUCT PROGRAMS PLUS ONE VERIFICATION PROGRAM; MASTER
EXECUTION REDUCED TO FIVE EVIDENCE-CLOCKED FILING BATCHES.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-29. Close the record without
falsifying the product.
