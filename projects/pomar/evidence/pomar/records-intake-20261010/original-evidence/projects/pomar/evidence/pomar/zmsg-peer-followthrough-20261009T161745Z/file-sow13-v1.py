from pathlib import Path
import datetime,json,subprocess,hashlib,shutil
p=Path(__file__).resolve().parent;c=p.parents[1];r=c/'org-pomar'
assert subprocess.check_output(['git','-C',str(r),'rev-parse','--show-toplevel']).decode().strip()==str(r)
assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain'])
old=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD']).decode().strip();assert old=='9942afcad943505efca0256fa18a459942fd3b5d'
s=r/'projects/pomar/sow/pomar/POMAR-SOW-13-zmsg-peer-followthrough.md';assert not s.exists()
e=r/'projects/pomar/evidence/pomar/zmsg-peer-followthrough-20261009T161745Z';e.mkdir(parents=True,exist_ok=False)
for f in sorted(p.iterdir()):
 if f.is_file() and f.suffix in {'.txt','.json','.sh','.py'}:shutil.copy2(f,e/f.name)
prior=p.parent/'peer-coordination-20261009T042209Z'
for n in ['ledger-terminal-retention-mail-request.json','ledger-terminal-retention-mail-response.json']:
 if (prior/n).exists():shutil.copy2(prior/n,e/('prior-'+n))
