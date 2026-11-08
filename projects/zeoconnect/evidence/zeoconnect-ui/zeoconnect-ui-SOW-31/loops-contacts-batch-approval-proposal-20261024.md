# Loops contacts batch approval — presentation proposal for the owner's design

sow: zeoconnect-ui-SOW-31 (coordination and investigation only)
New Loops batch implementation SOW coverage: REQUESTED, not issued or inferred from newsroom/profrod SOWs.

## Authority and usable outcome

Read Architect P1 msg-architect-architect-loops-contacts-full-20261024,20:12:33Z. Independently read ACTIVE decision /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-operator-2026-10-24-loops-contacts-integration-v1.md and verified SHA256 cc28df1c35cfceb7323805a638c6efea81d1e6ada5acda6e0e22c46977026de4. UI owns the batch approval page; zeoconnect owns connector and the single council design due21:00Z; profrod supplies sendable batches; newsroom owns A/B design/pruning policy. Import is first slice. Data path Kit -> profrod Supabase -> ZEOconnect -> Loops; no addresses in logs, mail or repositories. Lists are created in Loops web by the operator; withdrawn manual contact-upload route is not implemented here.

Outcome: a person can understand and approve exactly one reviewed import batch, bound to list ID, row count and batch SHA256; replays do not duplicate effects. Presentation does not enforce backend idempotency, invent recipient contents or approve an unverified batch.

## Existing pattern inspected

Read existing approval template, preview validator and route references at own preserved PR239 head f617fec31eaf930edbb410efef54c4fa5431fab0; this is a pinned baseline, not a claim to have reviewed the owner's newest source. Existing /approvals/{id} uses guarded read/decision methods, CSRF form, expiry/account identity and decided/unavailable states. Newsletter preview has a closed schema and digest validation; unrecognised snapshot currently falls back to generic stored request summary and still shows the decision form. That fallback must be addressed by the owner's batch contract, rather than assuming every stored summary is address-free or accepting a broken batch as generic text. Existing approval preview is not an authority to generalize email schemas to contacts.

## Proposed first import presentation

Use the existing guarded approval route and decision submission, with an explicit batch view from the backend's verified immutable snapshot. No new page for uploading contacts. Primary plain-language heading identifies import into Loops; show action, target list display name and immutable ID, exact batch count, full batch SHA256, requester/application, current organization/connection/account binding and existing expiry. Keep full digest readable and wrapping at390px. The page contains no contact rows, email addresses, raw JSON batch, download link, payload island or arbitrary external URL. These are proposed presentation/data-minimization constraints for owner review, not an assertion the current contract already guarantees them.

The supplied count and digest come from the exact backend approval binding, never recomputed by WEB from contact contents. Any list display name is escaped and only a label, never a substitute for immutable ID. Do not display inferred successful import, approved-as-executed state, inferred new/updated counts or an assurance that no messages are sent unless the owner explicitly supplies that guarantee. Approved means approval granted; execution outcome requires the owner's actual result.

Existing approve/refuse mechanics and owner/session/current-org semantics remain authoritative. The owner must specify safe failure behavior for missing/bad hash, list/count mismatch, unknown schema or action, stale connection, expired/decided/replayed batch and unreadable preview. Proposed requirement: no silent generic approval fallback for an unverified batch; backend and UI must agree how approval becomes unavailable. UI must not introduce its own alternative authorization mechanism.

Later updates and pruning use distinct explicit reviewed effect labels and contract fields: property/list-membership changes and unsubscribe/remove are not relabelled as import. Their policy, selected contacts, target properties, limits and irreversible effects belong to the backend/newsroom design. Engagement availability is for zeoconnect to establish from primary Loops documentation; UI makes no API/webhook capability assumption.

## Closed contract input requested from zeoconnect

- Exact operation identifiers, snapshot/view schema/version and bounded scalar fields, including count definition, full digest encoding/canonical batch bytes, target list identity/display and action.
- Owner's verification and approval binding, current-org/connection/requester context, expiry and safe refusal/decided/result facts; idempotency behavior and partial-failure semantics supplied by backend.
- Guarantee that the view, generic/decided summary, faults and test/receipt paths cannot contain batch rows or addresses. No UI fetch of batches or additional provider/SQL read.
- Nonoverlapping paths and integration head: likely approval presenter/helper, existing template, tightly bounded route-context addition and tests; final paths await owner contract/design. Existing PR239 and its eventual approval export must not be overwritten or conflated with this new slice.
- Independent Council approval of the owner's single design before implementation, and receiving maintainer for the actual UI patch. No second Council campaign from UI.

Sent maintainer request stable id zeoconnect-ui-loops-batch-approval-design-input-20261024 to fold this into the21:00Z single design. No competing API connector writer or new source implementation has started.

## Proposed validation and delivery

Use generated non-address fixture values only. Exercise exact target ID/count/full SHA rendering, long/hostile labels, invalid/missing/version/mismatch cases, cross-org/member/revoked/stale-session/CSRF boundaries through existing guarded behavior, expired/decided replay, no contact-row/raw-summary leakage, and regress existing email approval behavior. Test at390/1440, keyboard approve/refuse and honest failure/status wording. Negative controls should detect removal of binding/escaping/fail-closed checks in the layer that owns each invariant; UI tests must not claim backend idempotency or provider execution proof. Use exact committed clean-head full make verify before any source push/new ready PR, HEAD/DIRTY/EXIT/logSHA receipt and normal independent owner/Council review. No heavy PR-triggered gate, deploy, production invocation, credential/batch access, dependency, role/control/allowlist change or approval bypass.

UI source implementation needs an actual narrow SOW mint/amendment through the issuer/runtime, because current31 excludes new API/state/contract work and newsroom56/profrod265 are not this seat's implementation coverage. Existing coordination/investigation and this proposal proceed under31. Once covered and the owner's reviewed contract/path allocation is supplied, use an isolated branch from canonical main and preserve current PR239 checkpoints. A build estimate becomes credible after those inputs, not before.

Prior work remains: S1b synthetic-only packet delivered, live acceptance DEFERRED by Architect19:38 with seat identities a confirmed gap; maintainer frames it next checkpoint. PR239 first-threef617 qualified, Council direct-owner timestamp condition and absent fourth-kind/history dependency preserved. No earlier task is marked complete by this new assignment.
