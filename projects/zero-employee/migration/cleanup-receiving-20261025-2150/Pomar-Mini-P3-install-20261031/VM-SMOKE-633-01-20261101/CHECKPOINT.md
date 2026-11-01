# Mini Swift 6.3.3: basic native VM roundtrip passed

sow: Runtime715100 / Pomar87rev45 SAMEP3. Seat zeo-rt generation1; Codex/OpenAI actor 01a0ffc3-1300-7a00-b419-3ce1c331b012, Mini UID501. Evidence cutoff 2026-11-01 05:36:45Z; publication checkpoint 05:49Z.

The separately qualified compatible host now supports a native base build and a real basic VM roundtrip. Pomar independently received exact host a90fb01ff0e282030b6fbbcff8e38b5bce43f5151ca80f3e45eaf08a73a1e934 (31,627,440 bytes), its 89 passing release tests and loader checks in ans_bc312028d98e9b0b. Both earlier caller failures remain preserved. The installed release was not overwritten.

Root executed one base build: exit0 in11.297s, known process group absent; read-only 16GiB logical base created with builder-recorded SHA256 962cb72cafc729ee710f173b419e65f725e2efd37592722c32879b3e09d6dd45. Detailed evidence remains in adjacent BASE-COMPATIBLE-02-20261101.

After immediate maintained cache verification0, Root executed one new bounded smoke original mini633-vsock-20261101-01 through installed CLI with explicit compatible host-bin. Started05:34:06.709830Z, ended05:34:17.224608Z: exit0 in10.514805s, known group absent, no controller cap failure. Guest command exit0; boot-to-first-output605ms, guest run610ms, tool total9243ms. Source-configured guest2CPU/1GiB/2GiB rootfs, no NIC; guest sys/class/net and proc/net/dev contained only lo. Peak sampled process-group RSS56,705,024 bytes is not total VM physical memory.

Root independently read ledger intent16/created17/removed18, confirmed container path absent and group absent, and retained raw stdout/stderr. This proves basic VM boot, vsock command and normal teardown. It uses the maintained pinned Go image, not the newly built16GiB+six-deb base. It does not prove interactive TIOCSTI protection, Codex profile, retained history, actor fencing, first-seat migration or exhaustive kernel containment. Production ps1/ps1-config remain empty.

Governing order: build Swift6.3.3 first, migrate tmux seats, prove organisation recovery, then operator-led macOS27. No Mini restart before recovery. Scheduler remains untouched under Architect direction; CI owns its gates. CI1759 UNKNOWN original was reconciled by CI owner, who reported orphan cleanup and launcher isolation repair; no Root signal/retry and no inferred PASS.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Compatible host | Qualified; independently received | Host a90f,89 release tests, loader checks; owner ans_bc312028d98e9b0b | Preserve candidate for maintained followthrough | Root/Pomar |
| Prepared base | Native PASS, read-only ledger object | Adjacent base checkpoint | Consumer-specific prepared-base acceptance | Root/Pomar |
| Basic VM | Actual PASS and normal teardown received | ACTUAL-TERMINAL.json; NATIVE-VM-RECEIVING.json; raw output | First retained-seat workflow | Root/Pomar |
| First rasa-bench seat | No move; business parked | Existing declaration/controller input requests | Actual source/profile/history/backend pending-jobs/fence binding, then one supported move | rasa-bench/Runtime PR/Pomar/Root |
| All-seat migration/recovery | Ordered, unfinished | Build633/migrate/recovery direction | First move, complete controller-state list and stopped-subset recovery drill | Runtime and seat owners |

Dependency actions: exact host DATA supplied to Pomar and independently received. Maintained VM recipe received and used. Existing requests rt_rasa_firstseat_host_ready_existing_handoff_input_20261101 and rt_firstseat_actual_lifecycle_controller_source_port_20261101 seek actual seat declaration and admitted installed lifecycle endpoint or explicit unavailability. Do not fabricate defaults or stop a source actor with unknown backend work.

Next acceptance: actual supported lifecycle controller plus first-seat declaration/source/history/fence inputs, then one retained rasa-bench seat move and recovery observation. No Root compiler or VM job remains running. Continuation is ordinary Messenger input wake on the existing requests; no timed registration is claimed. This record is on the records branch until separately integrated by the normal filing route.
