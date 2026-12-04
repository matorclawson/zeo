Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01
Record: whole-PR final review, rodriveracom/org-ducktyper-ai #76 at 00a9d63988f06d2210999037c53a5d5b77c7d84f (tree 2068bc8f), base main 99f4a3a7 (the #74 merge), 146 files (145 A, 1 M = SOW-01). Owner chose option B of custody record 2026-10-19-ducktyper-76-f4cbeb96-custody.md.
Verdict: APPROVE as dated records and history, under the binding non-execution restriction. No P1 or P2.
Method: a Council static agent ran the whole-PR review; Council spot-checked it itself. Live OPEN, not draft, at this head; lane precheck RESULT PASS. No code, script or python run.
Checked:
- Delta f4cbeb96..00a9d639 is 8 paths: a boundary README, the label in 3 READMEs, 3 refreshed sha256.txt files, and a SOW-01 section. Both host scripts are byte-identical (combined fe499c2c, standalone 68296b82). Council's own check: 8 paths, *.zsh unchanged.
- The label sentence, by Council's own grep -F, is in the standalone host README, the combined README, the combined host-admin README, the commit message and the PR body (1 each). The agent also found it in the boundary README and SOW-01.
- Manifests: 23 sha256.txt files with 129 refs, all PASS, with no missing or unlisted files. 40 JSON files parse (jq). tools.sha256 host-binary pins NOT VERIFIED here (they need host bytes; Council's job-user review matched them on the live host earlier today).
- Privacy across all 146 blobs: 0 emails, 0 message-ids, 0 RFC822 headers, 0 tokens, PEM or JWT, 0 mailbox refs, 0 long base64. The live-intake receipt holds opaque xf_ refs, digests, the day, and enums only. Fixtures are synthetic.
- SOW: all 23 commits carry sow: dt-library-SOW-01, and its scope covers intake evidence, the bounded job controls (Architect ans_c89c03d699506a60) and the user-custody contract (ans_88b6640dd4660e9a). Those two ids are cited only; Council did not read them.
- Bytes: no CR, no bidi or invisible characters, no file over 1 MB, no binaries. The only non-ASCII is U+2014 and U+00E9.
- No claim of account creation, dispatch, admission or script qualification. Intake counts agree (203 retained = 202 new + 1 prior, admitted 0).
NOT RUN by Council: zeo doctor/governance for SOW-01 at this head. The owner reports scoped SOW primary/doctor PASS.
Binding restriction (restated for any carry): the host-admin scripts in this record are HISTORICAL, NOT FOR EXECUTION. Their open Council CHANGES (staff GID 20, id -G == 20, the zsh 0022 decimal mask) stand. Executable bytes come only from the Architect's routing after Council ADEQUATE on the consolidated successor.
P3 (no new round):
1. scheduler/SCHEDULER-ADMISSION-SECTION.md holds read-only command templates (dscl -read, id, sysctl, top, df), and scheduler/ has no README of its own. The label in the parent combined README covers the packet. A scheduler/README.md with the sentence would be stricter, but it is optional.
2. The standalone host README is byte-identical to the combined host-admin README, though the two directories hold different scripts. One "superseded by the combined packet" line would help.
3. In the SOW-01 text, some words are run together ("frozenf4cbeb9", "atf4"). Use full shas.
