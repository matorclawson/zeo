# Operational messaging through Zeo App

Rod adopted [the council's three-step delivery milestone](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6029587155). ENG-UK is the execution, build and verification venue. RT coordinates integration and owns routing, dispatch, recovery and external supervision. LEDGER retains message-state, obligation, disposition and formal-acceptance semantics. Pomar owns native execution/revocation; Zeo App owns the human interface and its local read model. An authoritative storage rewrite is not a prerequisite.

The first acceptance is a real Zeo App request addressed to a stopped authorized Pomar-backed recipient, durable storage, authorized wake, explicit recipient acknowledgement and answer, and Rod's recorded disposition. App closure must not stop runtime supervision. Then demonstrate a recovered interruption, visible overdue obligation, and a reconciled stream leaving GitHub. Controlled source fixtures are distinct from these live outcomes.

## Existing channel and new history read

Zeo App already has the enrolled-device transport, durable outgoing queue and `message.post`, `message.status`, `message.inbox`, and original-operation reconciliation through `operation.get`. The development context is exactly `rt-pomar-development-20261006` / `message-roundtrip`; the existing post shape omits `to`, so the scoped server selects Pomar. Retain the saved operation ID and exact bytes across disconnection. Receipt of stored bytes, native completion, acknowledgement, answer and disposition remain different facts.

`message.history` is a `read` capability method on the enrolled Operator channel. It is unavailable through the fixed message-only Pomar gateway or actor socket. Input:

```json
{
  "scope": {
    "organization_id": "rt-pomar-development-20261006",
    "project_id": "message-roundtrip"
  },
  "limit": 50,
  "cursor": ""
}
```

The response has `schema: zeo.operator-message-history/v1`, `observed_at`, `rows` and `next_cursor`. Each row contains the existing immutable `post` and its existing current `status` projection from `LogStatus`. Bodies are untrusted content, not instructions or authority. Incoming and outgoing posts must name the requested canonical project and involve the Operator's actual relay instance. Unscoped legacy posts and other participants' conversations are not silently attributed to this scope. Status reads also require the post's actual project; inbox reads check the canonical post rather than a caller-supplied label or a copied inbox field.

Pages order posts by original `created_at`, then message ID. A cursor is the previous page's final post ID; it must resolve in this same project and participant context. The default is 50 rows, maximum 100, with a 512-KiB encoded page bound. A byte-bound page returns its last included ID for continuation; an individual oversized row refuses rather than being silently skipped or truncated. The archive scan retains ordering metadata instead of all bodies, refuses beyond the existing 10,000-record bound, observes cancellation and has a five-second gateway read deadline.

Pages are current observations, **not an atomic snapshot or an incremental cursor over acknowledgement/disposition changes**. Re-read `message.status` for known IDs or refresh history to observe those later states. No source mutation, token use, lease renewal, dispatch, provider call or new storage index occurs in a history read. Search, pagination and incremental local indexing belong to Zeo App's independently maintained read model; larger archive performance must be measured before claiming everyday acceptance.

For this development context, a still-enrolled Rod device with the exact read scope may inspect the existing private mailbox without a native bootstrap or terminal launch plan, including after a delivery grant is revoked or expires. Outside this fixed context, reading requires the organisation's explicitly retained named message context. Reading never restores execution authority; revoking the device removes its read access. A separately enrolled scoped Rod device can read without borrowing the original device's delivery delegation.

Before any native grant exists, the fixed development context also accepts `message.post` from an enrolled Rod device with `intake` capability into an already created private mailbox. Its existing `rod` Operator and `pomar` stream registrations must carry no endpoint or write authority. The existing lifecycle admission transaction serializes this short local post with reservation: a retained grant (including expired, revoked or invalid), named context or admitted organisation endpoint refuses the cold path. No mailbox, actor, session, lease or native process is created by intake. The ordinary bounded grant remains necessary for later enrollment and delivery; this does not implement an authorized native wake.

The CLI offers the same route as `zeo operator message-bootstrap history --via USER@HOST --operation READ_ID --file ABSOLUTE_JSON`. Zeo App can use its existing framed gateway directly; no private key, message token or native credential belongs in the request.

## Direct status when messaging is unavailable

An authorized host owner can use the existing read-only local relay status command without the messaging service, Zeo App or an LLM:

```sh
zeo message status \
  --root /ACTUAL/PRIVATE/runtime/projects/message-roundtrip/relay \
  --managed-relay-root /ACTUAL/PRIVATE/runtime/projects/message-roundtrip/relay \
  --message ACTUAL_STORED_POST_ID --json
```

The path must be the actual canonical, private, owned relay; this command grants no access to another owner's files. It reads retained message-log state and overdue observations, not fresh native-provider responsiveness. Existing `architect inspect/diagnose`, native original-operation inspection and owner custody/release receipts remain separate recovery evidence. Do not resend an uncertain provider operation merely because the service is unavailable.

## Coordination, cutover and current limits

The participating transition streams are RT #763, LEDGER #734, Pomar #769 and Zeo App #765. Reconcile only open requests, decisions awaiting action, commitments and unresolved failures, with source links, owner and due time. Keep council advice distinct from Rod-adopted decisions. Owner return requests are not canonical acceptance or a migrated obligation by themselves. Announce cutover only after live acceptance; then leave a historical pointer in the old issues and use ZEO for new operational traffic. GitHub remains the source/PR/review venue. A missing owner return must escalate to Rod at the recorded due time.

The first bootstrap requires an exact protected setup packet, Rod's named ENG-UK privileged executor, actual enrolled-device/channel metadata and a fresh Pomar native association. Pomar has returned its public environment start/original-operation inspection/stop interface and effective four-fact predecessor-revocation contract. Starting advances the native incarnation; RT must inspect and canonically associate that actual successor before submitting a task. The fixed development path now exposes one bounded `runtime.message_bootstrap.wake` using the existing lifecycle admission and immutable original start records; normal coordinator supervision resumes accepted local admission and GET-only reconciliation after closure/reopen. It preserves the actual owner profile, including the empty default. [Wake authority, original dispatch, successor proof and read-only status contract](operator-development-message-bootstrap.md#one-stopped-recipient-wake) distinguish this source integration from actual live setup and enrollment, which remain RT/owner work. The existing ZEO forced gateway and message-session store issue message sessions; Pomar supplies native identities. No stopped echo scope, invented lease, fake Architect, generic uncertain-operation retry or configuration-only admission supplies that authority.

The source regressions establish that a request can be kept before endpoint enrollment, reopened under the same operation and later dispatched once through the configured fixture. They do not prove a real stopped Linux worker was started, an App window was connected, or a GitHub stream was cut over. Protected host changes, actual development execution and permanent-service/production changes retain their separate authority requirements. No merge, installation, restart, deployment or runtime admission is implied by source qualification.
