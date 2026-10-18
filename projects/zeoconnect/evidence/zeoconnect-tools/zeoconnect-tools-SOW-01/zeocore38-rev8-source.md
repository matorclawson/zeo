---
sow: zeocore
n: 38
rev: 8
supersedes: zeocore-SOW-38 rev 7 (08e763ef0); rev 6 was 21b861dc8 (council DESIGN ADEQUATE zc-zcore38-21b8-design-v1; its bytes REFUSE nothing that rev 7 and 8 accept except that rev 7 and 8 REQUIRE the envelope key complete, so rev 6 documents without it are refused by rev 7 and 8), rev 5 dc9cb2dbc, rev 4 0e0f81189, rev 3 7179ffe2c, rev 2 67efc9cfe; rev 1 was the Runtime mint (org-zeroemployeeorg@05a0c4301, HELD; identity spelling kept as minted)
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-17
updated: 2026-10-17
requested_by: "the Architect, ans_0b5e391f73db96ac: zeocore owns the shared data-only UI-component schema before the zeointegrations pilot; id minted by Runtime under zeo-rt-SOW-715/716"
cites: "the renderer's rev 7 fit check ans_3c5e392170fbe9d6 (R7-1); the council's five P3s of zc-zcore38-21b8-design-v1 and the producer's fit check ans_51bc506d59d67b16 (F1, F2) and the integration fit check ans_ffeffd26db31c720; the renderer's recheck ans_a16abcc58f45cc06 (C1); council delta check zc-zcore38-0e0f-design-v1 and the renderer's recheck ans_f73719a97a79a541 (R1 to R4); council verdict zc-zcore38-7179-design-v1 on rev 3 and zeoapp fit check ans_52a3995bf20d2557 (F1 to F5); zeoapp renderer input (ans_5e17a680c185bd7a, App source e79ad319); Broker producer input (zeoconnect-tools, ans_fd22b5c401f38820); VeyraX shapes (zeointegrations, ans_ad5175f779df519c, veyrax-platform@1cdddde9); ZEOCORE-SOW-35 rev e (client result slot); zeocore-SOW-36 rev 5 (section 3: contracts stay data only); zeoconnect SOW-36 consumer review (ans_dd7ec9255b989421)"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
restaufwand: 1   # council delta check of rev 4 and the renderer's and producer's fit rechecks
next_three_acts: ["send rev 4 to the council as the delta of zc-zcore38-7179-design-v1 and to zeoapp and zeoconnect-tools for a fit recheck", "after a verdict, bind the zeointegrations pilot to the exact accepted version and record", "carry the open questions to the renderer (scatter, link action) as a later version"]
done_when: "the council has given an explicit design verdict on the exact bytes of this file, zeoapp (renderer), zeoconnect-tools (producer) and zeointegrations have each given a fit check, and the pilot is bound to the accepted version; no code, renderer or route exists before that"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow38
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow38-ui-component-schema
last_host: matormini
open_questions:
  - id: zeocore#38#producer
    q: "The Broker producer's needs (zeoconnect-tools)."
    status: RESOLVED   # input ans_fd22b5c401f38820 reconciled; the producer's fit check on rev 4 is still to come
  - id: zeocore#38#veyrax
    q: "The result shapes the ported VeyraX integrations return (zeointegrations)."
    status: RESOLVED   # input ans_ad5175f779df519c recorded in section 13
  - id: zeocore#38#timestamp
    q: "One timestamp profile."
    status: RESOLVED   # council and zeoapp agree: the exact 20-byte profile of zeo.approval/v1, cited by reference (section 2); the form date has its own YYYY-MM-DD profile with the same calendar rules
  - id: zeocore#38#scatter
    q: "Scatter beside line and bar."
    status: RESOLVED   # deferred by the council and the renderer: v1 is line and bar; scatter is a later exact version (v2) with renderer agreement, fixtures and review
  - id: zeocore#38#links
    q: "Provider links."
    status: RESOLVED   # council and renderer agree: inert plain text only, never clickable or fetched from component data; any open action is a renderer feature outside this contract with its own review
---

# zeocore-SOW-38: the data-only UI-component contract (design, rev 8)

Design only. No renderer, route, plugin, credential or dependency is created or authorized, and no name below is final until the council rules. A valid-looking JSON object is not proof that any renderer implements it. This revision is self-contained: it answers the council's verdicts zc-zcore38-7179-design-v1 and zc-zcore38-0e0f-design-v1 and the renderer's fit checks ans_52a3995bf20d2557 (F1 to F5) and ans_f73719a97a79a541 (R1 to R4), and it restates every rule.

## 1. Purpose and boundary

One versioned, language-neutral contract by which a producer (the Broker, an integration) describes a result to a renderer (zeoapp first, later an inspector) as **data and meaning, never styling or code**. The renderer owns layout, fonts, spacing, colour, focus, keyboard and light/dark behaviour.

