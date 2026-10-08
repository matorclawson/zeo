This adds an experimental persistent Linux environment in which Codex runs against a retained checkout, independently of the ephemeral CI attempt API. An owner-only Unix API tracks session/incarnation identities, records input before dispatch, exposes ordered events and bounded results, and prevents uncertain requests from being replayed automatically.

<details>
<summary>Implementation and isolation</summary>

The Go development supervisor owns lifecycle state, admission and network revocation. A Swift helper owns one resource-limited VM and supplies process/workspace evidence for current-scope reconciliation. The guest runs Codex as UID 1000 behind a root-owned broker; no host home or credentials are mounted. Device-code sign-in uses the guest's own authentication store.

Replacement requires a confirmed execution fence. Reconciliation appends current fencing evidence while preserving historical failed-launch/stop uncertainty. Model observations carry adapter-reported provenance, and unsupported permission responses are explicit. Failed thread resume keeps operation inspection available while new execution remains held. Development helper SIGPIPE handling prevents ordinary peer loss from terminating the VM owner.

</details>

<details>
<summary>Validation</summary>

`make verify` passed on Apple silicon at exact head `eab535d3341d380caa7d3467389d351a3394ad95`, with the required private hygiene deny-list, formatting, vet, all Go tests, a clean resolved Swift build, 28 Swift tests, static Linux ARM64 shim and Virtualization signing. The focused Go race suite passed on the implementation contents before the final documentation-only correction.

Actual Linux checks established supported sign-in, retained session/authentication after recovery, original-operation inspection, stale request refusal and held-execution refusal. Filesystem recovery and recovered-checkout Git checks passed on a stopped snapshot.

</details>

<details>
<summary>Draft status and unfinished acceptance</summary>

The real edit/test and controller-recovery demonstration is incomplete. An intentional controller disconnect exposed SIGPIPE termination and guest filesystem damage. The damaged disk was preserved, a separate candidate repaired, and the session recovered without task replay. The original operation retains a turn ID but no terminal result; Codex rejects its thread resume with RPC error -32600, and expected persisted rollout history is missing. The retained checkout has no task diff or result note.

This draft is for substantive implementation review. It makes no successful guest-task, crash-durability or production-readiness claim. Explicit continuation semantics for unresolved intent and crash-recovery qualification remain open. No permanent daemon upgrade, CI activation, deployment or runtime admission is part of this PR.

</details>
