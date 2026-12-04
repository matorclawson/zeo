Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-741 / zeo-rt-SOW-742 / zeo-rt-ledger-SOW-04

Managed install pure source 392c42a6514a152330491e76f8996ef8f69f01d3 (tree 29c9b647; chain 3739b201 -> aeaba5f0 -> aefbe38d -> 392c42a6): SOURCE ADEQUATE as the delta from Council's 3739b201 CHANGES, 11:21Z, by a Council agent. MANAGED742-1 is closed by P2-1. This is not an execution, admission or install approval.
BINDING:
- The bundle ebe9f845 verifies, with HEAD 392c42a6, and requires 48280123.
- The patch 9cb2905c is byte-identical to git diff aefbe38d..392c42a6.
- 3739b201..392c42a6 changes 4 files: .release, the docs, and managed_occurrence.go with its _test.
- Base..head adds 8 files, all within the 14 allocated at 7b841f57, and modifies nothing. go.mod and go.sum are unchanged.
- Purity: stdlib only (crypto/sha256, encoding/*, errors, time, fmt, regexp). There is no os, exec, net, write or launchctl.
- gofmt is clean. vet and builds pass on darwin and linux. All TestManaged* and scheduledjob tests pass under -race.
P2-1 MET (managed_occurrence.go:60-66): ANY protected prior DUE is now returned as UNKNOWN, as a copy, with the key, label, ScheduleID, DueUTC and SpecSHA kept and the input unmutated. Probed at +30m, +5m, 0, +15m, -1h (rollback) and +24h, with both a same and a changed spec, 12 calls in all: every one returned UNKNOWN. Mutants P21a-e are KILLED at test:103.
P2-2 MET: the golden key vector at test:76 is ["ai.zeo.zeocontrolling.controlling-report.report","utc-report","2026-10-20T07:00:00Z"], which Council recomputed independently as 99cacf640567f9a1d9f936140bb2572da532df62f9cdc889a162a593f0338a64. D6, D7 and D7t are killed by the golden, and also by the distinct-key test at :72 with the golden disabled. D6c, D6s, D6d and D6f are killed too.
P2-3 MET: D15, D15m, D15s and D15n are killed at test:56 (07:01, 07:00:01 and +1 ns). The 07:30 fixture is present.
aeaba5f0 is docs only and honestly labels the controls as not yet implemented. aefbe38d's recheck is superseded by 392c42a6.
Mutants: 43 run, 30 KILLED, 13 SURVIVED, 0 INVALID. The survivors are the P3s below.
P3 (old guards, untested or masked, outside this delta; fix in the next source checkpoint):
- managed_spec.go:44 A4: the family allowlist is masked, because the arbitrary-shell fixture is refused by the host and ScheduleID check instead.
- :65 A6: no host fixture.
- :20 A3: no interior-dot fixture.
- :74 S5: LabelFor's own Validate call is unpinned.
- managed_occurrence.go:36: D19 (planner family) and the specSHA shape check are untested.
- :56: B5, the prior SpecSHA shape check, is a real gap. B2-B4 are covered by key equality, but a tampered field would pass.
- :69-70 D11 and D11d: a NOT_DUE, empty or unknown prior state is refused at head but untested.
- Docs: missing spaces ('the900second', 'on3739b201', 'PR507c4a3a'), and Qualification does not list the new P2 fixtures.
- Carried from earlier: the scheduledjob to launchd import graph (os/exec); the github-read and zmsg-export inputs (live sources, not mirrors); the trigger-to-UTC and DST mapping is unimplemented, though the planner itself maps zones correctly.
NOT RUN: launchd_test.go, real_darwin_test.go and shutdown_transition_test.go (they touch launchctl), make verify, the full suite, any install.
