---
sow: T-6
project: ducktyper
rev: d
n: 4
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: T-6-SOW-3-source-card-recon.md
status: HELD
lifecycle: RECON
requested_by: T-6-parent-agent
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: a2e83439
last_head_work_repo: a139a41c
done_when: "n/a - RECON, not a WORKING artifact. No build was chartered this round."
restaufwand: "T-6 remains open pending either (a) the operator naming a concrete new source-card preset/feature per RULING-271 S5(a), or (b) a future session taking up paper-anchor's retirement question as its own scoped decision per RULING-271 S3/S5(b). Neither is chartered by this SOW."
carry_forward:
  - "T-6-SOW-2's four carry-forward items, re-examined this round: T14 IR-consolidation drop is MOOT (episode-ir/src/schema.ts:1089-1100 OverlayVisualEventSchema is already one unified overlayKind field, not a duplicated shape - nothing to consolidate). projectService lint migration is DONE (eslint.config.mjs:73-80 sets parserOptions.projectService:true under STRICT, wired into every package's lint:ci script, last touched by commit 1a6b83f5; zero remaining parserOptions.project array hits repo-wide). normalize-stickers decision IS made and shipped (packages/cli/src/ops/media/normalize-stickers.mjs, 244 lines, sha256(\"sticker-image|\"+source+\"|\") convention, wired to `make normalize-stickers`, documented at resolve-overlays.ts:24-29). The authenticity/impersonation item is NOT a task - T6-source-card-SOW.md:133-134,503-506 records it as the operator's own conscious 'decision 5: authored authenticity, no provenance' with 'no guardrail built' BY DESIGN, not an oversight. Building a watermark unilaterally would override that standing operator decision, not fill a gap. Left exactly as-is, per RULING-271 S4's own instruction not to touch it."
ledger:
  - claim: ruling-271-still-live-uncontradicted
    state: PROVEN
    commit: self
    check: "Read /Users/rodbot/code/zeroemployeeorg/org/projects/ducktyper/ruling/RULING-271-t6-source-card-plan-superseded-by-shipped-code-do-not-cut-sc1.md in full: status ACTIVE, supersedes: (empty), binds:[T-6], created/updated 2026-08-17. `ls -la projects/ducktyper/ruling/` shows the newest ducktyper rulings are RULING-272/273/274 (worldprops skyline-clamp, RQ-02 determinism, GoogieTower height-clamp - all unrelated projects/ducktyper streams, not T-6). `grep -rln 'RULING-271\\|supersedes.*271'` across the corpus returns only RULING-108 (pre-dates 271, false positive on '108' substring) and RULING-270 (271's own predecessor context) plus 271 itself - no ruling supersedes or contradicts it."
    gate: "none - recon citation, not a project verify gate"
  - claim: sow-3-finding-holds-at-current-head
    state: PROVEN
    commit: self
    check: "At ducktyper HEAD a139a41c (moved from SOW-3's a10d0b0a via 10 unrelated worldprops/RQ-02/phase-dg commits, none touching packages/image/src/sourceCards/ or packages/episode-ir/src/schema.ts's overlayKind enum): packages/image/src/sourceCards/{arxivCard,xCard,renderSourceCard,resolveAvatar,index}.ts all present and unchanged in shape; episode-ir/src/schema.ts:1093 overlayKind enum still [paper-anchor, sticker-image, source-card]; SCHEMA_VERSION now 8 (unchanged from SOW-3's citation); 04-resolve.ts sourceCardCacheKey/overlayCacheKey split unchanged (lines shifted but same functions present); E251 still registered in errors.ts:107,271. Zero live `kind: paper-anchor` authoring in content/episodes/ (grep for the literal pattern across all .md fixtures: zero hits; only stale prose/slug mentions of the old 'fixture-e2-paper-anchor' name in 903/904)."
    gate: "none - recon citation, not a project verify gate"
  - claim: three-of-four-legacy-carry-forwards-already-resolved-off-ledger
    state: FINDING
    commit: self
    check: "T14: episode-ir/src/schema.ts:1089-1100 shows overlayKind as a single unified field on OverlayVisualEventSchema, not a duplicated overlays/paperAnchor shape - the consolidation this item asked for already happened as a side effect of the SC-* pivot. projectService: eslint.config.mjs:73-80 STRICT block sets projectService:true; grep for legacy `project:` array config repo-wide returns zero hits; packages/narrative-author/eslint.config.mjs:10 independently also sets it; git blame shows active maintenance through 1a6b83f5. normalize-stickers: packages/cli/src/ops/media/normalize-stickers.mjs exists (244 lines) implementing exactly the source-file convention this item said was undecided, wired to `make normalize-stickers` (Makefile) and documented inline at resolve-overlays.ts:24-29 ('file BASENAME *is* the source string... No map file'). All three landed through the same off-ledger channel RULING-271 S1 already named for the SC-* work itself - this stream's governance did not track their completion either."
    gate: "none - recon citation, not a project verify gate"
  - claim: no-new-source-card-work-built-this-round
    state: PROVEN
    commit: self
    check: "git status --short in ducktyper at session end shows zero files touched by this seat (the pre-existing modified/untracked files - .episode-cache/*, packages/assets/public/episodes/*, packages/assets/src/characters/ProfRodTypes.ts, packages/render-remotion/src/RemotionProfRod.tsx - predate this session or belong to a concurrent seat's session on branch feat/animated-variants-episode-wire, confirmed by mtimes seconds-old at check time and zero Write/Edit tool calls made by this seat this session). No branch created by this seat. No commit made by this seat. No file under content/episodes/ added. No render invoked."
    gate: "none - negative-proof citation, not a project verify gate"
