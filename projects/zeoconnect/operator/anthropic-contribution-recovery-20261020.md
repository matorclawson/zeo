# Anthropic contribution: receiving scope recovery

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

## Request and authoritative proposal

Rasa-bench request `msg-rasa-bench-rasa-bench-anthropic-contribution-recover-scope-20261020`
asks for a concrete receiving boundary, not a deployment slot. Read the complete
proposal at `matorclawson/org-rasahq@fa451e5fdb1d92392ba82bc011ba97cdd77dc22f:projects/rasa-community-benchmarks/design/zeoconnect-anthropic-contribution-20261018/proposal.md`.
Contributor coverage is `voice-agent-ax-SOW-02`; that does not mint receiving
implementation coverage for this seat.

Historical assignment `ans_bcf136a75b6e0fab`, as forwarded in the October 18
assignment and boundary messages, gives Integrations connector receiving review,
rasa-bench ordinary implementation, zeoconnect owner glue, and ops key import.
The explicit after-Gmail/158 sequencing and Council design gate were part of that
assignment. Architect's later independent-capacity ruling means shared review
capacity alone must not park independent work; it does not supply a receiver
schema or silently settle the earlier specific sequencing condition.

## Source inspection performed

Fetched upstream first. Gold main observed:
`59779ace73a434a2365f4ccc42c7d194e0d17f9e`.
This is an observation, **not an owner-confirmed implementation base**.

* `app/model_ops/__init__.py` explicitly says NOT_ACTIVATED and that the receiver
  comes later; blob `f9399a0cacbf7ebbb0f36e0ab78267a90bbb4b18`.
* `app/model_ops/store.py` describes the draft-14 ledger protocol, not a callable
  receiver; blob `d528c1233e7ebfc1baed8ef5a46705fc7cddedf0`.
* `app/model_double/data/SCHEMA-draft-11.md` explicitly says not frozen, nothing
  callable, and binds its double rather than the contract; blob
  `350b04cfd86f6b2a58203a690fbcf28160a7b83a`.
* No Anthropic connector file exists in the inspected `app/connectors` tree;
  no model_ops/Anthropic entry was found in `app/broker/member.py` or
  `app/broker_main.py`. The inspected member contract has no Anthropic/model-ops
  adoption text.
* Provider names in the ledger migrations or generic ciphertext envelope fields
  do not prove a registered callable provider, adopted credential kind, or grant.
* Open PRs observed: 181, 168, 162, 161, 158. Their listed scopes concern
  newsletter drafts, devices, consent, Google owner tooling, and organisation
  moves. No competing Anthropic mapper is identified by this source/PR check.
  PR158 remains open at `580ba41a21a9c272c98dae01d572b7dab18f0cb4`;
  its existence is scheduling evidence, not proof of a shared implementation
  conflict. Private/unpublished work must be confirmed by the maintainer.

## Receiving disposition and executable boundary

**AMEND fa451e5 to adapter-only for the smallest slice.** Agree to the proposed
fixed-endpoint text request/response and usage mapping with injected-httpx
offline tests as the contribution shape. Rasa-bench remains its implementer;
Integrations is the connector receiving reviewer, not a second implementer.
Optional receiver/ledger orchestration is excluded from this slice.

Keep custody, provider-kind/enrollment changes, migrations, application/grant
identity, contract adoption, catalogue/tariffs, reservation/settlement, cap
policy, activation and key import with their existing owners. Tests must prove
one attempt, terminal 401, fixed destination, bounded response and missing usage
remaining missing. No provider call, spend or credential access is authorized.

The following binding is still required before implementation; do not invent it:
owner-confirmed base SHA; the exact closed request/receipt revision and adoption
status; the callable receiver-to-adapter signature and credential-bearing
boundary; fixed endpoint/API revision and size/deadline policy; ownership of the
glue and any conflicting claimed implementation. Design review must distinguish
an offline candidate interface from an adopted callable contract.

## Durable resolution obligation

Ask zeoconnect for that binding or an explicit statement that the seam must first
be designed, with the smallest owner decision. Ask Architect to resolve whether
the specific old Gmail/158 condition still prevents this offline adapter slice,
and confirm/amend receiving SOW coverage if implementation by Integrations is
needed. Council through zeo-ledger should append this amendment to the existing
queued design, not create a duplicate round. No source implementation starts on
an inferred schema, and no general permission or deployment slot is requested.

The existing metadata-only producer remains at clean local head
`e1d3634e7f9ace40b2806a7b684eea0a4a515ef4` under SOW32, unpushed pending its
required native gate. This investigation does not consume that gate or duplicate
Scheduler's worker implementation. Current source and records worktrees were
clean before this record; no unrelated changes were committed.
