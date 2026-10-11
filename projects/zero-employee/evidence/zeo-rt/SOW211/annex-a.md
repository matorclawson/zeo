# Broker contract 1.4, draft 17, annex A: typed schemas for the front door, and the recording double

**Status:** PROPOSED, 2026-10-11. This annex belongs to `1.4-github-keymaster-draft-17.md` and freezes with it. It replaces every earlier annex, the last being draft 16's (org `154fdbdd`, sha256 `b14ae886…`). It changes only what draft 17's HH2 and HH5 to HH10 need:
- `fork.sync`;
- the closed 503;
- the aligned status list;
- `GET /v1/github/receipts` in A.1;
- result binding per operation;
- `quota_refusal` feed items;
- the 32-character key;
- the `broker_reported` label.

Everything else is as in draft 16's annex.

Where it conflicts with draft 17, draft 17's prose governs, and the conflict is a defect in this annex. Cite this file's commit and sha256 together with draft 17's. Both are review candidates until 1.4 freezes.

**Conventions:**
- JSON Schema 2020-12.
- **Every object at every depth is closed** (`additionalProperties: false`), including `arguments`, `result`, `normalized_error` and `receipt`. An unknown field anywhere is refused: the Broker answers 422 to a request, and the door refuses to expose a response (A.4).
- `maxLength` counts Unicode code points and is advisory. **Byte bounds are binding:** they are stated in prose, checked on the UTF-8 encoding, and checked again on the serialised request as sent (A.1).
- The shared definitions are in `zeoconnect:1.4-d17:common`. Every other schema refers to them.

## A.1 Transport and caller binding (door to Broker)

| Item | Rule |
|---|---|
| Endpoint | `POST /v1/operations/{operation_id}:invoke` for operations, and `GET /v1/github/topology` and `GET /v1/github/receipts`, on the Broker's **local** origin, which the adopted holder configuration names. The door never takes the origin from a seat, a request or the environment. |
| Socket | a Unix-domain socket owned by the holder's OS principal, connectable only by the door's OS principal. The Broker checks the kernel peer credentials (the door's adopted UID) **and** the Bearer grant (the current door principal's). Both must match: `door_required` otherwise. RT's qualification names the UIDs; none is guessed here. |
| Request headers | `ZEOconnect-Protocol-Version: 1`; `ZEOconnect-Capabilities: github-keymaster`; `Authorization: Bearer <door access token>`; and `Content-Type: application/json` on POST. On GET, also `ZEOconnect-On-Behalf-Of` (A.2). |
| Request size, as sent | at most **8 MiB** for `github.git.publish`, and at most **64 KiB** for every other operation (base §3). The door serialises the request, measures the bytes and refuses locally (`request_too_large`, A.4.4) before sending one that is over. The Broker refuses an oversized body with 413 before parsing. |
| Field byte bounds | PR `body` at most 49,152 bytes; `title` at most 1,024 bytes and 256 code points; a publish file at most 1 MiB decoded; `message` at most 65,536 bytes. Each must **also** fit the request bound, so escapes can lower the usable size (draft 13 DD4). |
| Response validation, before parsing | the door requires: status 200, 4xx or 5xx with no redirect; exactly one `ZEOconnect-Protocol-Version: 1`; `Content-Type: application/json`; and a body of at most **1 MiB** (base §3), read with a hard cap. Any failure is a **transport failure**, and becomes a door-local outcome (A.4.4), never a parsed Broker answer. |
| Time | the door's invoke timeout is 120 s. A timeout is never a failure or a non-delivery: it becomes a door-local `ambiguous` outcome, then A.5. |
| No fallback | after any refusal, timeout or transport failure, the door never falls back to `gh`, `git push`, or any credential of its own or the seat's. |
| Redirects | refused (base §3). |

**Seat to door (draft 17 §2.2.1)** is ZEO-RT's side:
- the seat authenticator observes the seat's OS account by kernel peer credentials;
- it reaches the door over a channel authenticated by the adopted host key;
- the door takes `host_id` from that channel, fills `authenticated_as` and maps it through `os_bindings`.

If any step isn't qualified, the door answers `seat_host_unqualified` itself, and the Broker repeats the check.

**"Seats never call directly" is enforced at the Broker:** only the current door's grant, on the door-only socket, with matching peer credentials, is admitted. A seat holding its own grant still gets `door_required`. While seats share `rodbot`, writes are refused regardless (draft 17 §6).

## A.2 The request envelope, the digest and the identity

```json
{
  "$id": "zeoconnect:1.4-d17:common",
  "$defs": {
    "sha":        {"type": "string", "pattern": "^[0-9a-f]{40}$"},
    "sha256":     {"type": "string", "pattern": "^[0-9a-f]{64}$"},
    "repository": {"type": "string", "pattern": "^[A-Za-z0-9-]{1,39}/[A-Za-z0-9._-]{1,100}$"},
    "branch":     {"type": "string", "minLength": 1, "maxLength": 250},
    "path":       {"type": "string", "minLength": 1, "maxLength": 4096},
    "cursor":     {"type": "string", "pattern": "^[A-Za-z0-9_-]{1,512}$"},
    "execution_id": {"type": "string", "pattern": "^exe_[A-Za-z0-9_-]{1,64}$"},
    "idempotency_key": {"type": "string", "pattern": "^[A-Za-z0-9._:-]{32,128}$"},
    "triple": {"type": "object", "additionalProperties": false, "required": ["record_id", "revision", "record_sha256"],
               "properties": {"record_id": {"type": "string", "maxLength": 128}, "revision": {"type": "integer", "minimum": 1},
                              "record_sha256": {"$ref": "#/$defs/sha256"}}},
    "authenticated_as": {"type": "object", "additionalProperties": false,
                         "required": ["host_id", "host_incarnation", "os_account", "account_incarnation"],
                         "properties": {"host_id": {"type": "string", "pattern": "^host_[A-Za-z0-9_-]{1,64}$"},
                                        "host_incarnation": {"type": "integer", "minimum": 1},
                                        "os_account": {"type": "string", "pattern": "^[a-z_][a-z0-9_-]{0,31}$"},
                                        "account_incarnation": {"type": "integer", "minimum": 1}}},
    "on_behalf_of": {"type": "object", "additionalProperties": false, "required": ["principal_id", "incarnation", "authenticated_as"],
                     "properties": {"principal_id": {"type": "string", "pattern": "^prn_[A-Za-z0-9_-]{1,64}$"},
                                    "incarnation": {"type": "integer", "minimum": 1},
                                    "authenticated_as": {"$ref": "#/$defs/authenticated_as"}}}
  }
}
```

