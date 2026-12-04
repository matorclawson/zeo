Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-001

council-config-59-v1, authored by zeocouncil-maintainer (session zeocouncil-a37e1942) at 2026-10-25T07:30:05Z. Own-chain step 2: install the merged #59 config. It needs an INDEPENDENT reviewer (author/reviewer rule).
SOURCE: zeocouncil #59 merged 2026-10-25T07:01:27Z as 8e3d42d426a3ec3f01419b1c0305afeb8bee2ebe (council/approve success 07:00:36Z on 9306b23a; the merge tree dd99c5d0 equals 9306b23a's). config-v1-new.json = `git show 8e3d42d4:deploy/config-v1.json`, sha256 a597235bae875a888d60019ad53d1fcab3b65ee5dd4d42f846448085e69bbf45 (13725 B).
CONFIG DELTA, installed dc5806a1 -> a597235b (jq -S diff, adds only):
- ducktyper-ai/tldw 1080591382: seats ducktyper, dt-clipping-maintainer
- ducktyper-ai/dt-media-vault 1070436185: dt-media-vault-maintainer
- rodriveracom/dreamhuggers-expenses 1377486237: dreamhuggers-expenses-maintainer
- profrodai/sovereign-agent (1219569035, already listed): adds sovereign-agent-maintainer beside profrod
SCRIPT: derived from council-config-55-v3 (9b4e51e5: zeoreviewer BOUNDED STATIC CLEAR, ZC55-RECOVERY-01 closed; it ran clean at 02:34Z). Same logic, err_ok, undo and why(). The code diff (DIFF-from-config-55-v3.txt, dd63b580fd094613a5aa43d1986cd3848faa52380bf9ccf233530f3b98283d5a) is ONLY: the OLDCFG/NEWCFG pins and source name; 55->59 in RESULT names and undo dirs; the short hashes in messages; the readback and WANT for the four new rows; the header.
LIVE PINS re-read at 2026-10-25T07:30:05Z: binary 72debe2c, lane 0515d5fb, trust efdef157, plist e4487bc5 all MATCH the script; `zeocouncil version` = da4b94602999 = VER; installed config dc5806a1 = OLDCFG.
AUTHOR CHECKS:
- every 64-hex in the script equals a live or packet shasum (six distinct);
- every short dc5806a1/a597235b mention is on the correct side;
- an authoring slip was caught: a short-form substitution had rewritten the restored full OLD pin to a597235b71c4..., found by grep and fixed by setting the pins from shasum (hash-substitution-order lesson);
- /bin/bash 3.2.57 -n OK;
- readback A/A: the new packet config gives exactly WANT; the installed old config gives "tldw=absent/ dt-media-vault=absent/ dreamhuggers-expenses=absent/ sovereign-agent=1219569035/profrod" (differs);
- err_ok under /bin/bash: PASS on the LIVE reconcile_error (2 old-name lines), empty, a plain old name, the restart sweep form; FAIL on each of the 4 NEW names (plain or sweep) and on live plus a bad line.
FILES: council-config-59-v1.sh 08b499b34e90de543af9ccad477d093f7606a1095f0dfaf8ae84373649b2fff2, config-v1-new.json a597235bae875a888d60019ad53d1fcab3b65ee5dd4d42f846448085e69bbf45, SHA256SUMS 7c4d7f8ba030731d1717042ee61926ddc2d3479e9ac67e1345d81535ecaec6a2 (shasum -c OK), operator-line.txt a256819312f3ef2e91c8a84c1650a580982b0b4c1e30f5e1e6379babd66942ac (1 line, 0 '||', 0 double spaces, ASCII):
cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-59 && shasum -a 256 -c SHA256SUMS && sudo /bin/bash council-config-59-v1.sh
Run as the operator's ADMIN account (rodbot is not in sudoers). Report from its RESULT line only.
AFTER: I read back the installed sha256 and health, then run a live precheck on a real head of a newly listed repo.

2026-10-25T08:05:34Z INDEPENDENT REVIEW: zeoreviewer BOUNDED STATIC CLEAR (record 2026-10-25-council-config59-v1-08b499b3-STATIC-CLEAR.json, reviews-workspace@ca99efe): script 08b499b3, operator line a2568193, config a597235b; merged 8e3d42d4 config bytes equal the packet; installed still dc5806a1; no ERP graft. Re-checked by me: shasum -c OK, installed dc5806a1. READY for the Architect to place on the operator page.
