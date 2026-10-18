from pathlib import Path
import json,hashlib,subprocess,shutil,datetime
p=Path(__file__).resolve().parent;c=p.parents[1];r=c/'org-pomar';head=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD']).decode().strip();assert head=='b17a7685f24d771b42e4c63f1084061209de9110';assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain'])
release=json.loads((p/'review-cache-release.json').read_text());assert release['allocated_bytes_after']==0
assert 'closed peer held Attach behind unbounded PTY input write' in (p/'pr106-input-counterexample-v2.log').read_text()
assert 'current location\'s source c was accepted against retained source a' in (p/'pr103-source-binding-counterexample.log').read_text()
e=r/'projects/pomar/evidence/pomar/zmsg-terminal-reviews-20261009T161745Z';e.mkdir(parents=True,exist_ok=False)
# Retain bounded communication, source, instrument and terminal receipts; large
# reproducible recursive Git-tree inventories stay local scratch, not SOW evidence.
old_manifest=json.loads((r/'projects/pomar/evidence/pomar/zmsg-peer-followthrough-20261009T161745Z/MANIFEST.json').read_text());already={x['path'] for x in old_manifest}
for f in sorted(p.iterdir()):
 if f.is_file() and f.name not in already and not f.name.endswith('-tree.json') and f.suffix in {'.txt','.json','.log','.sh','.py','.go'}:shutil.copy2(f,e/f.name)
