---
sow: ducktyper-agent-operator-ux-research
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: '`dt status --json from a linked worktree` → reports non-null branch, full
  HEAD, repo/worktree identity, selected base, merge-base, code-dirty paths, and content
  hashes; `RunSpec conformance test across dt and Studio` → the same selected action
  and inputs produce byte-identical canonical RunSpec JSON; Studio renders enum, boolean,
  default, description, prerequisites, expected stages, and intent without hand-maintained
  duplication; `failure-routing integration test for episode, HUD, and comic slides`
  → failed, cancelled, partial, and diagnostic runs leave zero new entries under SA_Media/renders
  and preserve complete RunRecord/log/evidence under SA_Media/tmp; `production-promotion
  integration test for all three surfaces` → only a structurally valid MP4 or complete
  ordered PNG deck plus complete manifest is atomically promoted to the timestamped
  renders path; the manifest captures full argv/modes, branch, full SHA, source hashes,
  media facts, and provenance; `structured long-gate and render failure fixtures`
  → UI and JSONL expose stage ordinal/total, elapsed time, current command, full-log
  path, and exact failing frame/timestamp/moment/invariant even when human console
  output exceeds the UI tail; An operator can complete an episode, HUD, and comic-slide
  daily workflow from content selection through review without composing a raw command
  or hunting a filesystem path; video review includes full-duration contact sheets
  and targeted timestamps, comic review includes an ordered montage, and ACCEPT/REJECT
  remains an explicit human act.; Production and Development are visually and semantically
  distinct: diagnostic/test outputs cannot appear in the publishable artifact browser
  or distribution flow, and a recovery flag is always visible in the run identity
  and review screen.; `provider dry-run plan and bounded retry fixtures` → before
  any call, reports path count, unique hashes, cache hits, planned successful calls/cost,
  worst exposure, cap, and retry policy; execution refuses an unapproved or exceeded
  cap and retains response ids plus uncertain billing; Measured pilot target: routine
  daily production requires one RunSpec confirmation and one perceptual verdict after
  content is ready, with zero manual artifact moves, zero manual contact-sheet commands,
  zero branch/path reconstruction, and zero provider-cost arithmetic.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: intake:2026-08-23-ducktyper-agent-operator-ux-research-daily-operations-versus
---

# SOW-01: DuckTyper agent operator UX research daily production versus development

_Promoted from intake `intake/2026-08-23-ducktyper-agent-operator-ux-research-daily-operations-versus.md` (grounded proposal)._

## Problem

DuckTyper's deterministic commands, Studio jobs, render manifests, branch context, review evidence, and provider ledgers exist as disconnected instruments. During recovery, agents had to manually prove the correct base, remember hidden render modes, poll a long gate, recover an exact failing frame from truncated output, move failed runs out of the final tree, hand-build contact sheets, and reconstruct provider economics. Studio simultaneously mixes daily publishing and development operations, so a diagnostic action can look like a production action and a final artifact can lack enough provenance to be trusted.

## Desired invariant

Every DuckTyper action is represented by one machine-readable RunSpec before execution and one append-only RunRecord during/after execution. Production and Development are distinct intent classes over the same dt operations: Production may promote only structurally complete, fully-provenanced artifacts into SA_Media/renders and must end at operator review; Development routes diagnostics to SA_Media/tmp, exposes exact branch/base and failure evidence, and can never make an artifact publishable by accident. Provider calls require an approved bounded cost plan and never imply perceptual or semantic acceptance.

## Approach

