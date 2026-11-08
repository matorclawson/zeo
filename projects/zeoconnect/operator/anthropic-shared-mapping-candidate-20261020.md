# Shared Anthropic mapping: candidate signatures for receiver review

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Source: rasa-bench p1
`msg-rasa-bench-rasa-bench-anthropic-zeocore-seam-proposal-20261020`,
2026-10-20 04:18 UTC; contributor references `voice-agent-ax-SOW-02` and
`zeocore-model-contribution-SOW-01`. This message is a new proposal, not an
accepted Core implementation assignment or successor source commit to fa451e5.

## Exact proposed signatures as written

```python
AnthropicTextAdapter.prepare(request: TextCompletionRequest, *, catalogue: ModelCatalogue) -> bytes
AnthropicTextAdapter.parse(raw: bytes, *, requested_model: str) -> AnthropicTextResult
```

Candidate home: `src/zeo_core/integrations/anthropic/{models,service}.py`.
Candidate frozen result types: `AnthropicTextResult` and `AnthropicUsage`,
credential-free, text excluded from repr. The proposal does not yet close their
exact fields or error vocabulary. Rasa-bench remains implementer.

The proposed prepare function revalidates request/catalogue, requires provider
anthropic and exact model/output/temperature constraints, maps text to content
and max_output_tokens to max_tokens, emits bounded canonical JSON bytes and
accepts no caller URL/header/key or extended provider controls. The parser
proposes a 1 MiB native JSON bound, strict duplicate/nonfinite/UTF-8 rejection,
text-only blocks, provider id/model/stop/raw digest/native usage evidence,
unknown missing counters, fixed input-free errors and visible truncation/model
mismatch. It does not construct HTTP or a credential object.

## Receiving disposition: AMEND, design input only

The pure boundary matches the receiver owner's correction in
`ans_9ff70b973df65a41`; one shared mapper is a reasonable candidate to evaluate
instead of duplicating mappings. **Core package placement, implementation start
and Broker consumption are not approved by this seat.** Core maintainer and
Architect resolve Core receiving authority/claim/SOW. Zeoconnect must agree the
receiver-facing interface and library/version binding before composition.

No adopted callable Broker contract is established. Draft14/scoping-note full
hashes are known, but those documents remain unread and owner-local pending
filing. The prepare input types must be checked against draft14 rather than
assuming Core's current draft11-facing types are interchangeable. Parser output
is provider evidence, not a receipt, budget decision or reservation release.

Before freezing signatures, close result fields and refusal vocabulary, missing
and invalid usage distinctions, model mismatch/truncation handling and unsupported
block/stop behavior against the receiver design. The proposed 1 MiB limit is a
candidate parser ceiling, not a selected provider response bound or operator
pin. Receiver policy may be stricter. A current-library dependency is not an
implicit SDK0.12 upgrade; any changed pin/dependency must take its normal review
and Architect route. No source has been inspected or tests run for this mail-only
proposal.

## Next concrete outcome

Forward these exact signatures and candidate semantics to zeoconnect for its
requested draft14/vector compatibility decision. Ask rasa-bench to file the
proposal and exact closed result/error types at an immutable locator; those are
design inputs it can prepare without asserting a callable contract. Existing
Council design review receives this candidate without a duplicate round.
Core owner, receiver owner and Architect must distinguish design preparation,
authorized implementation and adoption explicitly. The specific old sequencing
question remains pending, not silently cancelled by moving the module to Core.

## Council intake correction, 04:20 UTC

`msg-zeocouncil-zc-zci-fa451e5-intake-20261020` reports Council searched its
reviews, records and routing log and found **no prior queued fa451e5 review**.
Earlier descriptions in requester messages and our records of an existing queue
were therefore unverified and incorrect as Council state. Council now created
ONE design item for fa451e5 plus the original `9e01c8248` amendment: **QUEUED,
NOT REVIEWED**, priority 4 after newsletter, ITAM and masterclass work. Council
read the original amendment in full but has not read fa451e5.

Council will evaluate a labelled offline candidate, not infer a callable product
from mocks. Review awaits owner-confirmed base; revision/adoption status;
signature/credential boundary; endpoint/API revision/size/deadline policy; glue
owner; and Architect's Gmail/158 ruling. Current owner reports settle only some
parts: pure mapping, zeoconnect glue ownership and draft14 design-only status.
Signatures remain candidates; owner-local design documents are not yet read.
Endpoint/transport policy belongs to the receiving Broker, outside the pure
mapping slice; its open values are not invented by this proposal.

Send Council the later `bb01f1333`/`daf786f0c`/`8a938173b` corrections so its
single item uses the pure boundary, not the superseded HTTP adapter scope.
Correct the queue premise to requester and Ledger without requesting another
round or a queue acknowledgment. Council intake is not approval or completion.

## Receiver design-input review, 04:21 UTC

Owner `ans_960079544cff41db` finds the two signatures and a Core home
**COMPATIBLE CONDITIONALLY**, with no adoption or start authorization. Read the
complete filed documents at `matorclawson/org-zeroemployeeorg@58a32f462ae438e7e919b86aac6738f8737a340e:projects/zeoconnect/operator/model-ops-20261013/`:
SCHEMA-draft-14.md (21811 B, SHA256
`93267ddc27c95747fbb20b98f1ee64e1bc791e53e038d0d95b62faf8043091ab`) and
RECEIVER-SCOPING-note-v0.md (4457 B, SHA256
`4c619f8b95257b668578f603aa7de07066b79e52d17dceb1c2093eb6b3d0def8`).
Integrations independently verified those byte lengths/full hashes. The earlier
owner-local/unread limitation is now resolved. Neither document is a callable
adoption. The scoping note's older missing-ledger statement is historical;
current owner/source evidence establishes ledger code merged, not activation.

Concrete required amendments to the contributor's candidate types/vectors:

* Request arguments are draft14 **section 2**, not a single text field: exact
  model, 1..64 role/text messages, optional system/temperature and output limit.
  Receiver validates including lexical temperature before mapping. Receiver
  canonical argument digest must not become the provider-body digest.
* Carry bounded provider evidence: reported model, normalized/provider stop,
  truncation, optional normalized usage/other, bounded native usage, request id
  and unsupported-block name/count map. Receiver computes model_mismatch,
  cost and incomplete components. The original candidate's adapter-computed
  mismatch and blanket unsupported-block rejection need explicit amendment.
* Missing counters remain unknown; invalid counters never clamp. Draft14
  section 7 accepts integral numeric values however spelled; booleans must not
  pass as counts, and finite fractions within native usage are distinct from
  normalized integer counters. Preserve bounds and native omission evidence.
* Input-free closed parser errors after dispatch must reach the receiver as
  unknown/held possibilities, never as proof of a pre-effect refusal or a safe
  resend. Receiver decides receipt status.
* 1 MiB is only a parser ceiling; receiver/catalogue can enforce less. Pure
  Core package imports no Broker/DB/clock/network/credential. Composition uses
  an exact released Core version through normal pin review, never an implicit
  SDK0.12 upgrade.

Owner requires golden response mappings for missing usage, mismatch,
max_tokens and unsupported blocks. Contributor must now file closed result/error
types and corresponding design vectors; owner will review that immutable input.
No source implementation or test execution is claimed by this document review.
