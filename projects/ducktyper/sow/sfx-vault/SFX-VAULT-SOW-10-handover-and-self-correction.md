---
sow: sfx-vault
rev: 10
n: 10
schema_rev: 16
project: ducktyper
created: 2026-07-24
updated: 2026-07-24
supersedes: 9
status: HANDOVER
lifecycle: HANDOVER
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 09074bb
last_head_work_repo: 12545701
issue_first: true
resume_cost: 4
standdown_cause: CONTEXT-DEGRADED
standdown_ground: >
  Three self-inflicted errors in five blocks, each caught by a check rather than by me,
  each the same family (a rule or a claim applied more confidently than it was verified):
  (1) SV-WIRE-37 - I wrote a shrink guard that forbade ANY line decrease while citing
  CLAUDE.md §4, whose actual rule is "more than ~half AND shrinking wasn't the intent";
  it correctly refused the very edit it existed to make. (2) SV-WIRE-38 - patch v2's
  header documented three comic-slides changes and its body shipped two; the missing
  import was TS2304. (3) SV-FIX-40 - I diagnosed that failure as "one missing import",
  stated it confidently, and was wrong: the import landed and 7 errors remained, root-
  caused at SV-DIAG-41 to @sa/core's SfxTrack, a site I had declared dead code after
  checking its dependency direction and never its USAGE - presence-vs-behavior, the
  exact error class this stream escalated a ruling about. Work delta this incarnation is
  high and non-zero (see ledger; 2 SOWs filed and landed, 586 files ingested, one ruling
  round-trip answered as RULING-074, four seam components built and proven). The
  remaining act is a contract-shaping decision across a package boundary at 01:00 local,
  which is the wrong thing to push through this pattern. Per RULING-075 §2 the tells are
  named and falsifiable rather than "the session is long".
next_three_acts:
  - "FIX THE LEGACY/MOMENT VOCABULARY SPLIT (the only thing between here and a green gate). In content-collections.ts: keep `const SfxTrackEnum = z.enum(SFX_NAMES)` for MomentSfxSchema, and add a FROZEN `const LegacySfxTrackEnum = z.enum([\"data_blip\",\"explosion\",\"typewriter\",\"pop\"])` used ONLY by LegacyPanelDataSchema's `sfx:` field. In packages/comic-slides/src/schemas/index.ts REVERT SfxTrackSchema to its hardcoded four (git diff shows the exact prior bytes) and drop SFX_NAMES from its import. Ground: the slide/panel format is DEPRECATED (content-collections.ts header, MOMENT_FORMAT_SPEC §0), so its vocabulary is frozen with it; @sa/core's SfxTrack (the PanelData prop type behind all 7 TS2345s) then needs no change and no new dependency edge. Verify: npm run typecheck --workspace @sa/comic-slides -> PASS."
  - "GATE AND COMMIT THE SEAM AS ONE COMMIT. `make verify-full` at full depth (watch lint:ci: patch v2 rewrote 04-resolve.ts's @sa/episode-ir import into one long sorted line that typechecks but may fail prettier - reformat if so). Then commit BY EXPLICIT PATHSPEC: Makefile, content-collections.ts, packages/episode-ir/src/constants.ts, packages/episode-ir/src/sfx-library.generated.ts, packages/comic-slides/src/schemas/index.ts, packages/episode-compiler/src/stages/04-resolve.ts, scripts/generate-sfx-enum.mjs. NOT package-lock.json (foreign), NOT packages/assets/public/sfx (a symlink, and gitignored territory - check). This is the shared-contract increment: RULING-008 A1 requires it lands alone, gated, drift check in the same commit, and gets Master's merge word. Push: git push -u origin feat/sfx-vault-2 (NEVER bare - the branch tracks origin/main)."
  - "BUILD AND RENDER FIXTURE 932 - the DoD-4 proof this whole stream exists for. content/episodes/932-fixture-sfx-library.md, format: moments, frontmatter mirroring 930-fixture-weather-field.md. Story is designed and operator-approved in SOW-08/09 and §C below ('The Sound Test'). Then: make episode-render slug=932-fixture-sfx-library, and put the mp4 in front of the operator's eyes AND EARS - that render is also the RULING-074 §4 ear-check for the four anchors, so ask specifically whether data_blip/typewriter/pop sound right and whether the explosion placeholder is acceptable until Sonniss lands."
