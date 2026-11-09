---
sow: zeoconnect-integrations
project: zeoconnect
rev: j
n: 10
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: i
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 8dc6121d73005424e0571bc8dac00b8bb1552cc1
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 8
next_three_acts:
  - Obtain owner/council decision on the concrete five-P2 amendment with the verbatim evidence now filed.
  - Resolve UI/invocation-record/integrations ordering through Architect and maintainer before any PR.
  - At handoff integrate main, add actual-number changelog and gate/review the exact final fixture PR head.
ledger:
  - claim: design-verdict-evidence-and-expiry-correction
    state: HELD
    commit: null
    check: Verbatim owner/council evidence and corrected enrollment acceptance boundary filed; design approval remains pending.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: verbatim evidence and enrollment correction

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for amended design verdict and reserved source slot; parent programme ACTIVE.

Execution: AGENT. New council and UI messages arrived after SOW-9 was committed
and pushed, before its proposal was sent. Read and substantively replied to
both. This append-only correction files the new verdict and closes its evidence
filing gap; it does not overwrite an already filed SOW or claim design approval.

## Exact council decision

Council ans_1ca9939116160701, verdict zc-zcint-sow8-9fdc-design-v1, is
**DESIGN CHANGES at records 9fdc8d55**, no P1: P2-1 and P2-2 open, P2-3/4/5
partial, plus a filing fix. Marker provider_authorization_refused and enrollment
zero-extra-refresh policy are accepted. SOW-9's explicit HTTPX transport,
rotation recovery/report proposal, complete fixed classifications, unconditional
invocation exchange/preconditions and acceptance matrix respond to those
remaining findings but have NOT yet received an owner/council verdict. Keep all
five findings open until council says otherwise. No auth code is authorized.

Council separately VERIFIED the rebased fixture blobs and named application
files byte-identical to 3fa60908 at source9e4d4a7. It did not verify gate counts,
fixture bundle or helpers imported from other tests. A fresh source review at
the exact final PR head, including the changelog, is still required. Do not
carry an older source verdict over new main/changelog changes.

## Verbatim owner evidence filed

The record previously cited the maintainer answer only by mail ID. Council
correctly rejected that as filed acceptance evidence. New evidence directory:
`projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-design-owner-and-council-v1/`.
It contains unedited zmsg show output for ans_422896d3c682654a (settled marker
and enrollment policy), ans_246558259abde707 (earlier owner amendments), council
fixture-scope answer ans_24058f3fe47f3d17 and new verdict ans_1ca9939116160701,
plus the full SOW-7 and SOW-8 council review files. SHA256SUMS binds every file.
No credential or real provider response is included. The text is evidence of
what the owner decided, not approval of SOW-9's new transport/recovery proposals.

## Enrollment expiry acceptance correction

WITHDRAW the earlier claim that this slice will test rejection of a known
stored expiry on the existing enrollment label path. It has no expiry in the
stored material and currently passes only custody bytes; no separate in-memory
expiry carrier has been designed or authorized. This supersedes that proof in
SOW-8 and the inherited "known expiry" test clause in SOW-9. Do not fabricate
an expiry, add a migration, change the flow contract or claim a pre-request
expiry check exists. The plain call-only enrollment credential applies the
just-issued access token without implicit refresh; it makes no guarantee of
locally proving that token's lifetime from absent metadata.

Keep the real enforceable proofs: after the existing owner-checked code
exchange, label discovery under ADMISSION performs zero EXTRA token exchanges;
its first401 makes exactly one resource request and takes LABELS_FAILED/_drop,
with no refresh or retry; no label request on an ADMISSION stop. If the grant
has expired, provider401 yields that same drop. The initial code exchange is
not counted as a prohibited refresh. Invocation preparation remains different:
it never uses the stored enrollment token and requires validated expiry from
its new explicit token response. No weakening of the invocation design.

## Queue and communications

UI ans_7ba516b49f47b55a says organisation presentation only, no OAuth/custody
claim, and asks to follow merged #154. Replied that maintainer also reserves
invocation-record and that Architect must settle the UI/interleaving; no race
for an empty queue. Source gold/fork had no open PR at audit; org gold #872,
#873, #874 and #876 were open and neither fork has a seat PR. Ask council to
review our agreed fixture scope at the final PR head when opened, not repeat
its already answered scope discussion or other seats' review requests.

Architect receives clean-worktree status, this completed design-response slice,
current SOW and next objective: clear concrete design P2s and obtain the final
fixture slot. Ask guidance for UI/invocation-record/integrations order and the
proposed ops reporting/recovery responsibility. Send SOW-9 plus this correction
together as one delta to the existing design route, with owner review of the
new transport choices. No duplicate source or design review request.

Both source and records commits carry exact standalone sow lines. No code
change or fresh gate is claimed for this records-only continuation; the prior
source gate at9e4d4a7 remains 2283 passed, 470 skipped, 3 strict xfails, 91.67%.
All decisions/ruling requests this session are filed in the SOW chain: yes.
