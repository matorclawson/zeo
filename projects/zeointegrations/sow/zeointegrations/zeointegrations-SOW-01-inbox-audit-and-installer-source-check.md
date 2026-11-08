---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 6
supersedes: zeointegrations-SOW-01-source-approval-and-shape-fit-review.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to audit/reply inbox, commit work, inform council, request Architect guidance and execute current SOW"
status: HELD
task_state: ACTIVE
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeointegrations/org-records
work_repo: zeroemployeeorg/zeointegrations
work_worktree: /Volumes/ZeoWork/zeointegrations/zeointegrations
branch: zeointegrations/first-hour-skeleton
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: 3381877e7b5ab75c7bc04e98a296f2adca34be6a
last_head_work_repo: 5941c1d40fe15e589146009559e8169f8c773ab5
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 2 receives current-head review plus approved real CI evidence and final lane verdict"
standdown_cause: GATE-CLOSED
standdown_ground: "Architect tool-pin/readiness guidance pending; installed council config unproved; no actual CI execution or qualification"
next_three_acts:
  - "Read Architect/Runtime guidance on the existing tool-pin review including observed tool-cache path, and current-head council reply"
  - "After accepted pin guidance, collect actual exact-head CI outcome, installer path and installed tool provenance; do not treat version alone as artifact proof"
  - "After installed admission and green actual CI, obtain final lane verdict and signature/merger handoff under this same SOW"
ledger:
  - claim: installer-source-documentation-and-author-gate
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@5941c1d40fe15e589146009559e8169f8c773ab5
    gate: make verify
    check: "Exact-head make verify exits 0 with 11 tests, Ruff lint/format and committed-tree whitespace; new delta documents source only, no installer execution"
  - claim: actual-CI-and-installer-tool-provenance
    state: HELD
    commit: zeroemployeeorg/zeointegrations@5941c1d40fe15e589146009559e8169f8c773ab5
    check: "pending approved run; archive checksum on download path does not prove cached-binary identity"
---

# zeointegrations-SOW-01: inbox audit and installer source check

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for
external review/CI readiness. AGENT mode; same sole ACTIVE runtime-minted n=1.

Both worktrees were clean and pushed at this audit. The only open source PR
is https://github.com/zeroemployeeorg/zeointegrations/pull/2, draft. Its source
commits and PR first line carry exactly sow: zeointegrations-SOW-01. No new
SOW or duplicate PR is needed; there was no uncommitted work to recover.

Read the unread inbox and the full inbox state. All actionable asks had prior
answers, but three P1 items remained only acknowledged after related outbound
messages. Replied directly to finish that audit:

- ans_43eb0865c0915018 (Runtime proposal request): ans_adf9a7b313388788
  points to the returned/received proposal, corrected pins and retained limits.
- ans_31fc4be9ba961af4 (zeocore ABI/sequencing facts): ans_aa6f40cbce591be0
  records receipt; no zeocore changes or premature pilot.
- msg-architect-20261017T155532Z-06fb32: ans_38c0d962747a88ca reports this
  seat's current PR/status, explains PR95/98 belong to zeocore, names the next
  objective and requests CI pin/readiness guidance.

Final FYI routing receipts from Ledger were read; they expressly request no
answer and contain no ask to leave unresolved. Latest receipt
ans_0c2702a585cd347a confirms current 7f781678 source review routed once in
msg-zeo-ledger-20261017T173006Z-1f3feb. Council SOURCE approval remains only on
prior head 68e94a8. No actual CI, lane approval or installed admission is claimed.

Executed further bounded SOW work: read the pinned setup-uv v6.8.0 source at
d0cc045d04ccac9d8b7881df0226f9e82c39688e through upstream GitHub API, without
installing or executing the action or downloading a uv artifact. Read
src/setup-uv.ts, src/download/download-version.ts, version-manifest.ts,
checksum/checksum.ts and utils/platforms.ts. Their explicit-version path keeps
0.12.2, falls back to the corresponding release archive on manifest miss and
checks the supplied checksum before extraction. linux/x64 with glibc selects
the recorded GNU archive. No static maximum-version gate is present there.
This supports route plausibility, not real installation compatibility.

Also observed a separate early tool-cache return in setupUv: a hit avoids the
download/checksum function. enable-cache false gates uv dependency-cache
restoration, not that lookup. An approved run therefore needs evidence of
which path occurred and installed-tool identity, not a version string alone.
Fresh tool-cache selection or cached-binary verification is for the existing
Architect/Runtime pin review; no new workflow choice is implemented here.

These exact-source findings and immutable upstream links are committed in
docs/ci-toolchain.md at 5941c1d40fe15e589146009559e8169f8c773ab5. The only
source delta from 7f781678 is that documentation; workflow, lock and provider
code are unchanged. The exact-head local author gate passes all eleven tests,
lint, format and committed whitespace. PR description was rewritten for the
current change and explicitly distinguishes prior source approval from current
bytes. Current-head review is routed through Ledger; Architect receives current
status and this concrete new input to the existing guidance request.

Next objective remains approved exact-head CI with installer/tool provenance,
then installed council admission and final signature/merger lane. No new
integration, schema implementation, provider credentials, publishing or
production work was started. All decisions/ruling-requests are filed: yes.
