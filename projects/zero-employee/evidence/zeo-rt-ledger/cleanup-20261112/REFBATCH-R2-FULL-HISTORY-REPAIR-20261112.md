# Runtime ref-batch full-history preservation repair

sow: Ledger05 / Runtime715 cleanup. Seat zeo-rt-ledger, Codex/OpenAI; cutoff 2026-11-12T10:22:22.651815+00:00. Existing actor and source worktree retained.

Architect check-only run refused the sole submitted row. The supplied skip reason is literally `None`; independently verified the old Runtime bundle requires three prerequisite commits. No deletion or push was repeated.

Created RUNTIME-951-FULL-HISTORY-r2.bundle without revision exclusions: 32,127,038 bytes, SHA256 `57a1d647e4f939c5909adc3ac20d066835dbc9ad0d3f6b8ca37f25eb8f1d9ef0`. In a newly initialized empty bare verification repository, bundle verify reports complete history, unbundle succeeds and expected tip 951ec9e3cd79f3d41bc87b6c924697ce1f088798 is readable as a commit. No lazy fetching used. Original bundle and TSV preserved.

New DELETE-REFS-r2.tsv has exactly one original target row, changing only its archive locator/hash. SHA256 `1975e4685a7b2452366ae195cb399819235a0fd3052bf8c3bc53c3b8cc3590e4`. This is corrected input to Architect's existing Operator batch, not deletion authority or a passing batch result. Exact ref, expected tip and fork remain unchanged. No current actor, main or foreign row added. Detailed evidence DELETE-REFS-r2-VERIFICATION.json beside this record.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Runtime951 fork ref | Full archive verified; corrected row submitted | DELETE-REFS-r2.tsv and complete bundle | Check and guarded Operator batch; read back actual outcome | Architect/operator |
| Media six-file guard | Council exact recipe ADEQUATE; not armed | MEDIA06-RECIPE-V3-COUNCIL-VERIFIED-20261112.json | Supported same-session reseat, verified quiescence, admission | Runtime/Architect |
| Design01 restoration | Complete in shared evidence; PR203 closed unmerged with pointer | DESIGN01-ADMITTED-STORE-CLOSURE-VERIFIED-20261112.json in restructure records | No D2 amendment or implementation activation | Complete for restoration |

Cumulative actual cleanup remains five records fork branches, two local branches and one clean worktree removed; no new deletion this cycle. Runtime current cdae and records authoring context remain live/preserved. Continuation is the existing Architect batch response and announced 10:30Z wake, not a newly registered Scheduler job. Next acceptance is actual checked batch disposition and, if executed, independent exact-ref readback. No further ref push or guard retry by Ledger.
