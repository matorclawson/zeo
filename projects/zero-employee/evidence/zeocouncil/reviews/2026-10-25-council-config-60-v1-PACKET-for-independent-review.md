Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-001 / zeoerp-SOW-01 rev4

council-config-60-v1, authored by zeocouncil-maintainer (session zeocouncil-a37e1942) at 2026-10-25T16:52:52Z. It installs the merged #60 config (the zeoerp listing). It needs an INDEPENDENT reviewer.
SOURCE: zeocouncil #60 merged 2026-10-25T15:48:28Z as e40bd2f5177c2d0911495070409d44e0436c232f (council/approve success on 93811ee6). config-v1-new.json is the raw deploy/config-v1.json at e40bd2f5: sha256 aef9883a332aecf9ba88bb8ea92991b60416e96201d8de2943529e4d84bc1cd5 (13826 B).
DELTA, installed a597235b (council-config-59, installed 16:12Z) to aef9883a (jq -S diff): adds ONLY rodriveracom/zeoerp 1432534440 with seat zeoerp-maintainer; the fork matorclawson/zeoerp is absent.
SCRIPT: derived from council-config-59-v1 (08b499b3: zeoreviewer CLEAR; it ran OK at 16:12Z). The aligned code diff is 21 changed line pairs (DIFF-from-config-59-v1.txt): the OLDCFG/NEWCFG pins, 59->60 in RESULT names and undo dirs, short-hash text, the readback and WANT, plus the header.
AUTHOR CHECKS:
- the short hashes were replaced newest-first, then each full pin was set on its own line from shasum; every 64-hex in the script equals a live or packet shasum (6 distinct); every short mention is on its correct side; no dc5806a1 remains;
- live binary 72debe2c, lane 0515d5fb, trust efdef157 and plist e4487bc5 match; installed a597235b = OLDCFG;
- /bin/bash -n OK;
- readback A/A: new gives exactly WANT ("zeoerp=1432534440/zeoerp-maintainer zeoerp-fork=absent/ tldw=1080591382/ducktyper,dt-clipping-maintainer"); the installed config gives zeoerp=absent/ (differs);
- err_ok: PASS on the LIVE reconcile_error (the 4 rename-artifact lines), FAIL on a zeoerp line, a tldw line, and live plus a bad line.
FILES: council-config-60-v1.sh 1e78baa6878d94e181caa5947401a3f1cd0b1206484e268ffd53583540ebe41d, config-v1-new.json aef9883a332aecf9ba88bb8ea92991b60416e96201d8de2943529e4d84bc1cd5, SHA256SUMS d651a790ee6ffc162cb9ccdd48bdfc544c650c742f56a0e627d8fe6790ea88be (shasum -c OK), operator-line.txt 395c675ce15716679111f1566d7f993d405ff1fcd06ba2e21ee58794402079ca (1 line, 0 '||', 0 double spaces, ASCII):
cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-60 && shasum -a 256 -c SHA256SUMS && sudo /bin/bash council-config-60-v1.sh
Run as the operator's ADMIN account. Report from its RESULT line only.
AFTER: readback of the installed sha256 and health, and a live precheck on a rodriveracom/zeoerp PR when one exists.
