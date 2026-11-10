---
sow: zeoconnect-integrations
project: zeoconnect
rev: o
n: 15
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: n
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 1bd1c4e1acb7aeb1a5c72e29a6baa5acdadb393b
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 10
abweichung: SCOPE-CHANGED
next_three_acts:
  - Obtain owner/council review of the grant-enforced bodies-only operation and safe provider-selective-read proposal.
  - Obtain Architect's combined bodies/skip owner and priority ruling plus live app/client/no401 readiness assignments.
  - Implement the reviewed bodies/skip source slice on a branch from current main, synthetic tests only, full gate before fork push and no PR ahead of slot.
ledger:
  - claim: bodies-reader-confirmation-and-contract-amendment
    state: HELD
    commit: null
    check: Reader/scope ruling incorporated and live confirmation explicitly withheld; provider body isolation and grant/output design require review before code.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: bodies-only reader ruling and proposal

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD for owner/council callable design and Architect slice/readiness ruling; parent programme ACTIVE.

Execution: AGENT. This completes the pre09:00 source-handoff amendments requested
by council zc-zci-sow14-1bd1-v1 (AMEND) and Architect's body-only reader decision.
The new implementation scope is larger than the earlier fixture-only slice;
effort rises9->10. No runtime body/skip/auth code is falsely claimed built.

## Inbox, audit and explicit confirmation

Read all eight new messages, replied to Architect's source decision and maintainer
collision notice. Zeofetch acceptance and explicit final/no-answer receipts were
read without ping-pong. Architect reset asks ONE reply listing only still-open
decisions, with old answered asks omitted; that bounded reply is prepared from
this current state. Both worktrees clean at entry: source9e4d4a7, records1bd1c4e1.
Fetched main5a5e661c9165f8a6da26afb0094460734e1c760e. Gold source now#158
move-request at a3bae873bd6b0444e68bdaf7317bb81eca2949c2; #155 merged.

**Zeoconnect-integrations confirms: NOT confirmed for live Gmail collection.**
SOW14's contract handoff DONE was never live-read permission. A dated confirms
addendum is appended to SOW14 exactly as Architect030015 requested, and its
manifest digest is updated. This is an explicit, documented exception to filing
SOWs as new files only, restricted to the requested APPEND. Original SOW14 bytes
and council verdict at1bd1c4e1 remain historical; no old evidence is rewritten or
old review carried to changed bytes. Full amendment lives in this fresh SOW15.

## Caller and scope now DECIDED, live binding still unknown

DECISION-gmail-source-reader-and-oversize-v1 assigns zeofetch's OWN ZEOconnect
app in zeroemployeeorg; newsroom app remains ONLY HubSpot-draft in rasahq.
Maintainer registers app and makes the owner grant button ready; the operator
owner grants only the selected Newsletters connection and approved read operations.
Actual account ID, connection ID, selected label ID, public email/revision,
active status, grant expiry and deployment are unverified here. No environment
allowlist widening or inherited newsroom/device authority is assumed.

Body scope is text/plain and text/html only. Attachment parts are name/type/size
metadata and NEVER downloaded. Existing full-RFC822 raw_base64 cannot be used.
Zeofetch retains uncleaned body-source bytes/provenance; dt-library owns cleaning,
dedup/counts and skip exceptions; zeocore owns shared raw-ref contracts. Basic
sender/publisher provenance is with zeofetch per operator split, but exact minimal
header representation needs owner/Core agreement. No full To/Cc/Bcc header dump.
Retention/access policy and explicit cutoff/read budget still need approved
binding/Runtime values; do not invent a new privacy/retention policy.

Canonical v3 JSON and checklist-row-v3 replace v2 as the LIVE acquisition plan;
v2 stays descriptive of historical source only. Literal wire fields include
operation_id (required and matches URL), connection_id, arguments, idempotency_key
and exact expect identity/revision, plus expected-binding capability. Provider
filter is google_workspace, Core summary service is google.gmail. Newsroom
SourceBinding.connection_subject_ref holds LISTING EMAIL, not numeric subject.
Source reference corrected to main application.py:798 at e172fcf (seat branch637
was not the main line). Three strict401 xfails exist ONLY on our unmerged fixture
branch9e4d4a7; main's defect exists but main has none of those tests. No current
403/429-safe retry behavior, qualified fenced client or no401 path is claimed.

## Oversize amendment and collision ownership