cites: [RULING-074, RULING-067, RULING-043, RULING-008, RULING-019, RULING-075, RULING-052, RULING-058]
ledger:
  - claim: SELF-CORRECTION-SOW-09-claimed-SHIPPED-on-presence-when-the-charter-DoD-demands-a-render
    state: FINDING
    commit: 60d7a52
    check: "SOW-09 ledger entry 1 bound SHIPPED to manifest resolution (590 entries, every file present on disk). That is PRESENCE. My own charter (ducktyper/sow/sfx-vault/Charter-SFX-VAULT-build-sa-sfx.md, DoD-4, read at bytes for the first time this session at block SV-REC-30) requires: 'One end-to-end proof: a curated Kenney sound referenced from a fixture episode, rendered, audible in the output (behavior, not presence - RULING-003 amendment 1 applies)', and closes 'The library is only real when an author can name a sound and the render proves it played.' The operator raised exactly this. The overclaim is mine, it is the banned middle ground (a real check narrower than the claim), and it was avoidable by reading my own charter before filing. SOW-09's bytes stand as filed (append-don't-revert); this entry is the correction of record. Increment one is NOT shipped: it is INGESTED and INDEXED, with the render outstanding as act 3 above."
  - claim: link-sfx-target-built-and-the-staticFile-path-resolves-end-to-end
    state: FINDING
    commit: 12545701
    check: "patch-link-sfx-v1.py (sha256 964e2aef39cc7be8a98de881e603a8b64edae9de3c0576c402a8397d2c0669b7) added the target, +12 Makefile lines, anchors exact-once, idempotent. make link-sfx -> packages/assets/public/sfx -> /Users/riverar/Documents/SA_Media/sfx. BEHAVIORAL proof, not existence: test -f packages/assets/public/sfx/library/casino-audio/card-fan-1.ogg -> present THROUGH the symlink, so a manifest `file` value IS the staticFile() path with no translation layer. UNCOMMITTED - see §D."
  - claim: twelve-sounds-curated-eight-for-the-fixture-and-four-anchors-remapped-to-real-bytes
    state: FINDING
    commit: 12545701
    check: "curate-sfx-v2.py (sha256 652c38e100f69bcafec6db0757ccd0cdd8b4b6e509784e85c71ea6652d8f329d) --curate: promoted 8, remapped 4 anchors, curated total 12 (expect 12) PASS, UNRESOLVED curated 0 PASS, entries 590 unchanged PASS. RULING-074 §4 discharged for 3 of 4 anchors (data_blip->digital-audio/pepsound1, typewriter->interface-sounds/tick_001, pop->ui-audio/click1) pending the operator's ear at the render. ESCALATION RECORDED, not swallowed: Kenney ships NO explosion (0 hits for 'explos'/'boom' across all 586 - it is a UI/foley library); explosion is mapped to impact-sounds/impactglass_heavy_000 as a FLAGGED PLACEHOLDER whose reason is written into the manifest entry itself (`placeholder:` field), honest source is Sonniss at increment three. The charter names this case as an escalate ('any existing SFX_NAMES member with no plausible manifest mapping'). Harmless today: grep of content/episodes + content/protocols shows NOTHING references explosion (data_blip/pop/typewriter are referenced and all three got plausible mappings)."
  - claim: the-generated-enum-seam-built-and-its-drift-gate-proven-green
    state: FINDING
    commit: 12545701
    check: "scripts/generate-sfx-enum.mjs (sha256 4d0ec83d9f68aa3436afcbf2be68fb72bd870d6666b4b6e11d5991b006c5cab0) emits packages/episode-ir/src/sfx-library.generated.ts carrying BOTH SFX_NAMES and SFX_FILES from one source, so a name cannot exist without a path; it verifies every curated file is on disk BEFORE generating (a curated sound with no bytes is the silent-404 it exists to prevent). make sfx-enum -> 12 ids, all verified. make sfx-enum-check -> 'OK - 12 curated ids, committed == generated', and it stayed green across two subsequent failing typecheck runs (block SV-FIX-40), so the drift gate is independent of the wiring defect. Wired into make verify as step [1b/6]. This is RULING-008 F3's chartered mechanism and RULING-067 §3c's manifest-backed fail-closed registry."
  - claim: the-resolver-defect-fixed-string-template-replaced-by-a-fail-closed-map-lookup
    state: FINDING
    commit: 12545701
    check: "04-resolve.ts:274 built `audio/sfx/${s.name}.mp3`, which named files that DO NOT EXIST (data_blip's asset is blip.mp3; nothing lives at audio/sfx/ at all - the dir holds .gitkeep + a 62-byte README). That is the class of RULING-043 §2's mid-render hard-404 at frame 2916 that burned 40% of an EP01 render. Replaced by resolveSfxFile(), which reads the generated SFX_FILES map and THROWS at compile time on an unknown id - fail-closed per RULING-067 §3c, so an unknown sfx is a hard error at compile, never a silent miss and never a mid-render 404. @sa/episode-compiler typechecks PASS. NOTE: the 043 §2 rider (a missing OPTIONAL sfx must render TO COMPLETION silent while preflight warns) is NOT discharged by this - it needs its own fixture beat; carried forward."
  - claim: the-wiring-seam-is-BLOCKED-on-one-diagnosed-cause-with-the-fix-specified
    state: BLOCKED
    commit: 12545701
    check: "npm run typecheck: @sa/episode-ir PASS, @sa/episode-compiler PASS, @sa/comic-slides FAIL with exactly 7 errors, ALL TS2345, ALL one cause: PanelData.sfx types against `SfxTrack` from @sa/core/src/types.ts:10 (a hand-written 4-name union), while SfxTrackSchema now infers 12. Sites: ComicFull.tsx:65, ComicSlide.tsx:53, ComicSlideCore.tsx:66, comicFullDuration.ts:20, registry.ts:87, root.tsx:68, root.tsx:96. My error: I classified @sa/core's copy as dead by checking its DEPENDENCY DIRECTION (@sa/core depends only on @sa/motion) and never its USAGE - it is load-bearing for the LEGACY slide render path. Fix specified in next_three_acts[0]: freeze the legacy vocabulary at four (the slide/panel format is deprecated), let only the moment format take the generated enum; no new dependency edge, @sa/core untouched."
