---
brief: ducktyper-principal-priority-2-studio-font-closeout
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: DONE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: 'RULING-424 plus DuckTyper protected trunk and live PR/release state rechecked 2026-09-06.'
---

# Principal priority 2: close the competing Studio font lane

## Decision

`studio-web-space-grotesk` is CLOSEOUT. RULING-424 already answered its open fork: the branch's vendored-font mechanism is voided and must not merge; its experimental findings are retained as convergent evidence for the selected manifest-verified mechanism.

The durable board successor is `projects/ducktyper/sow/studio-web-space-grotesk/studio-web-space-grotesk-SOW-02-ruling-424-received-and-competing.md`.

## Why this is CLOSEOUT rather than SHIPPED

The stream's own code never entered trunk and should not. Calling that mechanism SHIPPED would falsify both Git history and the ruling. CLOSEOUT is the correct terminal state because a later, separately reviewed implementation satisfied the underlying product need.

## Hard-byte receipt

- RULING-424 §3e explicitly stands down this stream and voids committed font binaries in Git.
- PR #119 merged as `c3da054f18db8335d7c95bd5f67d5bc1300885af` and implements registry/manifest/served-byte agreement.
- PR #122 merged as `cf39c293be08aa8bcd1a080ea9d613295b54ff6d` and preserves fail-closed render cancellation without a spurious continuation.
- Current `FontRegistry.tsx` registers Space Grotesk, JetBrains Mono, and Source Serif 4 through the runtime path.
- Current release CI materializes an immutable private font package and verifies all 80 catalogued files against `fonts.manifest`.
- `engine/v0.1.8` passed exact-tag run `33990500367` and is published.

## Returning-seat instruction

Do not revive or cherry-pick `stream/studio-web-space-grotesk/sow-01`. If current trunk later regresses, open a new incident against the selected font-delivery contract. This chain has no remaining implementation task.
