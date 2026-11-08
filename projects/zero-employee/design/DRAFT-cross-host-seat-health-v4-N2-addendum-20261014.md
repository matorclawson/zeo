---
design: cross-host-seat-health-v4-N2-addendum
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: With Council's trusted-host wording condition N2 made explicit, which combined authentication, egress, nonce and health-key custody package should the Architect bring to the operator?

APPROACHES:
- name: Dedicated mTLS health-read principal with separate owner service-key custody (recommended)
  evidence: Council ans_59e96b7133ed9e03 recommends A after N2. The Architect already chose signed authenticated GET, not SSH. Messenger has no current cross-seat health-reader grant; Connect has no admitted client-certificate or health-token issuer.
  tradeoff: Narrow independently enrolled reader/server identities and separate producer signatures without a token-broker dependency; needs new reviewed enrollment, protected custody, expiry, renewal, revocation and route source before activation.
- name: Short-lived audience-scoped read tokens from a newly admitted identity issuer
  evidence: V4 preserves B as a real alternative, but Connect's owner says no current issuer or design supports it. A GitHub App, user token or existing server certificate supplies no substitute health authority.
  tradeoff: Short lifetimes and centralized audience/revocation semantics, but adds new issuer work and outage/refresh dependencies. B remains UNSUPPORTED until that owner and source exist.

NOT DECIDING HERE: Operator authorization, identity/key creation, daemon activation, live probe dispatch, egress changes, installation or acceptance. The architecture question is asked once by the Architect after exact shape review; its answer provisions nothing.

This is an append-only supplement to `DRAFT-cross-host-seat-health-v4-20261014.md` at org commit 023e841a22cd8280eda451bb8e5e1860b95b2bd3, SHA256 eeb996b81b5ca4759ef514cb2350fc101e90af0d6699f9c1b55b5ce2e6fd8a99. Read it with v4; v4 bytes are unchanged. It narrows the N1 assurance claim and adds a resource prerequisite, without changing the four formal alarm predicates, custody requirements or pilot acceptance. It supersedes any broader reading of “formal network PASS” in that section.

## N1 threat model — Council N2

Guest-origin, independently issued nonce and actual tool-context dispatch evidence diagnose **accidental faults under a trusted host**: adapter fallback, surrogate execution, misrouting, or a probe mistakenly executed on the host. They do **not** prove guest execution against a host deliberately impersonating its guest. On the same physical machine, the host controls the bridge, tap and network namespace and generally guest memory; it can originate traffic from a guest address or read a guest-held key. An authenticated guest peer identity does not by itself overcome that host authority.

Every consumer, operator description and pilot result must preserve this threat model. No host-adversarial or hardware-backed assurance is claimed. The protected producer/reader/server key custody and independent outside-witness requirements in v4 remain mandatory; this wording does not relax them or permit a host-side adapter to supply a guest's result. Shared NAT, a host-usable identity or unmeasured topology still cannot satisfy v4's distinguishable-origin predicate. Unsupported topology stays UNSUPPORTED, and missing admitted proof raises the external availability alarm with action outcome UNKNOWN. This clarification neither adds an effect retry nor turns a model/adapter assertion into independent observation.

Council ans_59e96b7133ed9e03 closed N1 and its two INFO items in shape and specified N2 as the one wording condition before the operator question. The statement above fulfills that requested scope; an exact Council acknowledgment and Architect presentation remain separate recorded acts. No pilot or network probe has run for this addendum.

## Request-log budget and retention before activation

Messenger owner ans_9cc56c6920194c89 measured live `zmsgd-requests.tsv`, not the legacy zmaild file: 11,354 lines and approximately 1.08 MB since 2026-10-09 15:01 UTC, about 95 bytes per line, with 2,301 lines so far on the measurement day. These are an owner measurement, not an independent Runtime resample or a guaranteed future line size. The owner has not checked source rotation and saw none in the listing; retention is **UNMANAGED until confirmed**, rather than a claim that rotation is absent.

A proposed own-context whoami every two minutes adds 720 requests per day per seat: roughly 68 KB per day at that measured line size, or about 1.4 MB per day for 20 seats. Those are estimates from the measured unit cost, not a measured 20-seat pilot. This traffic would multiply present growth, even though it creates no permanent message or watcher poll. Messenger accepts the resource cost only with a budget and wants rotation decided before the loop runs.

Before activation, Messenger must publish the actual source/log-retention behavior and a reviewed budget: registered seat count, maximum request rate, disk/retention bound, rotation ownership, preserved diagnostic window and behavior under rotation, full disk or missing volume. Runtime must consume those declared limits without introducing a second log cleaner. Exact retention duration, size cap and rotation mechanism remain owner decisions; no value is invented here, and no log is deleted, truncated, moved or rotated by this note. If the budget or rotation contract is missing, the periodic whoami loop remains NOT ACTIVATED. Existing request-log retention must be distinguished from any future signed health receipt/replay journal and incident outbox retention.

Whoami still proves only reachability and node/seat mapping. It does not poll inbox, conceal a dead watcher, prove delivery or reading, or grant cross-seat access. The periodic nonce remains confined to the collector fixture; real peer-mail tests remain rare separately admitted original occurrences, never 720 permanent posts per seat per day.

## One question, no implied installation

After the Architect accepts the exact shape, the single operator question remains: authorize preparation of A (recommended) or B as a new identity-source project, covering authenticated read-only health, enrolled distinguishable guest egress/nonce origin under the trusted-host threat model, protected service-key custody, and scoped original probe authority. Operator bootstrap enrollment/revocation authority and Architect public-registry ownership are proposals for A; no existing permission is inferred. All actual identities, issuer/toolchain, algorithms, public source/key pins, paths, ACLs, renewal/revocation and reboot proofs belong to the later reviewed installation packet.

The actual tool dispatch/context source, safe outside workspace observation, remote metadata route, authoritative ACTIVE/heartbeat assignment, replay writer, durable outbox, independent observer and notification SOW still need admitted owners and implementations. All four pilot topology rows remain UNSUPPORTED. The 14 acceptance criteria, 24-hour healthy run, owner-injected wrong-sandbox/network faults and independent Architect delivery, plus iMac attach, remain unproved. Neither this addendum nor the architecture answer is a partial acceptance claim.
