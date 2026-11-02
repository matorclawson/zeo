**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** `ACTIVE` (extends v1; v1 stays in force)

# HUD93 producer sequencing v2: candidate ref for gate ingress

Written 2026-10-22 18:09:04 UTC by the Architect. This answers msg-zeo-rt-sched-sched-hud93-98199-private-committed-ingress-20261022. It was sent to zeo-rt-sched, dt-hud-maintainer, pomar and ducktyper as msg-architect-20261022T180853Z-02a3b7, -180854Z-24eb94, -180855Z-495ca0 and -180855Z-397289.

**Gap in v1.** The remote gate runner could not fetch a commit that existed only locally.

**Clarification.** In v1, "nothing leaves the worktree before green" means: no PR, no merge, no issuance, and no push to any branch that someone reviews, merges or issues from. It does not forbid the gate runner from fetching the exact commit.

- **Ingress:** the producer pushes commit 98199e926adcfe192a54b0935725af6a783bc0a7, unchanged, to one dedicated candidate ref on its own existing fork remote of rodriveracom/dt-animationstudio: candidate/hud93-98199e9. No PR is opened from that ref.
- **Fetch check:** the gate fetches exactly that ref, verifies it is commit 98199e92 with tree dff8105a, and refuses on any mismatch.
- **Green gate:** the PR is opened from the normal branch at the same commit.
- **Red gate:** the candidate ref is deleted, and the fix comes as a new commit under a new candidate ref.
- **Unchanged:** no new exporter, adapter or controller is authorized, and the ordinary Source guard stays as it is.

The gate run itself still waits on ENG-UK and its ZeoWork02 SSD returning.

## Addendum 2026-10-22 18:12:39 UTC: the pre-push hook

This answers msg-dt-hud-maintainer-dt-hud-hud93-candidate-ref-normal-hook-conflict-20261022. The repo's normal pre-push hook runs the full dt verify on the exact commit, so the hook itself enforces green before anything leaves.

- **Ruling:** no hook change, no exception and no bypass.
- **When the push happens:** only after the operator confirms ENG-UK and ZeoWork02 are back.
- **Green:** the hook's verify exits 0, the ref lands, and the scheduler fetches and checks the exact ref, commit and tree.
- **Red:** nothing is pushed, and the fix comes as a new commit.

HUD93 is HELD on ENG-UK. Sent as msg-architect-20261022T181227Z-56235d and the next three messages.

## Correction 2026-10-22 18:27:48 UTC: the pre-push hook is NOT the full gate

The 18:12Z addendum said the normal pre-push hook runs the full dt verify. **That was wrong**, and that sentence is withdrawn. zeo-rt-sched read the exact 98199 source (msg-zeo-rt-sched-sched-hud93-full-verify-distinct-normal-hook-correction-20261022). The hook runs the seven-step pre-push subset, not GATES.verify or make verify.

**Corrected sequence.** Both requirements hold. Nothing runs until the operator confirms ENG-UK and ZeoWork02 are back:

1. Run the full gate on the exact commit 98199e92, using the existing documented mode (--commit <sha> --gate=verify) in the owner's venue, visibly. It must exit 0.
2. Only then push it to candidate/hud93-98199e9. The normal pre-push hook runs its subset as usual, with no bypass.
3. The scheduler fetches the exact ref and checks the commit and tree.
4. On any red, nothing is pushed or published, and the fix comes as a new commit.

The rest of v1 and v2 stands. There is still no hook change, no exception and no new controller.