```json
{
  "$id": "zeoconnect:1.4-d17:request",
  "type": "object",
  "additionalProperties": false,
  "required": ["connection_id", "operation_id", "arguments", "idempotency_key", "on_behalf_of", "door_request_id"],
  "properties": {
    "connection_id":   {"type": "string", "pattern": "^role_[A-Za-z0-9_-]{1,64}$"},
    "operation_id":    {"enum": ["github.git.publish", "github.git.reconcile", "github.intent.resolve", "github.pr.open", "github.pr.update",
                                 "github.contents.read", "github.pr.read", "github.checks.read", "github.pr.list", "github.ref.read", "github.fork.sync"]},
    "arguments":       {"type": "object"},
    "idempotency_key": {"$ref": "zeoconnect:1.4-d17:common#/$defs/idempotency_key"},
    "on_behalf_of":    {"$ref": "zeoconnect:1.4-d17:common#/$defs/on_behalf_of"},
    "door_request_id": {"type": "string", "pattern": "^[A-Za-z0-9._:-]{8,128}$"}
  },
  "allOf": [
    {"if": {"properties": {"operation_id": {"const": "github.git.publish"}}},    "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:publish.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.git.reconcile"}}},  "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:reconcile.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.intent.resolve"}}}, "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:resolve.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.pr.open"}}},        "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:pr_open.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.pr.update"}}},      "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:pr_update.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.contents.read"}}},  "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:contents_read.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.pr.read"}}},        "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:pr_read.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.checks.read"}}},    "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:checks_read.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.pr.list"}}},        "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:pr_list.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.ref.read"}}},       "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:ref_read.arguments"}}}},
    {"if": {"properties": {"operation_id": {"const": "github.fork.sync"}}},      "then": {"properties": {"arguments": {"$ref": "zeoconnect:1.4-d17:fork_sync.arguments"}}}}
  ]
}
```

**Selecting the per-operation schema is mandatory (RT A2).** `arguments` is validated against exactly the schema its `operation_id` selects, and the path's `operation_id` must equal the body's (base §6). Each selected schema is closed.

**The one rule for digest and correlation (RT A3; draft 17 §2.2.2):**
- **The digest:** `request_sha256` is the sha256 of the RFC 8785 bytes of `{connection_id, operation_id, arguments, on_behalf_of}`. It includes all of `on_behalf_of`, and excludes `idempotency_key` and `door_request_id`.
- **The operation identity:** `(organisation, on_behalf_of.principal_id, idempotency_key)`. The claim is created by one atomic insert on it, so one intent dispatches at most once.
- **The same identity with an equal digest** is an exact replay, a read. With another digest it is 409 `idempotency_conflict`.
- **`door_request_id`** is bound at the claim to one digest and one effective principal. Its reuse with another digest or principal is 409 `idempotency_conflict`. It never changes the stored attribution: a replay returns the stored receipt, which keeps the **original** `door_request_id` and door.
- **Ownership:** a lookup must name the stored outcome's own `principal_id`, under current authority.

**Topology** (`GET /v1/github/topology`): the header `ZEOconnect-On-Behalf-Of` carries base64url, unpadded, of the RFC 8785 bytes of an `on_behalf_of` object. It answers for that principal's roles only (A.4.2).

**Malformed or missing** `on_behalf_of` or `door_request_id` (in the body, or in the header for GET): 422 `{"code": "invalid_request", "reason": "on_behalf_of_invalid" | "door_request_id_invalid"}`.

### A.2.1 Shared digest fixture (zeocore)

The door (Go), zeocore (Python), the Broker (`app/broker/member.py` `_canonical_json` at zeoconnect `aadbe5c`) and the double must all produce this digest. zeocore will publish more parity fixtures once this annex freezes (`ans_94282563b3f12384`).

Request:

```json
{"connection_id": "role_zeonewsroom_publish", "operation_id": "github.pr.open", "arguments": {"repository": "rodriveracom/zeonewsroom", "head": "zeonewsroom/example", "head_sha": "0123456789abcdef0123456789abcdef01234567", "title": "Example", "body": "Fixture body ü", "draft": false}, "on_behalf_of": {"principal_id": "prn_zeonewsroom", "incarnation": 3, "authenticated_as": {"host_id": "host_matormini", "host_incarnation": 2, "os_account": "za-zeonewsroom", "account_incarnation": 1}}, "idempotency_key": "fixture-0001-abcdef-0123456789abcdef", "door_request_id": "door-req-0001"}
```

The digested bytes are 459 bytes of UTF-8, with `ü` as `c3 bc`:

```
{"arguments":{"body":"Fixture body ü","draft":false,"head":"zeonewsroom/example","head_sha":"0123456789abcdef0123456789abcdef01234567","repository":"rodriveracom/zeonewsroom","title":"Example"},"connection_id":"role_zeonewsroom_publish","on_behalf_of":{"authenticated_as":{"account_incarnation":1,"host_id":"host_matormini","host_incarnation":2,"os_account":"za-zeonewsroom"},"incarnation":3,"principal_id":"prn_zeonewsroom"},"operation_id":"github.pr.open"}
```

