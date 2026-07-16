SOW — Phase MS · Materializer Split — Master Implementation Guide Rev C
Status: 🟢 ACTIVE & AUTHORITATIVE for Phase MS. Supersedes Rev B and the Rev A handoff. Reconciled against the T10 FINAL as-built SOW and live bytes (sa_ov2.txt, sa_refresh.txt). Live tree wins over this doc. SOW Rev 24 still governs outside MS.
0. Changelog vs Rev B (what just changed)

SCHEMA_VERSION = 8, and MS did not bump it. T10's phase-e7-auto-variety bumped 7→8 to add a required ResolvedBackground.seed, and regenerated minimal-ir.json + goldens to v8. Rev B's "MS owns the single 7→8 bump" is dead — that bump is spent.
Regression I shipped: phase-ms-08-test-support's strict-episode.ts SEED pins schemaVersion: 7 and backgrounds without seed → it now fails the real CompiledEpisodeSchema (z.literal(8) + required seed). Fix = phase-ms-08-test-support-fix-2 (below). Note: typecheck stays green (the as unknown as CompiledEpisode cast hides it); only npm test (the runtime .parse) goes red.
The E6/T10 gate is LIFTED. T10 is committed, tree clean. OV + the flip are unblocked from the other side. The T10 Claude's §9.1 relay ("layer onto live v8 or go 8→9; golden regen must start from v8 or it clobbers seed") is received and adopted.
Materialize-chain correction: the live chain is six stages — 05.4-narrate-code → 05.5-translate → 05.65-extract-video-audio → 05.6-synth → 05.7-align → 05.8-retime (live 05-materialize.ts run order; T10 §2 lists synth before extract — re-confirm exact order at flip, bytes win). There is no 05.9-music-bed in runMaterializationStages — Rev B/Master-Guide were wrong. Music-bed's live home must be re-confirmed before the flip (the materializer's music-bed/ module exists from MS-07j/k, but the compiler chain doesn't call it).
No-impact confirmations: @sa/atmospherics (the 02-validate refactor target) is compile-side; the materializer doesn't import it. "acts" added no top-level IR field (stays debug.acts + moment.act). CompiledEpisodeSchema top-level shape is unchanged (7 fields).

1. MS ↔ T10 relay — RECEIVED, gate lifted
T10/E6 is shipped and committed; nothing of theirs is in flight. MS adopts the relay: the schema is at 8; OV will not re-bump 7→8 — it adds an optional sourceCard? to overlayVisual and bumps 8→9 (the additive-bump convention T10 itself used for seed). Any MS golden regeneration starts from live v8 (002, minimal-ir.json) so it never clobbers ResolvedBackground.seed. MS still owns the flip seam (05-materialize.ts / runMaterializationStages) and will keep its work additive until then. Nothing MS does touches the code-block dispatchers, episode-visuals/codeblocks, or T10 fixtures.
2–4. (unchanged from Rev B) Diagram · doctrine · as-built MaterializeStage<TStats> architecture
Build to the as-built (mutate-in-place + return stats; flat optional MaterializeCtx; runStages fixed-order; per-stage modules; one barrel surfaces loadDeps/processTimeline; ports à la carte). Tarballs only. verify.sh runs the FULL gate (typecheck + lint:ci + test). Persistent unrelated reds (studio/voice/preview) stay out of scope.
5. IR ground truth — v8
SCHEMA_VERSION = 8. CompiledEpisodeSchema = { schemaVersion: z.literal(8), meta, moments[], audioTimeline[], stageTimeline[], debug, warnings[] }.strict() (top-level shape unchanged).

ResolvedBackgroundSchema = { variant, palette, opacity:0–1, subvariant?, seed: int≥0 }.strict() — seed is REQUIRED (T10 auto-variety; renderer consumes it instead of re-deriving). Appears in cover.background, moment.visual.background, and environment stage events.
minimal-ir.json@8: cover seed:999; moment + environment seed:3318641121. This is the strict-fixture seed-of-truth — copy it verbatim into makeStrictEpisode().
StageEvent now includes codeBlockVisual (lines, mode, theme, panel, dimPrevious, skipLines?, narrations?, span?:"act", durationMs + base). Not needed by the strict fixture (its stageTimeline is environment-only).
OverlayVisualEventSchema (v8, line 974) — still only {kind, overlayKind, resolvedPath, position, size, durationMs}.strict(); no source-card content. OV finding holds.
Mirror lesson stands: timelines are discriminatedUnion("kind", …), never plain z.union.

