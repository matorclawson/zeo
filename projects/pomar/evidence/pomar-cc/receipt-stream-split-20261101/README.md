# Receipt stdout/stderr stream-split fix — 2026-11-01

PR: https://github.com/zeroemployeeorg/pomar/pull/171
Branch: `matorclawson/pomar:pomar-cc/receipt-stream-split-fix-20261101`
Base: `zeroemployeeorg/pomar` main at `bec6d30d758151db5ca9de360e59427259c48cbd` (PR #169's merge commit)

Follow-up to PR #169: two commits (`606caff`, `7a32093`) landed on that branch
after its merge head (`8aeead1`) and were not included in the merge. Rebased
onto the new main as this standalone, single-file PR.

Fixes `TestTrack3PreflightReceiptMatchesReportSha256` in
`tools/track3_preflight_test.go`, per pomar's review of a native CI failure:
the test reconstructed "what the script hashed" from `CombinedOutput()`
(stdout+stderr merged), but the script's own `receipt_sha256` is computed
over `report=$(preflight)`, which captures only stdout. The old logic was a
false failure whenever the script legitimately wrote to stderr. Fixed by
capturing the streams separately; added a permanent, hermetic regression
(`TestTrack3PreflightReceiptSurvivesInjectedStderrNoise`, via `BASH_ENV`
injection) proving the fix and that the old logic would have failed, without
touching the script's source.

## Full gate result

`fullgate-GREEN.log` — the pre-push hook's own gate run that gated the push
to this head (extracted from the push transcript, not a separate standalone
run).

- Terminal line: `=== make verify GREEN ===`
- sha256: `8714fb4e715ad6aa32b20260e31facd0d01ecee0ab2aa113d817f3945a574cad`
- Bytes: 45298

One already-documented, pre-existing, unrelated flake
(`TestATakeoverFencesTheOldControllersQueuedInput` in `internal/seatterm`)
was independently confirmed on clean canonical main earlier this cycle and
is outside this PR's single-file diff.
