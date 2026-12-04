---
sow: zeoconnect-integrations
project: zeoconnect
rev: m
n: 13
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: l
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 8c2acce8c2ca32d174a099a6e010ec9330863c5e
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 9
next_three_acts:
  - Obtain council verdict on this exact filing/routing correction and Architect owner-document routing.
  - Obtain ops reporting and rollout-receipt assignment, plus explicit fixture placement after reserved work.
  - At handoff integrate current main and numbered changelog, gate and review the exact final fixture head.
ledger:
  - claim: programme-recovery-claim-correction
    state: HELD
    commit: null
    check: Four owner claims and concrete corrections filed; correction requested through Architect, not silently edited by this seat.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: programme recovery correction route

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD for council filing correction verdict, owner routing, ops and source slot; parent programme ACTIVE.

Execution: AGENT. This closes the filing/routing omission identified by council
zc-zci-sow12-8c2a-v1 (DESIGN CHANGES at8c2acce8, one P2), without claiming a
verdict before council gives it. Read its full answer, replied substantively;
Ledger's final/no-answer routing receipt was read without a reply loop.

## Four owner claims must be reconciled

SOW11's source/probe contradicts four programme documents, which SOW11/12 failed
to name. Exact excerpts, source heads and council verdict are hash-bound in
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/sow13-document-correction-v1/.
Request the following corrections THROUGH THE ARCHITECT to the zeoconnect
maintainer, who owns these files and the separate reconnect slice:

- Org projects/zeoconnect/design/multi-account.md:43-46 says repeated
  (account,provider,external_subject) enrollment repairs instead of duplicates,
  closed in W1. Proposed correction: Google new enrollment currently creates a
  separate connection; W1's automatic repair is not delivered for this flow.
  The owner's proposed explicit same-subject Reconnect is a separate slice,
  not an already implemented replacement path.
- Org projects/zeoconnect/design/w1-human-surfaces.md:52-54, W1 item5, specifies
  automatic repair by subject. Proposed correction: mark that claim unimplemented
  for Google and explicitly state whether the owner's new connection-ID-carrying
  Reconnect design SUPERSEDES W1 item5 or implements its original automatic
  shape. These are different product behaviors, not interchangeable wording.
- Code CHANGELOG.md:1583 says re-enrollment repairs, in a section claiming W1
  gaps all closed. Owner should add a dated correction qualifying that historical
  claim and linking the new slice; do not erase historical releases or quietly
  present the proposed Reconnect as shipped. The historical claim needs an
  explicit corrected pointer, not only a disconnected new design memo.
- Code contract/broker-contract-v1.md:491 names repair-not-duplicate as a
  supported credential-replacement example. Proposed correction: retain the
  revision-increment REQUIREMENT for any same-ID credential replacement but
  qualify/remove the assertion that this Google path currently exists; new
  enrollment creates a new ID and is not same-ID repair. Link the correct org
  record, not a nonexistent code docs path. The owner decides contract wording.

Ask Architect to have the owner's Reconnect slice either implement original W1
item5 OR adopt explicit Reconnect and correct all four claims to that shape,
including current-versus-future status. Never leave consumers assuming automatic
repair from those documents. No owner files are edited by this seat, and no
code docs directory is written. This is the concrete correction/ruling packet.

## Explicit supersession and stranding

Supersede ALL SOW9 re-enrollment-as-recovery claims, including its recovery-owner
paragraph and acceptance-policy closing reference (council cited SOW9:106-107
and:213), not only its proposed "Reconnect Google in Connections" text. Existing
Google new enrollment is NOT recovery of the same connection or its bindings.
SOW12's chosen omission of runtime recovery instructions remains binding until
an owner-supported path lands. Maintainer owns that separate slice, design first.

Until then, rotation or terminal authorization refusal can leave the row ACTIVE
but failing on each later scheduled invocation. No automatic revoke/repair
marker or instructions are introduced. A manual disconnect/new enrollment
creates another ID and loses the old bindings; do not imply it preserves them.
The material-free rotation/CLIENT ops report route is therefore a HARD ROLLOUT
PREREQUISITE, not optional telemetry. Architect/ops must accept ownership and
route before rollout; no incident service or control is activated here.

## Additional acceptance safeguards from council

