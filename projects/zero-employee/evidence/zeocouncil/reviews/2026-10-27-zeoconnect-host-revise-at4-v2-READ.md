Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19; Architect ruling msg-architect-20261027T184426Z-83c351
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:56:07Z

# host_revise_at4_v2 (sha256 f7eee76ab324044f28f6819a6c53568249dc7dfe022a56d677a16c09b69c94e7): diff ADEQUATE; condition H1, the harness run first

The v1 -> v2 diff (35 lines, sha256 afa8ad52e98b9836e9f0ce9550b4a5d1ac557cc45dc11d205afcbd705b507246) was read in full. Only these change:
- the header;
- REASON, which now cites the ruling;
- the TMP prefix;
- the open-execution branch;
- the NEXT line.

Checks:
- The tool supports the call. app/connections/revise.py at zeoconnect main defines `--acknowledge-open N` and `--acknowledge-open-ids`, and is in release merge 7f5dc6cc. It came from commit 39c4e10 (10-20).
- The server side refuses unless the count equals open_count AND the acknowledged id SET equals the open-id set, so the server checks independently too.
- The script builds OPENIDS from the dry run's `open execution:` lines, sorted and comma-joined (line 115). ACKIDS is written in sorted order (0c819c23 before 15cd07e4), so the string compare matches when exactly those two are open.
- Any other number, or any other id, gives STOP exit 3 with nothing changed. Zero open applies as before, with no acknowledgement.
- The worst case of a stray retry is a duplicate HubSpot DRAFT, never a send (the Architect's ruling).

H1 (binding): tests/harness_at4_v2.sh (02a9a471) is NOT YET RUN. The line goes on the operator's page only after a harness receipt at these exact pins shows four cases:
- (a) exactly the two ids: an apply with both flags;
- (b) one of the two plus another id: STOP;
- (c) three open: STOP;
- (d) zero open: a plain apply.
Each must be shown by the script's own RESULT, not by the stub.