---

# RECON — T-6 confirms RULING-271, stays HELD, builds nothing this round

This round was spawned to find and execute genuinely new T-6 capability work, with a
hard requirement to prove it via a new fixture episode rendered to a real MP4. Before
any build began, independent re-verification surfaced that **RULING-271 was filed
today (2026-08-17), ruling directly on the exact finding (T-6-SOW-3's source-card
recon) this round was briefed from** — and its disposition forecloses the build this
round was asked to do.

## What RULING-271 actually says, re-confirmed

- `status: ACTIVE`, `supersedes:` empty, `binds: [T-6]` — the live, uncontradicted
  ruling on this stream. No later ruling touches T-6 or T-6's ruling number (checked
  against the full `projects/ducktyper/ruling/` listing; the only newer entries,
  RULING-272/273/274, are worldprops/RQ-02 streams, unrelated).
- §2: "Do not cut `SC-1`." Any further source-card work is chartered **only** if "the
  operator or a future session" names a concrete new preset/feature, scoped against
  the real `sourceCards/` baseline — not invented by a stream to have something to
  close out.
- §4 ("what this ruling does not do"): explicitly does not charter new source-card
  work, does not decide `paper-anchor` retirement, and **explicitly leaves all four of
  T-6-SOW-2's carry-forward items unchanged, still open, out of this ruling's scope.**
- §5: T-6 stays **HELD**. Its only two legitimate next acts: (a) operator names a
  concrete new source-card preset, or (b) a future session scopes `paper-anchor`
  retirement as its own decision. Neither has happened.

## Why no fixture/build was cut this round

Inventing a new source-card outlet preset without an operator ask would be exactly
the failure mode RULING-271 names and forecloses — new capability landing because a
stream wanted to close out, not because anyone asked for it. Taking up `paper-anchor`
retirement unilaterally would be a policy/judgment call (removing a live, working
capture path and its `E251` gate) that RULING-271 §3 explicitly reserves for its own
scoped look, not a reflexive act inside this SOW. Building an authenticity watermark
against the standing impersonation risk (the fourth legacy carry-forward) would
override the operator's own recorded "decision 5: authored authenticity, no
provenance" (`T6-source-card-SOW.md:133-134,503-506`) — that is a standing accepted
risk, not an unmade decision; treating it as a task to build around would be
substituting this stream's judgment for the operator's already-made one.

Re-examining T-6-SOW-2's other three legacy carry-forward items this round (see
ledger) found all three **already resolved on `main`, off this stream's ledger**,
the same failure pattern RULING-271 §1 named for the SC-* chain itself:

- **T14 IR-consolidation**: moot — `overlayKind` is already one unified field, not a
  duplicated shape needing consolidation.
- **projectService lint migration**: done — live in `eslint.config.mjs` under
  `STRICT`, wired into every package's `lint:ci`.
- **normalize-stickers convention**: decided and shipped —
  `packages/cli/src/ops/media/normalize-stickers.mjs` implements exactly the
  source-file convention this item said was undecided.

None of these three is buildable-because-it's-already-built. The fourth
(authenticity/impersonation) is not a build task at all, per above.

## Disposition

**Status: HELD.** Not CLOSEOUT — there is no operator-named new capability to build,
and inventing one would violate RULING-271 §2/§4. Not FINDING — there is nothing left
to find; the recon question this round was actually answerable (does RULING-271 still
hold, is there hidden scope in the four carry-forwards) has been answered exhaustively
and negatively. No branch was opened for build work, no file under `content/episodes/`
was added, no render was invoked, no commit was made in `ducktyper` this round. This
SOW filing is the only write, in `org`.

## What would unstick T-6 next

Per RULING-271 §5, verbatim: either the operator names a concrete new source-card
preset/feature (scoped against `packages/image/src/sourceCards/` as the real
baseline, not `SC-1..SC-5`), or a future session takes up `paper-anchor`'s retirement
as its own small scoped decision (what was `paper-anchor` actually for — arXiv-
recognition anchors specifically — and does `source-card` fully subsume that use case;
zero live episodes author `kind: paper-anchor` today, so there is no urgency, only
maintenance-surface cost). Cite this SOW and RULING-271 in whichever SOW does either.
