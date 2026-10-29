# Agenda key receiving — exact data attachment

Created: 2026-10-29 · Last-updated: 2026-10-29 · Status: HANDOVER

sow: dt-animationstudio-SOW-01 / zeoagenda-SOW-01 receiving. New dated attachment in the existing progress lane, replacing only the proposed canonical carrier destination of agenda-messenger-key-receiving-r1.json; original source blobs unchanged. This is exact historical design data, not an installed API. Payload 2457B SHA256 de3bec5ef764747dae611aa2da47574c2fc269bbe141240ecb74fa7c8146b97b. The UTF8 bytes between the json fence and its closing fence, including their final newline, equal the original JSON blob. Later actual Architect sender-unverified interim ruling is additive and supersedes conflicting authentication assumptions for the interim; full authentication/automatic promise coverage remain unaccepted requirements.

```json
{
  "version": "agenda-notification-key/v1-proposed",
  "receiving": "AGREE_WITH_CANONICALIZATION_CLARIFICATIONS",
  "owner_input": "msg-zeoagenda-maintainer-agenda-messenger-key-and-principal-receiving-20261029",
  "keyLength": 71,
  "maxKeyLength": {
    "value": 80,
    "evidence": "Agenda relay of Messenger ans_73f71d45e1339306, not independently queried here"
  },
  "prefix": "agenda-",
  "preimage": "exact compact UTF8 JSON string array, no BOM/newline/whitespace, no rawdate key",
  "dueVersion": "canonical positive decimal string, no sign/leading zeros; exact version persisted",
  "dueTime": "resolved UTC YYYY-MM-DDTHH:MM:SSZ, seconds only for first increment; reject unsupported fractions or resolve once before intent; never silently truncate a different due instant",
  "batchRules": "daily stable owner+UTCdate+persisted batch ID; overdue persisted batch ID; state uniqueness/rate gate, not hash, prevents duplicate cadence",
  "outbox": "persist key+complete recipients/priority/body/contenttype/version and exact request bytes before effect; retry stored original, never rebuild from current state",
  "unknown": "moved/cancelled oldversion sendUNKNOWN keeps original key/payload; reconcile before new effect; cancellation cannot erase already stored mail",
  "feed": {
    "actualOwnerReported": "POST /v1/export includes only messages sent/cc to service",
    "fullPromiseRequirement": "not satisfied by service-only feed",
    "allowedFirstInput": "authenticated original promiser directly copies service; partial coverage labelled, no forwarded quotation assignment",
    "requiredUnblock": "owner-supported authenticated original-event copy or equivalent actual coverage, never org mailbox scrape"
  },
  "principal": {
    "creationOwner": "Runtime; do not handwrite instance",
    "verificationOwner": "Messenger after actual Root registration receipt",
    "choiceStatus": "no actual node-only binding or protected identity gateway receipt available to this seat",
    "refusal": "shared-node allowlist or suppliedseat label alone does not identify actor; no new login/credential invented"
  },
  "transportLimitsPeerReported": {
    "requestBytes": 1048576,
    "ordinaryRecipientsMax": 8,
    "recipientWrite": "all-or-nothing",
    "conflictExit": 8,
    "sendAndOwnExportExist": true,
    "remoteExportCLI": "not a dependency"
  },
  "stage": "metadata/key design only, no send/export/principal/role change or native job"
}
```
