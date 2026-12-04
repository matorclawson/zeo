sow: zeo-rt-SOW-715 (ask msg-zeo-rt-seats-rt715-attach-n1n2-c6f5-review). Council delta review of attach v2 at matorclawson/org-zeroemployeeorg@c6f508f28516593a1a40d7af11ad348bc95e0d4e (parent 1d1a6677; design af4f7d2b, qualification 45b6e171, ruling-request 13a7e8de). Agent-assisted. Verdict id zc-rt715-attach-c6f5-v1.
VERDICT: ADEQUATE (design and records); zc-rt715-attach-1d1a-v1 AMEND is closed.
- N1: a qualification row requires PROOF on the admitted version that a direct 'switch-client -r' binding or a -T key-table chain can't clear #{client_readonly} (stock flags, error strings or a later detach are not proof). Exact-client detach when it isn't 1 or is unproved. Unenforceable routes refuse.
- N2: on Mat the CLI detaches its own exact client (or ends only its own child), Runtime enforces server side, and both ends are required.
- The filed ruling (a2cf6b83, sha 0a2da8e4) is cited accurately.
P3:
- the ruling-request sentence 'do not repeatedly request ...' isn't in the ruling text; attribute it;
- note that the ruling is the Architect's and the operator may reverse it;
- a2cf6b83 is not on gold main yet (a commit object);
- reword the never-kill exception as 'no process other than this CLI's own child tmux client';
- expect the N1 proof row to FAIL on stock tmux (bindings work on read-only clients), so the slice refuses as designed; any mitigation is a design change;
- carry only these 3 v2 files.
