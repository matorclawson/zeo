# Integrated recovery implementation plan

Starting HEAD37269ef, clean worktree. Retain all previous evidence and exceptional
repair. Extend standingrecovery; do not create another recovery journal or signer.

1. Connect canonical admitted WorkPacket/Attempt and exact BindingEvent to the
   existing policy guard. Opt-in checkpoint attempts enforce the broker fence at
   the existing organization checkpoint receiver, including the legacy CLI path.
   Keep payload identity/receipt reconciliation across the two durable stores.
2. Add observation/suspicion separate from authority/stop; rolling restart
   intensity and sustained-health replenishment; evidence segment compaction
   retaining operation deduplication and crash-safe enrollment.
3. Use existing runtime task ownership for independent project/seat recovery lanes
   and expose state through model-independent Architect observations. No native
   process launch without the already-required admission/containment proof.
4. Implement a bounded executable state model in Go using the already admitted
   pinned Go toolchain. Explore adversarial transitions, retain mutation
   counterexamples and connect them to actual effect/recovery regressions.
5. Commit before each isolated execution. Run focused tests early, then relevant
   race suites and inspect/run repository gates within admitted resource limits.
   Freeze exact-source bundle and update current review/checkpoint.

Native prerequisite unchanged: dedicated macOS controller/template/transport/
policy admission and capacity reservation, plus qualified native ownership and
containment. Held coordination will not be resent. Neither Linux execution nor
Darwin cross-build establishes native containment or authorizes deployment.
