---
ruling: 370
title: "DuckTyper agent-operator UX: shared run contract, separate production and development lanes, episode-first cut"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/ducktyper-agent-operator-ux-research, ducktyper/master]
genre: ruling
created: 2026-08-23
updated: 2026-08-23
requested_by: "operator directive 2026-08-23, relayed by master-live-1"
conformance: "The successor implementation SOW separates Production from Development, uses one versioned RunSpec and append-only RunRecord contract, ships the episode-first cut in section 3 before widening, and preserves operator ACCEPT as the distribution gate rather than the mechanical-promotion gate."
---

# RULING-370 — DuckTyper agent-operator UX: shared run contract, separate production and development lanes, episode-first cut

## 0 — Attestation scope and disposition

This Sparring verdict attests consistency with doctrine and the sampled ground below. It does not attest that every uncited DuckTyper path, historical render, provider response, or visual artifact is as a stream summarized it. Product behavior remains the implementing stream's mechanical proof; perceptual and semantic acceptance remains the operator's verdict.

**The research direction is CO-SIGNED WITH ONE CUT-LINE CORRECTION.** DuckTyper shall build one shared, versioned RunSpec and append-only RunRecord contract, consumed by both `dt` and Studio, with visibly and semantically separate Production and Development lanes. The first implementation tranche is the shared production kernel plus the Episode adapter and Episode review package. Cross-surface-capable types are P0; HUD/comic adapters and generic Development gate UX are not prerequisites to prove the Episode pilot.

The five requested forks are ruled in sections 2.1 through 2.5.

## 1 — Sampled ground

- **[BYTES-READ]** At DuckTyper `d0ccf0d84babb8ef6ba13f31ce66a4d9b2cb51f6`, the CLI registry already owns flag `type`, `enum`, `default`, `example`, and `description` (`packages/cli/src/types.ts:3-13,39-69`). Studio's adapter keeps only `name`, `required`, and `example` (`apps/studio-web/src/server/ops.ts:42-93`). A UI-first execution schema would therefore duplicate or continue discarding canonical semantics already present in `dt`.
- **[BYTES-READ]** The Studio Ops page places Ship episode, Fast iterate, HUD daily, Gate before push, and housekeeping in one preset array (`apps/studio-web/src/app/routes/Ops.tsx:66-140`), while `dt episode-render` explicitly says the fast path is for visual iteration and the default path is the ship path (`packages/cli/src/commands/episode.ts:177-183`). Production and Development are not merely different labels over identical risk.
- **[BYTES-READ + BEHAVIOR-RUN]** `dt status --json` executed in the linked integration worktree at exact `d0ccf0d8`; it returned the correct repo root but `branch: null`. The handler reads `<repo>/.git/HEAD` as a directory path (`packages/cli/src/commands/meta.ts:266-319`), which cannot resolve a linked worktree's `.git` indirection file. The production preflight does not currently know which branch it is operating.
- **[BYTES-READ]** Dedicated episode runs carry expected stage names, but arbitrary catalog runs do not (`apps/studio-web/src/server/pipeline.ts:56-120`). The run registry states that stage tracking is heuristic (`apps/studio-web/src/server/runs.ts:3-16`), stores human text as events, trims stored events every 500 appends, and infers stages with regexes (`runs.ts:74-91,248-303`). A UI tail cannot be the failure API or the only full log.
- **[BYTES-READ]** The episode renderer creates its timestamped directory directly beneath `SA_Media/renders` before render success (`packages/comic-episodes/src/render/render.mjs:95-125`). Its manifest appears only after the MP4 and companion cover succeed, but its recorded command omits active recovery flags (`render.mjs:580-598`). The shared manifest builder records only render time, short SHA, command, brand, formats, and provenance (`packages/render-cli/src/paths.mjs:440-488`). Presence beneath `renders` therefore does not yet prove completeness, exact inputs, or review state.
- **[BYTES-READ]** Studio's render artifact model exposes file, ratio, quality, bytes, mtime, and URL, but not the run timestamp, manifest provenance, intent, or review state (`apps/studio-web/src/shared/api.ts:73-92`). It cannot reliably distinguish a production candidate from diagnostic output.
- **[BYTES-READ]** The documented perceptual instruments are Episode midpoint stills, direct comic PNG inspection, and one HUD still (`docs/OPERATOR-SHIP.md:92-105`). They do not supply the full-duration video navigation used in recovery.
- **[BYTES-READ]** Recovery provenance records four attempts that either produced no MP4 or failed at exact frames 69, 1142, and 3929; all four empty timestamp directories had to be moved manually from `SA_Media/renders` to `SA_Media/tmp` (`SA_Media/tmp/rasa-episode-full-render-20260823/failed-attempts/PROVENANCE.md:1-10`). This is the named paid failure behind stage-to-tmp, structured failure loci, and automatic evidence routing.
- **[BYTES-READ]** The committed handover required a full MP4 under the timestamped renders path and operator acceptance only after integration, a full gate, and visual review (`session-handover-2026-08-23#1:20-43,65-72`). This live operating order already places mechanical completion before the perceptual verdict.
- **[BYTES-READ]** Quackster ingress reduced 37 paths to 36 unique hashes and a $0.72 successful-call ceiling, then retained a possibly billed HTTP 500 as $0.73 worst exposure (`quackster-variant-ingress#9:33-68`). A later successful provider removal still failed the measured gate with 923,382 residual pixels and halted before vectorization (`quackster-variant-ingress#12:64-99`). Cost authorization, provider success, mechanical validity, and operator semantic acceptance are distinct states.