`request_sha256`: `3c04a8b0551bdb180d2b5fc5e1364bacdb23a9af1386b953af3b8085fe6f729f`. All ids in it are fixtures.

## A.3 Arguments, per operation

```json
{
  "$id": "zeoconnect:1.4-d17:publish.arguments",
  "type": "object", "additionalProperties": false,
  "required": ["repository", "ref", "expected_old_sha", "parents", "changes", "message", "author"],
  "properties": {
    "repository":       {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
    "ref":              {"type": "string", "pattern": "^refs/heads/.{1,250}$"},
    "expected_old_sha": {"oneOf": [{"type": "null"}, {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}]},
    "parents":          {"type": "array", "minItems": 1, "maxItems": 2, "items": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}},
    "changes":          {"type": "array", "minItems": 1, "maxItems": 500, "items": {"oneOf": [
      {"type": "object", "additionalProperties": false, "required": ["path", "mode", "content_base64"],
       "properties": {"path": {"$ref": "zeoconnect:1.4-d17:common#/$defs/path"}, "mode": {"enum": ["100644", "100755", "120000"]},
                      "content_base64": {"type": "string", "contentEncoding": "base64", "maxLength": 1398104}}},
      {"type": "object", "additionalProperties": false, "required": ["path", "delete"],
       "properties": {"path": {"$ref": "zeoconnect:1.4-d17:common#/$defs/path"}, "delete": {"const": true}}}]}},
    "message":          {"type": "string", "minLength": 1, "maxLength": 65536},
    "author":           {"type": "object", "additionalProperties": false, "required": ["name", "email"],
                         "properties": {"name": {"type": "string", "minLength": 1, "maxLength": 256},
                                        "email": {"type": "string", "minLength": 3, "maxLength": 256}}}
  }
}
```

```json
{"$id": "zeoconnect:1.4-d17:reconcile.arguments", "type": "object", "additionalProperties": false,
 "required": ["execution_id"], "properties": {"execution_id": {"$ref": "zeoconnect:1.4-d17:common#/$defs/execution_id"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:resolve.arguments", "type": "object", "additionalProperties": false,
 "required": ["idempotency_key", "request_sha256"],
 "properties": {"idempotency_key": {"$ref": "zeoconnect:1.4-d17:common#/$defs/idempotency_key"},
                "request_sha256":  {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:pr_open.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "head", "head_sha", "title", "body", "draft"],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "head": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"},
                "head_sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                "base": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"},
                "title": {"type": "string", "minLength": 1, "maxLength": 256},
                "body": {"type": "string", "maxLength": 49152},
                "draft": {"type": "boolean"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:pr_update.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "number"], "anyOf": [{"required": ["title"]}, {"required": ["body"]}],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "number": {"type": "integer", "minimum": 1},
                "title": {"type": "string", "minLength": 1, "maxLength": 256},
                "body": {"type": "string", "maxLength": 49152}}}
```

```json
{"$id": "zeoconnect:1.4-d17:contents_read.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "path"], "oneOf": [{"required": ["ref"]}, {"required": ["sha"]}],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "ref": {"type": "string", "pattern": "^refs/heads/.{1,250}$"},
                "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                "path": {"$ref": "zeoconnect:1.4-d17:common#/$defs/path"},
                "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:pr_read.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "number", "include"],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "number": {"type": "integer", "minimum": 1},
                "include": {"type": "array", "uniqueItems": true, "maxItems": 3, "items": {"enum": ["files", "reviews", "commits"]}},
                "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:checks_read.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "sha"],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:pr_list.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "state"],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "state": {"enum": ["open", "closed", "all"]},
                "updated_since": {"type": "string", "format": "date-time"},
                "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:ref_read.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository", "ref"],
 "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                "ref": {"type": "string", "pattern": "^refs/heads/.{1,250}$"}}}
```

```json
{"$id": "zeoconnect:1.4-d17:fork_sync.arguments", "type": "object", "additionalProperties": false,
 "required": ["repository"], "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"}}}
```

The door must also generate each `idempotency_key` with at least 128 random bits (draft 17 HH8). The schema checks only the length, of 32 to 128 characters, and the door's own test checks the generator.

**The Broker also enforces** the prose rules the schemas can't express, with 422 or 413:
- for publish, draft 17 §5.1's path rules, a decoded size of at most 1 MiB per file, and `parents[0] == expected_old_sha` when the ref exists;
- the byte bounds of A.1;
- the role's fork, prefix, gold and read-role repository rules.

`maxLength` 1398104 is the base64 length of 1 MiB. Reads are admitted for seat roles and for read roles (draft 17 §2.4).

## A.4 Outcomes

### A.4.1 The Broker's operation response

