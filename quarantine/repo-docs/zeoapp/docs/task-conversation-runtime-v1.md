# Enrolled local task to retained project conversation

Basis: [RT council return 763/6069868635](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6069868635), [App 765/6069891358](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-6069891358), and [LEDGER r16](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6069978511). RT implements authenticated operational admission; LEDGER reviews organisational semantics and records contract versions and formal admission decisions. Live relations are runtime state. The Operator decides any actual canonical stream admission. These methods do not perform one.

The existing authenticated Operator API accepts `task.conversation.set` with the enrolled device's `intake` capability and a stable `operation_id`; `task.conversation.get` needs `read`. They use the existing gateway or HTTPS handler and Operator admission transaction. They are not actor RPCs, separate listeners or new enrolment routes.

Set parameters:

```json
{
  "local_task_id": "zeoapp-development-exchange-20261008",
  "scope": {
    "organization_id": "rt-pomar-development-20261006",
    "project_id": "message-roundtrip"
  },
  "message_id": "ACTUAL_RETAINED_MESSAGE_ID",
  "post_operation_id": "op_mac_ca2ed8d4c5de4f6f88c046f582de6aba",
  "canonical_stream_id": "",
  "expected_revision": 0,
  "provenance": "Operator selected the existing retained conversation"
}
```

This is a schema example, not an executable admission or an assertion that this operation has been accepted. `message_id` must be returned from authoritative reconciliation; never substitute the App request ID. The original `message.post` must have a successful completed receipt in this device revision's existing operation journal. The backend independently checks the deterministic device/operation message ID and reads the existing post through normal scoped `message.status`. A reserved, failed, absent or uncertain post leaves the relation unbound. No post, session, provider call or mailbox is created by relating it.

The response is `zeo.task-conversation/v1`: server-derived source `{runtime_id, device_id, device_revision}`, local task, organisation/project scope, retained message and original post operation, revision, provenance, authenticated Operator, stable mutation operation and recording time. The runtime ID is the existing Operator store epoch, also returned by `hello`. The tuple identifies an enrolled source namespace, not a globally unique personal task or proof of a particular App process. Instances sharing one device enrolment share that namespace; a different device or re-enrolment revision cannot read or inherit it. Clients cannot supply a source identity. Migration needs an explicit future contract.

`canonical_stream_id` is explicitly empty. Nonempty values are refused as `operator.stream_unbound`; no registry, stream, actor assignment, lease or terminal authority is inferred from a project, conversation, context or relay seat type. Until a separately reviewed contract consumes a real Operator stream decision, authorised terminal session/incarnation references remain unavailable. The fixed retained-message exchange does not wait for this relation feature.

Creation uses expected revision zero. Subsequent changes compare the current revision, validate the new retained post and increment once. Concurrent operations against one revision yield one successful change and one conflict. The relation and completed mutation receipt commit in the same existing atomically replaced, synced Operator snapshot. A lost reply is reconciled with `operation.get` or the same operation and identical input; an earlier completed replay returns its historical relation rather than overwriting a later revision. `task.conversation.get` takes only `local_task_id` and returns the current relation or `operator.task_conversation_unbound`. Readback proves retained association, not current recipient responsiveness or delivery.

Revocation, expiry, organisation/project scope and device revision are rechecked through normal admission. Relations are bounded to 4,096 current entries within the existing 32 MiB state limit; old operation receipts retain their existing bounds. Provenance is client-supplied explanatory text; `established_by`, source, operation and time are server facts. A relation carries neither private message content nor a terminal address. Existing snapshots without the optional relation map remain valid.
