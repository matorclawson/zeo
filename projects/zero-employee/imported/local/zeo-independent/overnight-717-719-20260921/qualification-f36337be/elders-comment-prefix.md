#717/#719 checkpoint prepared: ruling completion diagnostics and process recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Source head f36337be83fded2fcf56e2c997ec1cdc49f3c481, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

The completion sweep now retains fixed-code diagnostics for destination/source evidence, provider pending or unknown outcomes, missing answer provenance, finalization and completion. Records bind the original request/question/project, exact command and proof digests. Historical identity remains readable after binding replacement or revocation without granting current effect permission. Observations are written after effect locks return; they never authorize dispatch, retries or ownership release.

The journal preserves ordered changes and recurrence while reusing unchanged observations and their original timestamp. Shared/exclusive locks honor context deadlines. Corruption, aliases, incomplete history and capacity exhaustion remain explicit; no retained record is erased or silently truncated. The fixed 256-record bound is not an archival policy. The shared operator projection labels retained freshness, identifies next actor/action and uses the original source project, with enrolled-scope filtering and response limits.

Controlled-provider fixtures cover accepted completion without a ledger answer and a committed answer without a provider receipt. Both must retain epoch-1 ownership, one command/injection and the exact ledger effects through repeated sweeps/configuration reopenings. Diagnostic corruption must remain visible and untouched while independent valid completion still releases exactly once. Storage tests terminate a child with SIGKILL after finalization intent, release and final receipt; four independent recovery processes must preserve the exact finalization and two ownership epochs. These do not establish full daemon restart, native/provider behavior, paid-model judgment or power-loss recovery.

The packet also retains a fresh source-based A6/A9 audit. Exact-input attempt claims and execution fencing do not establish pre-dispatch queue coalescing: ordered trusted source observations, queued-only supersession, project budgets and active/UNKNOWN retention still need implementation and dedicated acceptance evidence. This checkpoint does not narrow the full #717/#719 objective.