A component is a bounded view and an explicit **intent reference**. It is not a capability: decoding or rendering a button grants nothing. It never carries HTML, CSS, JavaScript, SVG-as-code, templates, plugins, URLs to fetch, commands, selectors, credentials, tokens, keys, signatures used as authority, opaque grants, nonces, producer-defined authorization rules, or a signed canonical payload. It does not replace a signed approval envelope or the producer's original result or receipt (the original stays retrievable by its operation id). Example operation names in this document are illustrative and non-admitted.

## 2. The envelope and the common grammar

```
{"schema": "zeo.ui-result/v1",
 "result_id": "<ref>",
 "in_reply_to": {"operation": "<name>", "invocation": "<ref>"},
 "produced_at": "<timestamp>",
 "complete": true|false,
 "plain_text": "<long text>",
 "components": [ <component>, ... ]}
```

**`complete`.** A boolean, required (it is part of the closed wire envelope: a document without it is refused, so a pilot pins the exact revision and its fixtures; a rev 6 document is not a rev 7 or 8 document). `true` says that the envelope and its components present the whole result; `false` says some of the authoritative result is not shown (a larger page, nested lists, an omitted property), which is then retrievable through `in_reply_to` from the retained original. `plain_text` is a bounded **summary**, never a lossless export. An effectful action needs the preview it depends on to be wholly in the envelope: when `complete` is false, or the preview would be truncated, the action is disabled with a reason, and nothing silently shortens an actionable preview.

**One exact version.** `zeo.ui-result/v1`. New kinds, fields, enums or meanings need a new exact version, fixtures and review. There is no extensions bag, no catch-all object, no optimistic minor version.

**Identity is the route's.** The producer is bound by the authenticated transport and the registered route. There is **no `producer` field**: a `producer` key is an unknown key and is refused like any other (vector V2b). A producer cannot assert who it is inside the JSON.

**Three identifier grammars, never normalised.** An id is never lower-cased, truncated, re-keyed or made to look like another kind of id.
- *Component-local ids* (component, column and field ids): `^[a-z][a-z0-9_.-]{0,127}$`.
- *Row and series ids* (they carry provider numbers such as a GitHub issue number): `^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$`.
- *Operation names* (registered names): `^[a-z][a-z0-9_.-]{0,127}$`, written out because the row and series grammar above differs; e.g. `hubspot.newsletter.inspect_draft`. They are never case-normalised.
- *Page cursor* (`next_page.token`): opaque printable ASCII without space, `^[\x21-\x7E]{1,256}$` (so base64 and provider cursors fit); it is never parsed.
- *Owner refs* (`result_id`, `in_reply_to.invocation`, every `ref` of an evidence, target, expected or source object): `^[A-Za-z0-9._:/-]{1,128}$`, ASCII, kept exactly as the owner issued it; an owner id that does not fit is not representable in v1 and the producer must refuse to emit a component for it. The producer confirms its real retained invocation ids fit this representation before adoption.

**Timestamp.** The exact profile of zeo.approval/v1, cited by reference: `YYYY-MM-DDTHH:MM:SSZ`, 20 ASCII bytes, UTC `Z`, no fraction, no offset, real proleptic Gregorian calendar validation including year 0000, years 0000 to 9999, seconds 00 to 59 (60 refused), ASCII digits only. **Date** (form fields): `YYYY-MM-DD`, 10 ASCII bytes, the same calendar rules. Fixtures: `0000-02-29` accepted, `1900-02-29` refused, `2000-02-29` accepted, `...:60Z` refused, an offset, a fraction, full-width digits and a lower-case `t` or `z` refused. A timestamp that parses is not thereby fresh.

**Primitive values** (a fact value, a table cell, a form initial value, a chart point):
- `text`: a JSON string; `boolean`; `null`.
- `integer`: a JSON integer token (no fraction, no exponent), within plus or minus 2^53 minus 1.
- `decimal_string`: a JSON string matching `^-?(0|[1-9][0-9]{0,30})(\.[0-9]{1,18})?$`. Money carries `currency` (three upper-case ASCII letters) and `scale` (an integer 0 to 18) **on the fact, or on the column** (never on a cell): when `currency` is present `scale` is required, and the string must have exactly `scale` fractional digits. `currency` and `scale` are allowed only with `decimal_string`. A negative sign requires a nonzero value (`-0` and `-0.00` are refused). A money value is never a float.
- `timestamp`, `date`: the profiles above.
- `url`: a JSON string, `https://` + a host (ASCII or punycode, no userinfo, no space or control character) + optional port, path, query, at most **1 KiB**. Inert text only.
- `number` (chart values only): a finite JSON number, absolute value at most 2^53 minus 1; NaN, Infinity (refused by the JSON layer) and overflow are refused; a string is never coerced.

