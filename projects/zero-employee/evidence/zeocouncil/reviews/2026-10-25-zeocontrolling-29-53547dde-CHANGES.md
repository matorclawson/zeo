Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #29 (council reports v3) at 53547ddeabc1d28368779902a873b0e3387526c6, base fbbbee2. 2026-10-25T03:35:14Z. Council-delegated read of the full diff (12 files). Gate pr29-53547dde-make-verify.log sha256 4babc236 (matched): DIRTY 0/0, EXIT 0, 109 ok. Precheck PASS. The plan comments K1-K7 (03:29Z) post-date the head (03:18Z), so none were taken yet.
DISPOSITION: CHANGES.
- P1-1 silent zero: with --requests absent or unreadable, the slot history is 0/0/0 (v3.go:250-256), rendered as "none requested of this project" with no unknown, and the verdict can be ON TRACK; a test pins this (v3_test.go:80-82). An answers ReadDir error (v3.go:276) is not a gap.
- P1-2: the verdict (v3.go:520-584) never reads Unknowns, so ON TRACK is possible while the merge, commit, SOW or records reads failed. Any unknown that feeds a verdict input must make the verdict UNKNOWN or AT RISK (plus K1).
- P2 last merge: gh pr list --state merged --limit 1 returns the newest-CREATED merged PR, not the newest merged (live counter-example: zeoapp #116 vs #115); sort by mergedAt.
- P2 receipts: the head is cut to 8 characters and HasPrefix-matched (render3.go:66; an empty head matches anything); require 40-hex equality and a 64-hex sha; escape host, exit and dirty.
- P2 injection: next_deliverable, goal and SOW fields are rendered raw (render3.go:88, 151, 194), so embedded newlines can forge a Verdict line or headings; escape them or reduce them to one line.
- P2 SOW read: every API error becomes "no SOW found", feeding SILENT (v3.go:401-409, 457); no ref is named (K2); the URL is unpinned blob/main.
- P2 statedDate: any ISO date anywhere becomes the due date, and OFF TRACK then claims "no delivery evidence" without checking any.
- P2 evidence walk: walk errors and the 20000 cap are silent; the absolute /Volumes path is printed (K3).
P3: undocumented branches (never-answered SILENT; no-activity AT RISK); the "24-48 h band" text when quiet over 48 h; 48h and 7d literals outside the threshold block; escalate (time.Now, no checkpoint-age check, a fixed "-silent" id that sends once ever, projects without a checkpoint skipped silently); an unstable sort.
The dry run (pomar, 03:17Z) predates this head; it is honest on 4/4 missed slots and 28 h since merge, but "what blocks" is only implied.
