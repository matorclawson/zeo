---
sow: zeoconnect-integrations
project: zeoconnect
rev: q
n: 17
schema_rev: 17
created: 2026-10-18
updated: 2026-10-18
supersedes: p
requested_by: operator directive 2026-10-18
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-oversize-skip-20261018
last_host: Mac-mini.local
last_head_sow_repo: e234dba661325b29047f6cb45fdb019e5b93ad32
last_head_work_repo: 43497a01a0ed3f1e6672664cd0e81941d5c2672c
issue_first: true
restaufwand: 9
abweichung: SCOPE-CHANGED
standdown_cause: GATE-CLOSED
standdown_ground: P0 skip-only PR159 built and gated; owner/council review and ops release required, no merge/deploy authority.
next_three_acts:
  - Read owner/council exact-head PR159 findings and amend with new committed evidence only if requested.
  - Have zeofetch and library adopt schema2 counts/skip marker under whole-RAW P0 scope and report source state to lead.
  - After council approval let Architect/ops sequence merge/release; no live Gmail confirmation before owner readiness.
ledger:
  - claim: p0-skip-source-qualification
    state: HELD
    commit: null
    check: Source43497a0 pushed, make verify2331passed/537skip/91.32%,4mutants killed;PR159 review/merge/release outstanding.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: P0 skip-only PR159 qualified

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** HELD for owner/council source review and ops release; parent programme ACTIVE.

Execution: AGENT. Delivered the Architect/operator's latest P0: real whole-RAW
Gmail download only, one skip-marker PR. This is source BUILT/GATED, not merged,
deployed or live confirmed. Read/replied new P0 and owner/council/consumer mail;
explicit final acknowledgments were read without reply loops.

## Superseding instruction and actual execution

Architect031229/ans921017/031823 and DECISION-gmail-download-critical-path-v2
WITHDRAW bodies-only, newoperation, projection and related schema/migration
proposals. SOW15/16 proposals, before-code review asks and v3 body checklist are
VOID AS CURRENT WORK, retained historically. No bodies source was ever written.
Whole provider RFC822 is restored, attachments remain private in zeofetch,
library ignores them. Zeofetch leads the only download critical-path table;
newsroom stops drafting until real newsletters arrive. Reader remains own
zeofetch app in zeroemployeeorg, existing read_page grant, no newsroom token.

Run14days ending at recorded start,1000messages/500MB private RAW, interim own
seat app-token caller are Architect rulings for zeofetch only. This seat neither
reads that token file nor makes provider calls. New no-key-repaste instruction
accepted; this PR needs no key/operator act. Source401/reconnect/deploy/grants
remain zeoconnect/ops responsibilities, not hidden in the skip change.

Architect explicitly assigned source PR slot and2h target; maintainer parked
#158 DRAFT and froze it. Started branch FROM current main5a5e661, no unrelated
fixture/bodies/auth commits. Draft#159 created to obtain actual fragment number,
then final code/test/fragment head qualified and pushed. Target04:15UTC given
to lead/Architect; source gate completed about03:32UTC, within target. No extra
proposal round or source authority bypass introduced.

## Exact source and behavior