- Phase 0A — shared contract: extend the dt catalog with intent (production, diagnostic, gate), typed flags, prerequisites, expected stages, output class, provider-cost semantics, and must-NOT metadata; define versioned RunSpec and RunRecord JSON and make Studio consume them without discarding enum/default/description fields.
- Phase 0B — context and artifact safety: make worktree-aware status report repo root, branch, full HEAD, selected base, merge-base, code-dirty paths, and content hashes. Execute every production render into SA_Media/tmp/runs/<run-id>, validate MP4/deck/manifest, then atomically promote to SA_Media/renders/<surface>/<id>/<timestamp>; failed/cancelled/diagnostic runs never enter renders.
- Phase 0C — structured observability: commands emit JSONL run events with stage id, ordinal/total, elapsed time, cache/provider activity, artifact path, and structured failure locus (frame, timestamp, moment/event, failing invariant). Preserve the full log plus a bounded UI tail; Studio-launched and external dt runs can attach to the same run record.
- Phase 1 — Daily Production workspace: one issue-first flow for episode, HUD, or comic slides—choose content, inspect preflight and content-only changes, see cost/cache plan, execute the fixed production RunSpec, then review the MP4/deck plus automatically generated full-duration contact sheet/slide montage and targeted timestamp frames. Operator records ACCEPT or REJECT with notes; no self-grade and no publish action before ACCEPT.
- Phase 2 — Development workspace: show branch/worktree/base/overlap truth, changed-package gate recommendations, full gate DAG with timings, focused test-render controls, A/B manifest comparison, exact-frame reproduction links, and diagnostic evidence browser. Recovery flags are clearly named and can only produce diagnostic-labelled runs unless a separately reviewed production preset explicitly includes them.
- Phase 3 — Provider operations: add a resumable content-addressed batch ledger that displays unique source hashes, cache hits, planned and worst-case cost, cap, retry policy, provider response IDs, uncertain billing, mechanical gate results, and pending operator semantic review. Registry promotion remains a separate post-review act.
- Must-NOT: never create UI-only execution semantics; never hide branch/base or active mode; never place partial, failed, cancelled, still-only, or diagnostic artifacts in renders; never truncate away the structured failing frame/event; never spend or retry beyond an explicit cap; never map opaque assets before role review; never turn a mechanical/contact-sheet pass into operator acceptance; never let development work preempt an active daily production run.
- Priority/cut line: ship Phase 0 plus the episode slice of Phase 1 first because it closes every paid recovery failure without requiring the broader development dashboard. Extend the same contracts to HUD/comic slides next, then Phase 2, then provider operations. Do not start with visual dashboard polish or a generic branch manager—the deterministic contracts and atomic routing are prerequisites.

## Files expected to change

- `packages/cli/src/types.ts and command catalog metadata`
- `packages/cli/src/commands/meta.ts, episode.ts, render.ts, and gates.ts`
- `packages/render-cli/src/paths.mjs plus versioned RunSpec/RunRecord helpers`
- `apps/studio-web/src/shared/api.ts`
- `apps/studio-web/src/server/ops.ts, pipeline.ts, runs.ts, library.ts, and api.ts`
- `apps/studio-web/src/app/routes/Ops.tsx plus separate Production and Development routes`
- `surface render entrypoints for stage-then-promote and review-package emission`
- `CLI, Studio, render-path, manifest, failure-locus, and end-to-end workflow tests`

## Non-goals

- Implementing product changes in this research stream
- Replacing dt/CLI automation with a UI-only workflow
- Building a generic Git client or branch manager
- Automatic perceptual approval or publishing without operator eyes
- Automatically installing dependencies, retrying providers, or increasing cost caps
- Combining daily Production controls with Development/debug controls
- Starting seeded asset generation before accepted ingress/vectorization work

## Grounded observations

