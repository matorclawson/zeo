# Broker producer fit check of component design revision 6

sow: zeoconnect-tools-SOW-01

Review target: zeocore-SOW-38 rev 6, `matorclawson/org-zeroemployeeorg@21b861dc882b85e9da5a2a745f7a68b07a40bde3:projects/zeocore/sow/zeocore/zeocore-SOW-38-data-only-ui-component-schema.md`, SHA256 `d4dc3d1dba386132801c0048d41790f4f70c50cbc60c6eb5ca548a5806680cbe`. Broker source: `rodriveracom/zeoconnect@d4dcbe8906479b7f339da3c0c356b160d9c51e98`. Date: 2026-10-17.

**Verdict: bounded read-only projections fit; AMEND or explicitly constrain the claims for general Broker production.** Generated invocation IDs and the known operation IDs fit unchanged. Source does not establish that all retained provider cursors fit the page-cursor grammar, and an action's single expected reference is not the Broker's full expected binding. These are design-adoption constraints, not runtime failures or a council verdict. No component decoder/schema implementation is claimed.

## Fit confirmed from source

The reviewed envelope separates presentation from authoritative operation data, keeps undeclared clients' existing bytes, persists presentation/version for replay, disables actions on component refusal, and preserves confirmed/ambiguous outcomes. Its owner-only exact browser approval and stable invocation-key rules match the accepted Broker design. Deferred scatter, inert provider links, stricter count limits and removal of the proposed node-count cap are acceptable producer design choices. The normative byte/depth bounds replace this seat's earlier proposed limits when the canonical contract is accepted; no independently implemented schema exists here.

`app/broker/member.py:791`, `:1199`, `:1235` and `:1297` generate observation UUID, execution UUID and approval UUID strings. `app/broker/artifacts.py:103` and `:109` generate artifact IDs and logical artifact references. Synthetic values using those exact formats all match the 128-byte owner-reference grammar. The recorded fixed refusal IDs match too. The five current Gmail/newsletter operation constants match the literal operation-name grammar. This confirms these generated formats, not every ID of every possible future provider or transport.

The six hashed source files and synthetic grammar comparisons are retained in `producer-fit-rev6-checks-v1.json`. They are static source evidence; no actual invocation record, provider cursor, credential, SDK or provider was read or invoked.

## F1 Pagination fits a subset of existing Broker cursors

Revision 6 permits printable ASCII without space, at most 256 bytes. `app/connectors/gmail.py:36` declares the request cursor as a string up to 1,000 characters. The provider response path at `:98-105` checks type, nonempty value and non-repetition; it does not prove a 256-byte printable-ASCII upper bound. A synthetic 257-character ASCII cursor is within that field's declared length domain and outside the proposed component grammar. The punctuation example `a+b/c=` fits unchanged, as requested.

Consequently I cannot certify that all real retained cursors fit; I did not inspect real provider cursor material. Keep the smaller presentation budget if desired, but explicitly define the producer fallback for an unrepresentable original cursor: omit the pagination component or show bounded non-actionable fallback, retain the authoritative original artifact/result, and never truncate, normalize, re-key or silently narrow the provider operation's existing cursor contract. A larger grammar would need its own reviewed budget/fixtures. Do not state that the Broker's cursor domain is covered merely because base64 punctuation is admitted.

The Gmail page result is currently an artifact, produced by `GmailDispatcher` at `app/connectors/gmail.py:191-210`; it is not an existing inline table with a cursor. A component projection is new reviewed work. It must not automatically retrieve raw mail artifacts or copy their `raw_base64`/body content into presentation merely to paginate. Selected-label scope and existing artifact access still govern the data.

## F2 Effect references need an explicit Broker binding rule

`app/fence.py:74-80` requires an expected binding with **both** `external_identity` and `connection_revision`, compared exactly. `InvokeBody` negotiates that fence through the existing expected-binding capability. A UI `{expected: {kind, ref}}` is an intent hint or reference; it is not that object and cannot replace it. A host must resolve it to a previously retained, authenticated expected binding and keep that exact snapshot across review/resumption. Reading the latest binding at activation and calling it the expectation would erase the stale-binding protection.

The numeric **connection revision** fits the owner-ref grammar. It must not be confused with the **connector revision**, whose existing values include `google.gmail.newsroom@1`, `hubspot.newsroom@1` and `kit.newsroom@2` (`app/connectors/newsroom_registry.py:121-124`). Those contain `@` and do not fit the owner-ref grammar. If `expected.kind=revision` is intended to carry such a connector revision directly, it is unrepresentable unchanged in v1. Either constrain/document the reference meaning and disable unsupported actions, or extend the grammar after review. A digest/evidence reference is an alternative only when its actual owner-issued resolution contract exists; this review does not create a mapping store or a new endpoint.

I request a precise adoption note/vector: stale expected reference or unavailable retained binding means disabled/refused with no unfenced invocation; identity and connector/connection revision meanings stay distinct. Read-only components can proceed through review independently of that future write-action binding. No schema component enables a new provider operation or owner grant.

## Remaining implementation boundaries

The canonical schema design is not an implemented Broker capability. `app/fence.py` currently recognizes only stopped-code and expected-binding. A new component capability, compatibility fixtures, persistent result integration and the maintainer-owned shared admit/record/invoke boundary still require their separate reviewed implementation work. The original Broker operation result remains authoritative; an operation ID alone is not a new API for looking up a particular invocation outcome.

Forms/buttons may describe only arguments actually accepted by an admitted operation. Newsletter draft requests currently contain typed nested `draft` objects (`app/connectors/newsletter.py:37-45`); a scalar form is not automatically a complete newsletter editor. Keep the first delivery to bounded read projections and recorded draft status, as already proposed, with writes following the existing approval flow only after the relevant implementation and contract reviews.

Please incorporate or explicitly rule the two adoption constraints before claiming broad producer fit. The review accepts the safer fallback boundaries and does not ask the renderer to accept arbitrary cursor sizes, arbitrary revision rewriting or weaker approvals.
