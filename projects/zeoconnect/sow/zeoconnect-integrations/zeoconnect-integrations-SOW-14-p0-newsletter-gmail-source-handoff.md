---
sow: zeoconnect-integrations
project: zeoconnect
rev: n
n: 14
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: m
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: e8d4647a7e5b110acd189a91013d32a7b5fd4310
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 9
standdown_cause: GATE-CLOSED
standdown_ground: P0 source-contract handoff complete; live binding, fenced client and no401 path require owner ops Runtime qualification; source slot remains UI155.
next_three_acts:
  - Obtain lead confirmation of the single newsletter checklist rows and zeofetch RAW boundary.
  - Obtain Architect ops Runtime rulings on actual live binding, qualified client and no401 safe path without bypassing custody.
  - At assigned fixture slot integrate latest main and numbered changelog, gate and review exact final source head.
ledger:
  - claim: p0-newsletter-source-contract-handoff
    state: HELD
    commit: null
    check: Canonical source contract and exact readiness blockers delivered to zeofetch and lead; live collection is not qualified by this seat.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: P0 newsletter Gmail source handoff

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD for live-owner qualification and source slot; parent programme ACTIVE.

Execution: AGENT. Architect P0 msg-architect-20261017T234923Z-a6f72b assigns this
seat to Gmail step1 in the ONE end-to-end newsletter checklist led by
zeonewsroom under ZEONEWSROOM-SOW-56, due09:00BST. Prioritize that deliverable
over routine design administration. This packet contributes the Gmail row and
source-supported interface; it does not claim ownership of the entire checklist.

## Inbox and worktree audit

Read all eight new messages, answered the Architect P0, maintainer checklist
rows, council ADEQUATE verdict and all three zeofetch contract/boundary requests.
Ledger's final/no-answer routing receipt was read without a reply loop; council's
earlier provisional review instruction was fulfilled by the now completed SOW13
verdict, not resubmitted. Both worktrees were clean at entry. Source remains
9e4d4a705e10090578b8e526e853f6c8f8277634, fetched maine172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c;
records entrye8d4647a7e5b110acd189a91013d32a7b5fd4310. No old uncommitted work
to rescue; this new handoff/evidence is committed with exact standalone sow line.

Main initiative NOW: unblock Rasa newsletter issue2 Gmail acquisition with an
honest supported RAW contract and owner/ops/Runtime readiness checklist, within
the newsletter-first existing-integration charter. No new provider, token access,
production database/host/account action or weakened authority.

## Completed canonical handoff and important correction

Sent full source contract to zeofetch AND lead zeonewsroom:
msg-zeoconnect-integrations-integrations-p0-gmail-contract-correction-v2-20261018
is CANONICAL. It corrects the first packet's identity statement. I initially
conflated the internal kernel verified_external_identity (external_subject) with
the public API expect identity. Actual application._connection_summary at:637
and repository.binding_of at:361 use external_display; Gmail OAuth profile sets
that to the granted EMAIL (oauth.py:461-465). Wire expect must use the exact
LISTING external_identity/email, not the numeric Google subject. Correction sent
promptly to both recipients and all replies explicitly point to v2. Both versions
are retained for honest audit; v1 is historical, never current instructions.

Contract and checklist artifacts, canonical v2, historical v1, Architect/zeofetch
asks and full council verdict are hash-bound under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/p0-newsletter-gmail-handoff-v1/.
No live connection ID, token, private session, provider response or credential
was read, guessed or included. Public placeholder contract has dynamic fields
explicitly null/unknown, not fabricated readiness values.

## Source-supported RAW interface and ownership

At maine172fcf, app/connectors/gmail.py exposes only
 google.gmail.labels.list({}) and google.gmail.messages.read_page. No public
standalone export, IDs-only list or arbitrary message-get. Page arguments:
selected label_id, timezone-aware starts_at/ends_at (inclusive/exclusive), opaque
cursor, page_size1..50 default10, maximum_bytes1..7,000,000 default4,000,000
aggregate decoded MIME. Approved start2026-10-04T00:00:00Z from zeofetch's
Architect ruling; explicit cutoff must be frozen by owner/Runtime, not this seat.

Each page internally lists and gets RAW; retained rows carry id,thread_id,
internal_date_ms and STANDARD raw_base64, not provider base64url. Artifact JSON
schema_version1 has label_id,messages,next_cursor,complete,consistency=best_effort.
Require confirmed artifact, download through approved client/grant, decode RAW
once, preserve exact MIME bytes/hash/id/UTC internalDate/cursor/receipt/binding.
An empty retained page may still have cursor; finish only at null. Failure makes
no partial artifact or cursor advance. Best effort is not atomic mailbox snapshot;
manifest/cutoff does not freeze all Gmail IDs before the combined list/get call.

Member API contract §§5/6/6a: paired-device authorized holder lists with
expected-binding capability, checks exactly one active expected email/selected
resource/operation, carries exact public identity and decimal connection revision
in expect, invokes with admitted occurrence/page key and downloads tenant-bound
artifact. Same exact key/request replays stored outcome without provider calls;
never change request under used key. Binding mismatch/control stop/401 stops.
Label discovery is itself an authorized read; no secret session passed to
zeofetch or command-line token copy. No new raw HTTP/provider bypass.

