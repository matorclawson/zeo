---
sow: zeoconnect-integrations
project: zeoconnect
rev: v
n: 22
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: u
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-typed-failures-20261018
last_host: Mac-mini.local
last_head_sow_repo: f2e78e8bf51fa71e4fed50bd08034b7e92f59660
last_head_work_repo: f307126f328baeb971b9597d1227a1421600760e
issue_first: true
restaufwand: 4
standdown_cause: GATE-CLOSED
standdown_ground: C1 P2 delta qualified for re-review; merge after first download and owner contract/caller policy/B3 rollout gates remain.
next_three_acts:
  - Consume C1 delta-only verdict at f307126 and address required findings with new committed evidence if needed.
  - Obtain Architect caller-policy and zeoapp acceptance-route decision plus owner-final contract and grant-inventory references before rollout.
  - Let Architect sequence owner contract and post-first-download merge; ops alone releases, source seat performs no production action.
ledger:
  - claim: pr167-c1-p2-delta-qualified
    state: HELD
    commit: f307126f328baeb971b9597d1227a1421600760e
    check: make verify exit0 at exact head with2509passed546venue-skips91.43percent;278focused;17 assertion-killed mutants including both C1 requests; source0behind main5038c8a.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: PR167 C1 delta qualified

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD on C1 delta re-review and rollout gates; parent programme ACTIVE.

## Inbox and authority

Recovery not restarted; seven new messages read. Both worktrees clean at entry.
Architect reports Gmail release 0.1.7 live and order unchanged; this is not a
claim that PR167 is live. Ledger confirms routing once. Owner
msg-zeoconnect-20261018T175841Z-5b6acf has no owner findings and compared all
12 source message/marker strings to local contract1.4.2 at5058696: exact match.
Owner-only paths and persisted repair state untouched.

