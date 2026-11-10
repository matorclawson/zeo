---
sow: zeoconnect-integrations
project: zeoconnect
rev: d
n: 4
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: c
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-20261017
last_host: Mac-mini.local
last_head_sow_repo: 7c854ac55c46bc378f172905c9b13c5b394be6c0
last_head_work_repo: 3fa60908a3bb40bfa5a2e014524e58832b063fb6
issue_first: true
restaufwand: 8
standdown_cause: GATE-CLOSED
standdown_ground: Architect permits fork build but forbids a PR until the repository slot frees; PR 150 remains open.
next_three_acts:
  - Read owner/council review of code head 3fa60908 and Architect sequencing instructions.
  - Propose the supported no-refresh credential shape to the maintainer before any auth fix code.
  - After the slot frees, refresh upstream and add the real PR-number changelog fragment before submission.
ledger:
  - claim: gmail-fixture-slice-gated-on-fork
    state: FINDING
    commit: 7c854ac55c46bc378f172905c9b13c5b394be6c0
    gate: make verify
    check: Evidence verify.log binds zeoconnect head 3fa60908 and records exit=0, 2222 passed, 388 skipped, 3 strict xfails, 91.80 percent coverage; three boundary mutants killed.
  - claim: gmail-no-401-retry-conformance
    state: HELD
    commit: null
    check: Three strict conformance xfails remain; running their node with --runxfail gives 3 failures, exit=1.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: Gmail fixture slice finished on the fork

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for owner/council review and repository PR slot; fixture implementation slice FINISHED, parent SOW ACTIVE.

Execution: AGENT. This is a finished test artifact, not a completed Gmail
connector, a policy fix, merged code or a production qualification. All eight
adapter completion obligations remain outstanding in the parent programme.

## Authority and completed result

The Architect explicitly directed this seat in the current session to proceed
with Gmail label-read fixture qualification, retain the 401 finding as a
conformance test, build on the fork, and open no PR until the repository slot
frees. Sequencing remains newsletter first, then Google. This authorizes the
fixture-only slice agreed by the maintainer in `ans_7bcefaaabf37c9ba`, not a
credential, custody or provider-flow change.

Source commit **`zeoconnect@3fa60908a3bb40bfa5a2e014524e58832b063fb6`** is pushed
to `matorclawson/zeoconnect`, branch
`zeoconnect-integrations/gmail-label-fixtures-20261017`, based on fetched
upstream/main `31499d357047ae07a46fafdbe8c3ffd224ef4b2c`.

Three added files:

- `tests/fixtures/gmail/label-read-v1.json`: 18 independent synthetic wire cases,
  official Gmail v1 reference URLs, inspection date and provenance. No real
  mailbox capture, provider credential or customer content.
- `tests/gmail_contract_support.py`: HTTP reply recorder under the real pinned
  Core factory and Google SDK, with a material-free counting credential interface.
- `tests/test_gmail_contract.py`: 59 focused cases: **56 pass and 3 strict xfails**.

The actual packaged discovery client parses and executes the HTTP requests.
Both SDK HTTP construction sites are patched to the recording fake; execute()
is not mocked. Tests refuse TCP connect/connect_ex and DNS resolution. The
credential interface injects no headers and counts renewal attempts only.

Coverage includes label metadata versus content; empty pages; opaque cursors;
millisecond inclusive-start/exclusive-end windows with offset timezones; raw
base64url parsing; label/identity changes between list and get; malformed
responses; total decoded bytes at and past the cap; stable errors for
400/403/404/429/500/503 and timeout/invalid JSON; tenant-bound artifacts;
no artifact on failed page; exact read replay; changed request under a used key;
and zero provider calls for unselected-label, foreign-organisation and revoked
connection refusals.

## 401 stays explicitly nonconforming

Three strict xfails cover labels.list, messages.list and messages.get through
the installed real transport. Only `Gmail401ConformanceError` qualifies for the
expected failure; mismatched synthetic destinations, missing calls and other
harness assertions remain ordinary failures. Optional repeated canned refusals
allow the future one-call implementation to reach XPASS, which is a gate failure
under `strict=True` until that marker is removed.

The unchanged default transport refreshes/repeats on 401. The test requires one
HTTP attempt at the failing boundary and zero refreshes. Running the 401 node
with `--runxfail` produces **3 failed, exit=1**. Gate green with the markers is
not a claim of no-retry conformance. No auth fix has been implemented.

