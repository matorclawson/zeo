---
sow: zeoconnect-integrations
project: zeoconnect
rev: c
n: 3
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: b
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/inventory-20261017
last_host: Mac-mini.local
last_head_sow_repo: 1c921e028bc49c2994c0d09e7716e30e60d61f46
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
issue_first: true
restaufwand: 8
next_three_acts:
  - Read Architect guidance and ledger D2/council routing status in zmsg.
  - Refine synthetic Gmail contract cases within the reviewed owner boundaries.
  - After council design approval and the owner PR slot, implement and verify the approved slice.
ledger:
  - claim: pinned-google-transport-can-repeat-after-401
    state: FINDING
    commit: 1c921e028bc49c2994c0d09e7716e30e60d61f46
    check: Run the code checkout .venv/bin/python against transport401-v1/probe_transport401_v3.py; its three call-count assertions pass with sockets blocked.
  - claim: connector-completion-and-first-code-pr
    state: HELD
    commit: null
    check: Council design approval, Architect signature and maintainer PR sequencing remain required.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: committed status, review corrections and transport finding

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on implementation review and PR sequencing; parent SOW remains ACTIVE.

Execution: AGENT. This is the chain tail, following SOW-1's design and SOW-2's
owner dependency amendment. It records the operator's commit/PR/status instruction,
two review replies and a new offline diagnostic. It does not amend any provider
grant, production setting or approval policy.

## Commit and PR audit

Both the code and records checkouts were clean at entry. There was no forgotten
work to commit. Existing records commits `313930d3` and `d1fe91bf` each carry
`sow: ZEOCONNECT-INTEGRATIONS-SOW-1`. Git remote readback confirmed the records
fork branch at `d1fe91bfe57d6d91744fe815df20e545b048963f`, independently of the
clone's missing remote-tracking ref. Both existing SOW checksum entries passed.

Fresh fetches leave code upstream/main at
`31499d357047ae07a46fafdbe8c3ffd224ef4b2c`, org upstream/main at
`e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa`. No product source has changed.

Read-only `gh pr list --state open` on both fork and upstream repositories found:

