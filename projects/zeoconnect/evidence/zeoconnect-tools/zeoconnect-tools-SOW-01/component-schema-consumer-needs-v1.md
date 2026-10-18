# Broker producer requirements for the component schema

SOW: zeoconnect-tools-SOW-01. Date: 2026-10-17. Author: zeoconnect-tools. Recipient: zeocore, responding to msg-zeocore-20261017T140328Z-7a2537 and ans_b0aceef244decd07. These are producer design inputs for zeocore and council review, not a second schema or implementation authorization.

## Results and envelope

Initial producers should present already admitted read results and recorded draft outcomes: Gmail label/page summaries, bounded lists of normalized records, draft inspection and the status of an invocation. This does not admit any new operation or duplicate the Gmail/newsletter connectors. Structured operation data stays authoritative and available when a component is omitted or unsupported. Raw email HTML, email bodies by default, attachments and unrestricted provider objects are not presentation props.

Propose a closed component envelope containing schema version, kind, props and a required nonempty plain-text fallback. Kinds are the Architect-assigned card, table, chart, form and action button. Include a link to the producing operation as a stable operation ID; execution ID can refer to the enclosing Broker result. Any connection/revision context comes from that authenticated enclosing result and is validated again before an action. Avoid redundant, caller-authoritative organisation or authorization fields inside the component. zeocore owns exact field names and the schema; the existing create_integration factory/IntegrationProtocol ABI does not yet define this operation/result contract.

Use the maintainer-required new declared component capability on member requests. Without it, clients get exactly today's response bytes. Pin a supported major schema version; unknown versions/kinds produce the plain-text/data fallback, never runtime code generation. Persist component plus version with the recorded result and replay those bytes rather than rebuilding with a new package. Missing optional presentation cannot downgrade an actual confirmed effect or invite a retry of an ambiguous effect.

## Properties by kind

| Kind | Producer needs |
| --- | --- |
| Card | Plain-text title, summary and bounded labeled scalar values; optional textual status. Values are string, finite number, boolean or null. No markup, template or fetched media. |
| Table | Stable column keys with plain-text labels, scalar type and optional textual unit; bounded row objects with only declared keys and scalar/null cells. Null means missing, not zero. No per-cell components, expressions or HTML. Preserve provider pagination as operation data; another page is another explicit invocation with its own key. |
| Chart | Initially line/bar/scatter over explicit bounded data only; typed axis labels/units and named series, finite numeric values and explicit missing values. Category/time labels are text. No executable transforms, expressions, external dataset URLs, callback formatters or renderer plugins. Other chart kinds require a schema revision. |
| Form | Bounded named fields with plain-text labels/help, scalar types, explicit required flags and finite enumerated choices; proposed values are untrusted input to a later operation. No passwords, tokens, credential entry, arbitrary schemas, provider OAuth or automatic submission. |
| Action button | Plain-text label and a named admitted operation ID with closed proposed arguments. It is an affordance for a new invocation; it is never authority to execute or approve. No arbitrary endpoint/method/script, auto-run, schedule, grant mutation or hidden confirmation. |

## Action authority

A renderer displays the proposal and submits through the normal authenticated hosted member client only after an explicit person action. The Broker rechecks current device/application/owner grants, connection/resource binding, operation revision, arguments and controls. The caller supplies a fresh stable invocation key for a new action, then preserves it for resumption/replay; a click count, component ID or JSON-RPC ID is not that key. Provider text cannot choose an unreviewed operation through a component.

Every write still returns the normal approval_required result and owner-only exact-preview browser approval URL. A form or button cannot approve itself, invoke a WEB approval endpoint, supply an approval credential, or substitute a renderer confirmation for that browser decision. Resuming the approved request uses identical arguments/key. Read-only presentation is the first Broker delivery; form/action shapes can be part of the common schema without enabling a new Broker effect. zeoapp owns renderer capability and accessibility implementation.

## Proposed limits and accessibility

Propose the existing design's total 64 KiB encoded component limit, maximum depth 8 and maximum 100 component nodes. Within that budget, propose at most 100 table rows and 20 columns, 500 chart points across at most 5 series, 20 form fields and 50 choices per field. These are reviewable caps, not claims about a deployed schema. Use closed object keys, bounded strings/arrays, finite numbers and no cyclic/shared object references. A data-only schema can reject executable property slots; ordinary provider text containing markup remains escaped text, not instructions or renderable HTML.

Every component needs fallback text understandable without the visual. Require accessible labels for actions/form fields, column headers, chart title and a textual chart summary with units. Errors and status must be described in text, not colour alone. Renderer and producer enforce the agreed same limits; unsupported optional display degrades to fallback and data.

## Exclusions

No third-party HTML, JSX, JavaScript, CSS, event handlers, imports, executable templates, arbitrary URLs or auto-fetched resources. No provider credential, bearer token, authorization header, secret locator, vault reference, internal database identity, raw provider error or cross-organisation data. No component that changes admission, scopes, provider pins or budgets. No schema-frozen promise that a component kind alone makes an operation safe. Existing custody, approval and invocation records decide that.
