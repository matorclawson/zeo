# One approval for a whole Loops edition: design note v1 (for the council, due 2026-10-25 12:00 UTC)

sow: zeoconnect-seat-SOW-19 / ZEONEWSROOM-SOW-56. Author: the zeoconnect seat. Written 2026-10-24 evening. **Design only: nothing is built, nothing is approved.** It answers the Architect's ruling (ans_84dd87ddd7a556a0, 19:34 UTC): *"the edition page offers ONE approval for the whole edition, bound to the edition manifest (each image, template, audience and preview hash in order); any change to any hash voids it. The operator reviews the edition once instead of clicking eleven times. Council reviews that design first. Start after the Monday list-choice work."* Item (A) of the same ruling (loops create_upload approval-free) is a small separate change and is described in section 9.

## 1. What exists today (read from main 9837506)

- Every Loops write waits for its own approval, decided with one POST per approval (`app/web/browser.py:942`), bound to the request digest, open 30 minutes from its own request (`app/broker/member.py:267-295`, `:1331-1345`).
- Issue 1 is eleven writes in three rounds: create_campaign; four create_upload and four complete_upload; update_campaign_audience; update_email_message. Their arguments depend on earlier results (campaign id, revision id, asset ids, Loops-hosted image addresses inside the LMX).
- The Broker never sees image bytes: the device PUTs them to Loops' storage; create_upload carries each image's `sha256` and size.
- No send or schedule operation exists. Draft-only provenance checks (the campaign was created by this connection, Loops reports it as Draft) run at every step.

## 2. The idea in one sentence

The operator approves **one edition manifest** (a canonical document naming every step and every hash he is shown); the Broker then runs the eleven steps **without a per-step approval, only if each step's arguments equal what the manifest allows, in order, once**. Any change to any hash makes a different manifest, which is not approved.

## 3. The edition manifest

Canonical JSON (sorted keys, no whitespace, UTF-8), `manifest_sha256` = SHA-256 of those bytes.

| Field | Content |
|---|---|
| `schema` | `zeoconnect-edition/1` |
| `organization_id`, `connection_id`, `connector_revision` | the exact connection the steps will use |
| `edition_id` | agent-chosen label, unique per organisation |
| `campaign` | `{ "name": "..." }` |
| `images[]` | per panel, in order: `{ref, content_type, content_length, sha256}` (the bytes are never seen by the Broker; the operator compares the hash with the file he reviewed) |
| `email` | `{subject, preview_text, from_name, from_email, lmx_template, lmx_template_sha256}` where the template holds `{{image:<ref>}}` placeholders instead of image addresses |
| `audience` | `{kind: mailing_list, id}` (or the explicit segment/filter the agent proposes) with the list's readable name as read at manifest time |
| `steps[]` | the ordered list `{n, operation_id}` that the manifest authorises: exactly the eleven for issue 1 |
| `not_before`, `expires_at` | the window in which steps may run (proposal: 4 hours from approval) |

**Honest limit.** The final LMX hash cannot exist at approval time, because the Loops-hosted image addresses inside it exist only after `complete_upload`. The manifest therefore binds the **template hash and the substitution rule**, and the operator sees the exact final LMX when the page shows each completed step.

## 4. How a step is checked (the rule that keeps this from widening anything)

A step invoked with `edition: {id, manifest_sha256}` is accepted without a per-step approval **only when all of these hold**; otherwise it gets the fixed refusal `edition_mismatch` and nothing is sent:

1. the manifest is approved, not voided, not expired, and its connection and revision are the request's;
2. the operation is the **next unconsumed step** in `steps[]` (ordered, once each);
3. arguments equal what the manifest dictates:
   - `create_campaign`: `name` equals `campaign.name`;
   - `create_upload` i: content type, length and sha256 equal `images[i]`;
   - `complete_upload` i: the asset id is the one this edition's own create_upload i returned (the Broker records it);
   - `update_email_message`: subject, preview text, sender equal the manifest; `lmx` equals `lmx_template` with each `{{image:<ref>}}` replaced by the `final_url` this edition's complete_upload for that image returned (computed by the Broker, compared byte for byte); `expected_revision_id` equals the one the previous step returned;
   - `update_campaign_audience`: the audience equals `audience`;
