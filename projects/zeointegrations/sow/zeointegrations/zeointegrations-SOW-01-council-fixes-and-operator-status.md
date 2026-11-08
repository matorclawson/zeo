---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 4
supersedes: zeointegrations-SOW-01-source-review-queued-and-ci-held.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to check and commit work, report PR/status to Architect, request guidance and continue existing SOW"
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
last_head_sow_repo: ce627e79d066a3d041b6a1b21849eccaa2876c8f
last_head_work_repo: 68e94a8ec2191a952e99e38abb69b7712bea5450
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and replacement PR 2 receives accepted exact-head SOURCE review and actual approved CI outcome"
standdown_cause: GATE-CLOSED
standdown_ground: "Architect acceptance of revised CI pins and lane guidance pending; council repo-admission config PR 35 remains OPEN at 482e5ede; no actual CI run claimed"
next_three_acts:
  - "Read Architect guidance on corrected pins and lane sequencing; retain sole active SOW-01 and one open source PR"
  - "Receive updated council SOURCE review on PR 2 at 68e94a8; address findings without claiming skipped jobs as qualification"
  - "After accepted tool-pin guidance, mark PR 2 ready and collect actual exact-head run/environment/tool identities and complete make verify result"
ledger:
  - claim: council-source-fixes-and-author-validation
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@68e94a8ec2191a952e99e38abb69b7712bea5450
    gate: make verify
    check: "Exact-head make verify exits 0: Ruff lint/format, 11 unittest controls and empty-tree-to-HEAD whitespace check; disposable clean-checkout negative control rejects committed trailing whitespace"
  - claim: independent-revised-source-verdict-and-real-CI
    state: HELD
    commit: zeroemployeeorg/zeointegrations@68e94a8ec2191a952e99e38abb69b7712bea5450
    check: "pending revised council/Architect review and actual CI outcome; PR 2 remains draft"
---

# zeointegrations-SOW-01: council fixes and operator status

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for
review/CI guidance. Execution mode AGENT. Same runtime-minted identity, n=1,
sole ACTIVE task; no new allocation. The original mint remains unchanged.

The operator asked to commit any uncommitted work, report open PRs/status,
name the next objective, request Architect guidance and continue this SOW.
At entry, both worktrees were clean and their exact remote heads matched:
source 8de04b35, records ce627e79. No missing work required a salvage commit.
Both prior source commits and PR 1 line 1 had the required SOW line.

New mail contained council SOURCE verdict **CHANGES REQUIRED**,
`zc-zi1-8de0-v1`, message `msg-zeocouncil-zc-zi1-8de0-v1`, sent 14:51 UTC.
This received verdict supersedes the prior secondhand expectation of no
council availability until October 21. Inventory counts, source/auth findings
and licensing were independently confirmed; the required changes were in the
CI/gate/lane paths. No actual CI or author tests had been independently run.

Completed review fixes in source commit
`zeroemployeeorg/zeointegrations@68e94a8ec2191a952e99e38abb69b7712bea5450`:

- Replaced the annotated setup-uv tag-object SHA with its verified peeled
  v6.8.0 commit d0cc045d04ccac9d8b7881df0226f9e82c39688e; corrected tool docs.
- Disabled persisted checkout credentials and added an explicit workspace-only
  safe.directory step for the root-container/runner ownership boundary.
- Changed whitespace qualification from clean worktree diff to empty-tree
  versus committed HEAD. A disposable clean checkout with committed trailing
  whitespace confirms that this gate fails while worktree-only diff passes.
- Added inventory build/catalog mismatch and source-output refusal tests,
  table-to-JSON drift assertions and a reviewed-source MIT notice digest check.
  make verify now passes eleven tests, lint, format and full committed content.
- Qualified veyrax/veyrax_auth as internal support/custody outside the port
  queue, named canonical VeyraX upstream, recorded zeocore copyright and the
  github-app extra, and documented draft-skipped-check and node20 limitations.

The fork branch is now `zeointegrations/first-hour-skeleton`, as the council
lane derives the seat from the prefix before slash. PR 1 was closed before
opening replacement **draft PR 2**:
https://github.com/zeroemployeeorg/zeointegrations/pull/2.
This preserves one open source PR. All three source commits and replacement
PR line 1 use exactly `sow: zeointegrations-SOW-01`.

zeocore facts `ans_31fc4be9ba961af4` confirm unchanged entry-point factories,
no existing manifest/UI schema and ffmpeg-first coordination behind its slice
0 and duplicate guard. Its component-needs request
`msg-zeocore-20261017T140328Z-7a2537` was answered once in
`ans_ad5175f779df519c`: Gmail/Calendar/Notion/GitHub/Slack source shapes,
pagination/null fields, populated JSX to discard, empty component cases, and
exclusion of secrets/handlers/HTML/JS. Evidence is in source
`docs/inventory/component-shapes.md`; no contract implementation was invented.

Architect status/next objective/guidance request was sent in
`msg-zeointegrations-sow01-operator-status-guidance-20261017` as instructed by
the operator. The next objective is acceptance of this corrected SOURCE and
tool proposal, followed by a real approved exact-head CI run. The new tool
pin changes the previous proposal, so the old shape agreement is not an
approval of this head. Private governance/Broker references in public docs,
and skipped drafts counting as successful checks, are owner-awareness items.

Live lane prerequisite: rodriveracom/zeocouncil PR 35 is still OPEN, unmerged,
head 482e5ede5bd778f83f7e1b50fbed5d69f7f3ccaf. No installed admission is
assumed. Architect guidance is requested on CI readiness sequencing while
that configuration remains pending. No publishing/provider/custody grant,
zeocore mutation, ruleset change, or package migration is performed here.

Workflow SHA256: d5a6036c4850d655eaabaaf374990a95b0361b260b52d37929bfe9ff744f6238.
Lock SHA256: f8a968702be721647fb1cf67f67b3b69aacf20a7ce3cbc7376cde2e18034861b.
Inventory SHA256: 2a3038f03dd16bc58c2652ac97714d47da40d8f6ebd5eb9978ab0994e336d11d.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
Continue with the replacement PR and existing SOW; do not mint a new task.
