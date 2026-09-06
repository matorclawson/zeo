---
sow: zeo-creator-causal-proof
n: 5
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-06
incarnation: dtp2-20260906
next_three_acts:
- 'Re-fetch PR #141 and obtain independent review at exact head dc8ef854a66067f01683b8e0f79286bd82086d31'
- After reviewed content reaches protected trunk, cut and fully attest annotated engine/v0.1.9
- Run a fresh launcher-routed P0B attempt and every SOW-04 negative control, then
  file SHIPPED only on the full conjunction
standdown_cause: GATE-CLOSED
standdown_ground: 'PR #141 exact head is REVIEW_REQUIRED and BEHIND; engine/v0.1.9
  does not exist'
supersedes: 4
---

# SOW-05: Successor recon holds P0B on exact-head review and immutable v0.1.9

## Outcome

P0A remains admitted. P0B remains incomplete and this stream rests `HELD`; no completion label is permitted. DuckTyper PR #141 is the sole open PR at exact head `dc8ef854a66067f01683b8e0f79286bd82086d31`, with `zeo` green, `REVIEW_REQUIRED`, and merge state `BEHIND`. No `engine/v0.1.9` tag or Release exists.

## Hard-byte recon

- Protected DuckTyper `origin/main` is `adaefe33b98a1b20b84494888c86b4ce046dfed0`.
- PR #141 changes the v0.1.9 changelog precondition only and retains the handover head exactly.
- PR #140's provider-model repair is already on trunk as merge `3186892250cdc419bcdee4474c28daf0ebb7c1a2`.
- Published `engine/v0.1.8` is immutable and attested, but both retained P0B attempts failed closed. Their failure receipt digests remain `5498d76cfa7f807dae44ab5b17bdf292a15a32371a5772be00be270d80832109` and `458afd17839ec56a4bdc8bebd00490e3f11e121c94f205cf626f1f6a5c296456`.
- The accepted brief, Creator wheel, negative-control script, asset checkout, and both failure receipts were re-hashed during dtp2 boot and matched the handover.

## Exact continuation

1. Obtain independent review of PR #141 at the unchanged head. Do not self-approve or silently update a `BEHIND` branch; any new head requires a fresh exact-head boundary.
2. After that reviewed content is on protected trunk, cut a new annotated `engine/v0.1.9`, require the complete tag-owned release run to pass, and publish the GitHub Release.
3. Run one fresh attempt through `packages/cli/bin/dt.mjs`, never direct source invocation, using a new output directory. Execute every SOW-04 negative control and accept P0B only if fresh attempt-local bytes, digest-bound real receipts, installed Creator validation, and zero provider effects all hold.

## Must not

- Do not reuse either v0.1.8 attempt directory.
- Do not move or reinterpret v0.1.8.
- Do not mix writers-room changes into the release identity.
- Do not call a green release workflow P0B evidence without the released producer attempt and negative controls.

## Channel audit

All decisions and ruling requests for this held state are filed in the SOW chain and dtp2 ResumeReceipt on org issue #412: yes.

## Resume pointer

Returning Master and Sparring begin from PR #141 exact head and this SOW. The first unblock is independent exact-head review; no other stream outranks this release-critical path.