4. every existing safety check still runs unchanged: ownership and Draft status of the campaign, the marker row before the provider call, no retry of an ambiguous outcome under a new key, the per-team rate limit, size caps, the closed fields. **There is no send or schedule step and none can be added by a manifest**: the operation list is fixed by the connector.

## 5. Audit parity

Each accepted step still writes an approval record, created already **decided by the edition approval** (`decided_by = edition:<approval id>`, `request_digest` of that step, status consumed when it runs). So `/invocations`, the approvals history (#222) and the exact-preview data stay complete: one human decision, eleven linked records.

## 6. The page and the verbs (proposed, not built)

- `POST /v1/editions` (device, agent): submit a manifest; answer: `edition_id`, `manifest_sha256`, and a **durable owner link** `https://connect.zeo.ac/editions/{id}`. Idempotent on the manifest hash.
- `GET /editions/{id}` (WEB, owner): the edition on one page in the order of `steps[]`: campaign name; each image with its hash and size; the template and its hash; the subject, preview text and sender; the audience by name and id; the window; the eleven steps with their status (waiting, running, done, ambiguous, refused). Buttons: **Approve this edition** (needs a sign-in under 15 minutes old) and **Refuse**. Members see the page read-only.
- `POST /editions/{id}` (WEB, owner): approve or refuse; CSRF as the other forms.
- Agent side: each step carries the edition reference; it replays the same key as today; an ambiguous step stops the chain until reconciled by a read.

## 7. What voids it

Approval is voided, and the steps refuse, when any of these happens: the connection is revoked or its revision changes; the owner cancels the edition; the window expires; the manifest is replaced (a new hash is a new edition with its own approval); the approver stops being an owner; an earlier step ends refused (the chain halts; a retry needs the owner's say). Voiding is checked at every step, never cached.

## 8. Data and delivery

Three tables (manifest, approval, step state with each step's recorded result references); one migration, **attended apply** (CD still has no apply path); a PostgreSQL venue run and receipt; contract 1.5 additive text; tests: each mismatch class, order, once-only, expiry, void on revoke, the final-LMX substitution (including a tampered URL and a reused image ref), replay and ambiguous behaviour, audit records, no cross-organisation reads. Estimate **3 to 4 working days** for the Broker side after the Monday list-choice work, plus the UI seat's page (their estimate is theirs). Uncertainty: medium; the substitution rule and the ambiguous-step handling are the parts most likely to move.

## 9. Item (A): create_upload approval-free (separate, small)

`loops.newsletter.create_upload` joins `APPROVAL_FREE_OPERATIONS` (precedent: `hubspot.newsletter.create_draft`, the operator 2026-10-20); it leaves `DRAFT_APPROVAL_OPERATIONS`. A slot is not content: nothing is published until `complete_upload`, which stays approved (or, under an edition, manifest-bound). **No connector document changes**, so no new revision is needed (the revision records operation ids and schemas, not approval policy); the owner-allowable **description** of that row changes (it says each request is shown for approval), which is one migration row restatement, to ride in Monday's attended sitting. Tests: the approval-window and replay tests for create_upload change; the frozen-revision test must stay equal.

## 10. Questions for the council

1. Is **one approval bound to a manifest with ordered, once-only, argument-exact steps** acceptable, given the final LMX is derived by a deterministic substitution rather than shown up front?
2. Window: 4 hours after approval, or shorter?
3. Should the approver have to be an **owner**, as for every other approval (my proposal), and may a member submit an edition?
4. Must the page show **every image**? The Broker has only hashes; showing thumbnails would need the bytes to pass through ZEOconnect, which I do not propose. The operator reviews the images in the newsroom's proof and in Loops' own editor before sending; this approval authorises draft writes only.
5. Should an ambiguous step halt the edition (proposal: yes) or only that step?

## 11. Not in this design

Sending or scheduling (operator-only, in Loops); contacts; a general "approve anything in bulk" facility (the page accepts only a manifest of the fixed Loops draft operations); editing an approved edition.
