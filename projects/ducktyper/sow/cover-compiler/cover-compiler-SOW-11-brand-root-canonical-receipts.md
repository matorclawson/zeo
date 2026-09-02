---
sow: cover-compiler
project: ducktyper
n: 11
rev: k
schema_rev: 17
incarnation: dtp1-cover-compiler-20260902
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator correction 2026-09-02"
status: HELD
lifecycle: HANDOVER
genre: sow
predecessor: cover-compiler-SOW-10-cross-surface-brand-matrix.md
supersedes: j
issue_first: true
restaufwand: 1
done_when: "DuckTyper PR #95 exact head is independently accepted and merged, and Operator eyes accept both brands across covers, HUDs, and canonical animated episodes"
standdown_cause: GATE-CLOSED
standdown_ground: "The brand-root producer contract, artifact migration, canonical two-brand episode receipts, and full repository gate are durable at DuckTyper PR #95 exact head cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d; independent review, merge, and perceptual acceptance remain outside Principal self-certification."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-ensemble-margin-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-cross-brand-20260902
branch: principal/dtp1/cover-cross-brand-sow-20260902
last_host: rodbot
last_head_sow_repo: 91085612bcaf3aec720de9373eb14ea1de94ac8d
last_head_work_repo: cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d
next_three_acts:
  - "Master reviews and merges DuckTyper PR #95 at exact head cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d only after its own full-depth gate."
  - "Sparring grades the brand-root producer contract and the two canonical episode receipts against the cross-surface charter."
  - "Operator grades brand-partitioned covers, HUDs, and canonical animated episodes on mobile publishability and franchise recognition."
ledger:
  - claim: every-render-surface-is-partitioned-by-active-brand
    state: HELD
    commit: ducktyper@cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d
    check: "Cover evidence, HUD outputs, episode MP4s, episode stills, companion covers, and manifests resolve under renders/<brand>/<surface>/...; path-segment traversal probes refuse."
    gate: "Independent exact-head review and merge"
  - claim: canonical-episode-materializer-completes-for-both-brands
    state: HELD
    commit: ducktyper@cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d
    check: "Both canonical materializer commands exit zero from the main .env symlink and produce brand-correct manifests plus unequal MP4 and companion-cover hashes."
    gate: "Independent receipt review and Operator motion verdict"
  - claim: old-mixed-evidence-roots-contain-no-assets
    state: HELD
    commit: ducktyper@cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d
    check: "The three former unpartitioned evidence roots contain zero files after recoverable moves into profrod and zero-employee roots."
    gate: "Independent path census"
---

# Cover compiler SOW-11 — brand-root canonical receipts

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Supersedes:** SOW-10 after the Operator corrected two ground assumptions: assets must be partitioned by brand, and canonical Rime credentials already exist in main `.env`

## Outcome

DuckTyper PR #95 now treats brand as a required storage boundary, not merely
manifest metadata. Every covered producer resolves its active descriptor before
constructing the output path and writes beneath:

```text
$SA_MEDIA_ROOT/renders/<brand>/<surface>/<content>/<timestamp>/
```

The shared path constructor validates every dynamic segment and refuses
traversal. HUD card, still, and video entrypoints preserve the resolved brand;
episode video, stills, midpoint sheets, companion covers, and manifests share
the same brand root. Capability documentation was regenerated from the live
CLI bytes.

The worktree `.env` is now a symlink to the DuckTyper main worktree `.env`.
Only key names were inspected. No credential value was printed, copied, or
committed. The prior media-root-only file remains recoverable at
`/private/tmp/ducktyper-principal-cover-cross-brand-env-media-root-only-20260902`.

## Canonical hard-byte receipts

Both canonical runs used Node 24.19.0 and the real materializer. The fixture has
zero voice events, so the Rime stage correctly reported zero calls rather than
bypassing materialization.

### ProfRod

Root:
`/Users/rodbot/Documents/SA_Media/renders/profrod/episodes/939-fixture-dep-lint-ratchet-gate/20260902042141/`

- MP4: `7cf1d5616e3fd731ed9bf177a81b23e8d0cb061142084bfbe4bb1a1d5cbf2823`
- companion cover: `0cac3b3fef430401ebfc702f5fd1a52f3abfe6da845d7ea6f50f6b51b6c02e34`
- manifest: `0dbc689797384116402c9d380354bea258e7213a9438f2e88a083878e6e4dfb5`
- manifest brand: `profrod`

### Zero Employee

Root:
`/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/939-fixture-dep-lint-ratchet-gate/20260902042257/`

- MP4: `d27afdcb1ada02d4ba32ccafa266b359b9f29b8c7ad22d5315e7fe2916e3da96`
- companion cover: `8748620786878557c5e6a21074e13a5a038a89627ebb8c0a8d24f31e1404d3a9`
- manifest: `f3cbf0c13208a03714cd9252f6d19ddd5ed9c1adbcd3b5056ba99c793e3c1497`
- manifest brand: `zero-employee`

The unequal MP4 and cover hashes are necessary evidence of brand-specific
bytes. They are not a taste verdict.

## Static and HUD evidence roots

Static cover matrices now live at:

- `/Users/rodbot/Documents/SA_Media/renders/profrod/covers/brand-surface-matrix-native-v2-20260902/`
- `/Users/rodbot/Documents/SA_Media/renders/zero-employee/covers/brand-surface-matrix-native-v2-20260902/`

Fresh real HUD still receipts are:

- ProfRod: `/Users/rodbot/Documents/SA_Media/renders/profrod/hud/2026-08-24/20260902042414/` — PNG `cb19ef5e820b5f929666bf23408f33ecda35466441feb212c69bb694028dc16e`
- Zero Employee: `/Users/rodbot/Documents/SA_Media/renders/zero-employee/hud/2026-08-24/20260902042452/` — PNG `2b8bf6801294fe3b59e195ec9e1b167b912e91a28ee987bdff20bb597998f29e`

The prior mixed cover, HUD, episode, and review assets were moved into the
corresponding brand roots. The three former mixed evidence roots contain zero
files. No artifact was destroyed.

## Verification and falsification

Focused render-path tests pass 85 cases across seven files, including exact
brand-root construction and traversal refusal. Focused HUD, episode, and CLI
lint/type gates pass. `make verify` passes at exact head; the protected push
then repeated the repository-wide lint, type, and test gate at exit zero.

The first full gate found a stale generated capability census. Regenerating it
and rerunning the entire gate closed that discrepancy. The first canonical
attempt under Node 26.7.0 refused the supported-runtime contract; rerunning
under installed Node 24.19.0 completed both canonical receipts. These red
controls show the gates detect the two concrete invalid states encountered.

## Resume pointer

Coordination lives on org issue #176. Diff-bound review lives on DuckTyper PR
#95 at exact head `cb8ac4753959c8f78df01c1adbb7d4cf33bfef5d`. Credential and
brand-root blockers are closed. The remaining boundaries are independent
exact-head review, merge, and Operator eyes.

## Channel audit

All peer coordination is on org issue #176. Diff-bound evidence is on
DuckTyper PR #95. Chat contains only Operator-addressed status and requested
render handoff.
