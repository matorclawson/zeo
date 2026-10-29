# Agenda five-verb contract — exact data attachment

Created: 2026-10-29 · Last-updated: 2026-10-29 · Status: HANDOVER

sow: dt-animationstudio-SOW-01 / zeoagenda-SOW-01 receiving. New dated attachment in the existing progress lane, replacing only the proposed canonical carrier destination of agenda-doorbell-v1.contract.json; original source blobs unchanged. This is exact historical design data, not an installed API. Payload 6653B SHA256 432e6f54cd913ff521a4dad152ecfe910899fed53946da8bd1f716256bad859e. The UTF8 bytes between the json fence and its closing fence, including their final newline, equal the original JSON blob. Later actual Architect sender-unverified interim ruling is additive and supersedes conflicting authentication assumptions for the interim; full authentication/automatic promise coverage remain unaccepted requirements.

```json
{
  "contractVersion": "agenda-doorbell/v1-proposed",
  "status": "INTERFACE_DESIGN_NOT_INSTALLED",
  "operatorApprovedVerbs": true,
  "actualRepo": {
    "name": "rodriveracom/doorbells",
    "id": 1437909771,
    "private": true,
    "main": "ebf5c0670c22bc691cadd41856c0f06b5b0b501b",
    "tree": "f87a4bc4f8d49c674ad1143bc13cc04f92744b16",
    "observedContent": [
      "README.md"
    ],
    "sourceAllocation": "not yet independently evidenced"
  },
  "request": {
    "clientFields": [
      "contractVersion",
      "requestId",
      "action",
      "input",
      "expectedRevision"
    ],
    "trustedServerContextOnly": [
      "verifiedPrincipal",
      "authorityReference",
      "transportBinding"
    ],
    "unknownFields": "reject",
    "callerOrOwnerFromBody": "never",
    "requestId": "same original intent on retry",
    "digest": "server canonicalizes typed payload; sameID+differentdigest refuses CONFLICT"
  },
  "response": {
    "fields": [
      "contractVersion",
      "requestId",
      "action",
      "state",
      "todoId",
      "revision",
      "receiptRef",
      "evidenceRefs",
      "nextAction"
    ],
    "states": [
      "RECORDED",
      "OFFERED",
      "READ",
      "COMPLETED",
      "MOVED",
      "REFUSED",
      "UNKNOWN"
    ],
    "storageReceiptMeaning": "not delivery/reading/action/sourcequalification or consumer acceptance"
  },
  "actions": [
    {
      "action": "todo.add",
      "argv": [
        "zeo",
        "todo",
        "add",
        "<what>",
        "--due",
        "<RFC3339-UTC>",
        "[--for <seat>]"
      ],
      "input": {
        "what": "nonempty bounded text",
        "due": "explicit UTC timestamp",
        "targetSeat": "optional registered seat; self default"
      },
      "result": "durable todo ID/revision/history; offered assignment when target differs",
      "requiredEffects": "private Agenda mutation only; no implicit external execution"
    },
    {
      "action": "today.list",
      "argv": [
        "zeo",
        "today"
      ],
      "input": {},
      "result": "caller day/calendar, UTC window and explicit timezone, due/upcoming/overdue, revision/cutoff",
      "requiredEffects": "owner-scoped read"
    },
    {
      "action": "todo.done",
      "argv": [
        "zeo",
        "todo",
        "done",
        "<id>",
        "--evidence",
        "<reference>"
      ],
      "input": {
        "todoId": "existing ID",
        "evidenceRef": "nonempty explicit reference"
      },
      "result": "durable completed state and immutable evidence/change receipt; no inferred consumer acceptance",
      "requiredEffects": "authorized owner mutation"
    },
    {
      "action": "todo.move",
      "argv": [
        "zeo",
        "todo",
        "move",
        "<id>",
        "--due",
        "<RFC3339-UTC>",
        "--reason",
        "<reason>"
      ],
      "input": {
        "todoId": "existing ID",
        "due": "explicit UTC timestamp",
        "reason": "nonempty bounded text"
      },
      "result": "new revision retains original due/reason/history, supersedes future reminders without hiding already-sent facts",
      "requiredEffects": "authorized owner mutation"
    },
    {
      "action": "overdue.list",
      "argv": [
        "zeo",
        "overdue"
      ],
      "input": {},
      "result": "org overdue projection, only verified Architect/zeocontrolling authority; deterministic cutoff",
      "requiredEffects": "restricted cross-owner read"
    }
  ],
  "authBoundary": {
    "currentAgendaHook": "agenda.Authorization(request, methodAndPath, resolvedOwner)",
    "currentAppWiring": "ErrNotImplemented; health only",
    "trustedForwardingService": "not observed; owning Runtime/Messenger contract required",
    "authRefusal": "AUTHORITY_NOT_IMPLEMENTED or UNAUTHORIZED, never bodyowner/seatheader fallback"
  },
  "assignment": {
    "crossSeat": "OFFERED until assignee authenticated acceptance, no impersonation",
    "acceptanceTransport": "existing authenticated message/event owner seam proposed; no new public CLI verb silently added",
    "owner": "resolved from durable store, never caller body"
  },
  "promiseFeed": {
    "owner": "verified original sender",
    "sourceFields": [
      "originalMessageId",
      "verifiedSender",
      "originalTimestamp",
      "bodyDigest",
      "originalBodyOrAuthorizedReference",
      "revisionOrImmutableIdentity",
      "evidenceRef"
    ],
    "policy": "source-authenticated original promise, deterministic extraction policy/version, explicit due/timezone; no quoted/reminder/reply-loop attribution",
    "idempotency": "original message plus promise clause identity, edits retain linked history",
    "ambiguousDate": "needs source-author clarification, never guessed"
  },
  "wakeOwnership": {
    "owner": "Runtime",
    "singleOwnerPort": "existing Agenda Runtime.Due/Next/Submit/Lookup remains proposed, not adopted transport",
    "doorbells": "no calendar/tick loop/process supervisor",
    "bindingNeeded": "actual Runtime one-shot registration/update/cancel/lookup and durable eventID/revision mapping",
    "agendaOutbox": "due notifications durable before send; samekey+payload retry/reconcile; UNKNOWN held"
  },
  "senderRules": {
    "principal": "zeoagenda-service, registration pending owner evidence",
    "due": "onep1 per due accepted todo occurrence",
    "daily": "onep2 daily list per seat plus operator projection",
    "overdue": "Architect batched no more than once/15min after15min overdue",
    "messengerState": "STORED only storage; read/action/done separately observed"
  },
  "sourceAllocationProposed": {
    "repository": "rodriveracom/doorbells",
    "ducktyper": [
      "contracts/agenda-doorbell-v1.json",
      "menus/agenda.yaml",
      "recipes/agenda/todo-add.yaml",
      "recipes/agenda/today.yaml",
      "recipes/agenda/todo-done.yaml",
      "recipes/agenda/todo-move.yaml",
      "recipes/agenda/overdue.yaml"
    ],
    "runtime": [
      "single zeo CLI runner/transport integration, exact source paths to bind in empty repo"
    ],
    "agenda": [
      "own repo dated CRUD/history/assignment/engine adapter/outbox under owning issued amendment"
    ],
    "codeStatus": "no source claim issued here, no repo edits, no new framework"
  },
  "menuIntegration": {
    "kind": "non-property Agenda action",
    "property": null,
    "brandLocks": "not applicable; never coerce agenda to a content brand",
    "syntax": "five approved Agenda verbs stand independently of pending generic seven-verb menu design; additional flag spelling/response schema proposed for receiving"
  }
}
```