[PR159](https://github.com/rodriveracom/zeoconnect/pull/159), fork branch
zeoconnect-integrations/gmail-oversize-skip-20261018, final source
**43497a01a0ed3f1e6672664cd0e81941d5c2672c**, base
5a5e661c9165f8a6da26afb0094460734e1c760e,0behind when pushed.
Two source commits c6132ae and43497a0, each exact standalone
sow: ZEOCONNECT-INTEGRATIONS-SOW-1; final diff includes only gmail.py,
test_gmail_oversize.py,test_newsroom_connectors.py and actual159 changelog.

Skip condition is the admitted PER-MESSAGE maximum_bytes (hard7,000,000), per
latest Architect031823/council clarification. Marker{id,size,reason:oversized,at}
has EXACT decoded whole-message size, not provider estimate. Bounded base64
chunks retain at most admitted message bytes but validate/count ENTIRE tail;
malformed oversized input fails, never becomes a fake skip. UTC clock injected.
No skipped RAW/hash artifact fabricated. Retained raw_base64 bytes unchanged.
Default remains4,000,000; caller choosing hard7MB skip policy requests7000000.
No budget/allowlist/scope widening.

Normal cumulative-page exhaustion ends BEFORE next unconsumed message rather
than dropping it, misclassifying it oversized or failing. Opaque continuation
re-lists selected/time-bounded original provider page, validates next-ID anchor,
then gets data. It is an untrusted resume HINT, not a capability for arbitrary
IDs; changed window/listing/anchor or malformed state fails closed before extra
raw reads. It remembers original upstream page size even if caller reduces its
logical size. No new key, server state table or migration. Provider page changes
remain best_effort, not a snapshot.

Artifact schema_version2 adds skipped[] and counts. listed means IDs CONSUMED
by this logical page (not entire upstream list or provider HTTP/quota count);
listed=retained+skipped+outside_window. Deferred item belongs to next logical
page. complete iff next_cursor null; empty retained pages with skips still
advance. Exact recorded replay returns same marker/at/counts/artifact and no
provider call. Initial-cursor/per-message first/middle/last/only and cumulative
boundary/changed-anchor cases exercised. Schema1-only legacy newsroom Gmail
collector is named for consumers; caller zeofetch must accept2 before intake.
No new private-message-read route or fabricated durable Gmail link; raw/ref/
exception/access/tombstone ownership remains consumers, not a source gate here.

Existing1000-character cursor cap preserved. If a long upstream cursor plus
resume state cannot fit it, fail with no partial artifact rather than output an
unusable cursor or silently lose data. Caller page_size1 avoids cumulative
resume wrapping. Boundary item may be fetched once to measure, then fetched on
resume; counts aren't provider quota counters. SDK still holds provider encoded
response; bounded decoder is not a new HTTP response-size gate. These limits
are disclosed to reviewers, not disguised as perfect snapshot/peak-memory proof.
Known401 defect remains outside this PR; old3strictxfails are only on separate
parked fixture branch, none imported into skip PR or claimed fixed.

## Evidence and verification

Exact-head **make verify PASS exit0:2331 passed,537 existing venue skips,
coverage91.32%**; format/lint/mypy285files,Go vet/race,deploy instrument selftest
pass. Source clean before/after. Focused33pass including actual packaged Google
discovery/HTTP recorder and real MemberBroker/artifact replay. No .env or
.env.deploy files present; Python guard remote TCP/DNS denied, local sockets
allowed,UV_OFFLINE1. Not OS-wide isolation; no actual provider/production data.

Four final mutants KILLED by assertions:inclusive-limit,lost-boundary-message,
unbalanced-counts,unchecked-tail. Archived isolated trees only, no original
source mutation. Preliminary unchecked-tail mutant survived because the old
malformed-tail example crossed cap in final chunk; stronger later-tail test
fixed that gap, real baseline pass/mutant fail, then all final mutants killed.
Historical survival and exact improvement preserved, not relabeled as passes.

Full logs/source/base/tree/commands/exits, ignored-file status, guard, verified
2-commit bundle, mutant diffs/logs/results, red reproduction, actual synthetic
producer example, producer-contract-v2 and decisions/mail are hash-bound under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-skip-pr159-v1/.
No migration or venue claim. No new dependency,operation,grant,auth/401 fix.

## Current status, review route and next objective

Both worktrees clean before current record; new evidence committed/pushed with
exact sow line. Final PR description line1 exact sow and actual159 fragment.
Mark source ready only after evidence delivered, then FREEZE43497a0 for owner
and council tier2 source review. No push while frozen except requested fix and
new evidence. Council front-of-queue per Architect; #158 parkedDRAFT, org#874/
#877draft/#878draft other owners, no duplicate packet requests. No gold push,
merge, production activation or live Gmail action.

Main initiative P0 whole-RAW Gmail download critical path. Owned step5 now
source BUILT/GATED, PR ready for review; merge/release not this seat's authority.
Next objective owner/council findings, consumer schema2/skip coordination, then
Architect/ops merge/release order and lead readiness. Send one final row to
zeofetch plus Architect status/guidance, final exact PR/head/evidence and owner
review request. Council gets old correction packet directly per Architect's
latest instruction (five docs pointers/kernel-freeze), as OUTSIDE this skip PR.
All decisions/ruling requests this session are filed in the SOW chain: yes.