Maintainer `ans_9333676707cc8608` accepts the policy conflict and requires a
proposed shape before code affecting credential construction. Its suggested
boundary is a call credential incapable of refreshing, with any renewal in
the Broker custody path beforehand, under its own bounded policy. That needs
owner/council review; no test-only configuration is promoted into product code.

Related source call sites are listed in `slice-report.txt`: Gmail `_client`
and its registry/intake composition; Docs read and Drive download sharing
`google_workspace._credentials`; YouTube's separate credentials helper, its
Core service wrapper, and relay refresh. Only Gmail is reproduced here. Other
adapters are neither activated nor changed; their exposure remains to qualify.

## Verification and preserved evidence

Named packet:
`projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-fixture-slice-v1/`.
Evidence recording commit: `7c854ac55c46bc378f172905c9b13c5b394be6c0`.

`verify.log` begins with the full tested source head and ends with `exit=0`.
Full `make verify` passed: format, lint, mypy (269 files), tests **2222 passed,
388 skipped, 3 xfailed**, **91.80%** coverage; Go vet/race tests and the deploy
instrument self-test passed. The skips are the existing venue-dependent tests;
this is not a PostgreSQL venue receipt. No migration was added.

For the full gate an external Python sitecustomize guard restricted TCP/DNS to
loopback, leaving Unix sockets for local tests. Its exact bytes are archived as
`gate-network-guard.py`. All heavy caches and temporary paths were on ZeoWork;
neither `.env` nor `.env.deploy` existed in the code checkout. Existing banking
tests use offline fakes; no real provider or production request was made.

Three one-predicate mutants, in an isolated git archive of the source commit,
were each killed by the intended focused test: remove the message label recheck,
include the end timestamp, bypass total decoded-byte rejection. Individual logs
and `mutation-results.json` record failures at the intended assertions and
`exit=1`. The source working tree was never mutated. Test harness API mistakes
on early runs were corrected before this committed source and full gate.

The packet also includes the one-commit Git bundle, source head/tree/base sidecar,
prepared `pr-body.txt` whose first line is exactly the parent sow line, and
SHA256SUMS over all files. Raw pytest output is preserved byte-for-byte; one
trailing-space line in a mutation traceback is an archival whitespace warning,
not a source gate failure. Do not rewrite proof output to hide it.

## Remaining dependency and PR hold

The Broker refusal test proves zero provider calls now. The API invocation-row
assertion depends on the maintainer's unmerged invocation-record branch and is
not faked or claimed here. After that branch merges, add the row assertion at
the existing API layer; no per-connector audit trail.

Read-only PR enumeration after the source push still found only maintainer
[#150](https://github.com/rodriveracom/zeoconnect/pull/150) open. No PR was opened.
The queue remains #150, subject guard, create-organization, members,
invocation-record, then this Google slice unless the Architect resequences.
The numbered changelog fragment is deferred until an actual PR number exists;
no number or premature PR is invented. A prepared PR body is not a submission.

Deliver the finished source head, gate and evidence packet to the maintainer,
Architect and council via the ledger. Await their review and the repo slot.
No deployment, account setup, scopes, allowlist, service start, new provider,
credential access or approval-policy change is authorized by this result.

## Inbox and precision corrections carried forward

Previous records at exactly `8a2facec` received D2 v29 PASS
(`ans_cbfbe0d7af206d93`) and council **RECORDS APPROVE**
`zc-zcint-sow1-8a2f-rec-v1`. That is not a design verdict or approval of this
new packet. Do not apply the old receipt to the new head.

Council's P2 is fixed prospectively: code and new records commits have a
descriptive subject, blank line, then exactly
`sow: ZEOCONNECT-INTEGRATIONS-SOW-1`. Historical four commits had that text
only as a prefix followed by prose, not a conforming standalone line. They
remain unchanged because their exact trees/head were approved. Old SOW-3 wording
that they each carried the line was imprecise.

Council P3 corrections: the old probe blocked TCP, not DNS, and used the packaged
discovery document; its v2 missing-close explanation was not proven. New tests
patch both construction sites, block DNS as well, and new run logs record exit
codes. The old evidence is preserved rather than retrospectively relabelled.

UI `ans_4f56b413432753fc` located owner-only write-approval wording in its own
seat charter, not a separate owner-only backend ruling. This is a charter versus
current member-approval-policy discrepancy for the council's single ruling,
not an already-ruled defect. No approval policy changed in this slice.

All decisions/ruling requests this session are filed in this SOW chain: yes.
