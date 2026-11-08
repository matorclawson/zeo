---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 14
supersedes: zeointegrations-SOW-01-local-ci-ruling-and-final-review-request.md
created: 2026-10-17
updated: 2026-10-18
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
last_head_sow_repo: 2e0c2d6d78afb8135bac1a2765f3481c42a7599c
last_head_work_repo: c1634f2df383e0f71ea701cd4de6bc83829f0b38
restaufwand: 3
restaufwand_unit: skeleton_CI_final_review_dependency_decision_and_pilot_qualification_stages
done_when: "make verify exits0 at exact source head, council independently runs the full gate and gives final verdict, and approved PR2 is handed to the operator workflow-merge batch"
standdown_cause: GATE-CLOSED
standdown_ground: "PR2 c1634f2 lane APPROVE and council/approve green; operator hand merge pending; implementation map contribution ready, successor SOW/APPROACH/dependency decisions pending; records carry needs cleared lane and exact-head verdict"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Architect includes approved frozen PR2 c1634f2 in operator workflow hand-merge batch; carry wording P3 to follow-up"
  - "Deliver versioned provider-operation/acceptance contribution to zeoconnect-tools and request implementation SOW through Architect/Runtime before building"
  - "Obtain direct exact-record-head verdict and cleared D2 lane before Ledger filtered-tree canonical carry; no whole branch carry"
ledger:
  - claim: local-full-gate-evidence-and-source-lane-approval
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@c1634f2df383e0f71ea701cd4de6bc83829f0b38
    gate: make verify
    check: "Author exact-head11tests/lint/format/whitespace PASS retained; Council zc-zi2-c163-v1 lane APPROVE and council/approve SUCCESS observed; Council reviewed Python log, did not rerun Python"
  - claim: integration-implementation-and-canonical-records-carry
    state: HELD
    commit: zeroemployeeorg/zeointegrations@c1634f2df383e0f71ea701cd4de6bc83829f0b38
    check: "No implementation SOW minted, no source-reuse/dependency adoption approval, no first implementation PR; exact records verdict and cleared D2 filtered-tree carry still required"
---

# zeointegrations-SOW-01: approved foundation handoff and implementation map input

Same recovery continuation, not a repeated recovery assignment. All three owned
worktrees were clean/pushed: source c1634f2, pilot 87628bb and records 2e0c2d6d7.
Current foundation SOW-01 remains ACTIVE until approved source handoff completes.
This revision records material source approval and new operator priority 4 map
instructions; it does not choose an implementation SOW number or claim mint done.

## Source approval and operator handoff

Read full council verdict zc-zi2-c163-v1 and verdict/v1 JSON from source review
at exact c1634f2df383e0f71ea701cd4de6bc83829f0b38. Verdict APPROVE (lane),
minimal-workflow class satisfied, lane precheck PASS. GitHub PR2 remains OPEN,
ready, same frozen head, council/approve SUCCESS observed with 13:36:26Z context.
No source change or repeated tests after approval. Author gate remains 11 tests,
Ruff lint/format and committed whitespace PASS, retained at record 2e0c2d6d7.

Important correction to rev13's pending independent-run expectation: council
explicitly did NOT run Python or smoke. It reviewed author evidence under
DECISION-full-gate-before-pr-smoke-in-pr-v1-2026-10-18 addendum 12:50Z item 4:
Python reruns belong to zeo-rt-sched; council samples Go-only until it exists.
Read full decision/addendum. No independent Python execution, signed runner
receipt or actual Actions run is claimed. Council approval is nevertheless its
actual posted lane verdict under that amended policy, not an inferred pass.

Nonblocking P3: approved AGENTS wording says council repeats the exact-head gate;
future change should say council reviews exact-head evidence and Python reruns
use zeo-rt-sched. Do not mutate approved head just to fix wording; track a small
follow-up once it is safe. The older inventory prose also refers to adding a
verify required check; current effective rule is only council/approve. Both
are documentation follow-ups under the new ruling, not unreported blockers.

