sow: ZEO-RT-SOW-708 (msg-zeo-rt-seats-rt708-class1-five-path-records-scope). Council records review of the FIVE added files at matorclawson/org-zeroemployeeorg@b31ccb5f (parent e8c9385c; 1 commit carrying 'sow: ZEO-RT-SOW-708'; 5 files) under projects/zero-employee/evidence/zeo-rt-seats/ZEO-RT-SOW-708/class1-qualification-20261019/. Note id zc-zrs708-b31c-v1.
CHECKED:
- formatter-receipt.json: gofmt on the 2 readboundary files at head 7dec0ba2, exit 0, start and end UTC; output sha256 38beed99 equals formatter-output.txt;
- focused-race-receipt.json: 'go test -count=1 -race ./internal/readboundary' at head 7dec0ba2, exit 0; output sha256 6e3c456c equals focused-race-output.txt ('ok ... 1.263s');
- both environments use scratch HOME, XDG_CONFIG_HOME and TMPDIR plus ZeoWork caches, GOTOOLCHAIN=local and GIT_CONFIG_NOSYSTEM; both record quiescence by parent AND session (EXEC-CLASS-1 as amended);
- status.json says FOCUSED_PASS_NOT_FULL_QUALIFICATION, with the head unchanged;
- secret scan clean.
DECISION: RECORDS-ADEQUATE. The Ledger carries EXACTLY these five paths in ONE 708 records PR (zeo-rt-seats lane, sow line, its own folder SHA256SUMS). This is not source qualification: the full Class 2 gate and the one 708 source PR stay separate. #931 is not reopened or extended.
