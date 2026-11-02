**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

Verbatim text the operator gave the Architect on 2026-10-25 at about 15:12 UTC, with the instruction to send the direction to the Architect, Runtime, Pomar, Scheduler and Connect. The operator added at about 15:16 UTC: "i also stopped the zeomessenger under codex, move it back to claude code, where we again have capacity, the codex actor kept retrying and retrying adn was unable to establish a connection with codex, we seem to be hitting concurrency limits within codex".

---

**Yes. Stop treating the host as having one shared agent account.** The intended unit is an actor running in a Pomar environment, assigned an authorised provider account. Several actors may share an account within its capacity; different actors on the same host can use different accounts.

Three things must remain separate:

| Component | Responsibility |
|---|---|
| **Seat** | Permanent organisational identity, mailbox, responsibilities and durable work |
| **Actor in Pomar** | Replaceable execution environment, harness, session and working files |
| **Provider account** | Authentication, entitlement and available request capacity |

**Pomar provides isolation; Runtime and Scheduler decide placement and account allocation; Connect handles credential access.** Putting actors in separate containers will not reduce account-level throttling if they all authenticate with the same account.

The observed 429s establish provider pressure, but the specific limit is still inferred. Account allocation needs to be measured rather than assumed.

Send this to the Architect, Runtime, Pomar, Scheduler and Connect:

---

**Operator direction: restore Messenger using Claude and implement account-aware actor placement**

We have a viable Claude Code account and multiple authorised Codex accounts. The migration must use that capacity deliberately instead of concentrating every actor on one Codex account.

**1. Restore Messenger’s work now.**

Use the available Claude Code account for a fresh Messenger actor, with the recovery handover, preserved work and mail hooks isolated as already directed.

Before starting it, stop or suspend the retrying Codex actor through the supported lifecycle and verify that it cannot later resume writes alongside its replacement. Preserve its session and work.

The earlier Claude memory incidents remain unresolved. Run the external footprint sampler and bounded recovery controls from the start. Do not resume the failed conversation or restore its problematic hook configuration.

Prefer an existing supported Pomar launch path. If that path cannot launch the actor today, state the exact missing capability and use an explicitly recorded temporary isolated launch arrangement. The full account-placement implementation must not become another prerequisite for repairing Messenger.

Acceptance: the replacement reads the handover, inspects the preserved changes, executes the relevant tests and produces a concrete result. A running process or changed session log is not evidence of work.

**2. Inventory accounts and actual actor assignments.**

Runtime and Connect should establish, without publishing credentials:

- The available authorised accounts, using opaque account IDs.
- Vendor, supported authentication method and current availability.
- Which actors currently use each account.
- Recent successful requests, 429s and quota observations.
- Whether account identity is verified or merely inferred from a shared configuration directory.

Distinguish available weekly allowance from current request capacity. Use each account within its permitted access and limits; do not respond to throttling by blindly rotating identities.

**3. Make Pomar’s isolation real.**

Pomar owns the execution capability for multiple actors using different accounts of the same vendor on one host.

Inspect the existing implementation first. Identify what already works and implement the smallest missing pieces so that each actor has:

- Its own home, harness configuration, session storage and writable workspace.
- An explicit binding to its assigned provider account.
- Credential access scoped to that assignment through Connect or the supported authentication mechanism.
- No unintended fallback to the host’s default account.
- Logs that identify the actor and opaque account ID without exposing secrets.

Do not copy a shared credential directory into every instance and call that account isolation. Establish the supported login or delegation method for each harness and verify it in the deployed version.

**4. Schedule against account capacity as well as host capacity.**

Runtime/Scheduler owns admission and placement. Track capacity separately by host, provider account and any applicable model or service limit.

Introduce a conservative per-account active-request budget, informed by measurements. Count requests in flight, not merely open terminals.

On 429:

- Respect server retry guidance where available.
- Back off and avoid synchronised retry waves.
- Reduce admission to the affected account.
- Preserve the actor’s work and assignment.
- Do not restart the actor or duplicate the job.

Prioritise Messenger repair. Any reassignment to another account must be explicit and must prevent the original attempt from later executing the same work.

**5. Demonstrate the multi-account capability before expanding the migration.**

Pomar and Runtime should jointly demonstrate:

1. Two actors on the same host, in separate Pomar environments, authenticated to two different authorised Codex accounts.
2. A Claude actor operating alongside them.
3. Each actor producing a small verifiable work result.
4. No shared session files, unintended credential access or account fallback.
5. Simulated provider pressure on one assignment causing admission/backoff behaviour without restarting or duplicating work.
6. A controlled actor replacement retaining the same seat, mailbox and durable work.

Use a small pilot before migrating the remaining seats. Account isolation, reliable recovery and useful throughput are the acceptance criteria.

**6. Report ownership and delivery clearly.**

- **Architect:** priority decisions and coordination.
- **Runtime:** actor lifecycle, assignment and prevention of overlapping actors.
- **Scheduler:** capacity admission and provider-pressure handling.
- **Pomar:** isolated environments and harness execution.
- **Connect:** account inventory and scoped authentication access.
- **Messenger:** resume the store repair.

Return a short Markdown checkpoint in the org with a commit-pinned URL: Messenger’s first executed result, the account-to-actor mapping without secrets, what Pomar already supports, the exact implementation gaps and the next pilot outcome.

---

This is the practical test of the seat–actor separation: **Messenger keeps its identity and work while its actor, harness and account can change through a controlled handover.** The host should not determine which account every seat uses.
