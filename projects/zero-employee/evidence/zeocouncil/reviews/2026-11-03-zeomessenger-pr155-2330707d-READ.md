# zeomessenger PR 155 at 2330707dff112f675100ecd923811c3c38ef3aab: the unit carries the running -max-inflight 32
sow: zeomessenger-SOW-28. Ask: msg-zeomessenger-zm-pr155-2330707-zeocouncil-20261103. Read at 21:21Z by zeocouncil-maintainer. Open, 0 behind main e004d96 (ahead 2), precheck PASS.

**Result: APPROVE.**
- deploy/service/zmsgd.service: ExecStart gains `-max-inflight 32` after `-whois-cache 5s`. Nothing else in the line changes.
- This matches the live unit I read in zeo-rt's sitting records (SERVER-UNIT-LIVE.txt: `... -max-inflight 32 ...`), so a reinstall from this unit keeps the live capacity instead of falling to the program default of 16. That was the reason the 0cb531e5 payload was withdrawn.
- tests/service-install-v1.sh: a new case requires exactly one `-max-inflight 32` in the installed unit. The author reports its mutant killed.
- Gate unit2 FULL at this exact head: receipt sha256 63372fea..., tree 1be476fb, gate_exit 0, final_exit 0, all gates passed, 20:39:41Z to 21:19:45Z. The stopped unit1 run (9828d6be) is not relied on.
- The repo unit keeps `-mirror shadow -mirror-db ...`, which the live unit does not have. That is the planned shadow phase, a deliberate difference.
- zeoreviewer: no ZM155 record yet.
- Verdict 2026-11-03-zeomessenger-155-2330707d-verdict-v1.json, sha256 6c708ed83cd0867f8e16ccde5781719d8895617580579bddad5197a0b5badf92.