```json
{
  "$id": "zeoconnect:1.4-d17:response",
  "type": "object", "additionalProperties": false,
  "required": ["status", "execution_id", "receipt"],
  "properties": {
    "status":           {"enum": ["confirmed", "refused", "failed_safe", "ambiguous"]},
    "execution_id":     {"$ref": "zeoconnect:1.4-d17:common#/$defs/execution_id"},
    "result":           {"type": "object"},
    "normalized_error": {"type": "object", "additionalProperties": false, "required": ["code"],
                         "properties": {"code": {"enum": ["conflict", "commit_mismatch", "not_published", "not_dispatched",
                                                          "superseded_not_landed", "fork_diverged", "provider_rejected", "digest_mismatch", "not_found"]}}},
    "receipt":          {"$ref": "#/$defs/receipt"}
  },
  "allOf": [
    {"if": {"properties": {"status": {"const": "confirmed"}}},
     "then": {"required": ["result"], "not": {"required": ["normalized_error"]}}},
    {"if": {"properties": {"status": {"enum": ["refused", "failed_safe"]}}},
     "then": {"required": ["normalized_error"], "not": {"required": ["result"]}}},
    {"if": {"properties": {"status": {"const": "ambiguous"}}},
     "then": {"not": {"anyOf": [{"required": ["result"]}, {"required": ["normalized_error"]}]}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.git.publish"}}}}},    "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/publish"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.git.reconcile"}}}}},  "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/reconcile"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.intent.resolve"}}}}}, "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/resolve"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.pr.open"}}}}},        "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/pr_open"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.pr.update"}}}}},      "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/pr_update"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.contents.read"}}}}},  "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/contents_read"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.pr.read"}}}}},        "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/pr_read"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.checks.read"}}}}},    "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/checks_read"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.pr.list"}}}}},        "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/pr_list"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.ref.read"}}}}},       "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/ref_read"}}}},
    {"if": {"properties": {"receipt": {"properties": {"operation_id": {"const": "github.fork.sync"}}}}},      "then": {"properties": {"result": {"$ref": "zeoconnect:1.4-d17:results#/$defs/fork_sync"}}}}
  ],
  "$defs": {
    "receipt": {
      "type": "object", "additionalProperties": false,
      "required": ["operation_id", "request_sha256", "idempotency_key", "door", "effective", "may_act_for", "door_request_id", "role_policy", "replayed"],
      "properties": {
        "operation_id":    {"$ref": "zeoconnect:1.4-d17:request#/properties/operation_id"},
        "request_sha256":  {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"},
        "idempotency_key": {"$ref": "zeoconnect:1.4-d17:common#/$defs/idempotency_key"},
        "door":            {"type": "object", "additionalProperties": false, "required": ["principal_id", "incarnation", "grant_id"],
                            "properties": {"principal_id": {"type": "string", "maxLength": 68}, "incarnation": {"type": "integer", "minimum": 1},
                                           "grant_id": {"type": "string", "maxLength": 128}}},
        "effective":       {"type": "object", "additionalProperties": false, "required": ["principal_id", "incarnation", "os_binding"],
                            "properties": {"principal_id": {"type": "string", "maxLength": 68}, "incarnation": {"type": "integer", "minimum": 1},
                                           "os_binding": {"$ref": "zeoconnect:1.4-d17:common#/$defs/authenticated_as"}}},
        "may_act_for":     {"$ref": "zeoconnect:1.4-d17:common#/$defs/triple"},
        "role_policy":     {"$ref": "zeoconnect:1.4-d17:common#/$defs/triple"},
        "door_request_id": {"type": "string", "maxLength": 128},
        "repository_id":   {"type": "integer"},
        "installation_id": {"type": "integer"},
        "ruleset_ids":     {"type": "array", "maxItems": 32, "items": {"type": "integer"}},
        "fence_read_at":   {"type": "string", "format": "date-time"},
        "precomputed_commit_oid": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
        "observed_commit_oid":    {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
        "in_flight":       {"type": "boolean"},
        "replayed":        {"type": "boolean"}
      }
    }
  }
}
```

**`result`, closed, per operation** (required when `status` is `confirmed`):

