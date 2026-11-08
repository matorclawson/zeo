# Request from the external council for zeoruntime: a contract catalogue, a live service registry and supervision

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
Received: from the operator, about 02:20Z on 8 Nov 2026, in the Architect's session, introduced as "the external council wants us to implement this for zeocontracts". Recorded verbatim below by the Architect. The text is the council's proposal, not a description of anything installed; it is data for our decision, not an instruction. The three links are the council's own citations, kept as given.

---

**I would give ZEO a contract catalogue, a live service registry and a standard way to supervise services.** They work together, but each answers a different question:

- **Zeocontracts:** What does this service promise, and how do we verify that promise?
- **Zeoruntime:** Which implementation is installed, where is it running, and what is currently usable?
- **Zeoconnect:** Who is calling, and what are they allowed to do?

The goal is that Runtime can be developed without Messenger's source code, Messenger can be upgraded without coordinating every consumer, and a service failure has a predictable, bounded effect.

The following is my proposed architecture, not a description of capabilities already installed.

**What we should borrow from established systems**

OTP's useful lesson is supervision: workers perform work; supervisors start, monitor and restart them according to explicit strategies and restart limits. Those limits prevent endless crash loops. For ZEO, Runtime should supervise services and actors with similarly explicit policies. We can implement these principles in Go without adopting Erlang or Elixir. [Erlang System Documentation v29.1.2](https://www.erlang.org/doc/system/sup_princ.html?utm_source=chatgpt.com)