---
# SOW-10 - SFX-VAULT - HANDOVER: the seam is built and blocked on one diagnosed line, and SOW-09's SHIPPED was an overclaim

> **Created:** 2026-07-24 · **Last-updated:** 2026-07-24 · **Status:** HANDOVER (RESTING per RULING-052 §1)
> Supersedes SOW-09 and corrects it. Carries RULING-075 §1's three stand-down fields.

## A. The correction first, because it is the part that matters

SOW-09 filed increment one as `SHIPPED` on the strength of 590 manifest entries all resolving to
real files on disk. That is **presence**. The operator stopped me and named the standard: a
feature ships when a fixture renders it and you can watch the video. Reading my own charter for
the first time this session, that standard is **DoD-4, written for this stream on 2026-07-15**:

> One end-to-end proof: a curated Kenney sound referenced from a fixture episode, rendered,
> audible in the output (behavior, not presence — RULING-003 amendment 1 applies).
>
> *The library is only real when an author can name a sound and the render proves it played.*

I had been running on handoff paraphrase and had never read the charter's bytes. The overclaim is
the banned middle ground this stream escalated a whole ruling about — a real check, narrower than
its claim — committed by the stream that should have been most alert to it. SOW-09 stays as filed;
this is the correction of record. **Increment one is INGESTED and INDEXED, not shipped.**

## B. What is actually built (all of it verified, none of it committed)

Four of the five things between 586 inert files and an audible render now exist:

1. **`make link-sfx`** — the missing symlink. `packages/assets/public/sfx → $SA_MEDIA_ROOT/sfx`,
   chosen so a manifest `file` value *is* the `staticFile()` path. Proven by resolving a real
   file through the link, not by the symlink's existence.
2. **12 curated sounds** — 8 for the fixture across 5 packs, plus the 4 anchors remapped onto real
   library bytes (RULING-074 §4), which retires the ElevenLabs credentials checkpoint entirely.
3. **The generator + drift gate** — `make sfx-enum` / `sfx-enum-check`, the latter inside
   `make verify`. RULING-008 F3's chartered mechanism, and the shape RULING-067 §3c ruled: a
   manifest-backed registry resolving fail-closed, not a frozen enum and not an open picker.
4. **The resolver defect fixed** — the `audio/sfx/${name}.mp3` template named files that never
   existed. That is the class of the mid-render 404 in RULING-043 §2.

