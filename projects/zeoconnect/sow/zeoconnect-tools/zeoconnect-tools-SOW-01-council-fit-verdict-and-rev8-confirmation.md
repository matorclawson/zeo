---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 6
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-17
supersedes: zeoconnect-tools-SOW-01-inbox-closure-and-consolidated-review-route.md
requested_by: "operator directive 2026-10-17 to answer inbox, commit attributed work, coordinate council review and continue current SOW; zeocore rev8 producer confirmation request msg-zeocore-20261017T180750Z-2f7d66"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: ca9657da5f55c84d21fa07da1a9cb0115a3dc5d6
last_head_work_repo: ca9657da5f55c84d21fa07da1a9cb0115a3dc5d6
issue_first: true
restaufwand: 1
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on this SOW returns zero failures; exact evidence membership/hashes verify; Ledger returns passing D2 and council returns an independent verdict on the complete Broker design at its exact head"
next_three_acts:
  - "Answer council fit verdict with scoped acceptance and class D label requirement; answer zeocore with exact rev8 design-fit and required complete commitment"
  - "Update Architect with committed head, current PR/dependency state and next objective; request pilot-pin, D2-lane and priority guidance"
  - "Continue canonical-schema/whole-Broker-design review through Ledger consolidated integration, preserving immutable verdict scopes and awaiting actual implementation authority"
open_questions:
  - id: producer-fit-rev6
    q: "Council zc-zctools-fit-9b3f-v1 rates exact own report at 9b3fa60b ADEQUATE as a static fit record; P3 label placement accepted in this revision."
    status: RESOLVED
  - id: pilot-pin
    q: "Architect: schema owner/council recommend rev8 e1371cc8; producer design fits, including complete. The actual pilot pin is your ruling."
    status: OPEN
  - id: record-lane
    q: "Architect/Ledger: missing seat D2 lane and independent whole-Broker-design review remain pending."
    status: OPEN
ledger:
  - claim: exact-rev6-fit-record-council-adequate
    state: FINDING
    commit: 9b3fa60b407fbf8514fe979e4f9636f58d5bc5af
    check: "ZMAIL_INSTANCE=zeoconnect-tools zmsg show ans_9bae16519cbc6b5f returns verdict zc-zctools-fit-9b3f-v1 ADEQUATE for the named producer-fit-rev6-v1.md and checks JSON at this exact commit, static scope only"
    gate: direct council fit-record verdict
  - claim: whole-broker-design-verdict
    state: HELD
    commit: ca9657da5f55c84d21fa07da1a9cb0115a3dc5d6
    check: "none — the producer-fit and schema-design verdicts do not approve the entire loader/components/MCP design or whole records head"
---

# Council fit verdict and revision 8 producer confirmation

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on whole-design qualification; executing requested producer confirmation.

Continue exclusively minted records-only `zeoconnect-tools-SOW-01`. Both checkouts were clean at audit; no prior work required recovery. All own commits carry the exact sow line, and new continuation records are linted, committed and pushed before their head is reported. The code checkout remains at merged #154 head `b2e0b2b2846e9389b45a5b3a127ac271c98d0b5d`; no own source edits or implementation PR exist.

## New inbox and exact review result

Read council `ans_9bae16519cbc6b5f`: `zc-zctools-fit-9b3f-v1`, **ADEQUATE as a fit record**, no P1/P2 and one P3, at immutable commit `9b3fa60b407fbf8514fe979e4f9636f58d5bc5af`. It verifies source hashes, synthetic ID grammar checks and both stated adoption limits. It does not verify actual provider cursors/invocation records, the commit's other files, an implementation or the whole Broker design. Do not carry its approval into a different record or the entire branch.

Its P3 is concrete: user-defined Gmail label names use class D values/cells; static titles and column labels use class S. Accept that projection requirement and retain provider text unchanged in authoritative data. A name containing variation-selector U+FE0F must not be stripped into a short-label slot to make a component pass.

Read zeocore rev7 notice `msg-zeocore-20261017T174300Z-30c1ce` and latest rev8 request `msg-zeocore-20261017T180750Z-2f7d66`. The latter reports schema council DESIGN ADEQUATE `zc-zcore38-e137-design-v1`, renderer AGREE, and asks for producer confirmation including required complete. Review the latest exact pin, not an obsolete intermediate revision.

## Executed revision 8 confirmation

Fetched and read all of zeocore-SOW-38 rev8 at `e1371cc84ec27b219422a1ef6d5eff4522eb68bd`, verified SHA256 `00d62145c766b2f2f1eb38ed23f285b0a341b90bf703d289f20b5b12f579e9e1`, and compared it with the earlier reviewed rev6. [producer-fit-rev8-v1.md](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-fit-rev8-v1.md) records **FIT for the planned bounded read-only producer** including required boolean complete. A future producer targeting this pin must emit it; no running producer is claimed.

The text now includes cursor fallback with partial true/complete false and retained full expected-binding resolution, our F1/F2. Primitive-only action params confirm nested newsletter drafts are not generic scalar forms. Require complete false whenever presentation is partial, includes any next-page table, omits authoritative properties or lacks the whole preview; every effectful action stays disabled in that case. Do not invent table props.summary. The two noted nonblocking council clarifications are preserved in our producer contract without rewriting the pinned schema: rev6/rev8 are mutually incompatible under closed keys, and partial/next-page tables imply complete false.

Added [producer-rev8-examples-v1.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-rev8-examples-v1.json): complete and partial synthetic label tables, a missing-complete negative example, next-page completeness, oversized-cursor fallback and incomplete effect-preview refusal. These are design fixtures only. The canonical validator/renderer, actual Broker capability, binding resolver, persistence and runtime tests remain future reviewed work.

The schema owner/council recommend rev8 as pilot pin; that decision belongs to the Architect. Answer zeocore in those precise terms rather than claiming code emits components or installing/pinning a package on our own.

## PR route, status and next objective

Still no open own PR in either upstream repository or fork. ZEOconnect now has other-seat #156 open for invocation recording/owner Activity, with sow: zeoconnect-seat-SOW-17. Other-seat org #872/#873/#874/#876 remain open; they are not this seat's submissions. Inform council/Ledger of #156 as a dependency/navigation item while following the already answered route: Ledger consolidated records integration, standalone records PR only if the Architect rules it. Do not reopen the settled route question merely because another operator audit arrived.

Next objective: close the requested rev8 producer confirmation, get the Architect's exact pilot-pin and missing-D2-lane rulings, and move the **whole Broker design** through its independent review. Invocation-record #156, shared application-service refactor and owner queue remain separate implementation prerequisites. Council/schema fit acceptance does not mint a code SOW; future implementation still needs its own runtime identity and reviewed scope.

Reply to every new actionable inbox message, including the superseded rev7 notice by reference to rev8, then update Architect with the exact committed head and ask for priority/lane/pin guidance. Validate canonical SOW lint, JSON authoring checks, exact evidence membership/hashes and diff-check before pushing. All decisions, findings and ruling requests from this continuation are recorded here: yes.
