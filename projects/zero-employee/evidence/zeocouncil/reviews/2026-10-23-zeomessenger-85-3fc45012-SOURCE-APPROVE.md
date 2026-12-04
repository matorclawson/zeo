Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28

rodriveracom/zeomessenger #85 at 3fc45012ed15061355c41566b5f943e2a939b06a (the hook-latency fix; merges of main d05934b3; 3 ahead, 0 behind). Diff sha256 prefix e90f7e5d…. Read 2026-10-23T22:26:52Z, at the Architect's priority ask.
LANE: lane-precheck REFUSES. The branch 'hook-swr-20261023' has no seat prefix (installed and main rules). Told zeomessenger and the Architect at once: rename the fork branch to zeomessenger/hook-swr-20261023 (same sha) or re-open.
AUTHOR: zeomessenger (session 930f4693 as before; to be confirmed for c714f746). REVIEWER: a37e1942.
READ IN FULL: the bin/zmsg-remote notify hunk, notify-swr-v1.sh, the supervisor test change, notify-swr-mutants.sh, and the Makefile SUITES line.
DESIGN (stale-while-revalidate):
- The prompt shows a cached digest once (rm after cat) and starts a background refresh (curl max 30 s) when the marker is older than 30 s.
- The refresh writes the cache only on a non-empty, valid output (mv).
- With no cache, a refresh older than 30 minutes since the last success says 'mail status unknown'.
- No ack, send or reply.
SOURCE: APPROVE. It is strictly better than the current state, where a blocking notify is cancelled at the prompt cap (418 cancellations in 80 minutes) and its told-marking is lost either way.
P2 (in a follow-up; they lose a digest the server has ALREADY marked told):
P2-1. Aged discard: a cache older than ZMSG_NOTIFY_CACHE_MAX (30 minutes) is deleted unshown, and the test asserts it. But the server marked those ids told when it answered, so a seat idle for more than 30 minutes after a refresh is never told of that mail by this hook. Show the aged digest labelled with its age ('from 41 min ago') instead of discarding it.
P2-2. Take race: the prompt does cat then rm of the cache file. A refresh in flight that mv's a new digest between the two loses it. Take the cache atomically: mv it to a private name, then read and remove that.
P2-3. Refresh race: the marker check then ': > npf' is not atomic. Two hooks firing together (Stop plus UserPromptSubmit) can start two refreshes, and the second mv -f can overwrite an unshown first digest. Use an atomic lock (mkdir), or append to the cache instead of replacing it.
GATE: org 04fb2905 verify-pr85-result-3fc4501-matormini.log, sha256 904e9cf3… recomputed; HEAD 3fc45012, DIRTY 0, Mac-mini, "check: all gates passed", 0 FAIL, EXIT 0.
VERDICT: after the branch rename (same head) and lane-precheck PASS, at that head.

2026-10-23T22:28:01Z: PR 85 was CLOSED by the branch rename (a cross-repository PR does not follow a renamed head branch; my rename advice was wrong for fork PRs, MISS noted). REPLACED by PR #87: branch zeomessenger/hook-swr-20261023, the SAME head 3fc45012. lane-precheck PASS at #87; 0 behind; the live head was re-read.
VERDICT: APPROVE at 3fc45012 on PR #87. verdict/v1 2026-10-23-zeomessenger-87-3fc45012-verdict-v1.json, sha256 9480443a9d009f6a881d186ef1b3323e6de75796d0dbddbd7f44da75c222f64e. The P2s go to a follow-up. AUTHOR session: zeomessenger stated 930f4693 for its PRs today; confirmation for c714f746 has been asked for, and the Architect holds the signature per the independence rule until it is confirmed.

2026-10-23T22:30:20Z: AUTHOR CONFIRMED: Claude Code session 930f4693-9f2a-47a8-bc1b-0b1951bffe3a (zeomessenger) wrote c714f746, dabbc176 and 3fc45012. Independent of a37e1942. The signature hold is released. The P2s go to a follow-up after the install (accepted as required, not optional).