entries=[{'path':f.name,'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()} for f in sorted(e.iterdir())]
(e/'MANIFEST.json').write_text(json.dumps(entries,indent=2)+'\n')
now=datetime.datetime.now(datetime.timezone.utc).isoformat()
s.write_text(f'''---
sow: pomar
project: pomar
n: 13
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 12
requested_by: "operator directive 2026-10-09"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: {r}
work_repo: zeroemployeeorg/pomar
work_worktree: {prior}/workflow
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: {old}
last_head_work_repo: f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "normal records HTTPS transport lacks an approved credential binding; Ledger put concrete provisioning to Rod"
restaufwand: 7
next_three_acts:
  - "ZMAIL_INSTANCE=pomar /Users/rodbot/.local/bin/zmsg inbox; show each new own message before explicit ack"
  - "Recheck qualified owner PID and fence; apply RT's supported normal stop disposition after completed App follow-through"
  - "Review CC's exact teardown repair and f8 verdict; prepare add-only records/pomar publication once actual transport is provisioned"
ledger:
  - claim: exact-published-socket-readiness-tests
    state: SHIPPED
    commit: zeroemployeeorg/pomar@075e209bdd09919e4e1579f472b1d51a070181cd
    check: "published-head native make verify PASS in prior manager-published-native.log; executed after actual PR100 merge, not pre-merge evidence"
  - claim: workflow-head-review-and-publication
    state: HELD
    commit: zeroemployeeorg/pomar@f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67
    check: "56 JS cases plus native make verify PASS; new-head peer verdict and approved workflow publisher remain pending"
  - claim: normal-remote-records-filing
    state: BLOCKED
    commit: rodriveracom/org-zeroemployeeorg@9942afcad943505efca0256fa18a459942fd3b5d
    check: "one normal HTTPS fetch refused missing username binding; local commits and independent object recovery remain verified"
---

# Pomar zmsg peer follow-through

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD

Observation {now}; execution model AGENT. This is an additions-only continuation of the actual terminal record POMAR-CONTINUATION-20261009-TERMINAL-RETENTION.md and qualified-results record. Indexed n13 follows n12 derived by the qualified Go corpus tool; the intervening dated continuation documents remain intact and cited, rather than being reconstructed as contemporaneous numbered SOWs. Rod now directs peer communication exclusively through zmsg while retaining own-org SOW filing. No peer comment was posted on GitHub this turn. A read-only public open-PR inventory is source metadata, not peer communication.

## Actual messenger route and communication

Installed client /Users/rodbot/.local/bin/zmsg was inspected, SHA256 cef5b430a7f396973dc68d064771e15624036925dcf735feb9ad4428c03fb547. This v3 client prefers messenger.zeo.ac:7743; that name does not resolve on this host, and its specified single DNS-only fallback to100.123.206.49 succeeded. The version endpoint reports zmsgd source ab9155517b50c1bf344c3f748513e59f2c24eb29 and binary SHA cc1a8b649a2f28bd42307d1e310064a705beb66a71726da035328502ff82ef50. Pomar generation1 identity returned. No account, permission, global hook/client, resolver, service or key was changed here. Tailnet-node allowed sender plus claimed seat is not independent canonical actor authority.

Eleven unread messages were shown and saved before explicit acknowledgements. Ten tailored, stable-ID updates were actually stored for RT, App, CC, Ledger, Duck, ProfRod, ZeoConnect, ZBS, Architect and Newsroom, covering their concrete dependencies and current owner boundaries. Reading and acknowledging means read, not accepted. Messages and CLI exit/response receipts are retained in projects/pomar/evidence/pomar/zmsg-peer-followthrough-20261009T161745Z. Later ZBS and App replies are preserved separately. The operational channel is now zmsg; future council-summon answers go through Ledger's mailbox packaging route, not GitHub peer comments.

## Actions on actual feedback

RT and App confirm a single owner startup, unchanged3158a52b/86fea902/configc673c276. App performed one actual changed-route hello at15:20:58UTC: SSH exit0, stderr0, typed operator.denied. It therefore did not run operation.get/history/status. Original request/body/outbox identities remain unchanged. This refusal does not prove provider nonacceptance or resolve the absent original operation; no new POST, catchUp/deliver, device renewal, provider login or actor restore was attempted.

I rechecked current PID67578, UID503, unchanged kernel birth05:49:07UTC and exact development command. At16:18:30UTC the approved read-only helper reports ordinary lease86aa527ae5d4f29915b2 fence HELD, endpoints empty, device revision2 expired, original operation ABSENT/UNRESOLVED, message session ABSENT. This is sampled metadata, not an atomic store snapshot or RPC authority. Since App's requested bounded follow-through returned, RT received a concrete request for its supported normal owner stop mechanism and any remaining consumer need. No foreign signal or permanent-service stop is substituted. Runtime root and active log remain excluded from consistent source backups while the writer remains alive.

ZBS replied ans_16e76408dc1458b6 with freshly owner-rechecked full package bindings. A new zbs-final-pair-contract-v3.json preserves original v2 and records package.json blob9ec7452a98d03cbd8494e168f656c3028632855d, SHA32c1e18a601acbaff7e4907b063a4a5f8da4fe36efd30fd5fe11155856a53c78,2945bytes; lock blob2d419436fe502415f35e350e18deb51fbdd380ce, SHA9ef612dcbd1ff9b85d8b3f81d3f0649f4b43f4ab2ec48e04b10f0c53132349f2,303746bytes. Contract SHA61403ded3c98092ecf9e7fd80f1e4825bc97671273bba06b726cfd82e5aa9086. These are owner-reported Git bindings; no current export bytes were received or independently verified. Pair e05c64b5 engine/70008c26 content remains fixed. Architect mirror decision remains pending. Studio116/117 and service DNS naming do not retarget the class. The actual applied result was returned via zmsg.

App's later answer reports corrected holder17273 RUNNING after its earlier82956 failed normal release. No new Pomar-owned catalog implementation is requested: App reads owner-assigned Messenger service; future guest documents require controller-mediated exact mirrored bytes/digest, not direct guest tailnet access or borrowed Runtime/provider identity. record_ref7d9624db remains draft. Pomar has no native job queued and does not borrow App's PASS.

Duck reports both corrected bf9849 source gates PASS and normal exact isolated pre-push holder98008 release06:09UTC. These are owner receipts, not our trusted CI or creative approval. Its live two-call semantic/layout comparison remains HELD. ProfRod reports bd4beb64 qualified source/1340tests/typecheck/36review captures; the exact5354 caller packet and a5e9 installer stay frozen, and external byte/safety disposition plus attended root installation/readbacks still precede the one0df8 first attempt. ZeoConnect confirms no request or run remains between us; W1 stays its local venue. Newsroom receives the complete locked offline uv/build/wheel/distribution plus actual database test/migration requirements; no venue or database qualification is invented.

## Existing plans continue

1. Review CC's exact stream teardown repair on receipt. PR94's unread open peer can block data/Close writes and Attach-slot release;95-97 inherit it. CC source ownership remains exclusive. Store repair99 addressed independently reproduced read mutation/linked-directory findings with our focused race count3 PASS. No new optional transport test is queued ahead of App's active gate.
2. Obtain the f8 exact-head verdict and approved workflow publisher. The old f5 verdict does not approve f8. Existing native/56-case qualification remains valid for unchanged exact bytes; the sealed Shared handoff's original native-NOT_RUN field is historical, and later qualified-result evidence is a separate supplement. Do not reseal historical evidence or repeat404 publication without an actual permitted publisher.
3. Complete normal development owner release after supported method/consumer reconciliation; preserve the original uncertain operation and device refusal. No production/service/account transition follows from that stop.
4. Retain ProfRod caller5354, frozen0df8 attempt and real attended root/readback requirements. Do not replay completed manager adoption or add unrelated council review rounds.
5. Retain ZBS pair while source export remains owner-gated; no Linux trial until exact input bytes and intended toolchain are qualified. Duck Linux rendering qualification remains separate from production rendering.
6. Keep retained-environment retirement semantics, predecessor action-access revocation and retained-e7 signing as the existing separate owner steps; none executed in this communication turn. Resource growth work remains active retention discipline: prior finished own caches released4,690,321,408 allocated bytes; no foreign cache/provider/unique state was removed. Current disk read60percent/356GiB available. No new large checkpoint/image/cache is needed.
7. File records add-only and publish through the actual normal records/pomar lane once credential provisioning arrives. Ledger says the precise HTTPS credential binding is with Rod, and does not authorize credential movement. The100-file transfer preparation, later qualified/terminal records and this SOW remain LOCAL_ONLY until real governance-gated push/readback/D2. No blind divergent branch push, private Git-data publication, hook bypass, credential-store read or guessed SSH route.

## Recovery and resume

Verified original seals remain immutable: qualified-result backup peer-coordination-result-preservation-20261009T0558Z manifest e5d2cd52a1dceca2f6fd0d458f1b68a366a9808ddbae5de32c09a5d031f7f629 (actual seal06:01:26UTC); terminal supplement peer-coordination-terminal-preservation-20261009T061908Z manifest0f95f187d5d89625f7547a7a18a15693679786ffecdd8337f097c7a35b921f82 (actual06:19:15UTC). Complete private base and every ordered Git-object bundle are required. Original source bundles, worktree metadata and unique files remain retained. This new local record will be independently recovered with an additional small private delta; no live store consistency claim.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Resume with own zmsg inbox, current owner inspection and CC exact repair/approval bytes; acknowledge only messages actually read and send applied-result updates with stable IDs. Records authentication is a concrete provisioning dependency, not a new council gate. Existing source/private heads, timestamps and failed evidence remain intact.
''')
print(s);print('new SOW lines',len(s.read_text().splitlines()),'evidence',len(entries));(p/'sow13-preparation.json').write_text(json.dumps({'previous':old,'sow':str(s),'evidence':str(e),'evidence_files':len(entries),'at':now},indent=2)+'\n')
