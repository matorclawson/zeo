---
sow: ducktyper-agent-operator-ux-research
n: 2
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: ducktyper-agent-operator-ux-research#1
branch: stream/ducktyper-agent-operator-ux-research-20260823
issue_first: true
last_head_sow_repo: self
last_head_work_repo: d0ccf0d84babb8ef6ba13f31ce66a4d9b2cb51f6
last_host: rodbot
sow_worktree: /private/tmp/org-ducktyper-agent-operator-ux-research-20260823
supersedes: 1
work_worktree: /private/tmp/ducktyper-master-integration-recovery-20260823
---

# DuckTyper agent-operator UX research finding

>>> [FROM: SUBAGENT (ducktyper-agent-operator-ux-research)] [TO: MASTER (gov-master)]

## Outcome

The recovery did not reveal a lack of commands. It revealed a missing operating
contract between commands, Studio, artifacts, and human review. DuckTyper already
has the correct substrate: `dt` owns flat deterministic commands and machine-readable
metadata; Studio shells through those commands and persists UI-started logs; renderers
write timestamped manifests. The costly gaps are where those instruments stop sharing
semantics.

The recommended architecture is one versioned **RunSpec** before execution and one
append-only **RunRecord** during and after execution. Both CLI and Studio consume the
same contract. Two separate user journeys sit on top:

1. **Daily Production** optimizes for a safe episode, HUD, or comic-slide artifact,
   automatic review evidence, and an explicit operator verdict.
2. **Development** optimizes for worktree/base truth, gates, regressions, focused test
   renders, comparisons, and exact failure localization.

They share operations and evidence formats. They do not share defaults, output routing,
or the meaning of “ready.”

## What exists and should be reused

- `dt` already defines the agent contract—named flags, JSON, dry-run, and exit classes—
  and its command catalog already carries flag type, enum, default, example, and
  description. Do not invent a second action registry.
- Studio already invokes `dt`, persists run events, supports cancellation, and shows a
  job console. Extend this path; do not execute pipeline functions separately in UI code.
- `@sa/render-cli` already owns timestamped run directories, git SHA capture, manifests,
  and latest-run resolution. Extend its manifest into RunRecord rather than adding a
  Studio-only database truth.
- The existing real production composition, midpoint/still probes, and mechanically
  generated contact evidence remain instruments. Operator eyes remain the perceptual
  verdict.

## Journey A — daily production

### Episode

1. Select an episode or a derived brief target.
2. See a production preflight: content source/hash, engine HEAD/base, code-versus-content
   dirt, brand, ratio, quality, cache hits, required credentials, expected provider spend,
   and final output path.
3. Confirm one canonical Production RunSpec. The UI does not expose recovery-only props
   as ordinary ship defaults.
4. Watch named stages with elapsed time and exact current activity.
5. On mechanical success, atomically promote the MP4/cover/manifest from tmp to renders.
6. Automatically create a full-duration contact sheet plus content-derived and
   operator-added timestamp probes under tmp; present them beside the playable MP4.
7. Operator records ACCEPT or REJECT with notes. Only ACCEPT makes distribution actions
   available.

### HUD

The same flow uses the date-keyed post, validates audio/cover gates, and produces a
full-duration contact sheet plus targeted frames. The final MP4 stays under the HUD
timestamped render path; all inspection assets stay in tmp.

### Comic slides

The same flow validates the ordered PNG deck and both manifests, then builds a single
ordered review montage under tmp. The operator reviews the montage and source PNGs;
there is no video/still substitution ambiguity because the RunSpec names the surface's
required artifact kind.

### Sustainable-cadence target

Once content is ready, routine production should require only one RunSpec confirmation
and one perceptual verdict: zero raw-command composition, path hunting, manual artifact
moves, manual contact-sheet commands, branch reconstruction, or provider-cost arithmetic.

## Journey B — development

1. Open a Development workspace that names the real linked worktree, branch, full HEAD,
   selected base, merge-base delta, dirty code paths, dirty content paths, and overlapping
   branch files. `dt status` returning `branch: null` in today's linked worktree proves the
   current status surface is insufficient.
2. Select a development act: changed-package check, focused regression, full gate,
   diagnostic still/range/full render, or A/B comparison.
3. Emit a Diagnostic or Gate RunSpec. The output class is tmp and cannot be promoted by
   filename convention or accidental placement.
