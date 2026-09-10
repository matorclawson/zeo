**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# Principal SeatHandover — ZEO Runtime recovery

The Operator requested this handover because the session is running into issues. Stop recovery execution in this outgoing thread; the successor resumes the existing commission. This packet reconstructs observations and obligations; it grants no new authority. Live bytes and later rulings prevail. Read this entire file, handover.yaml, observations.json and manifest.sha256, verify the hashes, reobserve mutable state, and file a ResumeReceipt on the packet PR before consequential work. Measure orientation time from packet receipt to ResumeReceipt. See roles/BOOT-PRINCIPAL.md and roles/PRINCIPAL-SEATING-KIT.md.

## Identity and authority

Project is zero-employee, product ZEO Runtime, organization zeroemployeeorg. Org repository is rodriveracom/org-zeroemployeeorg; runtime repository is rodriveracom/zero-employee. This is the operator-appointed Principal successor running in Codex, with no registered ZEO_INSTANCE_ID. The dedicated GH profile /Users/rodbot/.config/gh-principal was freshly observed as profrod-principal, numeric subject325801611. Do not impersonate the legacy zep5 binding or invent a registered successor identity. No seat registry release, claim, process replacement or lineage mutation is performed by this packet. Git authorship for these reports is Principal <profrod-principal@users.noreply.github.com>.

Principal owns acceptance and, by SOW29, the isolated Linux gate and native guest provisioning/proof. Runtime Master owns code, implementation delegation, PR109 and rulings. Four existing Master-owned streams remain commissioned; no new root subagents were spawned. Keep those streams and Master running during Principal replacement. Do not self-review or merge their code. User's continuation authorization persists; do not ask for it again.

## Paths and surviving processes

- Principal reporting worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907, branch principal/zeo-runtime/recovery-20260907. All SOW30 onward and this packet live here. Main's short SOW chain is stale; do not resume from main alone.
- Master runtime workspace: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2, branch master/zeoruntime-repo2. Four actors share this workspace and index. Never clean, reset or commit their work.
- Master org workspace: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1. Its ruling/RULING-436-enumerate-channels-not-properties-transport.md is the latest native ruling observed.
- Accepted runtime checkout: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907 at 35b7d99f29d065c33f9df055dfa4d5051e94f57b.
- Operating root: /Users/rodbot/.local/share/zeo/runtime-operating-20260909. Accepted CLI bin/zeo-35b7d99. Selected tmux socket terminal.sock. Runtime Master session zeoruntime-master, original PID93826, born2026-09-09 21:30:59 BST. Preserve its process, activation spec, grants and lineage. Reverify PID plus birth before any action.
- Thirty-one managed Claude panes were observed across sixteen project scopes. Runtime Sparring alone is missing; original zeoruntime-sparring-g5 was verified gone and retired before this session. Recount live processes; labels alone are not evidence.
- Private evidence and all versioned proof scripts: /Users/rodbot/.local/share/zeo/runtime-recovery-successor-20260910-v1, mode0700. No host credentials were copied into guests or reports.
- Native root: /Users/rodbot/.local/share/zeo/native-worker-20260909-v1. Tart binary tart-2.36.0/tart.app/Contents/MacOS/tart, TART_HOME=tart-home under that root.

## Authoritative chain and completed work

Read operator-runtime-restoration SOW22,27,28,29, then30–36 in the Principal worktree; read RULING433–436 in Master's current org. SOW22 remains the whole fleet Woodpecker commission: all ZEO repositories, preserve every existing deployment/publication workflow. Earlier inventory counted18active2archived repositories,35workflows64jobs; nine GitHub App repository additions required the separately authorized admin host. Those are historical inventory observations, not completion.

SOW28 records the native test incident: a destructive helper substituted host UID501 into a guest kill command, killing Mini services. RULING435 forbids candidate tests on the credential-bearing Mini. All tests must run in isolated Linux Colima or disposable native Tart VMs. Static build/review may run on host as allowed, but do not casually run make verify, go test, a native helper, or a generated guest script on the Mini.

