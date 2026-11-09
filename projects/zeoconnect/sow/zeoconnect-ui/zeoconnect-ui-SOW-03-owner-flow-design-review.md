---
sow: zeoconnect-ui
project: zeoconnect
n: 3
rev: c
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: HELD
lifecycle: DESIGN-MEMO
requested_by: 'operator directive 2026-10-17 resume ACTIVE SOW; Architect ans_0ad72197083966bf continue step 2'
supersedes: b
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/ux-audit-20261017
records_branch: records/zeoconnect-ui
last_host: Mac-mini.local
last_head_sow_repo: 25f1d4c8bb7c254251c18beb97dfbe9cbae0acf9
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
restaufwand: 2
ledger:
  - claim: complete-owner-flow-design-submitted-for-required-review
    state: HELD
    commit: 25f1d4c8bb7c254251c18beb97dfbe9cbae0acf9
    check: 'Design linter passes; maintainer conflict review and council/Architect design rulings remain required, no implementation approval claimed'
  - claim: audit-review-corrections-filed
    state: FINDING
    commit: d549caa6a9245c5165fdc9697e02bdf274ff2176
    gate: 'add-only records follow-up'
    check: 'sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1/verify-records-v1.sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1 projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1 -> PASS'
next_three_acts:
  - 'Read zeoconnect-ui inbox; incorporate zeoconnect marked conflicts as an add-only design v2 if needed'
  - 'Send the owner-reviewed exact design head to Architect and Ledger for council design review, with unresolved D1-D4 decisions explicit'
  - 'After required design approval, signature and owner PR window, propose the first isolated confirmation slice and run the full product gate before any code push'
---

# zeoconnect-ui SOW 3: owner-flow design submitted for review

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on required review; parent ZEOCONNECT-UI-SOW-1 remains ACTIVE.

The Architect authorised step (2) in `ans_0ad72197083966bf`. The complete [design v1](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/design-v1/UX-DESIGN-v1.md) is committed at 25f1d4c8bb7c254251c18beb97dfbe9cbae0acf9 and submitted to the maintainer first in `msg-zeoconnect-ui-zeoconnect-ui-design-v1-conflicts-20261017`, following the maintainer's explicit `ans_efa9a7a4273e083b` route. No product edits or PR have begun.

The proposed design covers the information architecture, every charter flow, role and organisation/account context, empty/error/delay/expired/reauth states, exact-preview and one-use decisions, supported connect/reconnect, explicit revoke confirmation, phone navigation and accessibility checks. It compares incremental server rendering with a replacement client shell and recommends the existing stack. No new dependency, control, allowlist, pin or production change is requested. It does not count sealed key paste as fulfilling the OAuth-button requirement.

Recommended first implementation is a small application/device confirmation slice using existing authorities and POSTs; the proposed pairing fix uses the header as the single organisation selector so the server reloads application choices before a code is entered. Account/navigation integration waits for the maintainer's queued branches or an agreed alternative window. Changes to auth, new approval/history projections and provider custody remain owner/council work, not presentation defaults.

D0 requests owner agreement on shared layout and the first slice window. D1 explicitly resolves the source/charter discrepancy in who can decide effects: current matching-account active members are accepted, whereas charter language calls for owner approval. D2 governs any bounded approval queue/receipt read projection without broader existence visibility or table access. D3 governs validated local auth returns with no automatic write replay. D4 retains actual OAuth capability as an explicit maintainer/integrations dependency. Each fence is written in the design; none is ruled by this seat.

The maintainer's update `ans_a707adafdea96be6` confirms the same inspected heads remain unmerged: #150 at 2fb7e826 is ready/council-approved awaiting Architect signature; then subject guard, organisation creation cdbd0e3c, members 8955097c, invocation record 3fb61909. The invocation branch also records refresh in the rotation transaction. These are maintainer/source statements, not local or production qualification. Browser.py/base.html remain untouched. If the maintainer marks new conflicts, add v2 before council; no draft is silently overwritten.

The integrations seat supplied its newsletter-first design (`msg-zeoconnect-integrations-integrations-sow1-design-review-v1-313930d`). UI coordination reply `ans_1c7a48c685cd8f25` agrees its first Gmail fixture-only slice does not overlap this UX design and retains owner authentication/custody boundaries. UI owns wording and user states for Google labels, wrong account/domain, delay/expiry/refusal and admitted reconnect; unknown/missing/known scope evidence must remain distinct. That reply is not a provider/contract verdict. The member-effect-approval discrepancy is explicitly shared rather than hidden by different copy in the two streams.

The add-only audit correction head d549caa6 was sent to Ledger for D2/delta review in `msg-zeoconnect-ui-zeoconnect-ui-audit-delta-d549caa6-20261017`. Its fresh 205+23 passing test receipts have exact commands, file lists and rc=0; all original 185 hashes, supplement hashes and design hash still match. Original b32d4372 has council RECORDS approval and is pushed/read-back on the existing fork; Architect fork-route request remains open. No gold push, merge, deployment, provider call or product change occurred.

Current gates are ordinary review and sequencing, not outage recovery or an operator question. The design is reviewable; implementation waits for required owner/council decisions and the Architect's signature. Record authoring and source checks may continue within those fences. The remaining-work count still means the design-review and implementation phases; the entire charter is not marked shipped.

All decisions/ruling requests this session are filed in the SOW chain: yes.