6. Cut ledger (new row)

phase-ms-08-test-support-fix-2 (ready to cut; pending tool recovery) — bumps strict-episode.ts's SEED from v7 to the verbatim minimal-ir.json@8: schemaVersion → 8; seed:999 on cover.background; seed:3318641121 on moment.visual.background and the environment background. Four edits; makeVoiceEvent/makeVideoHumanEpisode/makeStrictEpisode unchanged. Content-gated replace (skip if file contains seed: 999; replace if it contains schemaVersion: 7; else fail loud) — formatter-tolerant, no byte-sha. Full-gate verify.sh. By construction strict-episode.test.ts's three parse cases flip to green; the gate/extract tests never parsed against the schema and are unaffected.

7. Cache-key preservation + warm-cache gate (unchanged)
Namespaces byte-identical; video-audio sha256(mp4Bytes)→…/video-audio/<sha>.wav pinned by the extract guard. The warm-cache harness sums stats.apiCalls; flip-time generalization to also count extract's ffmpeg via its outcome tally (Σ apiCalls + Σ extract.ran) still stands.
8. video-human (unchanged finding + the live blocker)
isVideoTarget = kind==="voice" && audioSource==="video"; key sha256(mp4Bytes); align.applyVideoTranscript fills text only when empty (so text:"" is correct). LIVE BLOCKER: recordings/rod/intro.mp4 + closing.mp4 missing — operator renames/provides, then materialize twice for the live end-to-end proof.
9. resolve-overlays / OV — re-planned for v8
Finding holds (overlay event carries only resolvedPath; content dropped at 05-emit line 732). Decision B adopted, version-corrected:

OV-1 — add optional sourceCard? to OverlayVisualEventSchema mirroring the confirmed SourceCardContent = {outlet?, theme?, verified?, title?, authors?: string[], arxivId?, handle?, displayName?, text?, timestamp?, avatar?}; bump 8→9 (additive). Regenerate 002/minimal-ir.json from live v8 (preserve seed).
OV-2 — 05-emit (line 732) carries the content through + the existing sourceCardCacheKey (hashed over those fields in fixed order with CARD_STYLE_VERSION; never recompute).
OV-3/OV-4 — port to a MaterializeStage (ctx.renderSourceCard, never import @sa/image); relocate the orchestrator call.

10. The MS-08 flip — gate lifted, chain corrected
Point runMaterializationStages (packages/episode-compiler/src/stages/05-materialize.ts) at runStages(ctx). Preserve the six-stage live order: narrate-code → translate → extract-video-audio → synth → align → retime (re-confirm exact synth/extract ordering against live bytes at flip). Open question to resolve first: where does music-bed run today? — it's not in runMaterializationStages; confirm before the flip so the materializer composition matches reality. HARD gate: warm 0-API/0-ffmpeg + IR byte-identical. Needs the v8 strict fixture (fix-2) and the video-human fixture (§8 blocker). No longer E6-gated.
11–15. (carry forward) MS-09/10 · installer contract · lessons · sequencing · verify-before-trust
New lesson: a shipped fixture pinned to a literal schemaVersion went stale when a parallel track bumped the schema. Seed fixtures from the live minimal-ir.json, and after any cross-track schema bump, re-verify every shipped fixture. Verify-before-trust additions: SCHEMA_VERSION = 8; ResolvedBackground.seed required; re-confirm music-bed's home before the flip; OV is 8→9.
Next actions (now unblocked): (1) ship fix-2 to clear the regression; (2) re-dump 05-materialize.ts full body + where music-bed runs + current 002; (3) cut OV-1 (8→9) against makeStrictEpisode()@8; (4) OV-2/3/4 → flip → MS-09.