Own report commits before this packet:
- ad6c0330 SOW30: successor orientation and repaired guest DNS.
- d24514a6 SOW31: first-use replacement pin mismatch and corrected SOW repo metadata.
- 0a9b3109 SOW32: full isolated gate failed, exact evidence preserved.
- 7c2b4961 SOW33: original guest reconciliation and fresh provisioning scope.
- 12521b25 SOW34: native persistence proved, legacy tool reader blocker.
- e767b44bf0ab0cb6cb66c723aa4e77a501c11317 SOW35: real native launchd gate passed, rootRPC channel reachable by build user.

The generator emits example-org repo placeholders while linting green. SOW30 retained that historical error; SOW31 corrects it explicitly. For new reports, set sow_repo=rodriveracom/org-zeroemployeeorg and work_repo=rodriveracom/zero-employee before filing. Do not rewrite consumed SOWs or scripts; increment unique filenames. File resting-status SOWs, lint and commit exact paths with cached-path inspection.

## Linux guest repair and exact failed gate

The pinned Colima binary is /Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima; profile zeoci, hostname colima-zeoci. Actual eth0 address192.168.5.1 differed from stale DNS bind/resolver192.168.5.4. Guest-only guarded scripts repaired /etc/dnsmasq.d/01-colima.conf and /etc/resolv.conf. An initial backup inside dnsmasq.d was parsed as config and caused restart failure; it was moved to /root/01-colima.conf.zeo-recovery-20260910-v1.bak, after which DNS resolution and Docker29.5.2 passed. Full repair receipts are in the private evidence root. Colima regeneration persistence is not proven. Other profiles were not modified.

Accepted CLI prepared and ran real full make verify in isolated Linux for candidate1059fe529acadf5342da187523d1327321c3d5d3. Private detached clone runtime-candidate-1059fe52 and validation-runtime remain. RequestID a43b54e9c345cdec4c58184807d23c94c68bcd2e6a42ebfc8a36849be27fa511; base35b7d99f29d065c33f9df055dfa4d5051e94f57b. Pinned image sha256:08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f. Plan runtime-review-plan-v1.json contains all binding/digest/tool values.

Result FAILED exit1 despite CLI transport exit0. Python1168pass1knownskip; other Go packages passed; internal/nativeci TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock line157 failed exit97 because its Linux fixture depended on production macOS /sbin/mount. A separate isolated worker probe proved only /bin/mount and /usr/bin/mount exist there. Master fixed fixture in1bdefb6; no subsequent full candidate gate has run. Complete202line log, request,receipt are committed under projects/zero-employee/recon/runtime-successor-ci-20260910-v1. Log SHA2564477af5a7fe3ccc236b50d74ff535d02ef98530bd6e871e9ba9dafe18471e94f. Do not publish this failed result as green. Old request was not retired; any retirement uses supported ci local retire after evidence is preserved.

## Missing Sparring and live reader compatibility

Runtime PR109 is OPEN. Last observed remote and clean Master code head0efec35a2af41c4088d2301a8c8bb0b269c468d8; re-fetch before testing. Initial replacement implementation had a first-use impossibility: new command required a new runtime revision while live project was pinned35, which has no such command. effc1a23f497129bf10cb3c761a14e8951d9a479 introduced explicit --from-revision pin transition and actual peer process checks.

Principal then proved every surviving old tool shim still executes35. Old ConsoleProject enumerates project plans and fails closed on unknown generation records. New lineage could leave Master PID alive but break guarded git/gh/relay, also unrelated projects' old readers. Master chose a backward-readable state representation. Latest0efec35 redesigns lineage for this; neither its full gate nor actual old35reader compatibility is validated by Principal yet. Do not apply it live based on new-reader fixtures alone.

Required acceptance: actual clean35binary reads replacement records; unrelated managed project's old reader remains functional; original surviving Master executes guarded git/gh/relay end-to-end under original process/spec/grants; replacement provision succeeds without rotating Master. No manual state edits, shared pinned binary overwrite, blanket tool replacement, cleaning the Master workspace, or release of unaffected seats. Sparring restoration still needs independent review of final exact candidate and supported activation path.