```json
{
  "$id": "zeoconnect:1.4-d17:results",
  "$defs": {
    "publish":   {"type": "object", "additionalProperties": false, "required": ["ref", "commit_oid", "tree_oid", "parents", "previous"],
                  "properties": {"ref": {"type": "string", "pattern": "^refs/heads/.{1,250}$"},
                                 "commit_oid": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                                 "tree_oid": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                                 "parents": {"type": "array", "minItems": 1, "maxItems": 2, "items": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}},
                                 "previous": {"oneOf": [{"type": "null"}, {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}]}}},
    "reconcile": {"type": "object", "additionalProperties": false, "required": ["target_execution_id", "outcome", "observed_ref_sha"],
                  "properties": {"target_execution_id": {"$ref": "zeoconnect:1.4-d17:common#/$defs/execution_id"},
                                 "outcome": {"enum": ["confirmed", "ambiguous", "failed_safe"]},
                                 "observed_ref_sha": {"oneOf": [{"type": "null"}, {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}]},
                                 "reason": {"enum": ["superseded_not_landed", "commit_mismatch", "not_published"]}}},
    "resolve":   {"type": "object", "additionalProperties": false, "required": ["state"],
                  "properties": {"state": {"enum": ["claim_found", "no_claim"]},
                                 "stored": {"$ref": "zeoconnect:1.4-d17:response"}},
                  "allOf": [{"if": {"properties": {"state": {"const": "claim_found"}}}, "then": {"required": ["stored"]},
                             "else": {"not": {"required": ["stored"]}}}]},
    "pr_open":   {"type": "object", "additionalProperties": false, "required": ["number", "url", "head_sha", "base"],
                  "properties": {"number": {"type": "integer", "minimum": 1},
                                 "url": {"type": "string", "pattern": "^https://github\\.com/[A-Za-z0-9-]{1,39}/[A-Za-z0-9._-]{1,100}/pull/[0-9]{1,10}$"},
                                 "head_sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                                 "base": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"}}},
    "pr_update": {"type": "object", "additionalProperties": false, "required": ["number", "title_sha256", "body_sha256"],
                  "properties": {"number": {"type": "integer", "minimum": 1},
                                 "title_sha256": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"},
                                 "body_sha256": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"}}},
    "contents_read": {"oneOf": [
      {"type": "object", "additionalProperties": false, "required": ["kind", "blob_sha", "mode", "content_base64"],
       "properties": {"kind": {"const": "file"}, "blob_sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                      "mode": {"enum": ["100644", "100755", "120000"]}, "content_base64": {"type": "string", "maxLength": 1398104}}},
      {"type": "object", "additionalProperties": false, "required": ["kind", "entries", "complete"],
       "properties": {"kind": {"const": "tree"}, "complete": {"type": "boolean"}, "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"},
                      "entries": {"type": "array", "maxItems": 1000, "items": {"type": "object", "additionalProperties": false,
                                  "required": ["path", "type", "sha", "mode"],
                                  "properties": {"path": {"$ref": "zeoconnect:1.4-d17:common#/$defs/path"}, "type": {"enum": ["blob", "tree", "commit"]},
                                                 "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}, "mode": {"type": "string", "pattern": "^[0-7]{5,6}$"}}}}}}]},
    "pr_read":   {"type": "object", "additionalProperties": false, "required": ["number", "state", "title", "head", "base", "complete"],
                  "properties": {"number": {"type": "integer", "minimum": 1}, "state": {"enum": ["open", "closed", "merged"]},
                                 "title": {"type": "string", "maxLength": 256},
                                 "head": {"type": "object", "additionalProperties": false, "required": ["repository", "branch", "sha"],
                                          "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                                                         "branch": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"}, "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}}},
                                 "base": {"type": "object", "additionalProperties": false, "required": ["repository", "branch", "sha"],
                                          "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                                                         "branch": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"}, "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}}},
                                 "files":   {"type": "array", "maxItems": 100, "items": {"type": "object", "additionalProperties": false, "required": ["path", "status"],
                                             "properties": {"path": {"$ref": "zeoconnect:1.4-d17:common#/$defs/path"}, "status": {"enum": ["added", "modified", "removed", "renamed", "copied", "changed", "unchanged"]}}}},
                                 "reviews": {"type": "array", "maxItems": 100, "items": {"type": "object", "additionalProperties": false, "required": ["author", "state", "commit_sha"],
                                             "properties": {"author": {"type": "string", "maxLength": 39}, "state": {"enum": ["APPROVED", "CHANGES_REQUESTED", "COMMENTED", "DISMISSED", "PENDING"]},
                                                            "commit_sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}}}},
                                 "commits": {"type": "array", "maxItems": 100, "items": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}},
                                 "complete": {"type": "boolean"}, "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"}}},
    "pr_list":   {"type": "object", "additionalProperties": false, "required": ["items", "complete"],
                  "properties": {"complete": {"type": "boolean"}, "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"},
                                 "items": {"type": "array", "maxItems": 100, "items": {"type": "object", "additionalProperties": false,
                                           "required": ["number", "state", "updated_at", "head", "base"],
                                           "properties": {"number": {"type": "integer", "minimum": 1}, "state": {"enum": ["open", "closed", "merged"]},
                                                          "updated_at": {"type": "string", "format": "date-time"},
                                                          "head": {"$ref": "#/$defs/side"}, "base": {"$ref": "#/$defs/side"}}}}}},
    "ref_read":  {"type": "object", "additionalProperties": false, "required": ["ref", "exists"],
                  "properties": {"ref": {"type": "string", "pattern": "^refs/heads/.{1,250}$"}, "exists": {"type": "boolean"},
                                 "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}},
                  "allOf": [{"if": {"properties": {"exists": {"const": true}}}, "then": {"required": ["sha"]}, "else": {"not": {"required": ["sha"]}}}]},
    "fork_sync": {"type": "object", "additionalProperties": false, "required": ["no_op", "converged", "attributed", "observed_head"],
                  "properties": {"no_op": {"type": "boolean"}, "converged": {"const": true}, "attributed": {"type": "boolean"},
                                 "observed_head": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                                 "adopted_gold_head": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"},
                                 "policy_violation": {"const": "unexpected_merge"}}},
    "side":      {"type": "object", "additionalProperties": false, "required": ["repository", "branch", "sha"],
                  "properties": {"repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                                 "branch": {"$ref": "zeoconnect:1.4-d17:common#/$defs/branch"}, "sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}}},
    "checks_read": {"type": "object", "additionalProperties": false, "required": ["sha", "items", "complete"],
                    "properties": {"sha": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha"}, "complete": {"type": "boolean"},
                                   "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"},
                                   "items": {"type": "array", "maxItems": 100, "items": {"type": "object", "additionalProperties": false,
                                             "required": ["kind", "name", "state", "app_id"],
                                             "properties": {"kind": {"enum": ["check_run", "status"]}, "name": {"type": "string", "maxLength": 256},
                                                            "state": {"enum": ["queued", "in_progress", "success", "failure", "neutral", "cancelled", "skipped", "timed_out", "action_required", "stale", "error", "pending"]},
                                                            "app_id": {"oneOf": [{"type": "null"}, {"type": "integer"}]}}}}}}
  }
}
```

A `resolve` result's `stored` is the original response, with its original receipt. The door checks it against its own retained intent (A.4.3).

### A.4.2 Topology

```json
{"$id": "zeoconnect:1.4-d17:topology", "type": "object", "additionalProperties": false,
 "required": ["principal_id", "incarnation", "roles"],
 "properties": {"principal_id": {"type": "string", "maxLength": 68}, "incarnation": {"type": "integer", "minimum": 1},
                "roles": {"type": "array", "maxItems": 64, "items": {"type": "object", "additionalProperties": false,
                          "required": ["role_id", "kind", "operations", "role_policy"],
                          "properties": {"role_id": {"type": "string", "pattern": "^role_[A-Za-z0-9_-]{1,64}$"},
                                         "kind": {"enum": ["write", "read"]},
                                         "fork_repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                                         "gold_repository": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"},
                                         "repositories": {"type": "array", "maxItems": 64, "items": {"$ref": "zeoconnect:1.4-d17:common#/$defs/repository"}},
                                         "branch_prefix": {"type": "string", "maxLength": 200},
                                         "operations": {"type": "array", "maxItems": 16, "items": {"type": "string", "maxLength": 64}},
                                         "role_policy": {"$ref": "zeoconnect:1.4-d17:common#/$defs/triple"}}}}}}
```