- The canonical Makefile already names three daily production surfaces and their ship commands, while also presenting development gates and render diagnostics in the same global guide. (`/private/tmp/ducktyper-master-integration-recovery-20260823/Makefile:121-156`)
- Studio Ops places Ship episode, Fast iterate, HUD daily, Gate before push, Housekeeping, and Social validate in one undifferentiated Workflow presets collection. (`/private/tmp/ducktyper-master-integration-recovery-20260823/apps/studio-web/src/app/routes/Ops.tsx:66-140`)
- The dt CLI already declares a machine-oriented contract: flat commands, named flags, JSON output, four exit classes, dry-run, and no prompts. (`/private/tmp/ducktyper-master-integration-recovery-20260823/packages/cli/src/format.ts:55-115`)
- The CLI catalog carries each flag's type, enum, default, example, and description, but Studio's catalog adapter retains only name, required, and example; its launch dialog consequently renders every argument as a plain text input. (`/private/tmp/ducktyper-master-integration-recovery-20260823/apps/studio-web/src/server/ops.ts:42-93`)
- Studio has structured expected stages for dedicated episode runs, but an arbitrary Ops target—including full verify—is launched without expectedStages, so the long gate degrades to an undifferentiated log. (`/private/tmp/ducktyper-master-integration-recovery-20260823/apps/studio-web/src/server/pipeline.ts:56-120`)
- Run progress is inferred from human log banners rather than emitted as structured events; the registry itself documents that a missed banner produces no stages. (`/private/tmp/ducktyper-master-integration-recovery-20260823/apps/studio-web/src/server/runs.ts:3-16`)
- dt status reads .git/HEAD as though .git were a directory; in the live linked integration worktree, the read-only probe returned branch null despite HEAD being master/ducktyper-integration-recovery-20260823 at d0ccf0d8. (`/private/tmp/ducktyper-master-integration-recovery-20260823/packages/cli/src/commands/meta.ts:266-319`)
- Today's rejected 004 render came from origin/main while required bubble and InfoProp commits were unmerged, forcing a fresh integration branch and explicit merge-base/file-overlap audit before rerender. (`/private/tmp/org-master-ducktyper-handover/projects/ducktyper/sow/session-handover-2026-08-23/session-handover-2026-08-23-SOW-01-master-handover-branch-consolidation-rasa.md:26-42`)
- episode-render exposes diagnostic/recovery modes such as no-motion-residual and authored-character-effects-only, while episode-render-fast is explicitly iteration-only and must not ship. (`/private/tmp/ducktyper-master-integration-recovery-20260823/packages/cli/src/commands/episode.ts:148-183`)
- Episode output directories are created in SA_Media/renders before compile/render success, but manifest.json is written only after the MP4 and cover both succeed. (`/private/tmp/ducktyper-master-integration-recovery-20260823/packages/comic-episodes/src/render/render.mjs:95-125`)
- Three failed recovery attempts created empty production timestamp directories; the first falsely reported completion without an MP4, and later failures were isolated to frame 69 and then exact frame 1142 only before the directories were manually moved to SA_Media/tmp. (`/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-full-render-20260823/failed-attempts/PROVENANCE.md:1-9`)
- The episode manifest records render time, git SHA, command, brand, formats, and provenance, but its command string omits active recovery flags such as authored-character-effects-only and no-motion-residual. (`/private/tmp/ducktyper-master-integration-recovery-20260823/packages/comic-episodes/src/render/render.mjs:580-598`)
- Studio's RenderArtifact read model keeps only file, ratio, quality, byte size, modified time, and URL, discarding the run timestamp and manifest provenance needed to distinguish production from diagnostics. (`/private/tmp/ducktyper-master-integration-recovery-20260823/apps/studio-web/src/shared/api.ts:73-92`)
- The documented acceptance tools are episode midpoint stills, direct comic PNG inspection, and one HUD still; the live 82-command dt catalog contains no contact-sheet command, while today's recovery required manually produced full-duration and targeted timestamp sheets under SA_Media/tmp. (`/private/tmp/ducktyper-master-integration-recovery-20260823/docs/OPERATOR-SHIP.md:92-105`)
- Provider asset work requires a content-hash cardinality and cost plan before calls: 37 source paths reduced to 36 unique results, 72 successful-call ceiling and $0.72, with a possibly billed HTTP 500 raising worst exposure to $0.73. (`/private/tmp/org-quackster-variant-ingress/projects/ducktyper/sow/quackster-variant-ingress/quackster-variant-ingress-SOW-09-unique-economics-empty-edge-and-one-retry.md:42-79`)
- Provider success does not imply semantic success: source 14 returned a successful removal response yet measured 923382 residual pixels including opaque material, so the stream halted before vectorization and retained response IDs, hashes, exact cost, and uncertain exposure. (`/private/tmp/org-quackster-variant-ingress/projects/ducktyper/sow/quackster-variant-ingress/quackster-variant-ingress-SOW-12-source14-material-residual-blocked.md:73-105`)