Three hand-copied enum sites collapsed into imports of one generated source. The fifth
(`@sa/voice`'s `SFX_LIBRARY`) is genuinely dead — no call sites; the live path is
`SfxDispatcher` → `SafeAudio` → `staticFile`.

## C. The fixture, designed and ready to write

**932 — "The Sound Test."** Quackster demos a machine that judges whether an answer came from a
human or an agent, and announces its verdicts aloud. Prof Rod feeds it two answers to the same
question. It clicks (`interface-sounds/click_001`), shuffles (`casino-audio/card_shuffle`),
deliberates in three low tones (`digital-audio/lowthreetone`), chimes
(`interface-sounds/confirmation_001`) — and delivers the same triumphant verdict in **two
different voices** (`voiceover-pack/female_you_win`, then `voiceover-pack/male_you_win`). Mator
asks the only question that matters: *"…what did it actually measure?"* Error tone
(`interface-sounds/error_001`). Prof Rod closes his notes (`rpg-audio/bookflip1`).

The twin-voice beat is not decoration: it **is** the id-contract test. Those two ids collided
under the old form — 44 of them did — and if they ever collapse again the joke stops working and
you hear it. Five packs in one render means a resolver fallback shows up as an obviously wrong
sound rather than as silence. Add one beat referencing a *missing optional* sfx and the render
also discharges RULING-043 §2's rider (renders to completion silent, preflight warns).

## D. Durability — read this before assuming the work is lost or safe

**The work repo tree is DIRTY and UNCOMMITTED**, deliberately: the gate is red (§B item 5's
BLOCKED entry), and committing past a red gate violates APPLY ≠ COMMIT. Modified:
`Makefile`, `content-collections.ts`, `packages/episode-ir/src/constants.ts`,
`packages/comic-slides/src/schemas/index.ts`,
`packages/episode-compiler/src/stages/04-resolve.ts`. Untracked:
`packages/episode-ir/src/sfx-library.generated.ts`, `scripts/generate-sfx-enum.mjs`,
`packages/assets/public/sfx` (symlink). Also ` M package-lock.json` — **foreign, not ours**;
RULING-074 §5 fixed the backfill at the trunk and it is clean after a freshen.

**The mitigation is that every mutation this session came from a fingerprinted script**, so the
entire state is reproducible from a clean tree in five commands. Shas, in order:
`patch-link-sfx-v1.py` 964e2aef…, `curate-sfx-v2.py` 652c38e1…, `generate-sfx-enum.mjs`
4d0ec83d…, `patch-sfx-wiring-v2.py` 2fa37f81…, `patch-comic-slides-import-v1.py` 1e8bd6a8….
The vault side (`SA_MEDIA_ROOT/sfx/`, 586 files + manifest) is NOT in git at all and is durable
only as disk; its content anchor is the manifest sha256 recorded in SOW-09, now changed by
curation — re-record it after the next manifest write.

## E. Carry-forward

- **RULING-043 §2's rider is not discharged** — the missing-optional-sfx-renders-silent proof.
  Fold it into 932 as one beat.
- **`@sa/sfx` does not exist yet.** SOW-01 §D.4 designs it (barrel over `types.ts` + `manifest.ts`,
  Zod-validated loader mirroring `music/src/manifest.ts`'s fail-closed contract, resolve-by-id,
  **no picker**). The generator currently reads the manifest directly; that is the interim shape,
  and `@sa/sfx` is where it belongs once the seam is green.
- **`@sa/core`'s `SfxTrack` and `@sa/voice`'s `SFX_LIBRARY`** stay hand-written. Recorded for the
  seat that owns them; not this stream's to change (circle of control, and one is dead).
- **Sonniss (609 sounds, 9 bundles, 26GB)** is increment three, archived at
  `SA_MEDIA_ROOT/archives/sonniss/`. It is where a real `explosion` comes from.
- **Instrument label drift:** all three ingest scripts print a banner reading `SFX INGEST v1`.
  Cosmetic; the sha is the identity; fix in any v4.
- **`sow-lint` prints `v0.4`** while the boot docs say v0.5.0. Recorded, not chased.

Channel audit: all decisions, findings, the escalation, and the self-correction this session are
filed in this SOW chain. Exceptions: none.

## F. Resume pointer

- Worktree `feat/sfx-vault-2` @ **12545701** (freshened twice this session per RULING-058 A3;
  `make verify-full` was green at that base before my edits).
- **NOTHING OPEN** at the ruling layer. RULING-074 answered the id-contract fork and is cited.
- The three literal next acts are in the frontmatter. Act 1 is ~10 lines across two files and has
  its ground stated; act 2 is a gate and one pathspec commit; act 3 is the render this stream
  exists for.
- HAZARD unchanged: the branch tracks `origin/main` — always `git push -u origin feat/sfx-vault-2`.
- To the next incarnation: read the charter's bytes before you file anything. I did not, for a
  whole session, and filed a SHIPPED against a bar I had never read.