### A.4.3 What the door checks before exposing anything (RT A2, V1)

**What the door retains per intent** (A.5 step 2), as its **original subject snapshot**:
- `operation_id`, `request_sha256` and `idempotency_key`;
- the full `on_behalf_of`: `principal_id`, `incarnation` and `authenticated_as`;
- the door's own `principal_id`, `incarnation` and `grant_id` at the moment of the first send;
- the `door_request_id` it sent.

A `resolve` or `reconcile` is a request of its own, with its own retained snapshot, and it names its **target** intent.

After A.1's transport checks, the door exposes a Broker answer only if every check below holds. Otherwise it returns `response_invalid` (A.4.4) and keeps the intent unresolved.
1. **Shape.** The body validates against `response` and the result schema selected by the retained request's `operation_id`, every object closed, with the status rules. A refusal validates against A.4.5 instead.
2. **Identity.** `receipt.operation_id`, `receipt.request_sha256` and `receipt.idempotency_key` equal the retained ones.
3. **The fresh answer's subjects** (`replayed: false`), compared in full:
   - `receipt.effective` equals the retained `on_behalf_of`: `principal_id`, `incarnation`, and `os_binding` equal to `authenticated_as`, field by field;
   - `receipt.door` equals the door's retained `principal_id`, `incarnation` and `grant_id`;
   - `receipt.door_request_id` equals the one sent.
4. **A stored answer's subjects** (`replayed: true`, or `stored` inside `resolve`), compared in full against the **original** intent's snapshot:
   - `receipt.effective` equals the original intent's full `on_behalf_of`;
   - `receipt.door` and `receipt.door_request_id` equal the original send's.

   For a stored answer submitted by a predecessor door, the door holds the predecessor's snapshot in the persisted intent (A.5), or else it has only the original `on_behalf_of`.
   - **With the snapshot,** the door records `receipt.door` as the predecessor, labelled `locally_matched`.
   - **Without it,** `receipt.door` must be a well-formed door subject. The door records it as the predecessor, labelled **`broker_reported`** (draft 17 HH9): historical attribution the Broker reported under the authenticated, current-authority read path, not history the door matched itself.

   The door never requires the receipt's door to be itself. Neither label rewrites an intent or authorises an effect. Current lookup authority is the Broker's admission check, separate from these comparisons.
5. **`resolve`, layer by layer.** The outer response is checked against the `resolve` request's own snapshot: its operation, digest and key, and its fresh subjects as in check 3. The nested `stored` is checked against the **target** intent's original snapshot, as in checks 1, 2 and 4, never against the outer request's.

**Secrets (RT V2).** Closed schemas refuse unknown secret **fields** at any depth, but a closed schema alone can't stop a secret **value** inside an allowed string. So:
- **No free-text diagnostics.** `normalized_error` carries only `code`, and every refusal carries only closed enums (`code`, `reason`, `scope`, `subject`) and an integer `retry_after_s`. No provider body, exception text, header value or caller-supplied text is ever placed in a diagnostic field.
- **The remaining strings are repository data or Broker ids,** never auth or provider diagnostics: PR titles, paths, branch names, URLs and ids, and in `contents.read` the file content itself. 1.4 doesn't scan or redact repository content.
- **Tests.**
  - The Broker's suite asserts that no response, receipt, feed item or log contains secret material. That includes the case where a provider error body or exception message carries a fake credential marker, which must not appear anywhere in the answer.
  - The door's suite asserts that it refuses unknown fields at any depth, including a nested `token`.
  - The double's `corrupt_response` set includes a fake credential marker in an allowed string field. The facade must still refuse the answer when that breaks any check above, and the Broker-side test shows the Broker never emits it.

### A.4.4 Door-local outcomes, with no Broker answer

When there is no valid Broker answer, the door returns its own outcome, which never invents an `execution_id` or a receipt:

```json
{"$id": "zeoconnect:1.4-d17:door_local", "type": "object", "additionalProperties": false,
 "required": ["status", "local", "reason", "operation_id", "idempotency_key", "request_sha256"],
 "properties": {"status": {"enum": ["ambiguous", "refused"]}, "local": {"const": true},
                "reason": {"enum": ["timeout", "transport_failure", "response_invalid", "request_too_large", "door_unavailable", "seat_host_unqualified"]},
                "operation_id": {"type": "string", "maxLength": 64},
                "idempotency_key": {"$ref": "zeoconnect:1.4-d17:common#/$defs/idempotency_key"},
                "request_sha256": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"}},
 "allOf": [{"if": {"properties": {"reason": {"enum": ["request_too_large", "seat_host_unqualified"]}}},
            "then": {"properties": {"status": {"const": "refused"}}},
            "else": {"properties": {"status": {"const": "ambiguous"}}}}]}
```

`refused` is used only where nothing was sent. Every other local outcome is `ambiguous`, and is resolved by A.5.

### A.4.5 Refusals before a claim

These are draft 17 §4's HTTP answers: 426, 422, 401, 403, 409, 413, 429 and 503. Each body is closed:

```json
{"$id": "zeoconnect:1.4-d17:refusal", "type": "object", "additionalProperties": false, "required": ["code"],
 "properties": {"code": {"enum": ["invalid_request", "github_scope_refused", "stopped", "idempotency_conflict", "request_too_large",
                                  "protocol_incompatible", "rate_limited", "unavailable", "fork_diverged"]},
                "reason": {"enum": ["on_behalf_of_invalid", "door_request_id_invalid", "body_invalid", "capability_missing",
                                    "door_required", "not_door_listed", "seat_host_unqualified", "no_principal", "stale_incarnation",
                                    "role_not_bound", "repository_not_in_role", "operation_not_in_role", "ref_outside_prefix",
                                    "principal_not_isolated", "reserved_app", "ref_held", "ref_unresolved", "ci_gate_missing",
                                    "ruleset_unverified", "header_missing", "header_duplicated", "version_unsupported",
                                    "not_enrolled", "github_unavailable", "app_identity_unverified"]},
                "scope": {"enum": ["github"]},
                "retry_after_s": {"type": "integer", "minimum": 1, "maximum": 3600},
                "subject": {"enum": ["door", "host", "effective"]}},
 "allOf": [{"if": {"properties": {"code": {"const": "github_scope_refused"}}}, "then": {"required": ["reason", "subject"]}},
           {"if": {"properties": {"code": {"const": "invalid_request"}}}, "then": {"required": ["reason"]}},
           {"if": {"properties": {"code": {"const": "rate_limited"}}}, "then": {"required": ["retry_after_s"]}},
           {"if": {"properties": {"code": {"const": "stopped"}}}, "then": {"required": ["scope"]}},
           {"if": {"properties": {"code": {"const": "unavailable"}}}, "then": {"required": ["reason"], "properties": {"reason": {"enum": ["not_enrolled", "github_unavailable"]}}}}]}
```

The door passes a refusal to the seat unchanged.

**Without the door capability (draft 17 §2.5).** A seat grant calling directly, without `ZEOconnect-Capabilities: github-keymaster`, gets the shapes zeocore's 1.2 client already parses:
- on `:invoke`, 200 base §6 `HostedOperationResponse` with `status: failed_safe` and `normalized_error {code: "REQUEST_REFUSED", message: "door_required"}`;
- elsewhere, 403 `{"code": "door_required"}`.

These are base-contract shapes, not this annex's. Neither is ever sent to the door. `stopped` with scope `github` is the operator's kill switch (draft 17 §2.2.4).

### A.4.6 The receipt feed (draft 17 §2.2.4)

`GET /v1/github/receipts?cursor=` with `ZEOconnect-On-Behalf-Of` answers the effective principal's own feed, oldest first. It is append-only and paged at 100:

```json
{"$id": "zeoconnect:1.4-d17:receipt_feed", "type": "object", "additionalProperties": false, "required": ["principal_id", "items", "complete"],
 "properties": {"principal_id": {"type": "string", "maxLength": 68}, "complete": {"type": "boolean"},
                "cursor": {"$ref": "zeoconnect:1.4-d17:common#/$defs/cursor"},
                "items": {"type": "array", "maxItems": 100, "items": {"oneOf": [{"$ref": "#/$defs/claim_item"}, {"$ref": "#/$defs/quota_item"}]}}},
 "$defs": {
   "claim_item": {"type": "object", "additionalProperties": false, "required": ["kind", "seq", "at", "status", "execution_id", "receipt"],
                  "properties": {"kind": {"const": "claim"}, "seq": {"type": "integer", "minimum": 1}, "at": {"type": "string", "format": "date-time"},
                                 "status": {"enum": ["claimed", "dispatched", "confirmed", "refused", "failed_safe", "ambiguous"]},
                                 "code": {"$ref": "zeoconnect:1.4-d17:response#/properties/normalized_error/properties/code"},
                                 "execution_id": {"$ref": "zeoconnect:1.4-d17:common#/$defs/execution_id"},
                                 "receipt": {"$ref": "zeoconnect:1.4-d17:response#/$defs/receipt"}},
                  "allOf": [{"if": {"properties": {"status": {"enum": ["refused", "failed_safe"]}}}, "then": {"required": ["code"]}, "else": {"not": {"required": ["code"]}}}]},
   "quota_item": {"type": "object", "additionalProperties": false, "required": ["kind", "seq", "at", "operation_id", "request_sha256", "door", "quota"],
                  "properties": {"kind": {"const": "quota_refusal"}, "seq": {"type": "integer", "minimum": 1}, "at": {"type": "string", "format": "date-time"},
                                 "operation_id": {"$ref": "zeoconnect:1.4-d17:request#/properties/operation_id"},
                                 "request_sha256": {"$ref": "zeoconnect:1.4-d17:common#/$defs/sha256"},
                                 "door": {"$ref": "zeoconnect:1.4-d17:response#/$defs/receipt/properties/door"},
                                 "quota": {"enum": ["writes_per_hour", "bytes_per_day"]}}}
 }}
```

A state change is a new item with a higher `seq`. Items are never edited. It answers under a stop, and the operator sees every feed in WEB.

## A.5 The door's state machine for one seat intent

1. **Admit the seat.** Authenticate it (A.1), build `on_behalf_of`, choose `idempotency_key` once, serialise the request, and check A.1's byte bounds.
2. **Persist the intent** durably before the first send: the principal, key, exact request bytes and `request_sha256`.
3. **Invoke** with exactly those bytes.
   - A valid `confirmed`, `refused` or `failed_safe` (A.4.3): return it, and mark the intent final. `failed_safe` with code `not_dispatched` is terminal, and means no provider call was made (draft 17 §5.3).
   - A valid `ambiguous`: return it with `execution_id`, then go to step 5.
   - A door-local `ambiguous` (A.4.4): return it, then go to step 4.
4. **Resolve by intent** with `github.intent.resolve {idempotency_key, request_sha256}`. It needs no `execution_id`, and it is read-only.
   - `claim_found`: continue from `stored` as in step 3.
   - `no_claim`: unresolved. The door may re-send the **identical persisted bytes** (step 3). The unique claim means a delayed original then becomes a replay. It never re-sends under a new key, and never edits the request.
   - `digest_mismatch` or `not_found`: report it to the seat, and stop. This means a defect or a conflict, never permission to retry.
5. **Reconcile** a stored `ambiguous` write with `github.git.reconcile {execution_id}`, read-only, until it is terminal or the owner releases the hold (draft 17 §5.3).
6. **After a restart,** the door reloads unfinished intents and continues at step 4. It never chooses a new key.

## A.6 The recording double (credential-free)

