---
sow: cold-start-project-containment-repair
n: 2
schema_rev: 17
project: zero-employee
incarnation: 6dd2db2c
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 1
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Integrated runtime PR #78 exact head f2ac11a604f633d56353b9832b75f2396f39bceb is hosted-green and preserves all four owned blobs; independent exact-head QA and its durable filing remain open."
next_three_acts: ["independent QA completes adversarial and integration gates at exact f2ac11a604f633d56353b9832b75f2396f39bceb", "reviewer files a durable exact-head SOW and PR", "Principal accepts or rejects only integrated head f2ac11a604f633d56353b9832b75f2396f39bceb"]
restaufwand: "independent exact-head QA; durable reviewer filing; Principal acceptance"
issue_first: true
genre: sow
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-cold-start-project-containment
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-cold-start-project-containment
branch: stream/cold-start-project-containment/runtime-01
last_host: matormini-01.local
last_head_sow_repo: c5ac381e8e46ce5646aeb2a882044c7596bd69a6
last_head_work_repo: f2ac11a604f633d56353b9832b75f2396f39bceb
done_when: "integrated runtime PR #78 exact head passes byte-identity, full integration, hosted, and independently filed QA gates"
ledger:
  - claim: integrated-head-preserves-four-owned-blobs-byte-for-byte
    state: HELD
    commit: zero-employee@f2ac11a604f633d56353b9832b75f2396f39bceb
    check: "git diff --name-status 92935d9cba2113b2070dc68663f0b9e7264227fb f2ac11a604f633d56353b9832b75f2396f39bceb -- src/zero_employee/cli.py src/zero_employee/cold_start.py tests/test_cold_start.py .release/cold-start-project-containment.md -> empty; blob IDs match pairwise"
    gate: "independent exact-head QA pending"
  - claim: integrated-head-hosted-gates-green
    state: HELD
    commit: zero-employee@f2ac11a604f633d56353b9832b75f2396f39bceb
    check: "PR #78 headRefOid equals f2ac11a604f633d56353b9832b75f2396f39bceb; python, go, macos-unit1, and zeo SUCCESS; zeo-deep-governance expected SKIPPED"
    gate: "independent exact-head QA pending"
---

# Cold-start project containment — SOW-02 integrated-head handover

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Why SOW-02 exists

SOW-01 correctly bound its evidence to repair head
`92935d9cba2113b2070dc68663f0b9e7264227fb`. PR #78 subsequently advanced by
merging current runtime `main`, so that head is no longer the candidate an
acceptance act would merge. This revision annotates the changed review target;
it does not edit or retract SOW-01's testimony.

PR #78 now points at `f2ac11a604f633d56353b9832b75f2396f39bceb`, a two-parent
merge whose first parent is the repair head `92935d9c...` and whose second parent
is current main `dbfddcf4f8ff7bb69cf738fbb269f75211f68439`.

## 2. Four-path byte identity

The scoped diff from `92935d9c...` to `f2ac11a...` is empty for all four owned
paths. Pairwise blob IDs are identical:

- `src/zero_employee/cli.py`: `cfe9103cb3ea6025d198b9b4a9f63acde0965897`
- `src/zero_employee/cold_start.py`: `5609f86c58a6d903d045303a79ce829beaaa528d`
- `tests/test_cold_start.py`: `2c72a3f9414043d71f4726fbe290dea5488ca09e`
- `.release/cold-start-project-containment.md`: `fef0640e498f7361dfb5695ae6555e814b146239`

This proves integration preserved the reviewed implementation bytes. It does not
substitute for an integration gate, so independent QA is separately rerunning the
behavioral suite against the merge head.

## 3. Inherited main delta

The exact first-parent-to-merge delta brought from `main` is:

```text
A .release/production-admission-bootstrap-repairs-p0-forward.md
A .release/production-admission-bootstrap-repairs.md
A .release/production-admission-runtime-build-identity.md
M app/ZEOPlayground/Experience/Summoned.swift
A app/ZEOPlayground/FirstRunStore.swift
A app/ZEOPlayground/FirstRunView.swift
M app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift
M app/ZEOPlayground/Meeting/MeetingCapture.swift
M app/ZEOPlayground/Meeting/MeetingLibraryView.swift
M app/ZEOPlayground/Meeting/MeetingView.swift
A app/ZEOPlayground/Meeting/MeetingWorkspace.swift
M app/ZEOPlayground/Meeting/RecordingCompanion.swift
M app/ZEOPlayground/Voice/VoiceReply.swift
M app/ZEOPlayground/ZEOPlaygroundApp.swift
M app/ZEOPlayground/render-evidence.sh
M app/ZEOPlayground/test-playground.sh
A app/ZEOPlaygroundTests/FirstRunStoreTests.swift
M app/ZEOPlaygroundTests/RecordingCompanionTests.swift
M app/ZEOPlaygroundTests/VisualEvidenceRenderer.swift
M cmd/zeo/actor_test.go
M docs/actor-lifecycle.md
A docs/reviewer-evidence/zeo-app-ada-2027/first-run-dark.png
A docs/reviewer-evidence/zeo-app-ada-2027/first-run-light.png
A docs/reviewer-evidence/zeo-app-ada-2027/meetings-empty.png
A docs/reviewer-evidence/zeo-app-ada-2027/meetings-failure.png
A docs/reviewer-evidence/zeo-app-ada-2027/meetings-populated.png
A docs/reviewer-evidence/zeo-app-ada-2027/meetings-processing.png
A internal/buildidentity/buildidentity.go
A internal/buildidentity/buildidentity_test.go
M internal/lifecycle/admission.go
A internal/lifecycle/admission_capsule.go
M internal/lifecycle/admission_reservation.go
M internal/lifecycle/admission_reservation_test.go
M internal/lifecycle/admission_test.go
M internal/service/coordinator.go
M internal/service/launchd/launchd.go
M internal/service/launchd/launchd_test.go
M internal/service/production_admission_test.go
```

None of those inherited paths overlaps the four cold-start-owned paths.

## 4. Hosted ground and closed effects

At exact `headRefOid f2ac11a604f633d56353b9832b75f2396f39bceb`, runtime
PR #78 reports Python, Go, macOS Unit 1, and ZEO SUCCESS; deep governance is
expected-skipped. The prior release-fragment false-green is not repeated: hosted
Python passed against the actual merge diff.

No production, provider, service, registry, ruleset, merge-to-trunk, or canary
effect was performed by this stream. The branch integration merge was performed
outside this stream; this act only read and recorded it. Acceptance remains held
until independent QA files its exact-head verdict durably.

Resume at runtime PR #78 exact head
`f2ac11a604f633d56353b9832b75f2396f39bceb` and SOW-02.

All decisions and ruling requests from this session are durably filed: yes.