Other Master changes now on branch include214fb52 destructive-test guard refinement and wiring into verify-python;03415a5 single-read receipt/digest provenance;7450a46 native CI publication adapter. Earlier seam CIReceiptReader/CIDiscoverySource was1059fe52; ec9c1e8 publishes store-verified digest. Latest code still needs isolated whole gate and source review. Four stream owners are seat replacement, mechanical host safety guard, fleet CI enrollment, native macOS CI adapter. Do not duplicate them.

## Native provisioning, genuine PASS, then isolation blocker

Approved source image ghcr.io/cirruslabs/macos-sonoma-base@sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49. Observed macOS14.8.7 build23J520 arm64. Pinned Go1.27.0, Woodpecker3.18.1. Original tool archive guest-provisioning-tools-v1.tar is140840960bytes, SHA256b3a024161281feaea9a7d079a669dbf12a085ab45e475633dd6b724570802600. Guest agent0.14.1-cb39b12.

Original template zeo-native-template-20260909-v1 is retained STOPPED. Its earlier v2 provisioning report claimed rootRPC/admin hardening, but a disposable forensic clone proved all v2 changes absent. Why they did not persist is unproven; unflushed writes are a hypothesis. Read-only rawdisk attach hit encrypted APFS and was detached; no disk mount remains. Forensic clone zeo-native-forensic-20260910-v1 retained STOPPED.

Fresh template zeo-native-template-20260910-v2 was cloned from same approved image,4CPU/12288MiB/60decimalGB, within measured free-minus38GiB cap per RULING432. guest-native-provision-v3.py requires root+VirtualMac+no shares, checks archive hash, creates nonadmin zeobuild502 GUI autologin, root-owned tools and private controller, moves original user agent and admin sudo rule into controller, disables admin auth, fsyncs+syncs. Random build password never exported. Root LaunchDaemon org.zeroemployee.zeo-native-rpc-v2 runs pinned guestagent --run-rpc with private HOME=/var/lib/zeo-native-controller. Plist SHA2563257ed802cb22d6402e449d8a514f93e1ec207c717d399b8cd6fbc7e8d181644.

A real restart proves all those changes persisted. native-postrestart-proof-v4.json records controllerUID0, buildUID502 GUI, admin disabled, original user agent and sudo path absent, sudo refusal and controller/tool write refusal. Earlier tool probes inherited private controller cwd and failed; corrected probes enter accessible build HOME. Fresh template was then shut down inside guest through root controller and verifiedSTOPPED. It is a provisioning baseline, NOT SEALED or accepted for native custody.

Disposable clone zeo-native-proof-20260910-v1 booted with --no-graphics --no-audio --no-clipboard and no host shares. Host TartPID61188 born2026-09-10 01:00:32 BST was observed; recheck state because a guest-side handover shutdown was initiated. Accepted35 source bundle SHA25605ce25eb4f76d98ddf438f13642de2535cf9e3d690e6780f29e8054578890c1b was transported through stdin without host mounts. Real make go-unit1-gate-macos PASSED as502 via launchctl asuser plus sudo credential drop, exact acceptedSHA, clean env, private buildHOME. TestRealLaunchdSmoke10.28s; daemon restarted PID1341 to1348 with distinct kernel birth identities. Binary SHA256a12f43bcb8613b8f43aef0aebfcd10dd5e42641aabe15e111b019a1eaa8d6a75. This is accepted-base launchd proof, NOT final candidate native acceptance.

Adversarial check then FALSIFIED transport isolation: trusted C probe compiled only in proof VM and executed as502 successfully connected AF_VSOCK port8080 on CIDs0,2,andlocal3; CID1failed. Exact native-rpc-reachability-proof-v1.json records intentional adverse exit10. Application-layer root execution has NOT been tested. Pinned guestagent rpc.New constructs grpc.NewServer without credentials/interceptors; Exec invokes arbitrary requested command and only drops credentials if optional user field says so. Source inspection plus socket reachability suffices to block; do not inflate into executed root command proof.

