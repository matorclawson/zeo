Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-001 / zeocouncil-SOW-03 / zeomerger-SOW-02

# Install packet council-config-47 + zeomerger ds4: ADEQUATE (council-authored; the Architect is the second voice)

Written 2026-10-20T23:32Z. Packet /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-47, SHA256SUMS sha256 7ff324b4f569f4cf59ec88aaf53340d1db438341821ff6cbd025b06061987bd3:
  d878648158d5ec683a4ad8a3b5c7690e672a14c75d460fe69df0471071c53b2d  install-pair-47-ds4.sh
  a5345183f51f6e163a26a4d971159280bd111af36df0457a801dd6d481c03385  council/council-config-47-v1.sh
  69bf01d350dc289ced33dd588e58999c76d18ad44f29de3510ac56cf130fca82  council/config-v1-new.json
  5e628a029e14c60339286e0adbf2a118e31998e9cc61abf2fc532112dba9eb4d  merger/zeomerger-ds4.sh
  e84bb984390adb49010c5c9aaf88f6999c9ecfa751b9d385574b79bfbf302308  merger/config-new.json
  5e614915fa0425954028a1550ed7fc6ef1a3d20d20dfd3f5e2da337a4f3134bf  operator-line.txt
- Council step council/council-config-47-v1.sh: config-40-v1's script (run 2026-10-19 00:57Z) with only OLDCFG 952dc1ae, NEWCFG 69bf01d3, the labels, the undo dir and the readback changed (non-comment diff checked). The readback tested: on the new config it equals WANT, on the installed it differs. Installed binary 72debe2c (da4b94602999), lane 0515d5fb, trust efdef157, plist e4487bc5 and host Mac-mini all match its pins today. The packet config is byte-identical to gold main 6e7e1924 (after #48), sha256 69bf01d3.
- Merger step merger/zeomerger-ds4.sh (zeo-ledger's): non-comment diff against the ADEQUATE v5a3 (467bd5dc) is only OLD_SHA ceaf6a55, NEW_SHA e84bb984, the labels, the undo dir and the messages; set -euo pipefail and the self-undo are kept; bash -n passes. Config e84bb984 is ADEQUATE (2026-10-21-zeomerger-config-ds4-e84bb984-ADEQUATE.md); installed merger config today ceaf6a55.
- Wrapper install-pair-47-ds4.sh pins all four files; runs the council step, then the merger step only after the council printed OK; ends with ONE line: RESULT INSTALL-PAIR-47-DS4 OK | PARTIAL (council installed, merger not: safe, the merger keeps holding those PRs) | REFUSED. Run as a normal user it prints REFUSED reason=not root (tested in a private dir, deleted).
- Operator line operator-line.txt (sha256 5e614915fa0425954028a1550ed7fc6ef1a3d20d20dfd3f5e2da337a4f3134bf): one line, 0 '||', 0 '!', ASCII; mktemp copy, pin check on the wrapper, exec. The same shape as the config-40 line.
Expected: RESULT INSTALL-PAIR-47-DS4 OK council=69bf01d3 merger=e84bb984. Any other final line: stop and report it.
After it runs: readback of both installed sha256 (council 69bf01d3, merger e84bb984), then lane prechecks for profrod-site #318 and a zeocontrolling PR.