Sent Architect exact structured milestone as reply to ans_efcbd5ed0aed2f99,
ans_72c2e51ee0e88473: approved frozen PR2 joins operator workflow hand-merge
batch. That single completed head/gate/verdict update also satisfies the older
repeated NEXT-head/summary asks ans_c24e7c014b56d5e1, ans_c76658bb341096a4 and
ans_ed8ebb6f5f3519f4; no acknowledgment loops or duplicated reports. Dependency
batch decisions ans_c24e7c014b56d5e1 and ans_d7a668e66af08293 are recorded:
operator checkpoint after Gmail, adopt nothing. PR not merged or self-merged.

Council verdict markdown and JSON copied byte-for-byte into this versioned
contribution packet for durability, as evidence mirrors; canonical records
carry belongs to Ledger. No assertion that this copy is a gold-main filing.

## Inbox and canonical records lane

Read 16 outstanding messages, including five Runtime/library final receipts and
core maintainer feedback. Direct asks/decisions handled by consolidated material
replies, with superseded recon/old-head requests recorded rather than loops:

- Ledger D2 refusal ans_4ac19e6566fb9bae -> ans_b62fb62517d5120b: no whole
 586-ahead branch carry, no self-carry, own filtered project paths only.
- Ledger route/records update ans_b0152c551d5aaa79 -> ans_32ef09182012c178:
 source approval completed, future source reviews direct council; Ledger records
 carry remains cleared D2 v31 plus direct exact-record-head verdict, one seat PR.
- Core accepted floor fix ans_d94af147e2eabd5a -> ans_110b521dd47992f3:
 pilot groundwork only if priority 4 map selects it, no core removal before real
 package/discovery/duplicate proof, no critical r2 capacity request.
- Latest capability-map directive msg-architect-arch-veyrax-capability-map-20261018
 -> ans_38cac1539653f24e: implementation map, observable acceptance, protected
 capacity, APPROACH before build, request own implementation SOW through Architect.
- Priority stack msg-architect-arch-operator-priority-stack-20261018
 -> ans_c56fc9ad0427168f: close approved PR, no independent competing ffmpeg work.

Older recon-only broadcast is superseded by 14:00 implementation correction and
14:21 capability-map/APPROACH instruction. No old survey-only closure claimed.
All actionable obligations reconciled; final FYIs read without unnecessary answer.
Runtime receipts remain metadata-only/no accepted worker or payload authority.
dt-library reports metadata/pin resolution on its side, not converter execution
or our own installation claim. No new credential/access request.

Ledger D2 v29 had no lane; Architect-ruled D2 v31 lane is reported awaiting council
clearing, and records branch is 586 commits ahead of gold with unrelated history.
No canonical carry claim, branch rebase, whole-tree carry or duplicate records PR.
Read earlier D2 v31/builder-v10 instrument review: ADEQUATE with conditions before
use, not proof this seat's newer lane is cleared. Need current lane clear plus a
direct verdict on exact final record head, then Ledger carries only
projects/zeointegrations paths. New exact record review/carry request follows
this commit; sourcePR2 approval does not approve arbitrary records heads.

## Priority4 contribution executed under existing inventory scope

Read full operator priorities decision. Order is newsletter end-to-end, ITAM
classes, Rasa masterclass, then VeyraX-equivalent IMPLEMENTATION. No migration
study or unrelated work. zeoconnect-tools leads capability map due Mon 10-19
12:00 UTC, every capability has observable acceptance/owner repo+seat/slice;
spar-A2 APPROACH before slice 1. zeoconnect maintainer builds no VeyraX slice
before Gmail M1; core r2/newsletter capacity protected. UI seat unparked, this
seat a builder, rasa owns rasa-mantle adapters. No source adoption/dependency
permission inferred; each seat requests implementation SOW through Architect.