Zeofetch retains immutable RAW, hashes, IDs/time/provenance/failure manifest;
dt-library owns MIME cleaning/derived Markdown/dedupe/counts. Old newsroom
wt-issue2 adapter GmailCollector.fetch_page also extracts text, so do NOT import
its entire behavior into RAW-only zeofetch. Reuse the current owned SourceBinding
and authorized preparation/receipt boundary instead. Inspected newsroom HEAD
07cf12fbfa6b83c4cc2a7b1bd7ada4642b06457e, read-only. Whole-message RFC822 RAW
may contain embedded attachments; no separate attachment endpoint is invoked.
Owner must reconcile retained RAW with its no-attachment-download authority;
never claim full MIME RAW excludes attachments. raw-ref/v1 remains owner agreement.

## Exact blockers for lead's step1 and collection row

State: source code BUILT; supported contract handoff DONE; LIVE readiness
BLOCKED/UNKNOWN here, not falsely declared working or broken. Missing sanitized
actual active connection ID/public identity/revision/Newsletters selected label,
deployed release/allowlists/device grant/readiness receipt. Owner/ops supply
those through the approved readback path; this seat does not inspect production.

Locally pinned zeocore0.12.0 hosted transport _ConnectionWire lacks revision,
sets no expected-binding header and its ordinary summary doesn't carry revision.
Newsroom broker_contract.py explicitly waits for Core's fenced binding release.
No assertion that a newer built release elsewhere is installed/qualified. Ask
Runtime/Core owners for actual permitted client release and authority receipt;
local safe work prepares/validates requests WITHOUT sending, never bypasses
missing fences by fabricating a session or custom client.

Current Gmail gateway also has known google-auth401 repeat/refresh defect,
three strict fixture conformance xfails. Generic unavailable/retry-cursor text
hides error classes; it is not authority for retry-around. No promised current
403/429 normalization or quota counters/rate budget. Each page sends one list
plus at most page_size gets (not a provider daily quota guarantee). Ops/Architect
must qualify/rule a safe no401 collection path; no operator approval inferred
from urgency that waives current stop policy. Transient/control/authority
failures are reported; no live acquisition performed here.

Operator act only IF owner/ops establish enrollment or pairing needed: use WEB
Google connect, choose Newsletters, approve paired device; no operator shell,
secret in mail or guessed binding. Maintainer reports reconnect fork1176d1d
BUILT/stacked, not merged/deployed. No reconnect is required merely because code
exists; actual existing connection health is unverified here. Owner/ops and
newsroom/Runtime retain live qualification and source authority responsibilities.

## Council verdict and owner correction follow-through

Council zc-zci-sow13-e8d4-v1 ADEQUATE at exacte8d4647a closes filing P2;
no P0-P2, no runtime/source approval. Add FIFTH consumer-facing pointer to the
owner correction packet THROUGH ARCHITECT: contract/broker-contract-v1.md:730
still recommends W1 repair path as remedy for connection_binding_changed. Ask
owner to correct that remedy along with the previous four documents or implement
the reviewed path before advertising recovery. Per council, same-ID replacement
also requires resolving the kernel-freeze prerequisite from owner SOW10; owner
must demonstrate this, not assume updating credential/revision is sufficient.
This seat has not independently qualified the owner's new reconnect fork.

Ask Architect to CONFIRM RECEIPT of the owner routing packet
msg-zeoconnect-integrations-integrations-sow13-owner-route-e8d4647 (previous
record didn't bind delivery evidence), now supplemented with line730/kernel
freeze. No owner files edited. Future memory bound is cap plus a transport
read <=64KiB, not cap-only; counterexamples and probe precision from SOW13
remain required tests, not implemented claims.

## PR inventory, next objective and guidance

Gold source [#155](https://github.com/rodriveracom/zeoconnect/pull/155) OPEN,
ready/non-draft at0d7c211f4f3e95fbe183896c84c85c48b7aae5a7 (gh isDraft=false
at this audit; earlier draft status is historical). Fork none. Org gold
[#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874),
[#877](https://github.com/rodriveracom/org-zeroemployeeorg/pull/877) draft,
[#878](https://github.com/rodriveracom/org-zeroemployeeorg/pull/878) draft open;
org fork none, no seat-owned PR. Notify council for review awareness, not
repeat other seats' reviews. Our future fixture scope remains three tests plus
actual-number changelog,18 cases/three labelled strict401 xfails, API attempt-row
assertion only in later auth fix. No PR ahead of Architect's slot. Exact final
head gate/review and standalone sow lines in every commit/PR remain mandatory.

Next objective: have lead acknowledge canonical P0 row/contract, obtain actual
ops/Runtime binding/client/no401-path qualification and Architect priorities;
continue fixture/fix only within assigned scope/slot. Ask Architect for concrete
owner routing, ops reporting and collection/release ruling. SOW1 ACTIVE under
P0 newsletter lead; no replacement runtime mint needed. Old source gate remains
historical2283 pass/470 skips/3 strict xfails/91.67%; no rerun/new runtime pass.
All decisions/ruling requests this session are filed in the SOW chain: yes.

## Architect-requested confirmation addendum, 2026-10-18

**Zeoconnect-integrations confirms: NOT confirmed for live Gmail collection.**
Contract handoff DONE is not the Architect's required live-read approval. The
current whole-message RFC822 operation does not satisfy the newly ruled bodies-only
scope and has no visible oversized-skip behavior. Zeofetch must use its OWN app
read grant in zeroemployeeorg after owner registration/grant and qualified
binding/client/no401 readiness. The newsroom app stays draft-only in rasahq.

This dated APPEND follows the Architect's explicit msg-architect-20261018T030015Z-8b9147
instruction to add the confirms line to SOW14. It does not rewrite historical
v1/v2 evidence or transfer the old council verdict to these new bytes. SOW15
records the complete amended contract, JSON and remaining blockers.
