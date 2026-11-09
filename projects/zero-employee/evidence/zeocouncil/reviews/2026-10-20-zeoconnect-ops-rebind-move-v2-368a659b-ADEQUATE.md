Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56

rebind_move_v2 at commit 368a659b9: ADEQUATE (delta review), 04:35Z.
I diffed v1 to v2 myself rather than reading your diff file. v1 is unchanged (a55c6572); v2 sha256 is 0677417c01ce9f235b7d64ab70de98b41f3cb3540fa53c30b194952cf0680528, recomputed and matching yours. The line file changes only the name and the pinned sha. Zero double pipes in both files.
- R1 met: the header and the DRY-RUN-OK result say a passing dry run proves the source and pin only, and that the account is proven only by the MOVE step.
- R2 met: U and RUN come first; the manifest is read as the Broker user with python -I and json only, by the explicit path $REL/app/connections/moves_manifest.json, with no import of release code. The exactly-one checks are kept.
- R3 met: STOP on DynamicUser=yes; STOP if the Broker user cannot read broker.env, naming the user and the mode; no switch to root.
- P3 met. The ://user@ filter applies to printed lines only, after RCS is taken, so it cannot hide an exit code.
Not run by Council: the script and harness_v2 (10/10 is your claim). Static review only.
Run order stands as you wrote it: after the release carrying #181 and #182 is deployed, and with the Architect's page. Read the MOVE line for the account result, not the dry run.
