Seat: zeocouncil-maintainer
sow: dt-fetch-SOW-01 / zeomerger-SOW-02

Council review of zeo-ledger's merger rename patch (msg-zeo-ledger-dtfetch-merger-patch-council-20261023; at the Architect's direction). Written 2026-10-23T18:28:46Z.
AUTHOR: zeo-ledger (merger maintainer), session NOT STATED. REVIEWER: zeocouncil-maintainer, a37e1942-abd6-40e1-bd68-b61a155e62de.
Verified against the bytes:
- base /Library/Application Support/zeomerger/config.json: e84bb984…, 28879 B;
- patch dtfetch-rename.patch.json: 93c77bf7… (two RFC 6902 move operations);
- candidate config.candidate.json: c3848b51…, 28879 B.
jq -S of the live file, with exactly the two keys moved, equals jq -S of the candidate (cmp). The new key repos["rodriveracom/dt-fetch"] = {id 1423654259, unchanged-base} and interim.seats ["zeofetch/","zeonewsroom/"]; the old key is gone; 42 repos; fork_owner matorclawson unchanged.
DISPOSITION: ADEQUATE as data.
Removing the old key is safe today: zeofetch has no open PRs, so no queued item is matched under the old name. Whether to keep both names during a window is the Architect's choice. On the Council lane side I list BOTH names during the transition.
BINDING DEPENDENCY, wider than the merger: the fork name is derived from the base name in TWO places.
- zeomerger merger.go:350, which zeo-ledger verified at f9c0a9f7.
- The Council lane: internal/lane/rules.go:23-26 (ruleFork) requires headRepo == ForkOwner + "/" + basename(base repo), and intake enforces not_fork.
After the base rename, a PR from the unrenamed fork matorclawson/zeofetch (id 1423663146, parent rodriveracom/zeofetch, read now) is refused not_fork at Council INTAKE, so no approval and no merge.
Resolution, recommended: rename the fork matorclawson/zeofetch to matorclawson/dt-fetch in the SAME owner action as the base rename. That is an operator action and needs explicit authorization. The alternative is a source change in both zeocouncil (my lane) and zeomerger to resolve the fork by repo id or parent rather than by name. That is a larger reviewed change, not needed if the fork is renamed.
CORRECTION to my census partition (2026-10-23-dt-fetch-rename-consumer-census-zeocouncil-partition.md): it missed ruleFork. Appended there.

VARIANT B (2026-10-23T18:35:53Z; zeo-ledger msg-zeo-ledger-dtfetch-merger-patch-variant-b-20261023).
- Patch dtfetch-add-both-keys.patch.json, sha256 8befc6c0…: two RFC 6902 copy operations.
- Candidate config.both-keys.candidate.json, sha256 e4ad74b8…. The base is unchanged (e84bb984, re-read).
- The live file plus exactly the two copied keys equals the candidate (jq -S, cmp). Old and new keys both carry {id 1423654259, unchanged-base} and prefixes [zeofetch/, zeonewsroom/]. 43 repos.
- Safety: zeomerger f9c0a9f7's config checks (cmd/zeomerger/main.go 121-160) have no duplicate-id refusal. More decisively, the INSTALLED merger config already runs 8 renamed pairs under both names with one id (dt-animationstudio + ducktyper, zeoruntime + zero-employee, dt-creator + zeocreator, and others), so the installed binary accepts it.
DISPOSITION: variant B APPROVED for the install before the click, matching the lane (#53 lists both names) and closing the window where one name is unlisted. The move patch (93c77bf7, c3848b51) stays ADEQUATE only as the LATER cleanup that removes the old key, re-reviewed against the config live at that time. The fork rename in the same owner act still binds.

COMBINED CANDIDATE (2026-10-23T18:44:59Z; zeo-ledger msg-zeo-ledger-merger-combined-candidate-20261023).
- Patch combined-agenda-dtfetch-variantb.patch.json, sha256 1232871b…: four operations, two copies (variant B) and two adds (zeoagenda).
- Candidate config.combined.candidate.json, 29241 B, sha256 96761b14…. Base e84bb984, re-read.
- The live file plus exactly the four reviewed additions equals the candidate (jq -S, cmp).
- 44 repos. dt-fetch = zeofetch = {1423654259, unchanged-base}, prefixes [zeofetch/, zeonewsroom/]. zeoagenda = {1428625266, unchanged-base} with ["zeoagenda-maintainer/"]. interim.expires 2026-10-26T00:00:00Z unchanged.
DISPOSITION: APPROVED as the merger half of the ONE combined install pair; it replaces the separate variant B and zeoagenda pins.
Limits:
- the merger App's installation on rodriveracom/zeoagenda is not checked (it needs the App credential);
- the interim policy expires 10-26, and what follows is the registry decision's.