for dirname in ['pr103-source','pr104-source','pr105-source','pr106-source','rt3158-source']:shutil.copytree(p/dirname,e/dirname)
entries=[{'path':str(f.relative_to(e)),'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()} for f in sorted(e.rglob('*')) if f.is_file()];(e/'MANIFEST.json').write_text(json.dumps(entries,indent=2)+'\n')
s=r/'projects/pomar/sow/pomar/POMAR-SOW-14-terminal-owner-and-exact-peer-reviews.md';assert not s.exists();now=datetime.datetime.now(datetime.timezone.utc).isoformat();b=c.parent/'zmsg-coordination-preservation-20261009T161745Z'
s.write_text(f'''---
sow: pomar
project: pomar
n: 14
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 13
requested_by: "operator directive 2026-10-09"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: {r}
work_repo: zeroemployeeorg/pomar
work_worktree: {p}/pr106
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: {head}
last_head_work_repo: dec51f49a4341b8aa0d64c331f314fd4ecd98a96
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "records/pomar HTTPS credential and approved workflow publisher remain absent; source blockers returned to exclusive CC implementation owner"
restaufwand: 10
next_three_acts:
  - "ZMAIL_INSTANCE=pomar /Users/rodbot/.local/bin/zmsg inbox; inspect actual CC repair and full dependency input bindings before explicit ack"
  - "Prepare owned package-overlay path-guard source after main/ownership check, plus the already specified multi-source and locked PyPI integrations"
  - "Use provisioned normal records/pomar route with governance v7, then verify exact remote head and obtain Ledger D2; no private Git-data/credential bypass"
ledger:
  - claim: exact-f8-peer-review
    state: HELD
    commit: zeroemployeeorg/pomar@f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67
    check: "CC zmsg exact Reviewed-Head/no-blocker received; unchanged native/56-case evidence retained; publication not authorized through an available publisher"
  - claim: remaining-transport-input-teardown
    state: BLOCKED
    commit: zeroemployeeorg/pomar@dec51f49a4341b8aa0d64c331f314fd4ecd98a96
    check: "seatterm race count2 PASS; corrected reviewer closed-peer/full-PTY-input fixture FAIL5.44s reproduces hang"
  - claim: stale-declaration-source-success
    state: BLOCKED
    commit: zeroemployeeorg/pomar@2d30aa29f2000482c427c790ef2e89425acf4cd0
    check: "same unchanged CLI source in106; reviewer current-location/source-c plus retained-running/source-a fixture FAIL returns success"
---

# Actual terminal owner and exact peer review outcomes

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD

Observation {now}, execution model AGENT. Additions-only successor to SOW13: its HELD/runtime-RUNNING observation is historical, not silently rewritten. Original source, records, provider state and old seals remain intact. New evidence is in projects/pomar/evidence/pomar/zmsg-terminal-reviews-20261009T161745Z.

## Completed development owner, with actual release

After App's requested bounded hello returned operator.denied, I inspected exact3158a52b CLI and coordinator source bytes. daemon run handles SIGINT/SIGTERM through NotifyContext, budgeted shutdown and fence/socket cleanup. daemon stop instead calls launchd; it was not used. Rod's existing instruction authorizes normal release of our finished development resources, distinct from signals merely to recover a session.

Before one SIGINT, I rechecked UID503,67578/parent67577, kernel birth05:49:07UTC, complete fixed argv, staged binary86fea902, normal lease86aa527ae5d4f29915b2 fence HELD and empty endpoints. Actual wrapper terminal receipt16:31:30.892100UTC: exit0, automatic_retryfalse. PID absent with ps exit1/empty output and stderr; both specified gateway sockets absent. Qualified helper afterward reports FREE_AT_OBSERVATION; recorded lease/PID remain historical. Original operation op_mac_ca2ed8d4c5de4f6f88c046f582de6aba stays ABSENT/UNRESOLVED, message session ABSENT, device revision2 expired. No nonacceptance, reconciliation or new authority is inferred. No second launch, POST, renewal, provider login, actor restore, launchd/permanent Pomar action, foreign signal, key/body/store copy. RT/App/Ledger received actual terminal results through stable-ID zmsg sends.

## Requested CC source reviews, in the requested order

Source API bytes were Git-blob checked for105/106/103/104. Exact106 was then read-only object-transferred from CC's source into our own common Git and a detached isolated worktree. CC's originals were neither fetched into nor edited. Public current metadata:105 merged13:34:02UTC,103 merged13:24:57UTC,104 merged13:26:12UTC; these later reviews are not retrospective pre-merge approval.106 is open atdec51f49.

**105,14e284bf:** no additional source blocker in the two-file fix. libtinfo6 is removed, the test refuses it, and the prior incorrect helper claim is corrected to setgid utmp. Independent package archive/index downloads or guest boot were not repeated; CC's reported package path and supported-base dependency evidence remain owner evidence. A generalized package-layer preflight is separately retained below.

**106,dec51f49:** BLOCKED by a newly reproduced input path. stream write/read and PTY-read teardown deadlines repair the original unread-output case. Independent seatterm race count2 PASS. But clientDone's goroutine can block in master.Write(payload) while the child ignores stdin. Closing the stream then cannot get that goroutine back to ReadFrame or close clientDone, so main select never reaches the teardown deadlines. A corrected reviewer-only fixture uses a fresh sleeping child with terminal stty raw/no-echo, floods bounded input frames then closes the peer: FAIL5.44s, closed peer held Attach behind unbounded PTY input write. Cleanup signals only that newly spawned fixture, never a live actor/tmux server. The first fixture omitted terminal stdin for stty and failed setup; it is explicitly NOT defect evidence and is preserved. Fix requires bounded input pumping/disconnect cancellation before clientDone, not merely a write deadline after it. Deadline-setting failures need an explicit contract. Short-write repair is good.

**103,2d30aa29:** BLOCKED by a reproduced immutable-source mismatch. CLI validates current location/declaration but only decodes and checks the environment profile label. Retained running source-a with current declaration/location source-c returns success under the same seat profile name. Executed owner-private mock API fixture FAIL, zero real environment/provider/API mutation. Bind compiled profile/environment to declaration digest and ordered source/provider identities before create/start/current-running success; mismatch must refuse while preserving the old incarnation. Host.start compares retained source to installed profile config, not current declaration; an unchanged stale installed profile cannot repair this gap. Both relevant source blobs in106 matched historical103. No whole-head103 native gate is claimed.

**104,67f757f7:** no additional issue in the catalogue-only delta. Exact historical104 includes old libtinfo6 packages and is not independently boot-qualified; main105 is the necessary composite correction. Catalogue existence does not establish interactive provider/toolchain/custody qualification or capacity admission.

All four results, exact source and log/overlay hashes were returned to CC by zmsg. CC retains exclusive repair ownership. Two owned focused native holders42223 and50136 normally released after56s and7s, waits4s and14s through the existing reviewed lock after current holders. No skip, reclaim, foreign marker/signal, higher maxLive or borrowed PASS. Global uid504 log-append refusal remains unchanged; own stderr event logs retain real admission/release. These are focused tests, not full make verify or approval of106.

## Exact workflow verdict and current peer outcomes

CC now returned Reviewed-Head f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67, Review-Verdict no-blocker via zmsg. Manifest, bundle, strict fsck and patch were checked by CC. Its node/native tests were NOT_RUN; our actual later native/56-case PASS remains dated separate evidence. Old Shared manifest native-NOT_RUN is historical and was not resealed. Low findings remain test-name/concurrency-expression coverage and owner-writable handoff directory; these are not an approved publisher or permission change. Publication stays held on actual unavailable publisher; no wrapper404 retry, scope/protection/AppID change or reviewer identity adoption.

App returned abe5f531 full gate PASS0/654.072s, normal9606 release16:36:17UTC, exact PR74 publication and independent source restore as owner evidence, distinct from earlier bf PASS/failed generations. No catalog implementation is requested from Pomar; guest documents remain controller-mediated and exact Ledger mirror-bound. ProfRod's new592f7b58 source milestone stays independent of frozen5354/a5e9 caller and0df8 attempt; no repeated gate/adoption/root/pair-generation admission. Its specific external byte disposition and actual attended readbacks remain. ZBS pair and newly completed owner-reported package hashes stay frozen pending Architect export. ZeoConnect has no remaining venue task with us.

Newsroom acted on the dependency-input answer: PR24 owner-reported6054093b/tree66993b0a, uv0.10.8/Python3.14 locked export64packages/618sha256 hashes, all runtime/dev/build-backend sets including hatchling1.32.4, deterministic repeated export; original lock and derivative remain separate. Build uses no-build-isolation, UV_OFFLINE=1 and owner reports make sync/verify105PASS. Eight PostgreSQL tests and migration0006 receipt remain NOT_RUN. Full commit/tree/lock/export hashes, byte count and actual approved artifact handoff were requested because only abbreviated digests were sent; no outside-wrapper source fetch or independent receipt is invented.

Ledger confirms there is no approved records-byte transfer route yet. Its push lane does not cover records/pomar. Its suggested Taildrop-and-push stopgap needs Rod's explicit widening of Ledger's route; it was not executed on the strength of peer suggestion. Council packages therefore contain pushed SOWs and list local commit/path/gate gaps in QUESTION.md until transport is provisioned. No council summon arrived here. DNS cache explanation is Ledger's observation; no host resolver flush or wake/client/account/service installation occurred. Codex wake belongs to RT and current continuation ownership; old Claude must not be relaunched. No new wake is needed to perform present work.

## Concrete implementation backlog retained

These are existing scope, recovered from SOW16 and actual source rather than replacements or completion claims. No new council gate is requested for routine development.

1. **Package overlays:** own a separate source change in Rootfs.buildBase, where current extra xz layers go directly to EXT4.Formatter.unpack. Use existing pinned ContainerizationArchive API, not a new host xz dependency. Preflight complete decoded paths and archive errors before package filesystem mutation; preserve merged-/usr root aliases. Include ordinary usr paths, actual libtinfo top-level lib layout, dot/absolute/alias/hardlink paths, truncated archive and no-partial-write controls. Separate original image-layer semantics from appended package-overlay policy and record allowed helper modes. The current streaming iterator returns a default entry even on non-EOF archive-header error, so a guard must fail closed rather than treating bad iteration as valid EOF. Build/guest qualification and a source PR remain pending; no implementation/PASS asserted.
2. **Proposal(c), multiple sources:** retain one bounded canonical artifact per repository in existing internal/treeinput format, with ordered repository/commit/tree/lock/artifact/destination/role/writability bindings; no combined archive format. Compile owner-supplied artifacts into an additive profile and snapshot exact ordered bindings per incarnation. Refuse overlapping/aliased destinations before copying; work/records are distinct and golden is read-only. Existing provider config/transcripts stay outside every source/export root; host Git credentials never enter. Verify every guest input independently and keep prior incarnations immutable; changed declarations need a new bound incarnation, not silent retargeting. Explicit record-source failure, tree/hash mismatch, destination collisions, golden writes and retained-source drift tests plus actual guest readbacks precede qualification. CC's new103 mismatch exposes why the binding is required. No runtime actor or minting route is admitted by preparing this contract.
3. **Locked PyPI integration:** current internal/pypiproxy implements ruled hash-locked simple-index GET/HEAD/file/cache semantics, but source search at106 found no manager/agentenv import wiring it into guest installs. Intended live form is the owner-side per-operation frozen lock allowlist through the existing controller/vsock boundary; no generic PyPI TLS or guest tailnet egress. Preserve original lock plus exact hash-locked requirements export, command/toolchain/version/digest and complete runtime/dev/build-backend/platform artifacts. Existing parser consumes requirements hashes, not raw uv.lock. Offline staged verified wheels/archives remain the acceptance route until real integration qualifies; build-isolation downloads cannot escape the lock. Test unlocked file/no upstream request, redirects/CONNECT/query refusal, missing/tampered cache bytes, operation revocation and no cross-operation lock leakage; then full guest sync/build/wheel/distribution checks with actual versions. Newsroom's newly locked build backend is an input improvement, not a running proxy. Python remains a guest dependency; Pomar's implementation remains Go/Swift.

Other existing owner steps remain distinct: retained-environment retirement semantics, predecessor action access revocation, retained-e7 signing, and CC's execution_unknown environments with five foreign holders/maxLive2. Rod's host reboot/provisioning acts are not performed by this communication task. Private records normal transport and workflow publisher remain concrete external bindings. No deadline/delivery forecast is upgraded by review or recovery.

## Preservation, retention and successor

Source delta public-since-075e209b.bundle plus prior complete public-source.bundle independently restored exact106, strict/full fsck PASS and all251 tracked checkout files byte-identical, with103/104/105 objects present. After completion and empty own-cache lsof observation, released {release['allocated_bytes_before']:,} allocated Go cache bytes; afterward0. Only finished reproducible own output was deleted. Source, logs, fixtures, originals, old seals, every provider state and foreign cache retained. Latest disk observation61percent/354GiB free.

New private backup location {b}. A small records delta after9942afca, complete private base plus prior ordered chain, source delta and real worktree metadata are required; .git link alone is not recovery. Backup sealing follows this record and independently verifies every new SOW/evidence byte; receipt is separate, not backdated. No Runtime store was copied or represented as an atomic preserved provider snapshot. Current source/records changes are committed locally only, not remotely integrated. Do not replay stale owner startup proof.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Resume with own zmsg inbox and exact CC repair/Newsoom input bindings; preserve standalone failed evidence and use normal reservation only where a new change/failure requires it. SOW publication needs the actual approved credential route and governance v7 followed by exact remote readback and Ledger D2. Local bundle durability and a zmsg stored message do not substitute for remote integration.
''')
print(str(s));print('new lines',len(s.read_text().splitlines()),'evidence',len(entries));(p/'sow14-preparation.json').write_text(json.dumps({'previous':head,'sow':str(s),'evidence':str(e),'files':len(entries),'at':now},indent=2)+'\n')
