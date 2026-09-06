---
sow: zeo-app-ai-meeting-notes
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
genre: sow
created: '2026-09-06'
updated: '2026-09-06'
supersedes: zeo-app-ai-meeting-notes-SOW-01-local-ai-meeting-notes-transcript.md
requested_by: projects/zero-employee/sow/zeo-app-ai-meeting-notes/zeo-app-ai-meeting-notes-SOW-01-local-ai-meeting-notes-transcript.md
done_when: 'PR 73 is reviewed at exact head bbd884204775f59970ed4ac2d264a1d06d24b313; the Operator judges the signed running macOS 26 app for table interaction, exact Finder reveal, summary usefulness and live Liquid Glass; any requested repairs land through the same protected-trunk PR cadence.'
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
branch: principal/zap2/zeo-app-ai-meeting-notes-implementation-20260906
last_head_work_repo: bbd884204775f59970ed4ac2d264a1d06d24b313
issue_first: true
---

# SOW-02: Local AI meeting notes implementation handover

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

## Durable result

The implementation is stored on work-repo PR [#73](https://github.com/rodriveracom/zero-employee/pull/73) at exact head `bbd884204775f59970ed4ac2d264a1d06d24b313`. The governing intake and SOW remain on org PR [#536](https://github.com/rodriveracom/org-zeroemployeeorg/pull/536). The separately admitted text-model record is issue [#190 comment 5557248457](https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5557248457).

The work branch is clean and its remote ref resolves to the same head. No model weight is committed: the public, ungated official Qwen artifact is fetched only by the pinned preparation script, then byte-counted and SHA-256 verified. Source, tests, manifests and reviewer PNGs are committed and pushed.

## What is implemented

- A searchable native `NavigationSplitView` plus `Table` projects every UUID-shaped completed meeting directory. Valid transcripts sort newest-first; invalid sessions remain visible rather than disappearing.
- The meeting title and explicit Finder column reveal the selected session's exact `transcript.md` through `NSWorkspace.activateFileViewerSelecting`.
- The app-scoped recorder and library share one `MeetingStore`, so finalization, restart recovery and the visible library observe the same local bytes.
- Qwen3 0.6B Q8 runs locally through the existing pinned llama.cpp helper. Transcript content enters a private `0600` prompt file rather than process arguments. Runtime network access is absent.
- Summary generation is queued one process at a time, starts after finalized sessions are discovered, persists across restart, and exposes generating, cancel, retry, ready, unavailable and invalid states.
- `summary.json` and `summary.md` are user-only derived artifacts bound to meeting ID, canonical transcript SHA-256, model SHA-256, prompt SHA-256 and schema. The original transcript integrity manifest is never rewritten.
- Decisions, action items and open questions retain verbatim evidence resolved back to the verified `You` or `Meeting` segment and its observed timestamp. Unsupported generated claims are dropped. Deterministic recovery emits only explicit transcript wording.
- Release packaging now requires the pinned summary pack and records Qwen plus llama.cpp in provenance.

## Verification at the exact implementation head

- `make verify-app` exited 0: command tests, store tests, recording-companion tests, architecture refusals, optimized Swift build, helper signing and deep code-sign verification all passed.
- `make app-local-summary-test` exited 0 against the real 639,446,688-byte Qwen GGUF and pinned llama.cpp helper. The fixture produced grounded decisions, action items and an open question. A three-run bakeoff also passed after deterministic hardening.
- `make verify` exited 0 after the final attribution change: 1,092 Python tests passed, one structurally-covered test skipped because a sibling private instrument was absent, isolated wheel/sdist install passed, and every Go package gate passed.
- Every push ran the repository pre-push test gate; PR #73 was open and GitHub reported `MERGEABLE` before the final attribution commit.
- Final reviewer captures are committed under `docs/reviewer-evidence/zeo-app-ai-meeting-notes/` for populated, generating, invalid and empty states. No customer transcript or personal filesystem path appears in them.

## Honest remaining work

1. Operator eyes remain required on the running signed macOS 26 app. The execution environment denied Screen Recording; hosted reviewer captures therefore prove native component layout with the documented material fallback, not live Liquid Glass refraction, animation or perceived delight.
2. Exact Finder activation and keyboard/resizing behavior remain human-interaction checkpoints. Source wiring and build gates prove presence, not the visible Finder transition.
3. The implementation refuses transcripts above 96 KiB instead of silently truncating them. SOW-01's segment-aware multi-pass reduction and explicit boundary tests remain open before arbitrarily long meetings can be claimed.
4. SOW-01's exhaustive concurrent-deletion, malformed-output, cancellation-race and network-denial behavioral matrix is not complete. The present gate covers transcript tampering, source rebinding, artifact permissions, real-model structured output, restart loading and architecture-level absence of network code.
5. GitHub checks on PR #73 were still running at the moment this handover was authored; re-fetch their current state before integration.

These are named gaps, not silent scope reductions. PR #73 is a reviewable implementation candidate; this handover does not declare the original SOW fully complete and does not authorize a trunk merge.

## Next three acts

1. Re-fetch PR #73 checks and review the exact remote head; do not review this prose in place of code.
2. Run the signed app on macOS 26 with at least two real transcripts, click the Finder affordance, resize and keyboard-navigate the table, then judge the summary against its source evidence.
3. Either accept the bounded 96 KiB contract explicitly or implement SOW-01's segment-aware reduction and remaining behavioral matrix before closing the chain.
