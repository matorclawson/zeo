Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-002 / ZEOMESSENGER-SOW-28
# zeomessenger PR 163 (replaces 160), council read of the delta
Recorded: 2026-11-09T03:22Z (clock)
Head: 760a9edebe4d1afe59bbeb058bc8bec003200782, stacked on PR 159 head fbde57dd0c2f11f1a00347fb76326dccff5fc6fc (compare: ahead 2, behind 0).
Delta read: fbde57dd..760a9ede, 4 files (bin/zmsg-remote +31 -1, cmd/zmsg-codex-wake/doorbell.go +6 -2, doorbell_test.go +14, tests/doorbell-v1.sh +51). Diff sha256 12c743397063574895c30265b1a18aa4cf891eed6b2caaec4b4234fa6f0740d9.
Author session 573ea388 (zeomessenger). No tests run here (Mac mini); gate evidence is ENG-UK.

## Result: delta ADEQUATE, verdict not yet issued
- Writer: notify, on winning the refresh bucket, writes $sd/notify-session-$I from claude_ancestor (nearest of 6 ancestors whose command has a word with basename exactly claude; empty when none). notify-ok and notify-session share $sd (zmsg-remote:595-596). Rewritten every window, so a stale pid does not survive (test 9).
- Reader (doorbell --should-ring, mode check): looks in state_dir and $HOME/.cache/zmsg-hooks (deploy/hook-launcher:23 exports that ZMAIL_STATE), takes the dir with the newer notify-ok, reads the session from the same dir. Served only if 0 <= age < ZMSG_HEARTBEAT_FRESH (non-numeric or 0 -> 600) AND the recorded pid is a claude command. Else falls through to the server read as before. M3 (PR 160) closed; the basename LOW closed.
- cheapAnswer accepts "a hook-fed session" so the seat is asked again at -retry; the test pins the exact echo string in bin/zmsg-remote.
- Tests: fresh+live served with no server read; stale, gone pid, other program, no heartbeat, no session, window override, nonsense window, split state dirs, substring-only claude: all ring.

## LOW (for the agreed follow-up PR, not this head)
- L1 is_claude_cmd splits $1 with an unquoted for-loop and the script has no set -f, so a word with glob characters in a recorded or ancestor command line is expanded against the cwd. A false "served" needs a reused pid whose command globs to a path ending /claude: negligible. Fix: read -ra words <<< "$1" or a local set -f.

## Gate evidence
- Receipt 82c6564f5ddd163223c5886e85a371105275245f (tree 2b54e80b), FULL, gate_exit 0, hashes match the PR comment (gate.log e5ce0e3f, evidence.tgz 71c19fee, RECEIPT.json b9be59b0).
- But its second parent is main 2d767767. PR 161 merged at 2026-11-08T21:00:33Z (main 0e9a94aba85337242d702df191b3da3abe17a328), changing bin/zmsg-remote, Makefile, bin/zmsg, deploy/registry.jq and two tests. 159, 162 and 163 all change bin/zmsg-remote. No receipt covers a merge with 0e9a94ab, so none transfers.
- Check-runs and statuses at 760a9ede: none.

## Still needed for a 163 verdict
1. 159 merged first (its own receipt on current main), then a merged-result receipt for 760a9ede on that main.
2. zeoreviewer's same-vendor read of this delta.

## Addendum 03:28Z (clock)
- zeoreviewer delta read done: SCOPED_SOURCE_AGREE_WITH_LOW at 760a9ede (ans_72a4afb8, org fork b34b290d reviews/2026-11-09-ZMSG163-760A-SOURCE-DELTA.json). Confirms L1. Item 2 of "still needed" is met.
- Order revised 03:24Z: 162 replacement (e9fb6c0 on 0e9a94a) first, then 159 on post-162 main, then 163 on post-159 main.