## Interpretations

- The highest-leverage change is not a new dashboard; it is one typed RunSpec/RunRecord contract consumed by both dt and Studio, because the existing UI loses semantics already present in the CLI and today required humans to reconstruct them from commands and paths.
- Daily production and development need separate default lanes: production optimizes for one safe publishable artifact and operator review, while development optimizes for branch truth, diagnostic modes, comparisons, exact failure localization, and gates.
- A render directory is not a final artifact. Production output needs a staging state and atomic promotion only after structural media gates, manifest completion, and explicit human review state; failed and diagnostic attempts belong in tmp automatically.
- Branch safety cannot mean a blanket clean-tree requirement because daily content may legitimately be uncommitted; it should instead bind every run to full HEAD, worktree, merge-base policy, code-dirty set, content hashes, and permit content-only dirt while refusing unapproved engine-code drift in Production.
- Provider operations need a first-class pre-spend plan and post-call ledger in the same run model: unique hashes, cache hits, successful-call ceiling, worst exposure, retry cap, response IDs, uncertain billing, gate disposition, and human-review status.
- Perceptual review remains a human checkpoint; automation should produce navigable evidence and capture the verdict, never convert contact-sheet generation into self-approval.

## Done when

- command: `dt status --json from a linked worktree` expect reports non-null branch, full HEAD, repo/worktree identity, selected base, merge-base, code-dirty paths, and content hashes
- command: `RunSpec conformance test across dt and Studio` expect the same selected action and inputs produce byte-identical canonical RunSpec JSON; Studio renders enum, boolean, default, description, prerequisites, expected stages, and intent without hand-maintained duplication
- command: `failure-routing integration test for episode, HUD, and comic slides` expect failed, cancelled, partial, and diagnostic runs leave zero new entries under SA_Media/renders and preserve complete RunRecord/log/evidence under SA_Media/tmp
- command: `production-promotion integration test for all three surfaces` expect only a structurally valid MP4 or complete ordered PNG deck plus complete manifest is atomically promoted to the timestamped renders path; the manifest captures full argv/modes, branch, full SHA, source hashes, media facts, and provenance
- command: `structured long-gate and render failure fixtures` expect UI and JSONL expose stage ordinal/total, elapsed time, current command, full-log path, and exact failing frame/timestamp/moment/invariant even when human console output exceeds the UI tail
- inspection: An operator can complete an episode, HUD, and comic-slide daily workflow from content selection through review without composing a raw command or hunting a filesystem path; video review includes full-duration contact sheets and targeted timestamps, comic review includes an ordered montage, and ACCEPT/REJECT remains an explicit human act.
- inspection: Production and Development are visually and semantically distinct: diagnostic/test outputs cannot appear in the publishable artifact browser or distribution flow, and a recovery flag is always visible in the run identity and review screen.
- command: `provider dry-run plan and bounded retry fixtures` expect before any call, reports path count, unique hashes, cache hits, planned successful calls/cost, worst exposure, cap, and retry policy; execution refuses an unapproved or exceeded cap and retains response ids plus uncertain billing
- inspection: Measured pilot target: routine daily production requires one RunSpec confirmation and one perceptual verdict after content is ready, with zero manual artifact moves, zero manual contact-sheet commands, zero branch/path reconstruction, and zero provider-cost arithmetic.