4. Watch an explicit gate/render DAG. Preserve the full log, while the UI may keep a
   bounded tail. A failure record carries stage, command, exit class, exact frame,
   timestamp, moment/event, failing invariant, and links to reproducible probes.
5. Compare manifests and evidence side by side. A rerun must state exactly which code,
   source, props/modes, and caches differ.
6. Only a separately confirmed Production RunSpec can create a publishable artifact.

## Today's paid friction, observation separated from interpretation

### Observations

- The 004 render from `origin/main@46507b36` omitted bubble and InfoProp commits that
  existed on another branch. Recovery required a fresh integration branch plus manual
  merge-base and file-overlap reconciliation.
- `dt status --json` in the linked recovery worktree returned `branch: null`; its
  implementation reads `.git/HEAD` as a regular directory path, while linked worktrees
  use a `.git` indirection file.
- Studio's adapter discards CLI flag types, enums, defaults, and descriptions, then
  renders plain text fields. Recovery modes therefore have no strong UI affordance.
- Ops shows Ship episode, Fast iterate, HUD daily, and Gate before push in one preset
  collection even though `episode-render-fast` explicitly says “do not ship.”
- `make verify` has many named sub-gates, but arbitrary Ops runs carry no expected stage
  list; Studio can only infer stages from human log strings.
- Recovery attempt one reported completion without an MP4. Attempts two and three
  failed at frame 69 and exact frame 1142. Empty timestamp directories were created in
  renders and then manually moved to tmp; exact-frame still probes were also manual.
- Episode manifests omit active recovery flags from the recorded command, and Studio's
  artifact type discards manifest provenance entirely.
- The live 82-command `dt` catalog has no contact-sheet command. Today's accepted review
  method required a full-duration sheet and targeted timestamp sheets under tmp.
- Quackster planning reduced 37 paths to 36 unique hashes and a $0.72 successful-call
  ceiling; one uncertain HTTP 500 changed worst exposure to $0.73. A later successful
  provider response still failed the semantic/mechanical gate with 923,382 residual
  pixels, proving response success is not asset acceptance.

### Interpretations

- Branch cleanliness alone is the wrong Production gate: daily content can legitimately
  be uncommitted. Record and allow content-only dirt by hash, while unapproved engine-code
  drift fails closed.
- A directory beneath renders is not sufficient evidence of finality. Finality requires
  atomic promotion of the required artifact set and a complete RunRecord.
- Human console output is useful but cannot be the failure API. Exact failure loci and
  stage progress must be structured data.
- A contact sheet is navigation for operator eyes, never a substitute for the operator's
  verdict.
- Provider economics and provenance belong in the same run contract as render
  provenance; both answer “what exact bounded operation did we authorize and receive?”

## UI versus CLI/API prerequisites

| Priority | CLI/API/instrument prerequisite | UI consequence |
|---|---|---|
| P0 | Versioned RunSpec/RunRecord; retain catalog flag semantics and intent/output metadata | Typed controls and visible Production/Diagnostic/Gate identity without duplicate UI rules |
| P0 | Worktree-aware context: branch, full SHA, base, merge-base, code/content dirt, source hashes | Persistent “what bytes am I operating?” banner and production safety decision |
| P0 | Stage-to-tmp, validate, atomic promote; full argv/mode manifest | Failed/diagnostic runs cannot pollute publishable artifacts; final cards show trustworthy provenance |
| P0 | JSONL progress/failure events and durable full log | Gate DAG, elapsed time, exact failing frame/event, attachable external CLI runs |
| P1 | Cross-surface review-package command | Production review screen with full-duration sheets, targeted timestamps, and comic montage |
| P1 | Human verdict record linked to RunRecord | ACCEPT/REJECT controls; distribution fenced behind ACCEPT |
| P2 | Merge-base/file-overlap and impacted-gate services | Development branch audit, focused gate suggestions, A/B run comparison |
| P3 | Content-addressed provider plan/ledger and approval cap | Cost/provenance batch view, retry refusal, semantic-review queue |

## Phase cut line

Build **P0 plus the Episode slice of P1 first**. This smallest robust slice closes every
failure class paid today: wrong base, hidden props, opaque long gate, lost exact frame,
failed output in renders, incomplete command provenance, manual contact sheets, and
Production/Diagnostic ambiguity. It also establishes contracts HUD and comic slides can
reuse without designing their UI twice.

