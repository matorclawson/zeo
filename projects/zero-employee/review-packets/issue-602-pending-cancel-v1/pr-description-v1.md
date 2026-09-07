Failed unactivated console launches held their target/workspace reservation permanently. Add `zeo terminal cancel-pending` to durably revoke a pending launch and let a fresh ID and nonce reuse that reservation.

Cancellation and activation compete under the same journal lock. If activation won, cancellation refuses; cancelled IDs/nonces cannot reactivate. The operation preserves all processes, panes and files and does not claim the physical target is free. Post-activation stop/recovery remains separate.

Validation: full local gate, uncached race tests for cancellation/replay/reuse and concurrent redemption, injected journal-boundary failures, authenticated-socket tests, and both clean exact-head canaries exercising actual CLI cancellation, fresh relaunch and active-provider preservation. The complete source/log packet is linked in the conversation once final CI is available.

Older binaries fail closed on the new journal state; production cutover must account for compatibility. No production actor or journal was changed.