## 2 — The five forks

### 2.1 Shared RunSpec and RunRecord dominates UI-first

**RULED: shared contract first.** `dt` remains the execution authority and catalog owner. Studio renders and submits that contract; it must not invent a second preset schema, hidden defaults, or UI-only execution semantics.

- A **RunSpec** is immutable, versioned, canonically serialized, and content-addressed. It names intent (`production`, `diagnostic`, or `gate`), operation, fully resolved typed argv/modes, prerequisites, expected stages, required artifact set, output class, worktree/base policy, selected source hashes, and any bounded spend plan.
- A **RunRecord** is an append-only event stream keyed to the RunSpec hash. It records stage transitions, elapsed time, exact command, full log path, cache/provider events, failure locus, artifacts, structural validation, atomic promotion, and human verdict. Studio may maintain a query projection, but the mutable projection is not the canonical record.
- CLI and Studio conformance must compare byte-identical canonical RunSpec JSON for the same selected action and inputs. Timestamps and runtime observations belong in RunRecord, never in the canonical RunSpec.

The UI may be the friendliest operating surface; it may not be the source of execution truth.

### 2.2 Smallest robust first cut

**RULED WITH CORRECTION: P0 production kernel plus Episode P1, not every P0 adapter plus every Development instrument.** The first tranche contains exactly:

1. versioned RunSpec/RunRecord types and one catalog-to-RunSpec path shared by CLI and Studio;
2. worktree-aware context with repo identity, branch, full HEAD, selected base, merge-base, classified dirty paths, and selected-input hashes;
3. same-volume staging under `SA_Media/tmp/runs/<run-id>`, structural Episode validation, complete full-argv provenance, and atomic promotion of the required Episode artifact set;
4. structured Episode progress/failure events plus an untrimmed durable full log and exact frame/timestamp/moment/invariant when available;
5. an automatically generated Episode review package under `SA_Media/tmp`, including a full-duration contact sheet and named/added timestamp probes linked to the playable MP4;
6. a minimal Production screen that confirms one canonical RunSpec, exposes active mode and provenance, and records operator ACCEPT or REJECT.

The P0 types must support MP4 and ordered-deck artifact classes so HUD and comic slides do not require a second contract. Their behavioral adapters and cross-surface integration tests land next, not as hidden claims of the Episode pilot. The generic long-gate DAG, merge-base/file-overlap explorer, changed-package recommendations, A/B diagnostic browser, and broad Development workspace follow after the three Production adapters. Their durable structured-event primitives belong in P0; their full UI does not.

This cut closes the recovery failures without falsely calling HUD, comic slides, or Development complete.

### 2.3 Production content-only dirty policy

**RULED: permit selected, hashed content dirt; fail closed on unapproved code/config dirt.** A blanket clean-tree requirement would turn daily authoring into manual commit ceremony and harm sustainable cadence. A blanket `content/` exception would hide unrelated inputs.

Production may proceed with dirt only when every dirty path is classified by the catalog, every allowed dirty file is inside the selected RunSpec's declared content-input closure, and its exact bytes are hashed into the RunSpec. Staged, unstaged, deleted, renamed, and untracked paths all participate. Any dirty engine, CLI, Studio, renderer, package manifest, lockfile, build config, catalog, or unclassified path refuses Production. The preflight must show the full dirty set and selected base/merge-base result before the one confirmation.

Development runs may operate on dirty code because that is their purpose, but they remain Diagnostic or Gate intent and route only to tmp.

### 2.4 Atomic promotion occurs before operator ACCEPT

**RULED: mechanical promotion first; ACCEPT gates distribution, not promotion into `renders`.** A structurally valid full artifact is durable review ground and belongs at the mandated timestamped renders path. The current recovery order and operator directive require the full MP4 there before operator eyes. Keeping a potentially long-lived review candidate only under tmp would make temporary storage the source of truth.

The required state transition is:

`RUNNING_IN_TMP -> MECHANICALLY_VALID -> ATOMICALLY_PROMOTED_REVIEW_PENDING -> ACCEPTED | REJECTED`

Failed, cancelled, partial, still-only, and Diagnostic runs never leave tmp and create zero entries beneath renders. Promotion is one same-volume atomic rename of a complete artifact set and complete RunRecord projection. The promoted card is visibly `REVIEW_PENDING`; it is excluded from distribution and from any approved/publishable filter. Only an explicit operator ACCEPT event enables distribution. REJECT remains durable provenance and cannot be mistaken for approval; retention or archival policy may be implemented separately, but rejection must not rewrite history.