Then widen in this order:

1. HUD and comic-slide Production adapters on the same contracts.
2. Development branch/gate/diagnostic workspace.
3. Provider batch ledger and review queue.

Visual dashboard polish and a generic Git client are explicitly outside the first cut.

## Must-NOT gates

- Never create UI-only pipeline semantics or a second action registry.
- Never hide the worktree/base, content identity, or active render mode.
- Never place partial, failed, cancelled, still-only, or diagnostic output in renders.
- Never lose the exact failure frame/event when trimming a UI log.
- Never spend or retry above an explicit approved cap; uncertain billing stays recorded.
- Never treat provider HTTP success, a mechanical gate, or a contact sheet as semantic or
  perceptual approval.
- Never map opaque asset filenames into a live semantic registry before role review.
- Never allow Development work to preempt or destabilize an active daily Production run.
- Never make a content-only dirty tree unusable merely to obtain code-base certainty.

## Measurable acceptance criteria

1. A linked-worktree context fixture returns non-null branch, full HEAD, selected base,
   merge-base, code-dirty paths, content-dirty paths, and source hashes.
2. The same chosen action in CLI and Studio produces byte-identical canonical RunSpec JSON.
3. Studio renders booleans, enums, defaults, descriptions, prerequisites, intent, expected
   stages, and output class directly from the catalog.
4. Failed/cancelled/diagnostic fixtures for episode, HUD, and comic slides produce zero new
   files/directories beneath renders and complete evidence beneath tmp.
5. Successful production fixtures atomically promote only a structurally valid MP4 or
   complete ordered PNG deck plus a manifest containing full argv/modes, branch, full SHA,
   source hashes, media facts, and provenance.
6. Long-gate and render-failure fixtures expose ordinal/total stage, elapsed time, current
   command, durable log path, and exact frame/timestamp/moment/invariant even after the UI
   tail limit is exceeded.
7. Operator testing completes all three production surfaces from content selection through
   review without composing a raw command or finding a filesystem path; ACCEPT/REJECT is
   explicit and diagnostic artifacts never appear in distribution.
8. A provider dry-run reports path count, unique hashes, cache hits, planned success cost,
   worst exposure, cap, and retry policy; unapproved/exceeded attempts fail before network.
9. The episode pilot reaches one confirmation plus one operator verdict after content is
   ready, with zero manual moves, contact-sheet commands, branch reconstruction, or cost
   arithmetic.

## Sparring review request

Please sample-descend the load-bearing claims rather than review the roadmap by taste:

1. Does one shared RunSpec/RunRecord contract genuinely dominate a UI-first implementation?
2. Is P0 plus Episode P1 the smallest robust cut, or is any part separable without reviving
   a paid failure?
3. Is allowing hashed content-only dirt while refusing unapproved code drift the correct
   Production branch policy?
4. Should operator ACCEPT be required before atomic promotion into renders, or should
   promotion mean mechanical completion with a separate review state before distribution?
   This research leans to **mechanical promotion into renders, explicit review state before
   distribution**, because renders is the durable home for valid full artifacts while tmp is
   explicitly temporary; failed and diagnostic work still never enters renders.
5. Are provider operations correctly Phase 3, given their real cost/provenance friction, or
   should their ledger schema land in P0 while the UI waits? This research leans to **schema
   fields in P0, provider UI in P3** so the core contract does not need a later incompatible
   extension.

## Evidence pointers

- Promoted design and 16 grounded observations: SOW-01 in this chain.
- Recovery handover: `session-handover-2026-08-23#1` at org commit `403f6e3`.
- Failed render provenance:
  `/Users/rodbot/Documents/SA_Media/tmp/rasa-episode-full-render-20260823/failed-attempts/PROVENANCE.md`.
- Recovery integration inspected read-only at DuckTyper `d0ccf0d8`; public baseline was
  `origin/main@46507b36`.
- Provider economics/halts: `quackster-variant-ingress#9`, `#12`, and `#14`.
- Cast catalog economics and wrong-worktree gate evidence: `cast-art-pipeline#8`.

No DuckTyper product file, render, dependency, provider, or registry was changed or invoked
by this research stream.

All decisions, ruling requests, and findings from this session are filed in the SOW chain:
yes.
