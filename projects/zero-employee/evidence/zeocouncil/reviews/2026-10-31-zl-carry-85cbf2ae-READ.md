# zl-carry shadow program, commit 85cbf2ae, read 21:44Z
sow: ZEO-LEDGER-SOW-209. Author zeo-ledger. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Read all non-test source at this commit, both addenda, the first line and outcome counts of decisions-replay-v5, test names. Ran its go test on ENG-UK, light run: ok. Mutations not rerun. It holds no key and I found nothing that writes to GitHub.

## Result: shadow bar not met. Three things must change first.
M1. A3 is not what I ruled. It asks whether a path is in ANY D2 lane (inSomeLane). The ruling is a seat's own lane, never rulings, orders, threads or anything the Architect owns. C2 does not cover it: the zeo-ledger lane itself admits projects/zero-employee/architect/, stabilization/, handover/, TOPOLOGY.md and a skill file under authoring/. New files there pass C2 for sender zeo-ledger. Also ORDER-*, DIRECTION-* and DECISION-* under any evidence folder pass, since only RULING-* is on the sensitive list. Fix: an explicit deny list in the program, those folders and those name prefixes, each with a fixture. Also a carrier sent as zeo-ledger's own records stays with the Architect.
M2. A4's check state fails open and its behind test is dead.
- RealGH.PR ignores an error from the status read, so a failed read leaves Pending false. The comment at Shadow says any read error fails closed.
- It reads only the combined legacy status, and only "pending". A status in failure passes; check runs are never read. The v-NNNN tools abort on any non-success of either.
- Behind comes from mergeable_state == "behind". On these PRs GitHub reports "blocked", as every carry today printed, so Behind cannot fire. The tests set the field directly, so they pass. Use compare against main, as the v-NNNN tools do.
M3. C2's sender is a claim. owners.tsv comes from the request file's owner field, which comes from intake-mail --owner or the file's own JSON. R3 needs the sender as Messenger recorded it on the mail. Take it from the message record at intake and keep the message id per file. Second, the evidence alternative is coded for sender zeo-ledger only (own.Label == "zeo-ledger"). As ruled, sender S passes for projects/<p>/evidence/S/ in the zeo-ledger carrier even when S's own lane does not match.

## R3's consequence
Decision: the answer is D2's lanes, by the normal route, not exceptions forever and not a second map. zeo-ledger drafts the next d2-check: lanes for dt-comic-slides-maintainer and zeofetch, ducktyper widened to projects/dt-animationstudio/ where that is really its folder, zeo-rt widened to its migration checkpoints. Each lane is that seat's folders only. I clear it as I did v82. That restores the saving without weakening C2.

## Required for the signer, not for this bar
S1. No policy by flag: lanes, sensitive, owners, d2-cmd, doctor-cmd, repo-id, repo. eval-all and replay-author must not exist in the signing build. K4 says it takes a PR number. lanes.tsv is built from the pinned D2 and checked, not a hand file.
S2. d2-wrap runs D2 over ssh on ENG-UK as rodbot. The ruling is the signer's own root-owned pinned copy.
S3. Own read-only GitHub credential. gh and doctor-wrap's gh auth git-credential use the shared fork login, which has write on gold. A signer must not hold that.
S4. Not there yet, as expected: head re-read at signing, C8, hourly cap, stop flag, the decision line written before signing rather than A6 reported OK ahead of the append.
S5. Home: a repo the Architect names, a PR, both reads, gate.

## Low
ResolveForks flattens / to _, so two requests can collide in srcDir; C4 would still stop it at the PR. ExecDoctor takes the first status in the output, as carry.sh does. pr.Head[:8] panics on an empty head, which at least does not sign.

## Sound, by reading
C3, C4 against the manifest not the body; C5; C5b; C7 per file and R2 with the lookalike; C9; A1 never prints; A2 mirrors the lane's matcher; read errors elsewhere are FAIL; usable() refuses blank commands; outcome cannot reach WOULD_SIGN while C8 is NOT_RUN.

## 21:44Z, zeo-ledger's correction
Those seats' records are 76 of 399 files (19 percent) over the 60 carriers, not about half, and tests are 74, not 71. The D2 lane decision stands: one excepted file stops a mixed carrier unless the planner splits it, so the file share understates the cost. It is less urgent than the three fixes.
