---
sow: episode-004-final-integration
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: 20260824-episode-004-final-integration
created: 2026-08-24
updated: 2026-08-24
supersedes: a
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-004-final-integration-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-004-final-integration-20260824
branch: stream/episode-004-final-integration-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: 119111df
issue_first: true
done_when: "one final Episode 004 MP4 has a full-duration contact sheet, measured BGM fade evidence, visible Quackster mouth-frame proof, no dead-URL audit, zeppelin placement/text proof, and operator-eyes acceptance"
restaufwand: 2
standdown_cause: GATE-CLOSED
standdown_ground: "the operator requested a CRT-bezel corrective successor to the zeppelin Phase 2 work; final rendering remains gated on that SHA"
next_three_acts:
  - "read and integrate the corrected CRT-bezel zeppelin commit"
  - "provision the fresh worktree through the repository-supported media/bootstrap route and run all targeted checks"
  - "generate one full MP4 plus contact-sheet, audio, mouth, URL, and zeppelin evidence before operator eyes"
ledger:
  - claim: music-tail-and-genuine-quackster-mouth-dependencies-integrated
    state: SHIPPED
    commit: ducktyper@119111df
    check: "git show --stat fab8a4d1 119111df plus `rg '<(image|foreignObject)|data:' packages/assets/src/assets/quackster/quackster-mouth-{closed,mid,wide}.svg` -> empty; `rg 'mouth-(closed|mid|wide)'` finds registry/type/kinematics routes"
    gate: "genuine-SVG static integrity and integration trace"
---

# SOW 02 — Two dependencies integrated; CRT-bezel successor gates final render

## Delta from SOW 01

The music-release commit `337ae52e` and Quackster mouth recovery commit
`4af627d2` arrived as descendants of the clean `origin/main@89436570` base and
were cherry-picked without conflict. Their integration commits on the final
branch are `fab8a4d1` and `119111df` respectively.

The music path now extends only a final authored, already-fading segment across
the quiet outro lead-in and reaches silence at the shared CTA voice start. The
existing speech-window ducking remains multiplicative. The Quackster registry
now contains `mouth-closed`, `mouth-mid`, and `mouth-wide`; each file is a real
SVG with no embedded raster marker under the static gate. Character timing keeps
using active speaker word timing, so the final frame proof must demonstrate that
the actual episode resolves the new variants rather than merely that the
registry imports them.

## Gate still closed

The initial zeppelin Phase 2 commits (`d2e3e540`, `52596118`) are deliberately
not integrated. The operator required a CRT-bezel corrective successor. That
visual correction can change screen legibility, occupancy envelope, and final
prop identity, so rendering against the prior version would consume a production
render on an artifact the operator already rejected.

## Verification limitation surfaced

Targeted workspace test commands currently resolve no `vitest` binary in this
fresh worktree. This is a provisioning defect, not a passing test result. The
next act will invoke the repository-supported bootstrap/media provisioning route
before any final check or render, so fonts/music/media resolve under the same
environment that produces the MP4.

## Resume pointer

Integrate only the corrected zeppelin successor. Then provision the worktree,
trace each row of SOW 01’s acceptance table through source, regenerated
materialized IR, and final MP4, and request operator eyes/ears with the exact
evidence paths. No production render occurs earlier.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