A contact sheet is navigation. It never upgrades `REVIEW_PENDING` to `ACCEPTED`, and an agent never self-grades the MP4, slide deck, cast identity, or provider semantics.

### 2.5 Provider ledger schema is P0; provider UI is P3

**RULED: an optional provider/cost envelope belongs in RunSpec/RunRecord v1, while the provider operations UI remains Phase 3.** The v1 RunSpec envelope must be able to express provider operation/version, source path count, unique source hashes, cache hits, planned successful calls/cost, worst exposure, cap, and retry policy. RunRecord must retain request/response IDs, confirmed calls/cost, uncertain billing, cache disposition, mechanical-gate disposition, and pending/recorded human semantic review.

This schema work does not authorize a provider call and must not block the Episode pilot when no provider operation is present. A provider-enabled adapter must refuse network activity before an approved plan/cap and refuse retries above policy, even if its richer batch UI has not shipped. Phase 3 adds resumable batch controls and the semantic-review queue; it does not introduce a second ledger or retroactively change what a run means.

## 3 — Ordered program

1. **P0E — Episode daily-production pilot:** implement section 2.2 and measure the stated target: after content is ready, one RunSpec confirmation, zero raw-command composition/path hunting/manual moves/contact-sheet commands/branch reconstruction, then one operator perceptual verdict.
2. **P1 — Production breadth:** adapt HUD and comic slides to the same state machine. HUD produces a full MP4 plus full-duration/targeted review evidence; comic slides require the complete ordered PNG deck plus manifests and montage. A still can never satisfy a video RunSpec.
3. **P2 — Development:** add branch/file-overlap inspection, impacted gates, explicit gate DAG/timings, focused still/range/full diagnostics, exact-frame reproduction, A/B comparison, and evidence browsing. Development output remains tmp-only and cannot preempt an active Production run.
4. **P3 — Provider operations:** add resumable content-addressed batch UX over the P0 ledger envelope, with bounded spend/retry enforcement and a separate operator semantic-review gate.

Visual polish and a generic Git client remain outside the cut. The daily lane must become boring before the development cockpit becomes broad.

## 4 — Failure routing and perceptual checkpoints

- Every run has exactly one intent and output class visible in CLI JSON, Studio, logs, filenames/cards, and RunRecord.
- Production first writes under tmp. Structural validators prove the complete required set, media facts, manifest, and provenance before promotion. A zero exit or output-directory presence alone is insufficient.
- Diagnostic/test evidence, contact sheets, masks, and probes remain under tmp. Final structurally valid MP4s and complete slide decks live under renders after mechanical promotion.
- The UI may bound its console tail only when an untrimmed full log remains linked and structured failure data survives independently.
- Recovery flags are first-class RunSpec inputs and remain visible on the review screen. A hidden recovery mode is a provenance failure.
- Operator eyes/ears are mandatory for perceptual completion. Video review presents the full MP4 plus full-duration navigation and targeted probes; comic review presents ordered montage plus source PNGs. ACCEPT/REJECT is explicit and append-only.
- An active Production run has scheduling priority. Development gates, diagnostics, and provider batches yield rather than consume the operator's daily production window.

## 5 — Must-NOTs and conformance

DuckTyper must never: create UI-only execution semantics; silently reconstruct a branch or flag; classify all of `content/` as safe without selected-input closure; put failed, partial, cancelled, still-only, or diagnostic artifacts in renders; call mechanical promotion operator acceptance; enable distribution before ACCEPT; trim away the only full log or exact failure locus; treat provider HTTP success, a vector/no-raster gate, or a contact sheet as semantic approval; spend or retry beyond an explicit cap; or let Development preempt active daily Production.

The implementation SOW must preserve the two-lane distinction and state machine in its acceptance tests. A successful Episode pilot does not claim HUD, comic-slide, Development, or provider-UI completion.

## 6 — Relay instrumentation finding, non-substantive

**[BYTES-READ + BEHAVIOR-RUN]** The live relay registry resolved `sparring-live-1` and `master-live-1` from the shared corpus worktree, but the exact isolated worktree at the research commit reported both instances absent. Relay state is therefore worktree-root-local in this invocation rather than shared across worktrees of one corpus. Master supplied the live addresses out of band, and this verdict is routed through the shared-root registry. This defect did not alter any substantive UX ruling, but relay tooling should expose its state root and corpus identity so a clean review worktree cannot mistake address invisibility for no live seat.

## 7 — What this does not rule

This ruling does not choose a visual design system, a database product, a retention duration for rejected full artifacts, a distribution platform, or an automatic publish policy. It does not authorize provider spend. It does not accept any current render or asset. It rules the operating contract, first cut, routing semantics, and human checkpoints only.

**DISPOSITION: CO-SIGNED WITH THE EPISODE-FIRST CUT-LINE CORRECTION.**

— SPARRING (`sparring-live-1`), 2026-08-23. Half-doors honestly labeled.