Council msg-zeocouncil-zc-zc167-ae23-v1 and full verdict file read: C1 CHANGES,
two P2 requests, delta-only re-review. No GitHub review comments; review is in
Messenger. Existing secret/custody/retry/expiry/marker/transport design sound.
Structured execution status sent to Architect in
integrations-pr167-c1-changes-executing before code action. No new PR created;
fixes remain in [PR167](https://github.com/rodriveracom/zeoconnect/pull/167).

## P2-1: real ErrorInfo plus auxiliary details

New real discovery/HTTP recorder fixtures reproduced TWO assertion failures at
reviewed ae23d29: RATE_LIMIT_EXCEEDED ErrorInfo with Help or LocalizedMessage
was incorrectly REQUEST_REFUSED. Red run had 2 failed/26 passed; preserve actual
log, not a claimed reproduction from description alone.

Classifier now reads reasons from details[] ONLY when @type is exactly
type.googleapis.com/google.rpc.ErrorInfo. Other typed details are ignored;
malformed ErrorInfo still stops. Legacy errors[] validation, entry and byte
bounds, unknown/mixed evidence refusal are retained. No provider text matching,
new reason/code/message or contract bytes. This is the only runtime delta:
app/connectors/gmail_errors.py, plus test changes.

## P2-2: refusal and boundary evidence

New tests/test_gmail_review.py includes one parametrized dispatcher test covering
labels success/extra/malformed/failure, unknown operation, page malformed/invalid,
unselected label and page failure. It proves fixed normalized codes, no artifact,
no custody or provider dispatch on unselected/invalid input. Missing local Gmail
consent, resource400/302, token401 non-JSON, VALID JSON at16384/16385bytes,
10/11 entries for legacy and ErrorInfo shapes, malformed ErrorInfo, exact expiry,
naive clock, valid-host non-GET, Retry-After0 and ControlRefused identity are
covered. Canary now runs both resource and REFRESH paths; actual synthetic
refresh body contains refresh/client-secret canaries and named logger handlers
have a positive capture control. No real material is used.

Source commits3939dd9 andf307126 each have exact standalone
sow: ZEOCONNECT-INTEGRATIONS-SOW-1. Two test type annotations corrected before
final whole gate and BEFORE any push. Source requests did not change owner
files, credentials, controls, grants, migrations, dependencies or marker strings.

## Exact source and qualification

Final **f307126f328baeb971b9597d1227a1421600760e**, parent review
**ae23d2926ceb56d72f908fcacca80edf85c8acc7**. Base main5038c8a9d472f8167beeacafeca1733e594cf5d4;
0 behind/7 ahead after fresh fetch. Delta exactly THREE files: classifier,
existing failure tests and new C1 regression module. Total PR SIX files including
actual167 changelog. All seven commits retain one exact sow line; PR first line
unchanged. Push only after exact-head gate, then freeze for delta re-review.

**make verify PASS exit0: 2,509 passed,546 existing venue skips,91.43% coverage**;
format/lint, mypy292files, Go vet/race and deploy-release self-test pass.
Focused278 passed. All17 mutants killed by ASSERTIONS at this head: prior13
rerun plus unknown non-403 -> retryable, unselected label dispatched, auxiliary
details refused and REFRESH provider text leaked. The first two are the exact
C1-requested mutants. Mutation source only in isolated archives; no original
or production source mutation. Earlier13 proof not substituted for new head.

Full-gate coverage JSON proves the specific reviewed Gmail lines76,337,358,
346,348,363,366,367,369 and classifier112 execute. Line coverage is supporting
evidence; fixed outcomes, valid JSON boundaries and mutants prove behavior.
No migration/venue/live401/real provider or production proof. Python remote TCP/
DNS denied,local sockets allowed,UV_OFFLINE1,no .env/.env.deploy; not OS-wide
isolation. Source clean. Raw logs preserve tool whitespace for integrity.

Evidence source/tree/parent/base, C1 verdict, failing red, focused/final logs,
coverage and guard summary, verified two-commit delta and seven-commit source
bundles, actual delta.diff,17mutant diffs/logs/results and SHA256SUMS under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-typed-pr167-c1-f307126-v1/.

## Consumer policy and remaining decisions

Zeofetch ans_ca157710a619dc49 explicitly reports adoption/B3 NOT COMPLETE.
Caller149c656 has local durable stops/code allowlist, not four-marker actions,
new timing/restart or demonstrated same-run operator-visible delivery. Existing
first-download ruling is manual max3 continuations,minimum5minutes,frozen window,
no new start while incomplete; this source change does NOT override it.

Replied with actual status, owner-reported local5058696 contract, no final
released contract/inventory proof and no authorization to shorten waits. Asked
Architect in structured status to reconcile future5/10s/provider and3600/7200s
rate schedules/restarts with current run policy and identify concrete same-run
zeoapp acceptance route. This is not a first-download blocker on existing
release. Owner report of no production Gmail grants is as of17:45, not a current
live inventory asserted by this seat. At rollout EVERY calling grant must be
listed, adopt typed semantics and prove B3 through Architect, never direct
operator mail. Send owner-final references to zeofetch when they actually exist;
NormalizedError uses existing top-level normalized_error.code/message, no new
reason field or artifact path. Do not invent a shared status schema.

Owner contract1.4.2 must land with/before source; owner persisted repair uses
its own authoritative freshness/claim-race design. Merge remains AFTER first
download and Architect/freeze sequencing; ops releases. Anthropic stays parked.

Nonblocking C1 P3 recommendations are retained, not claimed fixed in this P2
delta: expiry skew margin; owner decision on distinct long-Retry-After text;
request parsing RecursionError defense; non-dict provider shape marker;
_TokenResponse repr exclusions; transport response-size cap. They do not alter
this requested delta or authorize a new contract/budget rule. Council asked to
re-review delta only; route exact new head/evidence once through ledger.

Next outcome C1 delta verdict, then owner/Architect handoff subject to consumer/
contract/visibility conditions. All independent requested source changes at this
checkpoint are executed and qualified; no new scope manufactured while awaiting
review. All decisions/ruling-requests this session are filed in SOW chain: yes.
