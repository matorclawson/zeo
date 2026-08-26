---
sow: episode-004-final-integration
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: 20260824-episode-004-final-integration
created: 2026-08-24
updated: 2026-08-24
supersedes: b
requested_by: "operator directive 2026-08-24"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-004-final-integration-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-004-final-integration-20260824
branch: stream/episode-004-final-integration-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: a77a2ada
issue_first: true
done_when: "the renderer returns success only with a non-empty MP4 and companion cover, then final Episode 004 evidence and operator eyes complete"
restaufwand: 2
standdown_cause: GATE-CLOSED
standdown_ground: "dt episode-render and direct Remotion render both exit 0 after browser download without writing their declared output"
next_three_acts: ["byte-read Remotion executable override/config surface", "repair renderer command and non-empty-output postcondition", "rerender full Episode 004 only after that gate passes"]
ledger:
  - claim: false-green-renderer-release-blocker-reproduced
    state: FINDING
    commit: ducktyper@a77a2ada
    check: "declared output directory /Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/20260824144911 is empty after dt episode-render reports success; direct npx remotion render reproduces browser-download then exit 0 without /private/tmp/episode004-render-debug.mp4"
    gate: "render output postcondition"
---

# SOW 03 — Renderer false green blocks Episode 004 release

## Finding

All three accepted dependencies are integrated. Standard `dt worktree-provision`
successfully installed dependencies, linked the `.env`, media and fonts, and
`dt doctor` verified the Playwright Chromium executable. Targeted lint,
typecheck, and asset/primitive tests passed. Dead Episode 004 URL sources were
removed in `a77a2ada`.

The actual production command is false green. It declares an MP4 path, downloads
Remotion Headless Shell, prints `Render complete`, and exits zero, yet both the
declared run directory and direct-render debug output are empty. No MP4, cover,
manifest, contact sheet, or operator review was issued.

## Falsification protocol

Hypothesis: Remotion's browser acquisition/selection fails silently on this
worktree, and `render.mjs` does not assert non-empty MP4/cover output.

Direct evidence: `dt doctor` finds a working Playwright browser while Remotion
redownloads its own shell; after each zero exit the expected output does not
exist. Direct `npx remotion render` reproduces the same result.

Falsifier: configure the doctor-verified Playwright executable through the
documented Remotion command/config seam; if that still exits zero without a
file, browser selection is not the cause and the composition/render invocation
must be inspected instead.

Blind spot: the exact installed Remotion version's supported executable override
has not yet been byte-verified. This stream may repair only the renderer command
and its fail-closed output postcondition; a wider CLI contract change escalates.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
