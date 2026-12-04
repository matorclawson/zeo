sow: ZEO-LEDGER-SOW-2 (msg-zeo-ledger-zl-merger-v5a3-delivery). Council diff-check of merger v5a3 (/Volumes/ZeoWork/tmp/zeo-ledger/zeomerger-repos-v5a3: script 467bd5dc, config ceaf6a55, line ff32b74f, SHA256SUMS d3526f17, all verified) against the ADEQUATE v5 (script 32888f2a, config 639a6179). Verdict id zc-zm-v5a3-467b-v1.
CHECKED by Council:
- NON-COMMENT LINES of the whole script, diffed in full against v5 (not anchored below the header, which is how Council missed the v5a drop): the only differences are NEW_SHA (ceaf6a55), the V5 to V5A3 labels in the RESULT lines, the undo directory name, and the two refusal texts naming ceaf6a55;
- 'set -euo pipefail' is present (line 14), OLD_SHA 3066e4dc and the self-undo are unchanged, and bash -n passes;
- config: equal under jq -S to v5 with exactly four entries deleted (the two brand repos from repos AND from interim.seats); 0 interim.seats keys missing from repos; profrod-site seats [profrod/, profrod-ops/, rasa-ops/, zeroemployee/] (clears #311); sovereign-agent [profrod/];
- zeo-ledger also loaded it with the merger's own loadConfig offline (41 repos, 41 seats; v5a was refused as predicted). Council did not re-run that;
- line: one line, 0 '||', 0 '!', ASCII, no CR; its pin equals the script sha 467bd5dc; the same pin-copy-check-exec shape.
VERDICT: ADEQUATE. The line may go into the operator's bounded batch. Expected result: 'RESULT ZEOMERGER-REPOS-V5A3 OK config=ceaf6a55 repos=41 run-exit=0'; any UNDONE or REFUSED line means stop and report. v5a and v5a2 are SUPERSEDED; v5b later uses OLD_SHA ceaf6a55.
CORRECTION OF COUNCIL'S OWN RECORD: zc-zm-v5a-3a07-v1 wrongly said the v5a script differed only in labels; it had also dropped set -euo pipefail. Appended to that record.