Executed useful current foundation inventory extension, no implementation/code
adoption: git archive immutable VeyraX 1cdddde9 into memory, AST-only router
inspection over 376 integration Python files, no imports/provider calls. Result:
1,043 unique literal-decorator rows across83 of 84 directories (common no route), 971 in
registered-directory entries, 72 unregistered; dynamic literal-path misses 0 for
recognized decorator pattern. Captured source file,line,hash,function,local path,
method,router tags,observed auth/core overlap. Decorator pattern excludes app-
level/dynamic mounting/api_route/add_api_route and nonintegration services; no
claim this is final deployed URL coverage or full VeyraX behavior. All read/effect
semantics require owner mapping; POST includes source read functions.

Evidence packet:
projects/zeointegrations/evidence/zeointegrations-SOW-01/implementation-map-contribution-20261018.
provider-route-inventory.json has 84 directory rows/1,043 unique operation source
anchors. CAPABILITY-CONTRIBUTION.md proposes observable acceptance and owners
for typed operations, per-tool OAuth, unified app grant surface, data-only UI,
MCP deployment, per-user memory, flows and rasa-mantle adapters. It accounts for
all directories but does not claim generic criteria are final per-operation
contracts or that any capability is implemented. Memory/flows/MCP service
behavior outside this provider scan is explicitly a lead-map evidence gap.

Candidate off-newsletter first slice for lead APPROACH: GitHub read-only repo/
issue views, source POST/get_repository and POST/get_issue, using existing core
contracts, typed valid/invalid/refused fixtures and provider doubles. No writes,
OAuth enrollment, live provider calls or local credential discovery. Broker
composition/admission/UI are separate owner slices. Notion/Slack reads are
later candidates; Google/Gmail/HubSpot overlap must not consume newsletter time.
No final operation IDs invented from route strings. Source has no HubSpot or
Stripe integration, Gmail unregistered, server-secret catalog-none caveats
retained. This is planning input, not approval to port any of 1,043 functions.

IMPLEMENTATION-SOW-REQUEST.md asks Architect to use Runtime to mint/amend an
implementation SOW for this seat's provider operations, proposed first slice
subject lead map/APPROACH. No guessed identity. Success criteria: reviewed typed
operation/adapter slice, immutable source/contract pins, fake fixtures/refusals,
no credential custody, preserved provenance/license, dependency checkpoint and
full gate, one source PR after foundation merge. License MIT text/hash checked
against immutable source LICENSE, 22dfe6dffcc25e456ae8489631245a6f443733579105cf3160dbb35302a1e0fb;
not a legal approval or Architect reuse ruling. No VeyraX code copied or package
installed. Raw source parsing emitted legacy invalid-escape SyntaxWarnings only;
no parse failures. Data consistency checks PASS: 84 directories / 1,043 unique rows,
971 + 72 counts/source-path/hash shapes, all five payload SHA256SUMS, exact MIT bytes.
No new code tests on the unchanged approved source are needed.

## Handoff and held work

Deliver versioned contribution to tools lead now, before its deadline, plus own
implementation SOW request through Architect. Notify council approval received;
request direct exact-record-head verdict for Ledger filtered canonical carry.
After operator merges foundation, rebase any selected pilot onto the merged
minimal-CI base and reverify; do not revive old acquisition helper/workflow.
Hold ffmpeg execution unless lead map explicitly selects it as priority 4 enabler.
Existing pilot branch 87628bb remains durable and accepted for dependency-floor
preparation only. Adoption/build/install/worker/wheels/duplicate transition and
publishing remain gated; dependency checkpoint queued after Gmail.

Next report only on map delivery/SOW request (material milestone), operator merge,
exact records verdict/carry, or actionable priority/review change. Recovery check
has not restarted. All decisions/ruling-requests this session are filed in the
SOW chain: yes.