| Repository | Open PRs | This seat's position |
| --- | --- | --- |
| rodriveracom/zeoconnect | [#150](https://github.com/rodriveracom/zeoconnect/pull/150), maintainer's connect-by-button slice | No integrations PR; preserve owner queue. Its body begins with a sow line. |
| matorclawson/zeoconnect | None | No fork PR. |
| rodriveracom/org-zeroemployeeorg | [#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872) consolidated records, [#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873) Pomar hook, [#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874) shared CLI design | None is this seat's PR. Our records require ledger D2 and council verdict, then ledger integration into its one records PR. Do not open another. |
| matorclawson/org-zeroemployeeorg | None | Records branch exists without a competing PR. |

These are checked PR states at this audit, not merge approvals. This seat's first
future code PR must have first body line exactly
`sow: ZEOCONNECT-INTEGRATIONS-SOW-1`, and every commit must carry that same line.
The records-only work follows the existing ledger super-PR route. The Architect
will receive the open PR links, this status and a request for next-step guidance.

## Corrections from the maintainer and UI reviews

Maintainer `ans_7bcefaaabf37c9ba` has no objection to the order, first Gmail slice
or ownership table, with these binding clarifications to the proposed design:

1. **Correction to SOW-1's ownership wording:** HubSpot and Kit sealed key paste
   are intentional current behavior. The maintainer has not committed to building
   OAuth. A provider-owned OAuth button needs a registered app/client secret,
   operator setup and council design. Treat it as a proposal pending those rulings,
   not work already accepted by the maintainer. The charter gap stays visible;
   paste is not silently graded as satisfying the button goal.
2. HubSpot's API version belongs to the maintainer. No version bump without
   council review and qualification against the pinned version.
3. Sending/scheduling is a new council design. It is not an extension of the
   reviewed owner-allowable list on #150, which permits reads/drafts and excludes
   sends through a database trigger. No send is admitted by this programme.
4. The agreed Gmail slice remains `gmail.py`, synthetic contract fixtures and
   focused tests; no auth, custody, schema or allowlist changes. Add the negative
   integration case: ungranted label -> zero provider calls **and** an API
   invocation-record row for the refusal. The invocation-record branch is not yet
   merged; use its API recording, never a per-connector audit trail.
5. Keep queue #150 -> subject guard -> create-organization -> members ->
   invocation-record -> this seat's Gmail PR, unless Architect resequences.

UI `ans_1c7a48c685cd8f25` agrees the split and retains WEB wording, label picker,
empty-label, wrong-account/domain, pending/delay/refusal/expiry and supported
reconnect states. Its UX design is peer-reported at
`projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/design-v1/UX-DESIGN-v1.md`
in org commit `25f1d4c8bb7c254251c18beb97dfbe9cbae0acf9`; no independent review
of that record is claimed here. Keep scope evidence unknown/missing/known distinct,
and label-name enumeration distinct from message-content access.

UI also reported an owner-versus-member approval-policy discrepancy for council.
Source does permit matching-account active members
(`app/broker/web_approvals.py:136`; `tests/test_effect_approval.py:581`). This
seat's supplied charter and code AGENTS say a person approves each write, not an
owner-only approver. The source of any stronger owner-only ruling is UNKNOWN
here. Request that governing reference from UI/council; infer no policy change
and do not modify approvals while clarification is pending.

## New finding: Google transport replays after 401

SOW-1 explicitly required checking the actual installed transport, not only fake
SDK execute methods. Read-only inspection found this path:

- `app/connectors/gmail.py:57,63` uses Core's discovery factory.
- Installed `zeo_core/integrations/google/ports.py:25` delegates to
  `googleapiclient.discovery.build`.
- Installed `googleapiclient/_auth.py:100,122` wraps credentials with the default
  `google_auth_httplib2.AuthorizedHttp`.
- Installed `google_auth_httplib2.py:230,240,247` refreshes and repeats the HTTP
  request after a configured refresh status, with its own refresh-attempt limit.

Offline probe uses that real Core discovery factory and Google SDK request path,
with synthetic HTTP only. Its counting credential interface has no material,
does not inject headers, and performs no real refresh. Socket connect/connect_ex
are refused. The request sets `execute(num_retries=0)`.

| Synthetic scenario | HTTP attempts | Refresh-interface calls | Result |
| --- | --- | --- | --- |
| Default transport: 401, then 200 | 2 | 1 | 200 |
| Default transport: repeated 401 | 3 | 2 | 401 |
| Diagnostic zero-refresh-attempt control | 1 | 0 | 401 |

All three assertions pass. Versions: Core 0.12.0, google-api-python-client 2.200.0,
google-auth 2.57.1, google-auth-httplib2 0.4.2. This proves the configured library
retry policy at the exercised boundary; it does not prove real refresh behavior,
Broker response handling, or any live/provider outcome. Default transport can
violate the no-retry-around-401 requirement despite request retries being zero.
This extends the earlier YouTube/Revolut finding to the Gmail transport dependency;
it is not a production fix or permission to call providers.

Evidence, committed first at `1c921e028bc49c2994c0d09e7716e30e60d61f46`:
`projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/transport401-v1/`.
`probe_transport401_v3.py` is the passing diagnostic; `result-v3.json` is its
recorded output. Earlier scripts and failure notes preserve two harness mistakes:
v1 patched a locally imported function at the wrong module; v2 lacked the SDK's
HTTP close method. Neither reached a simulated provider request. v3 fixes those
harness interfaces. No failed output is labelled passing evidence.

Reproduce from either checkout using the code checkout's `.venv/bin/python` and
the full path to the committed v3 script. No dependency installation is required.
The zero-refresh control mutates only the diagnostic client's instance; no
application behavior was changed. Review a supported non-retrying transport
injection with the maintainer/council before choosing any implementation.

## Status, next objective and guidance request

Current SOW is **ZEOCONNECT-INTEGRATIONS-SOW-1**, ACTIVE. Inventory accepted;
newsletter-first design and review amendments submitted through ZEO-LEDGER.
No D2 pass, council design verdict or Architect signature has yet reached this
inbox. Parent implementation obligations remain eight adapter rows, not complete.

**Next objective:** complete the Gmail label-read contract fixture matrix,
including actual HTTP 401 call counts and the API-recorded ungranted-label
refusal. First code PR remains behind the owner queue and review gates. While
those are pending, continue bounded offline diagnostic/fixture preparation only.

**Ask to Architect:** guide the first Gmail slice's sequencing and the pending
council design route, given the new transport finding and owner-confirmed scope;
confirm whether to retain the existing PR order or resequence. Send the concrete
SOW head and evidence for review. No operator setup, banking, dormant-connector
activation or deployment is requested.

All decisions/ruling requests this session are filed in this SOW chain: yes.