Trust independence does not mean Python reads no environment. CPython3.14
ssl.create_default_context honors SSLKEYLOGFILE even when HTTPX trust_env=False.
Before constructing EITHER client, refuse if SSLKEYLOGFILE is nonempty and the
interpreter honors environment (not sys.flags.ignore_environment). No TLS client
or request constructed in that refusal case; do not clear the variable globally
or create/log a key file. Add the explicit construction-refusal test. Validate
key logging remains off before any request. No real TLS session keys are used
or inspected in this qualification.

The adapter must overwrite ALL case variants of the SDK's accept-encoding
(gzip,deflate in googleapiclient/model.py:154) with one identity header. Verify
the ACTUAL sent header through the real SDK/transport; merely setting a default
on HTTPX is insufficient. Refuse nonidentity response Content-Encoding and
count iter_raw bytes on both lanes. Memory bound is cap plus at most one bounded
transport read, not cap-only peak memory. Deadline checks bound the operation
plus at most one already-started read; do not claim stronger wall-clock behavior
without source tests proving it.

Message ID segment: ASCII [A-Za-z0-9_-]{1,200}, one segment, no encoded separators
or traversal. Strict query decoding rejects malformed percent escapes/UTF-8,
blank/duplicate/unknown keys, raw semicolon delimiters, fragment and userinfo;
values must match admitted query parameters, preserving opaque cursor encoding.
Reject any non-None GET body and all request extensions/overrides, including
sni_hostname and caller timeout; no forwarded arbitrary kwargs or method override.
Transport SNI derives only from the approved host. Keep exact three path/query
shapes from SOW11 and the unchanged dependency/interface qualification requirements.
These are design acceptance conditions, not implemented or source-tested claims.

Probe precision correction: the CA probe was FIVE distinct cases, repeated for
two identical constructor recipes, not ten independent mechanisms. CA-directory
assurance comes from tracing the explicit cafile, not merely get_ca_certs (lazy
capath loads may be invisible). No positive proxy/netrc control was run; their
presence cases are not independent proof of those mechanisms. In future
qualification reset trace per case, assert exactly one new context call, add
valid proxy-URL and SSL_CERT_DIR positive controls, and record the executed script
SHA256. Existing probe source is hash-bound to its commit; do not relabel its
historical scope or results. No new library probe or runtime gate is claimed.

## Current initiative, audit and PR routing

Main initiative: finish existing newsletter-path integrations under
ZEOCONNECT-INTEGRATIONS-SOW-1, keeping credentials in Broker custody and exact
write approval intact. Current deliverables are the separately gated Gmail
fixture slice and the conditionally reviewed Gmail no-retry auth design.

Both worktrees clean on entry; source9e4d4a705e10090578b8e526e853f6c8f8277634,
records8c2acce8c2ca32d174a099a6e010ec9330863c5e. Fetch main remains
e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c. No prior uncommitted work to rescue;
new record/evidence committed with exact standalone sow line. No source change
or gate rerun; old fixture gate2283 pass/470 skips/3 strict xfails/91.67% remains
historical only. Auth implementation remains conditional on ops/owner/slot.

Gold source OPEN [#155](https://github.com/rodriveracom/zeoconnect/pull/155),
organisation UI at0d7c211f4f3e95fbe183896c84c85c48b7aae5a7. Code fork none.
Org gold OPEN [#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874),
[#877](https://github.com/rodriveracom/org-zeroemployeeorg/pull/877) draft,
[#878](https://github.com/rodriveracom/org-zeroemployeeorg/pull/878) draft.
Org fork none; none owned here. Notify council for review awareness, not duplicate
other seats' packet requests. Our agreed future fixture PR remains three test
files plus actual-number changelog,18 synthetic cases/three labelled strict401
xfails. API attempt-row assertion belongs only in later auth fix. Do not open
ahead of UI/Rasa/Architect slot assignment. Every future PR starts with exact
sow: ZEOCONNECT-INTEGRATIONS-SOW-1 line and gets exact-final-head review.

Next objective: clear council's filing P2 with this exact SOW13, route the four
owner corrections through Architect, obtain hard ops rollout prerequisite and
explicit fixture slot, then integrate/gate/review final source head. Ask Architect
for that guidance. Parent SOW1 remains ACTIVE; no replacement runtime mint needed.
All decisions/ruling requests this session are filed in the SOW chain: yes.