**Text classes and Unicode.** Every text field has exactly one class and one byte bound (UTF-8 bytes of the decoded value). The Unicode data is pinned to **Unicode 16.0.0** for the general category Cn and for the Default_Ignorable_Code_Point set; acceptance never depends on the installed Swift, Python or OS tables, and the shared fixture file records the version.
- **S, short label (256 bytes).** Refused: the full Default_Ignorable_Code_Point set (U+00AD, U+034F, U+061C, U+115F to U+1160, U+17B4 to U+17B5, U+180B to U+180F, U+200B to U+200F, U+202A to U+202E, U+2060 to U+206F, U+3164, U+FE00 to U+FE0F, U+FEFF, U+FFA0, U+FFF0 to U+FFF8, U+1BCA0 to U+1BCA3, U+1D173 to U+1D17A, U+E0000 to U+E0FFF), and the categories Cc (including LF), Cs and Cn. Fields: `title`, `accessibility_label`, every `label` (fact, column, axis, series, choice, field, action), `unit`, `status.text`, `disabled_reason`.
- **D, data text (1,024 bytes; a choice `value` 128).** Provider data may legitimately hold characters that are default-ignorable (a zero-width joiner or a variation selector inside an emoji), so they are allowed but **displayed visibly** (as U+XXXX) by the renderer. Refused: every Cc (no LF), Cs and Cn. Fields: a `text` fact value, a `text` cell, a chart category `x`, a single-line `text` form value and `initial`, a choice `value`, a text value in `parameters`.
- **L, long text (4,096 bytes; a multiline value 8,192).** LF is the only control allowed; Default_Ignorable characters are allowed and **displayed visibly**; every other Cc, and Cs and Cn, are refused. Fields: `plain_text`, `summary`, `fallback_text`, `help`, `consequence` (the producer's claim, marked as such), a `multiline` value.
- *JSON layer, everywhere*: invalid UTF-8, a byte-order mark and lone surrogate escapes (`\ud800`) are refused, as are duplicate keys and unknown keys at every object level.
- A literal backslash and letters (`\x1b`, `\u001b`) is ordinary text and is displayed as text; only an actual U+001B (or any other refused code point) is refused. Nothing is rewritten in a separately retained original or signed payload; these are presentation and decoder rules.
- All text is untrusted and inert: no HTML, Markdown, link opening or terminal escapes; **data detectors and auto-linking are off** for all component text (a bare `https://` string in a summary stays text).

**Units and where bounds are measured.** String bounds are in **UTF-8 bytes of the decoded value**. Response and component bounds are in **bytes of the JSON text as received**, counted while reading; the reader stops at the limit plus one byte. Size caps include every string and fallback and are cumulative, so maxima cannot be multiplied to evade the response cap.

Every component has exactly these keys:

```
{"id": <component id>, "kind": "card"|"table"|"chart"|"form"|"action_button",
 "title": <short>, "accessibility_label": <short>, "fallback_text": <long, 1 to 4096 bytes>,
 "snapshot": <optional, below>, "props": <closed object of the kind>}
```

**Freshness and provenance (the `snapshot` object).** Optional, on any component: `{"source": {"kind": <kind>, "ref": <owner ref>}, "observed_at": <timestamp>, "expires_at": <timestamp, optional>}`. `kind` is one of `operation`, `receipt`, `document`, `source`. `expires_at`, when present, is later than `observed_at`. A component with no `snapshot` has **unknown freshness**, which is shown as unknown (never as healthy), and actions with effects stay disabled until the host's own authoritative checks pass. The producer's `expires_at` is advisory and can only **shorten** what is shown as fresh, never lengthen it; with no host freshness policy for the operation, freshness is unknown. The envelope is refused if `observed_at` is later than `produced_at`; an `observed_at` later than the host clock is shown as unknown. A producer label or expiry is never authorization. `produced_at` (envelope) is generation time, not the time of any observation.

## 3. The five kinds (closed props; all keys listed, nothing else is allowed)

**card**: `summary` (long), `facts` (list of at most 12 of `{label, value_type, value}` plus `currency`/`scale` for decimal_string; `value_type` one of text, integer, decimal_string, boolean, timestamp, url, null), optional `status` `{state, text}` (state one of healthy, degraded, error, unknown, stale, unavailable; text short), optional `progress` `{current, total, unit}` (finite numbers; the absence of the object means unknown progress, zero is zero), `evidence` (at most 8 of `{kind, ref}`, kind one of operation, receipt, document, source), `action_refs` (at most 3 component ids of `action_button` components in the same envelope). No child components. Status is information, not a button.

**table**: `columns` (at most 12 of `{id, label, type}` plus optional `unit` (short) and, for decimal_string, `currency`/`scale`; type one of text, boolean, integer, decimal_string, timestamp), `rows` (at most **100 per page**; each `{id, cells}`, and `cells` has **exactly one key per declared column id, no more and no fewer**; a value is a primitive of the column's type or `null`, and `null` means missing, which is not zero, false or empty), `partial` (boolean: true when the page is not the whole result), optional `next_page` `{operation, token}` (a registered read operation name and a **page cursor** of 1 to 256 bytes, the separately defined type in section 2: not an owner ref; never a URL, SQL or filter; kept exactly, never parsed, and used only with that registered admitted read operation). **A provider cursor that does not fit the grammar or 256 bytes is not representable**: the producer omits `next_page`, sets `partial: true` and `complete: false`, and says that more exists in the component's `fallback_text` (and in the envelope `plain_text` if useful); the table has no summary key and adding one is refused; the original cursor stays in the retained result. It is never truncated, re-keyed or narrowed). A table that has more rows than it carries must say `partial: true`. No editable or executable cell, no per-cell component.

**chart**: `chart_type` (`line` or `bar`; scatter is a later version), `x` `{label, type, unit}` with `type` one of `category` (points carry text), `time` (points carry timestamps) or `number`, `y` `{label, unit}`, `series` (at most **4 per chart**; each `{id, label, points}`), `points` a list of two-element arrays `[x, y]` with at most **500 points in total per chart and 500 per response**, ordered by x, where `y` is a `number` or `null` (a gap), `summary` (long, with units), `interval` (for `time`: one of second, minute, hour, day, week, month, year; otherwise absent), `sampled` and `aggregated` (booleans; both may be true), `baseline_truncated` (boolean). Exact money or large integers stay available as text in a table when plotting uses a finite approximation. No colour-only meaning, remote images, animation, shaders, expressions or clickable points.

**form**: `fields` (at most **16**; each `{id, label, help, kind, required, initial, constraints}`; `help` is optional long text; `required` is a boolean; `initial` is a primitive of the field kind or `null`; for `single_select` it is the selected choice `value` string or `null`), `kind` one of text, multiline, boolean, integer, decimal_string, single_select, date, with closed `constraints` per kind: text `{max_length}` (at most 1024), multiline `{max_length}` (at most 8192), boolean `{}`, integer `{min, max}`, decimal_string `{currency, scale, min, max}` (min and max decimal strings), date `{min, max}`, single_select `{choices}` (at most **32** of `{value, label}`; a `value` is non-empty class D text of at most 128 bytes, unique within the select; a `label` is class S). `submit` names one declared `action_button`. No regex, formula, field dependency, hidden or authority-bearing field, credential, OTP or key input, file picker or URL field in v1. A field error is shown by the renderer from the operation's own result, bound to the field id and to the same attempted invocation; the component carries no error text. Initial values are not authority and never overwrite a draft the person has edited.

**action_button**: `label` (short, a verb), `consequence` (class L, the producer's **untrusted claim**), `operation` (a registered operation name), `target` `{kind, ref}` (kind matches `^[a-z][a-z0-9_]{0,31}$`; ref: an owner ref), optional `expected` `{kind, ref}` (kind one of revision, etag, digest, evidence; `ref` is an owner ref that the **host resolves through the owner's trusted contract to the retained exact binding** (for the Broker: the retained external identity and numeric connection revision). The component never carries a connector revision string such as one with an `@`, and the host never replaces the retained binding with a fresh current one at activation. A missing, stale or unresolvable retained binding disables the action and never invokes it unfenced), `parameters` (an object whose keys follow the component-local id grammar at 128 bytes and whose values are **primitives only**: class D text, boolean, integer, decimal_string or null, never an object or array; the **host** validates the keys and values against the admitted operation's own closed schema and refuses on any unknown parameter before enabling anything), `field_params` (an object mapping a parameter name (the same key grammar) to a field id of the form that owns this button as its `submit`; the names are validated against the operation's schema like `parameters`; the submitted field values are revalidated by the operation, and the form constraints are display hints only), optional `disabled_reason` (a display hint; the host may always disable further). No URL, executable, shell command, selector, callback, method or path dispatch, or free-form capability or scope. The visible `label` is contained in the `accessibility_label`.

**Form values, consistency and ownership.** `max_length` is an integer from 1 to the kind's bound; `min` must not exceed `max`; an `initial` that is outside its constraints (too long, outside min and max, not a member of `choices`) **refuses the component**; `null` is a valid `initial` for any kind, and a `required` field with `null` simply keeps submit disabled until the person supplies a value. Field ids are unique within their form (not across forms); choice values are unique within their select. A button may be the `submit` of **at most one form** (two forms naming the same button refuse the envelope), must not also appear in any `action_refs`, and its `field_params` resolve **only** within that one owning form, each name mapping to exactly one of its fields. An ordinary button (one that is no form's `submit`) must omit `field_params`; a form's submit button may omit it or give an empty object.