Master received the durable finding and filed RULING436 at org commit7bcc32219824bfcbbe0a85e6e51b518da6a86add. It amends433/434: enumerate every channel between candidate and controller and prove each closed; filesystem UID/HOME properties cannot establish socket isolation. Native stream owes a channel enumeration and bounded design before code. Master suggests moving trusted control outside guest but explicitly reserves decision. Forking/reconfiguring pinned agent needs dependency disposition first. No sealing, custody acceptance or native PASS while channel remains open.

The last pending investigation was a read-only application-layer id probe without new dependencies; no probe implementation exists. A GitHub content request for rpc/agent.proto atcb39b12 returned404; do not assume that path. RPC Go source is under internal/rpc. Do not install a guessed grpc package or run a crafted probe on host. The operator handover supersedes further investigation in this outgoing thread.

Native publication/discovery, full candidate native gate, adversarial receipt/sentinel tampering, process cleanup containment, fingerprints and seal all remain open. There is no authentic native CI acceptance.

## Communications and asynchronous work

Existing Master is addressed through its managed session, not a new agent. Durable envelope files are in private evidence root and embedded in SOWs; lint with tools/message-envelope/lint_envelope.py. For authorized delivery, verify original process, tmux load-buffer, paste-buffer -p -d to zeoruntime-master, then a separate send-keys Enter. Do not inject shell commands into that Claude prompt. Most recent evidence message msg_0ecb21c6-3334-432c-b292-f71b656be7a1 is cited by RULING436; use actual committed SOW35 envelope bytes if that observation disagrees with this narrative.

Private inbox watcher remains a READ-ONLY GH comments poll, exec session92199 from outgoing thread, every30seconds. Logs inbox-poll-receipts-v1.jsonl and inbox-observations-v1.jsonl; last observed poll00:19:42UTC. Do not assume tool session IDs work in a fresh thread or claim its polling as yours; reobserve actual process before stopping/replacing. Standard seat-poll returned1 despite valid auth; custom watcher uses explicit principal profile, full paginated comment API. No guessed registered Principal identity was used.

Queued Core delivery: org issue668 comment5610198157, Core PR66 headda8955f0ac1b3e442fbc02778d27812fa0ff32b9, orgPR674. Adds runtime Go conformance/real planner interoperability; read full body in inbox records. Pending queue, does not displace recovery.

## Successor next acts and decisions

1. Verify packet digest and exact checkout; read SOW22/29/35/36 and RULING433–436, plus newer Master output/reports. Prove own observed GH profile and seat identity without inheriting a fictitious binding. File ResumeReceipt on handover PR naming digest, discrepancies, queue position and measured orientation interval.
2. Reobserve original MasterPID/birth, all managed seats, PR109 head, four streams, guest state and all outstanding subprocesses. Treat the handover shutdown receipt as an attempted transition until Tart confirmsSTOPPED; never kill a PID based on this packet. Preserve all templates and worktrees.
3. Coordinate existing Master for a stable exact candidate and run the full gate in a fresh isolated Linux source snapshot using accepted CLI/runtime-review-plan precedent. Retain complete stdout/stderr and actual receipt outcome. Continue old35reader and surviving-Master compatibility proof before live replacement. Restore missing Sparring through supported mechanism only after applicable reviews/gates.
4. Native channel design is owed to Master from its current stream. Principal owns implementing only the ruled guest/host provisioning and adversarial acceptance, in disposable VM. No new template seal, fleet completion, native receipt publication, or overall recovery closeout before observable goals are met.
5. Finish fleet enrollment/event/publication obligations from SOW22 and preserve deployment workflows. Reobserve the nine App access prerequisites early, without replaying auth failures or bypassing credential boundaries.

Protected main has not been merged by this Principal. No Master/Sparring registry transition was made by this handover. This session's code work is entirely Master-owned; Principal changes are reports, evidence, and isolated guest provisioning under explicit commission. Keep all uncertainty named above. A working endpoint or a green local command is an instrument; goal attainment still requires the complete acceptance chain.