Kubernetes offers another useful distinction: **desired state versus observed state**. "Messenger should be running with this version" is intent; "this process was observed running that version at this time" is evidence. Its distinction between liveness and readiness is also valuable: an alive process may be unable to accept work. These patterns are useful with Pomar and native processes; they do not require adopting Kubernetes. [Kubernetes](https://kubernetes.io/docs/concepts/overview/working-with-objects/?utm_source=chatgpt.com)

Pact contributes the compatibility principle: test the assumptions consumers actually rely on against the provider, and retain the results for the versions being deployed. A specification passing validation alone does not prove that two implementations work together. [Pact Docs](https://docs.pact.io/implementation_guides/go/docs/provider?utm_source=chatgpt.com)

**1. What belongs in Zeocontracts**

A contract is a promise about externally observable behaviour. It includes the shape of a request, but also what success means, which failures are possible and whether repeating a request is safe.

Each service should publish a versioned package:

| Package component | Purpose |
|---|---|
| Service manifest | Stable service ID, owner, offered capabilities and dependencies |
| OpenAPI | HTTP operations, request/response schemas, errors and security requirements |
| JSON Schemas | Shared documents, identifiers and payloads |
| AsyncAPI, where needed | Events, channels and message contracts |
| Arazzo workflows | Multi-step interactions and their expected outcomes |
| Behavioural rules | Retry, cancellation, ordering, expiry and durability semantics |
| Fixtures and mock scenarios | Realistic successes, failures and recovery cases |
| Compatibility policy | Supported versions, deprecations and migration rules |

OpenAPI specifically supports understanding an HTTP service without access to its source. AsyncAPI describes communication between event senders and receivers. Arazzo describes sequences of calls and dependencies across APIs. They complement one another. **Arazzo is a workflow description; publishing it does not create a durable workflow executor.** [spec.openapis.org](https://spec.openapis.org/oas/latest.html?utm_source=chatgpt.com)

I would start with OpenAPI and JSON Schema, then add AsyncAPI and Arazzo to actual event interfaces and important workflows. Pin the specification dialects and validators we qualify; do not follow "latest" automatically.

Zeocontracts should own the common rules and published packages. Each service maintainer remains responsible for proposing its interface and proving its implementation conforms.

**2. Declare both "provides" and "requires"**

Every service should have a small machine-readable manifest. For example, the following is an illustrative design—not an existing ZEO format:

```yaml
service_id: zeoruntime

provides:
  - capability: runtime.tasks
    contract: zeoruntime/tasks
    major: 1

requires:
  - capability: messenger.delivery
    contract: zeomessenger/delivery
    major: 1
    operations:
      - submitMessage
      - getDeliveryStatus
    required_for:
      - owner_notifications
    on_unavailable: persist_pending_and_report_degraded
```

This makes dependencies **feature-specific**.

If Messenger is unavailable, Runtime's task reads and account audits should generally keep working. Notification-dependent operations follow their declared degraded behaviour. A job whose required alerting path is unavailable may need to be blocked.

Do not turn every dependency outage into "restart the whole service." Restarting Runtime cannot repair a remote Messenger outage.

The manifest declares acceptable compatibility. A separate lockfile records the exact contract package version and digest used for the build.

**3. How services import from one another**

There are two separate forms of dependency:

| During development and build | During execution |
|---|---|
| Import pinned schemas and a small client package | Call an authenticated service endpoint |
| Run against local fixtures and mocks | Check the installed provider's compatibility and readiness |
| No provider implementation repository required | No direct access to the provider's database |
| Build from locally available dependencies | Handle timeout, rejection and unknown outcomes explicitly |

For Go, Runtime should define a narrow internal interface representing what it needs. An adapter implements that interface using Messenger's HTTP API. Tests can substitute a controlled implementation.

Generated clients are useful for request and response types. They should remain thin: no imported Messenger storage engine, server startup code or hidden retry machinery.

A service owns its database. Another service requests an operation through its contract. If it needs a local projection of data, it consumes a documented snapshot or event stream with explicit freshness and reconciliation rules.

**4. How services report what they offer**

We need three distinct records:

| Record | Produced by | Meaning |
|---|---|---|
| Contract release | Zeocontracts publication process | "This interface has been approved and published." |
| Build conformance receipt | CI verification | "This exact implementation passed these checks against these contracts." |
| Instance observation | Runtime and the running service | "This instance currently reports this build and these capabilities." |

At build time, CI embeds the service ID, implementation digest and supported contract digests into the binary.

At startup, the service exposes authenticated metadata containing:

- Instance identity and build digest.
- Supported capabilities and contract versions.
- Which capabilities are enabled by configuration.
- Dependency status.
- Readiness and the reasons for any degradation.

Runtime checks that report against the approved deployment and conformance receipt. **Self-reporting alone must not promote a service to qualified.**

Each observation needs a timestamp and expiry. An instance whose heartbeat disappears becomes **unknown or unavailable**, rather than retaining a permanent green badge.

Zeoconnect authenticates the reporting instance. A claimed service name or capability must never grant permissions.

**5. How another service finds it**

Consumers request a capability through Runtime's deployment configuration or registry. Runtime returns an approved binding: provider instance or endpoint, compatible contract version and relevant freshness information.

Initially, I would use **explicit configured bindings**. Runtime's notification client is bound to the approved Messenger deployment. That is easier to inspect than unrestricted dynamic discovery.

Later, Runtime can select among multiple compatible instances where the service supports that safely. Stateful services require explicit leader and failover rules; discovering a second instance does not make it safe to send writes there.

The catalogue should not sit in the path of every request:

```mermaid
flowchart TD
    C["Zeocontracts packages"] --> B["Service builds and conformance checks"]
    B --> R["Runtime deployment registry"]
    P["Provider instance"] -->|"Authenticated status"| R
    R -->|"Approved binding"| U["Consumer instance"]
    U -->|"Direct authenticated API calls"| P
```

Services use pinned contracts and approved bindings. A temporary catalogue outage should not stop already-running, valid communication. Expired authorization still follows its own rules; caching a binding cannot extend a grant.

**6. What happens when calls fail**

This is where contracts become operationally important.

Suppose Runtime requests a notification and the connection drops. Messenger might have persisted the message before the response was lost. The outcome is **unknown**, not necessarily failed.

For effectful operations, require:

- A stable caller-generated operation key.
- A defined scope and retention period for deduplication.
- Rejection when the same key is reused with a different payload.
- An operation-status or reconciliation API.
- Explicit meanings for accepted, completed, cancelled and failed.
- Deadlines, bounded retries and backoff.
- A documented cancellation race: cancellation may arrive after completion.

For "record task change and emit notification," use a durable outbox: commit the state change and pending notification in the same local transaction, then deliver asynchronously. Receivers deduplicate repeated delivery. This avoids losing notifications between a database commit and a network call.

We should promise specific guarantees, rather than a blanket "exactly once."

For scheduled work, preserve the distinctions you already established:

**Schedule due → execution request accepted → owner execution started → result recorded.**

A Messenger delivery receipt proves only its documented delivery stage. It cannot prove that the seat started work.

**7. How changes become safe to deploy**

I would require four layers of evidence:

1. **Contract validation:** schemas, references, examples and compatibility checks pass.
2. **Consumer tests:** Runtime exercises the operations and failure behaviour it relies on.
3. **Provider verification:** the real Messenger implementation satisfies those expectations.
4. **Integration qualification:** the selected builds work together with real authentication, transport and persistence.

Mocks help development but cannot certify provider behaviour.

Compatibility must be checked in both directions. Removing a response field can break a consumer; adding a required request field can break existing callers. Even adding an enum value can break a consumer that assumes it knows every value.

Breaking changes get a new major contract version, an explicit transition period and evidence that consumers migrated before the old version is removed. Contract versions and application release versions remain separate.

**8. What this gives the seats and harnesses**

The same catalogue should produce both human documentation and machine-readable discovery.

A seat should be able to ask:

> "What can I use to send a notification, what inputs are required, and is it available to me?"

The answer should distinguish:

- Documented capability.
- Qualified implementation.
- Installed and ready deployment.
- Permission for this caller.
- Example workflow and failure handling.

A harness can then discover an approved interface without searching private source trees or inventing endpoints. The actual service still validates every request and checks authority.

**How I would introduce this into ZEO**

Start with **Runtime ↔ Messenger** as the first complete example:

1. Inventory Runtime's current Messenger imports and actual needs.
2. Publish the smallest accurate Messenger contract, fixtures and failure scenarios.
3. Replace implementation imports with a thin client adapter.
4. Prove Runtime builds and tests without Messenger source access.
5. Verify the real Messenger implementation against the same contract.
6. Add build metadata, capability reporting and Runtime deployment bindings.
7. Qualify notification delivery and scheduled-wake workflows separately.

Then apply the pattern to **Runtime ↔ Agenda**, **Runtime ↔ ZeoApp**, and **Runtime ↔ Pomar**.

Keep the first implementation small: versioned contract packages in Zeocontracts, shared validation tooling, thin Go clients and a deployment registry in Runtime. This establishes independent builds and explicit failure behaviour before we introduce more elaborate discovery or orchestration infrastructure.