Current per-message or aggregate maximum_bytes excess raises and fails the
whole page; a single over7MB message stalls even page_size1. A separate newly
authorized page_size1 occurrence may isolate a suspect, not make its oversized
body pass and never justifies retrying generic failure/401. This is explicit in
the new JSON blockers. Architect decides attachment scope (now bodies-only);
zeoconnect owns skip contract/operation admission. Required marker is visible
id,size,reason=oversized,time with cursor passing, run counts and dt-library
exception link. It must be persisted in the real page/run/receipt representation,
not merely logs. Distinguish provider-declared and measured size; don't invent
exact decoded size after an aborted bounded response.

Maintainer030317 notes body and skip both change gmail.py page(), proposes this
seat ship both, and holds its own edits pending ruling. Agree one combined
owner-reviewed PR prevents collision. Architect must explicitly assign combined
ownership and queue priority. No code before callable design review per
CONTRIBUTING.md §2; no migration/store/cap/allowlist change assumed.

## Concrete proposal sent before code

Message msg-zeoconnect-integrations-integrations-bodies-skip-proposal-v1-20261018
asks owner AGREE/AMEND. Recommend a separately grantable bodies-only page operation
(e.g. google.gmail.messages.read_bodies_page, PROPOSED not admitted) plus existing
label discovery, rather than a caller-selectable bodies flag on full-RAW read_page:
an app with that old operation could otherwise request forbidden attachment RAW.
Exact operation/registry/grant and output changes need owner/council/Architect
approval, not an automatic new allowlist entry. Old raw interface remains a
historical supported shape, not something zeofetch is permitted to use now.

Proposed versioned output has immutable original body-part bytes/mime metadata,
attachment metadata only, explicit skipped items and opaque next_cursor/complete/
best_effort. It is NOT original RFC822 and cannot keep raw_base64/.eml semantics.
Core/zeofetch/library must agree representation before implementation. Start
with one message per page to keep aggregate-page exhaustion separate from a
per-message oversize skip; no silently skipping a valid message because earlier
items exhausted a page budget. Exact cursor/run marker semantics need owner
review; no new database table proposed by omission.

Provider problem verified from OFFICIAL docs (see evidence finding for links):
MessagePartBody.data carries content when no attachmentId exists; FULL returns
parts including attachment parts. A blanket FULL then drop attachment data would
already transfer inline attachment bytes. Partial fields applies to ALL elements
in an array; no documented MIME predicate or array-index selector. Therefore
arbitrary mixed sibling layouts are not proven selectively fetchable by a simple
fields mask. This is an inference from docs, not live API experimentation.

Conservative proposed strategy: metadata-first request excluding ALL data, then
body data only for structural branches whose metadata proves that entire selected
branch body-only. Unsupported/ambiguous mixed layouts REFUSE rather than fetch
attachment bytes; no attachments.get by default. Text-body attachmentId retrieval
and handling unsupported layouts require explicit owner/Architect decision; do
not invent a silent skip reason beyond the approved oversized case. Alternative
provider strategy requires equivalent proof of zero attachment payload transfer.
No IMAP/new scope/proxy or broad full-MIME fallback. Immutable body metadata and
bytes remain uncleaned; library performs text normalization. No live request.

## Evidence, remaining asks and next objective

Hash-bound evidence directory:
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/bodies-only-ruling-amendment-v1/.
Contains Architect decision/reset, council AMEND, owner collision notice, official
provider references/finding, amended machine JSON/checklist. Previous v1/v2 source
identity correction retained honestly; no credentials or provider content.

Architect reset reply will list ONLY open decisions: combined bodies/skip owner
and source priority; provider selective-body operation/representation ruling and
unsupported-layout behavior; ops/Core qualified app/binding/fenced/no401 path;
explicit cutoff/budget/retention and Core raw-ref ownership; confirm/route five
owner recovery-document pointers plus kernel-freeze and hard ops-report route.
Reader app/org and attachment scope are answered, not re-asked. Status/main
initiative/next objective live in this record, not14 old duplicate status mails.

Main initiative: P0 issue2 bodies-only acquisition prerequisite under newsletter
SOW1. Next objective: get reviewed safe provider/grant/output shape then build
the assigned combined source slice with synthetic tests and full gate, while
ops/Runtime/owner alone qualify live authority. Source PR#158 occupies slot;
org gold#874/#877draft/#878draft open, both forks none, none owned here. Council
gets inventory for review awareness, not duplicate other seats' review packets.
No PR until Architect assigns slot; old fixture-only scope is a separate future
PR, API attempt-row assertions only in later auth fix. No new source gate claim.
All decisions/ruling requests this session are filed in the SOW chain: yes.