**What it is.** ZEOconnect ships it in the Broker repository as `zeoconnect-double`, a console script. **It contains no GitHub client** and no HTTP client of any kind, and its own test suite runs with the network denied, so it can't reach a provider even by mistake (the Architect). It speaks A.1 to A.5 exactly, with no GitHub and no key behind it. It implements the Broker's **own** claim, identity, lookup, fence and refusal semantics against a simulated provider. Scripts control only the simulated provider and the transport. They never override admission, identity, replay, `resolve` or fences.

**Start:**

```
zeoconnect-double serve
  --socket PATH                # the Unix socket to listen on
  --door-uid UID               # the fake adopted door UID; a peer with another UID gets door_required
  --door-principal prn_X --door-incarnation N
  --door-grant fake-door-…     # the fake Bearer for the current door
  --withdrawn-door-grant fake-…  # optional; a grant for a withdrawn or non-current door, which gets door_required
  --seat-grant fake-seat-…     # optional; a seat's own grant, which gets door_required
  --principals FILE            # JSON: principals with incarnation, os_bindings, isolation and roles
  --may-act-for FILE           # JSON: the may_act_for list and its triple
  --state-dir DIR              # durable claims, outcomes, holds and the door_request_id index; survives restart
  --script FILE                # JSON lines for the simulated provider and transport (below)
  --record FILE                # JSON lines, one per request received
  --stop github                # optional; start under the operator's stop with scope github
```

- **Fake credentials only.** Each configured grant must begin with `fake-`, or the double refuses to start. Fixtures use synthetic payloads only.
- **Recordings.** Each line holds the headers, with the Bearer replaced by its sha256, the body, the computed `request_sha256`, the peer UID and the double's decision.
- **Durable state** (`--state-dir`) is separate from the script. Restarting the double with the same state directory keeps every claim and outcome, which makes the restart and lost-response tests meaningful. A consumed script line is not state.

**Script lines.** `{"when": {"operation_id", "idempotency_key"?}, "provider": P, "transport": T}`, consumed in order and applied only after the double's own admission and claim.
- **`P`** is the simulated provider's result: `ok` (with result fields), `conflict`, `rejected`, `lost_after_dispatch` (the provider applied it but no answer came back), or `not_applied`.
- **`T`** is the transport: `normal`, `delay_ms: n`, `drop_before_claim` (close without reading the claim into state), `drop_after_claim` (claim persisted, no answer), `drop_after_dispatch`, or `corrupt_response: kind` (a missing header, an oversized body, an extra nested field, a wrong `operation_id`, a wrong principal, incarnation, `authenticated_as` field, door incarnation or `grant_id`, a wrong digest, a malformed OID, or a fake credential marker in an allowed string).

**Always enforced,** whatever the script says:
- the protocol header;
- the capability;
- the byte bounds, as sent;
- closed per-operation schemas, giving 422;
- `invalid_request`;
- peer UID and door grant, giving `door_required` for a seat grant, a withdrawn door grant or a UID mismatch;
- `not_door_listed`;
- stale incarnation;
- `seat_host_unqualified` against `--principals` `os_bindings`;
- the identity and digest rules, and `door_request_id` binding, giving 409;
- ownership on lookup, giving `not_found`;
- `replayed: true` on replays;
- `resolve` never creating a claim, as the state directory shows.

**RT's proof list, mapped:**
- **Wrong or stale caller:** `--seat-grant`, `--withdrawn-door-grant`, `--door-uid` mismatch, `--may-act-for`, incarnations and `os_bindings`.
- **Drop before claim, after claim, after dispatch:** `T`. The facade must resolve with `resolve` and reach exactly one claim and at most one dispatch, with zero dispatches during resolution, as the record and the state show.
- **Facade restart:** restart the facade over its own persisted intents. It must reuse the same key and bytes.
- **Delayed original arrival:** `delay_ms` on the original, plus a re-send. One claim, and the later arrival is a replay.
- **Malformed and nested secret fields:** `corrupt_response`. The facade must return `response_invalid`, never `confirmed`.
- **`fork.sync` (HH2):** scripted `ok` with `no_op`, a fast-forward, `policy_violation: unexpected_merge`, and 409 `fork_diverged`.
- **Quota probing (HH7):** a write over quota gets 429, and the feed shows one `quota_refusal` item.
- **`not_dispatched` (N1):** withdraw a seat between the claim and dispatch. The facade receives `failed_safe` with code `not_dispatched`, and treats it as terminal.
- **Wrong subjects (V1):** `corrupt_response` with a wrong effective incarnation, host, account or `account_incarnation`, or a wrong door incarnation or `grant_id`, on a fresh answer. Each gives `response_invalid`. A replacement door's lookup of a predecessor's stored receipt is accepted, with the predecessor recorded.
- **Local ambiguity without an `execution_id`:** a timeout or drop before any answer. The facade returns A.4.4, never an invented receipt.
- **No fallback:** the record shows no other request, and the facade's own test shows no `gh` or `git` subprocess.
- **Byte bounds:** the A.1 boundaries, with non-ASCII bodies at 49,152 and 49,153 bytes, escape-inflated requests over 64 KiB, and 4-byte-character titles at 1,024 bytes.
- **Quotas, feed and kill switch:** `--principals` carries each role's `quota`. `--stop github` starts the double stopped. The feed is served from the state directory.
- **Two hosts:** not shown by the double. Cross-host door-to-Broker transport is out of scope (draft 17 §8). It shows only that the facade sends the tuple it observed. Host and kernel authentication are RT's qualification (draft 17 §9.9).

**When.** The double is built after RT confirms this annex, as one ZEOconnect PR to the Architect under the one-PR rule. It is the **first** of the proof order's three stages (draft 17 §8). The throwaway test App on one test fork comes next, and only then the real key. The double never substitutes for the test App's live minting checks.
