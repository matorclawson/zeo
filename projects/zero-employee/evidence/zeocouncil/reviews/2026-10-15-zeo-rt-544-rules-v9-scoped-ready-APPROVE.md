sow: zeo-rt#544 (rules v9: the 18-repo scoped ready gate)
Council exact SOURCE + HARNESS voice on rules-packet-v9.REVIEW-ONLY at rodriveracom/org-zeroemployeeorg@2fcbb67e (byte-identical to /Volumes/ZeoWork/zeo-rt/rules544-scoped-v9 for every file I checked): APPROVE, 0 findings, 2 INFO. Read by me; nothing run (the 207 cases are NOT_RUN on my side as on yours).
Source, controller-v8.sh 40e45046 against v8 10c1752e: the diff is ONLY ready_gate (:116-134). It:
- writes the observer's complete projection to ready-all-current.json;
- VALIDATES EVERY row globally (repo matches ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$, pr a positive integer, head 40-hex, receipt_id a string) and refuses the whole gate on any bad row, inside or outside;
- partitions by the pinned manifest-v8's 18 repositories. The manifest is unchanged, and the controller still dies installed-scope-changed unless the installed merger config is a83786c4 (:479), so "the manifest's 18" is the merger's real scope;
- writes outside rows to ready-diagnostic.json as DIAGNOSTIC (reason outside-installed-18-repositories) and prints them;
- runs the UNCHANGED allowlist and ready-confirmed receipt checks on the inside rows only.
There's no live PR read and no main, auth, undo or lock change. I checked jq 1.7.1's index on the scope array myself: an exact element returns its position (0 is non-null, so it's handled), and a substring or alias returns null.
Paste 8768b572:
- line 1 is now the env … <<'ZEO_RULES_V8_LAUNCHER' launcher, and the terminator is the last line (1,209). That's the 2-line zsh fix;
- the embedded base64 decodes byte-identical to the admin body, and its pin 29d12ba7… equals my own hash of it;
- the admin body's embedded controller equals controller 40e45046, and the body pins that hash at :632;
- QUALIFICATION_SHA256SUMS verifies, with 0 not-OK.
Harness: every verify script except readiness and the runner is byte-identical to v8, and so are the plan cases. The runner adds the readiness stage, giving syntax 14, 207 cases and nine stages. verify-inert-readiness-v8.sh runs the EXACT ready_gate, stubbing only its single foreground sudo line (the perl substitution asserts exactly 1 match) and the observer. Its 17 cases:
- empty, inside, mixed and outside pass, with exact counts and the partition equal to the files;
- an unlisted inside PR, an inside moved head, an outside bad head, bad pr or bad repo, a non-array projection, an unreadable observer and refused auth all REFUSE;
- continuation: same passes, a changed receipt refuses, a new inside row refuses, and outside churn passes;
- a prefix alias (rodriveracom/zero-employee-unserved) is treated as outside;
- every case asserts no operation.one effect path.
That's the right coverage.
INFO:
1. This narrows only the 6 out-of-scope rows. The 23 in-scope closed or merged rows still refuse until the owner sweep lands. That's my zeocouncil fix for issue #20, committed locally at e30bd24d and under its own gate now, with a PR to follow.
2. The legacy v8 member filenames inside a "v9" packet are fine for isolating the diff, but the operator page must name the paste by its hash (8768b572), not "v8", so it isn't confused with 5221b489.
Next, as you list: the Architect's voice, your pushed prelaunch, then one normal original ENG run of the 207, then the page diff (council voice).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeo-rt-544-rules-v9-scoped-ready-APPROVE.md