**Form submit.** The host fills a parameter named in `field_params` from the field's current value; a name that appears in both `parameters` and `field_params` refuses the whole envelope; field values never set `operation`, `target` or `expected`. An operation with an effect requires `expected`; a button for one without `expected` is rendered disabled with a reason.

## 4. What the host does (not the component)

- **Revalidation.** The host resolves the named operation through an already admitted adapter and revalidates the authenticated actor, the actual target, the **registered** effect classification, the current revision or evidence, freshness, admission and scope before it enables anything. A producer cannot downgrade a privileged effect to read-only. A missing adapter, unknown action, stale snapshot or unsupported component makes execution unavailable, with a reason.
- **Confirmation.** Activation opens the host's own review flow. The effect shown is described from the operation's **registered classification and the revalidated target**, never from the producer's `consequence` or `label`; the producer's text may be shown, marked as the producer's claim. A component click is never an approval receipt. A Broker write keeps the Broker's own flow: `approval_required` and the owner-only exact-preview browser approval, which no form, button or renderer confirmation can substitute for. Other registered operations follow their own existing protocols. No producer-minted approval, auto-confirmation or bulk approval exists, and nothing here claims that any signer, receiver or key workflow is installed.
- **Idempotency and uncertainty.** A **new** action gets a fresh stable invocation key from the host; that key is **kept for resumption and replay**. A click count, a component id or a JSON-RPC id is not the key. A double activation is one invocation. A timeout is reconciled on the **same** invocation through its admitted receipt contract: never a fresh key, never a re-sign, never a claim that the old action had no effect (this meets ZEOCORE-SOW-35's `dispatch_unknown`). Pending, rejected, cancelled, failed, uncertain and independently confirmed completion are shown separately.
- **Replay.** A recorded result is stored with its component bytes and version and replayed as those bytes: never rebuilt by a newer package, never re-invoked. A replayed old action snapshot does not acquire fresh admission because its receipt exists: current host validation applies, and a button without `expected` for an effectful operation fails it. A result replayed to a client that advertises smaller limits (50 rows where 100 were admitted) or omits a kind shows only the bounded original fallback (or the host's own unavailable text), disables every action, and keeps the separately obtained authoritative outcome: a confirmed effect is never reported as failed. When the envelope has a duplicate key or cannot be parsed or is over bound, the host does **not** extract a fallback member from it (which member is ambiguous) and shows its own unavailable text with zero activation.
- **Capability.** A client that can render components declares it on its member request, with its supported (schema, version, kinds, limits). Without that declaration the producer returns exactly the bytes it returns today. The producer pins a supported major version and never generates anything at run time. Missing optional presentation never downgrades a confirmed effect and never invites a retry of an ambiguous one.

## 5. Limits (one normative value per case; proposed first budget, to be measured before widening)

| limit | v1 value | unit and scope |
|---|---|---|
| response | 262,144 bytes | JSON text as received, decompressed, counted while reading |
| one component | 65,536 bytes | JSON text of the component object |
| components per response | 16 | per response |
| container depth | 9 | every JSON object and array counts one level; the envelope object is level 1; the deepest legal shape is a populated form choice at level 9 (envelope 1, components 2, component 3, props 4, fields 5, field 6, constraints 7, choices 8, choice 9) |
| table columns | 12 | per table |
| table rows | 100 | per page (`partial` says whether more exist) |
| chart series | 4 | per chart |
| chart points | 500 | in total per chart AND 500 in total per response (the stricter earlier proposal; a wider aggregate needs a measured proposal) |
| form fields | 16 | per form |
| choices | 32 | per single_select |
| card facts, action_refs, evidence | 12, 3, 8 | per card |
| ids, operation names, owner refs | 128 bytes | UTF-8 bytes (ASCII) |
| page cursor (`next_page.token`) | 256 bytes | printable ASCII, no space; its own row, not the 128-byte row |
| class S (title, accessibility_label, every label, unit, status.text, disabled_reason) | 256 bytes | UTF-8 bytes of the value |
| class D (data text; an `url` value) | 1,024 bytes (a choice value 128) | UTF-8 bytes |
| class L (fallback_text, summary, plain_text, help, consequence) | 4,096 bytes | UTF-8 bytes; fallback_text is required and non-empty |
| multiline value | 8,192 bytes | UTF-8 bytes |
| target.kind, state words | 32 bytes | UTF-8 bytes |

**There is no node-count cap.** A cap of 100 objects and arrays per component could not carry a table within its own row and column limits (a 100-row, 12-column table has well over 200 containers), so the bound is the byte cap and the depth cap, with the count limits above. The effective capacity of a table or chart is therefore the smaller of its count limit and what fits in 65,536 bytes: a table of 100 rows by 12 columns of one-byte cells fits (about 25 KiB); one with 1 KiB cells does not, and is refused by the component cap. A response over 262,144 bytes, or a component over 65,536, is refused before it is fully read and is never truncated into something actionable. Larger data uses the existing document, stream or paging interfaces; there is no inline binary or base64 escape hatch. The ZEOCORE-SOW-35 client's 1 MiB response bound is a transport bound; this one is the stricter contract bound.

## 6. Negotiation, refusal and fallback

- The renderer advertises (schema, exact version, kinds, chart subtypes, field kinds, limits) out of band with the authenticated request. The producer picks an exact intersection. No optimistic newest, no downgrade of action semantics, no dynamic schema or code download.
- Unknown fields are **refused**, never dropped and then executed on the known part. An unsupported version or kind is **not** decoded as a similar supported kind.
- On an unsupported or invalid envelope the renderer shows only a bounded, correctly typed `plain_text` as inert text if that carrier parses unambiguously (section 4: not from a duplicate-key or overbound envelope), otherwise its own "unavailable" text.
- On one refused component the renderer shows its valid bounded `fallback_text` marked unsupported or invalid, never activates it, and **disables every action in that response**.
- Nothing in a component is read for navigation: component data never triggers an open, a fetch or a link.

## 7. Accessibility

Each component has a meaningful `title`, an `accessibility_label`, a plain-language `fallback_text`, human column, axis and series labels and units, and a label and help association for each input. A button's accessibility label contains its visible label. Nothing is conveyed by colour, hover, animation or icon alone; a chart offers its readable data and its summary with units. Producers cannot choose the renderer's automation identifiers or override its security chrome, and cannot request a modal, geometry or focus.

## 8. Example (valid; illustrative, non-admitted operations)

```
{"schema":"zeo.ui-result/v1","result_id":"r-0001",
 "in_reply_to":{"operation":"hubspot.newsletter.inspect_draft","invocation":"inv-42"},
 "produced_at":"2026-10-17T14:00:00Z","complete":true,"plain_text":"Draft 12 is ready; 2 checks need attention.",
 "components":[
  {"id":"c1","kind":"card","title":"Draft 12","accessibility_label":"Draft 12 summary",
   "fallback_text":"Draft 12 is ready; 2 checks need attention.",
   "snapshot":{"source":{"kind":"operation","ref":"inv-42"},"observed_at":"2026-10-17T13:59:30Z"},
   "props":{"summary":"Ready for review","facts":[{"label":"Checks","value_type":"text","value":"2 open"}],
            "status":{"state":"degraded","text":"2 checks open"},"evidence":[],"action_refs":["a1"]}},
  {"id":"a1","kind":"action_button","title":"Approve draft","accessibility_label":"Approve draft 12",
   "fallback_text":"Approve draft 12 (opens review)",
   "props":{"label":"Approve","consequence":"The producer says: marks draft 12 approved; does not send it.",
            "operation":"hubspot.newsletter.approve_draft","target":{"kind":"draft","ref":"12"},
            "parameters":{},"expected":{"kind":"revision","ref":"7"}}}]}
```

## 9. Vectors (each: input, then one expected result)

**Envelope and grammar.** V1 duplicate key at any level: refused. V2 unknown key at the envelope, a component and `props` level: refused. V2b a `producer` key: refused as an unknown key (this is the vector for the producer-key refusal). V3 unknown kind: refused. V4 a well-formed envelope whose `schema` is `zeo.ui-result/v2`, with a valid `plain_text`: the host shows that `plain_text` as inert text and nothing is activatable. V5 missing `fallback_text` or `accessibility_label`, or an empty `fallback_text`: refused. V6 duplicate component id: refused. V7 dangling `action_refs` or `submit` id: refused. V8 an `action_refs` id that names a component that is not an `action_button`: refused. V8e a button named as `submit` by two forms: refused. V8f a form submit button that also appears in an `action_refs`: refused. V8g an ordinary button with `field_params`: refused; a form submit button with `field_params` absent or `{}`: accepted. V8b a `field_params` name also in `parameters`: refused. V8c `field_params` on a button that is not a form's `submit`: refused. V8d `field_params` naming an undeclared field: refused. V11f a choice value of 128 bytes accepted, 129 refused; a multiline value of 8,192 bytes accepted, 8,193 refused. V11g a parameter name of 128 bytes accepted, 129 refused; a `parameters` value that is an object or array refused. V11h a `target.kind` of `Draft` or `a-b` refused, `draft_item` accepted. V22 a component or column id that does not fit its grammar (`Upper`, `a b`, 129 bytes, a leading digit): refused; a row id `4521` and a series id `Q3.main` accepted; a `next_page.token` of `a+b/c=` accepted unchanged, of 256 bytes accepted and of 257 refused, while `+` and `=` stay refused in an actual owner-ref field (an evidence `ref`); a `target.kind` of 33 bytes refused; an owner ref of `12` and `inv-42` and `a:b/c` accepted unchanged; an owner ref with a space or non-ASCII refused, never normalised.
**Boundaries (first accepted, first refused).** V9a 100 rows accepted, V9b 101 rows refused. V9c 500 chart points in one chart accepted, V9d 501 refused. V9c2 two charts of 250 and 250 points accepted, 250 and 251 refused by the per-response aggregate. V9e 4 series accepted, V9f 5 refused. V9g 12 columns accepted, V9h 13 refused. V9i 16 fields accepted, V9j 17 refused. V9k a 16-field form containing a 32-choice single_select accepted (level 9), V9l 33 choices refused. V9m 16 components accepted, V9n 17 refused. V9o 12 facts, 3 action_refs, 8 evidence accepted; one more of each refused. V10a a response of exactly 262,144 bytes accepted, 262,145 refused before it is fully read. V10b a component of exactly 65,536 bytes accepted, 65,537 refused. V10c a 9-level structure (a form with a populated single_select, V9k) accepted; a 10-level document refused by the parser before its content is read. V10d a 100-row by 12-column table of one-byte cells (within 65,536 bytes) accepted; the same shape with 1 KiB cells refused by the component cap, not by a node count. V11a a 256-byte title accepted, 257 refused; V11b a 1,024-byte fact accepted, 1,025 refused; V11c a 1,024-byte `url` accepted, 1,025 refused; V11d a 4,096-byte fallback accepted, 4,097 refused; V11e string bounds counted in UTF-8 bytes (a 100-character string of 3-byte characters is 300 bytes and refused as a title).
**Values.** V12a a table cell for an undeclared column: refused. V12b a row that omits a declared column key: refused. V12c a `null` cell: accepted as missing, distinct from `0`, `false` and `""`. V13a a `decimal_string` with a float, an exponent or a leading `+`: refused. V13b money (`currency`) without `scale`, or a value whose fraction digits differ from `scale`: refused. V13c `currency` or `scale` on a text or cell: refused. V13d a chart `y` of `NaN`, `Infinity` or beyond 2^53 minus 1: refused; a string `"1"` is not coerced. V13e an `integer` of `1.0`, `1e3` or 2^53: refused; 2^53 minus 1 accepted. V13f a `decimal_string` of `-0` or `-0.00`: refused. V13g a chart point whose x does not match `x.type` (a number for a category axis, a non-timestamp for a time axis): refused; a `time` or `number` axis with x decreasing: refused; a category axis keeps the list order as given. V14 timestamps: `0000-02-29T00:00:00Z` and `2000-02-29T00:00:00Z` accepted; `1900-02-29T00:00:00Z`, `2026-10-17T14:00:60Z`, `2026-10-17T14:00:00+01:00`, `2026-10-17T14:00:00.5Z`, `2026-10-17t14:00:00z` and full-width digits refused; the form date `2026-02-30` refused. V14b `expires_at` earlier than `observed_at`: refused.
**Forms and actions.** V15 a form with a regex, formula, dependency, hidden field, file picker or credential field: refused. V15b a form whose `initial` has the wrong type for its kind, is not a member of its `choices`, or lies outside its min and max or max_length: refused (the component). V15c duplicate field ids in one form, or duplicate choice values in one select: refused; the same field id in two forms: accepted. V15d `min` greater than `max`, or a `max_length` of 0: refused. V15e a `required` field with `null` initial: accepted, submit disabled. V16 an action with a URL, command, selector, method or path, or a free-form scope: refused. V17 an `action_button` whose `operation` the host has not admitted: rendered disabled with a reason, never activated. V17b a button for an effectful operation without `expected`: disabled. V17c an unknown parameter against the admitted operation's schema: the host refuses before enabling. V24 activating a button: opens the host review flow, described from the registered classification, not from `consequence`; no approval is produced by the click. V24b a double activation: one invocation. V24c a timeout: reconciled on the same invocation key.
**Freshness and presentation.** V18 no `snapshot`, or a stale `observed_at`: shown as unknown or stale freshness, never healthy; effect actions disabled until the host's checks pass. V18c `complete` missing: refused; `complete: false` with an effectful button whose preview is not wholly shown: the button disabled with a reason. V18e a table with an invented `props.summary` key: refused as an unknown key. V18f `complete: false` together with an effectful button whose local preview looks whole: the button is still disabled (`complete` false disables every effectful action; `true` alone never substitutes for the host's preview and authority checks). V18d a table with a provider cursor of 257 bytes: the producer emits `partial: true`, `complete: false`, no `next_page`; a decoder given a `next_page` token of 257 bytes refuses it. V17d an `expected.ref` that does not resolve to a retained binding, or resolves to a stale one: the action disabled, never invoked unfenced; a connector revision string such as `hubspot.newsroom@1` in an `expected.ref`: refused as an owner ref (it holds `@`). V18b `observed_at` later than `produced_at`: refused; an `expires_at` later than the host's own policy allows: the host's shorter window wins. V19 one refused component in a response with a valid sibling button: the sibling's action is disabled too. V20 an unsupported chart type or table column type: refused, not coerced; `scatter`: refused. V21 HTML, Markdown, the literal notation `\x1b` or a bare `https://` string in text: displayed as inert text, never linked. V21d an actual U+001B in any text class: refused. V21b Unicode: a class S label containing U+200B, U+202E, U+FEFF, LF, a Cs or a Cn code point (per Unicode 16.0.0): refused; class D text with U+200D accepted and shown visibly as U+200D, with LF or TAB refused; class L text with LF accepted, with TAB or CR refused, with U+200B accepted and shown visibly; a `consequence` of 4,096 bytes with LF accepted, of 4,097 refused; invalid UTF-8, a BOM or a lone `\ud800` anywhere: refused. V21e one fixture per text-class assignment in section 2. V21c a `url` fact with userinfo, a space, a non-ASCII host that is not punycode, or `http://`, `javascript:`, `data:`: refused.
**Zero side effects and replay.** V23 a valid envelope: decoded with zero side effects (no fetch, no execution, no state change). V25 a recorded result replayed to a client advertising 50 rows where 100 were admitted, or omitting `chart`: the original bounded fallback (or unavailable text) is shown, every action disabled, the receipt and outcome kept, the operation not re-invoked, and a confirmed effect not reported as failed. V25b a duplicate-key or overbound envelope: no fallback member is extracted; the host's unavailable text, zero activation. V25c a replayed old result whose button has no `expected`: revalidation fails. V25d a client that did not declare the capability receives exactly today's bytes.

## 10. Consumers and fit checks

| consumer | role | state |
|---|---|---|
| zeoapp | renderer | input (ans_5e17a680c185bd7a) and a fit check of rev 3 (ans_52a3995bf20d2557: AMEND, F1 to F5); a recheck of this rev is requested |
| zeoconnect-tools | producer in the Broker | input (ans_fd22b5c401f38820); a fit check of this rev is requested |
| zeointegrations | producer of ported shapes | input (ans_ad5175f779df519c); no schema or port exists |
| a later inspector (Rasa) | second renderer | not asked; named only |

The zeointegrations pilot cites the accepted version and record and any limitation the council states.

## 11. The three inputs, recorded

**Renderer (zeoapp, ans_5e17a680c185bd7a and the fit check ans_52a3995bf20d2557, App source e79ad319).** No decoder for external component data exists in the App today; it can target all five kinds with native controls after the council approves a closed contract and an implementation SOW is admitted. Requirements taken: an envelope with an exact version, a result id, in-reply-to and bounded plain text; a closed props object per kind; nothing a producer says grants an action; revalidation of actor, target, effect, revision and freshness; uncertain outcomes reconciled on the same invocation; one budget; unknown fields refused at every level; a refused component disables every action; inert text. The fit check's F1 (one normative budget and boundary vectors), F2 (the node cap), F3 (closed wire shapes), F4 (a place for freshness and provenance) and F5 (strict-field and identity consistency) are answered in sections 2, 3, 5 and 9.

**Producer (zeoconnect-tools, ans_fd22b5c401f38820).** First deliveries are read results and recorded draft outcomes. Taken: a required non-empty fallback; the operation id link with the enclosing Broker result carrying the execution; no caller-authoritative organisation or authorization field in a component; a declared capability with today's bytes unchanged without it; component and version persisted with the recorded result and replayed as bytes; form and button shapes in the common schema without enabling a Broker effect; every write returns `approval_required` and the owner-only browser approval; a fresh key per new action, kept for resumption. Excluded: provider credentials, tokens, secret locators, internal ids, raw provider errors, cross-organisation data, anything that changes admission, scopes, pins or budgets. The producer's proposals for 20 columns, 100 rows, 5 series, 500 points, 20 fields and 50 choices were taken at the stricter renderer values where they differ; scatter is deferred.

**VeyraX shapes (zeointegrations, ans_ad5175f779df519c, veyrax-platform@1cdddde9, static `component.json`, `exampleProps` and `schema.py` only).** Gmail message card and list; Calendar event cards; Notion page card and database table with `next_cursor` and `has_more`; GitHub repository, issue, pull-request and commit cards with `next_page`; Slack message card and lists with a cursor. Their `component.jsx` assets are executable frontend and are discarded, not ported; some assets are empty, so structured data plus plain text must work without a component. Needs taken: card summaries, bounded typed tables, explicit pagination (`partial` and `next_page`), optional and null values, provider links as inert text. Excluded: JSX, HTML, JavaScript, handlers, styling code, credentials, refresh or enrollment data, VeyraX store records.

## 12. Not decided here

How the capability is carried on a member request (the Broker's transport, zeoconnect-tools); the renderer's measured limits (a benchmark of worst-case Unicode, long text, large tables and accessibility traversal comes before widening); whether and how a renderer offers an explicit "open" action for a link (a renderer feature with its own review); scatter and any other chart type (a later exact version); and a shared fixture file that both a Swift and a Python validator read.
