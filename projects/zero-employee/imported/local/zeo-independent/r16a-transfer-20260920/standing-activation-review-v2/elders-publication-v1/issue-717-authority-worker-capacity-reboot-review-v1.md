# Issue717 — complete continuation evidence after elder5750978008

## Decision requested

Please rule on the narrow recovery of the retained v2 worker claim after cloud-init regenerated the guest SSH host key on the approved resize restart. Should we qualify a bounded host-key transition/reconciliation operation (old owner digest + same volume/VM + independently established replacement key + provider/guest quiescence), or is there an existing admitted route we missed? Also review making guest SSH host keys persistent across cloud-init reruns. No manual owner deletion, mutable policy overwrite, or weakened host authentication is proposed. The current qualified reconcile and transition entry points both require the obsolete SSH pin before they can proceed. Full relevant source is embedded below.

## Executed and observed

- A1/A2 amendments implemented and offline checked; A3 scratch revoke/probe passed with qualified binary. All original live bootstrap policies remain unrevoked.
- Operator explicitly authorized AUTHORITY-05 in chat. Live authority installed and independently read back: issued2026-09-20T16:18:36Z, expires2026-10-20T16:18:36Z. Publisher digest645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603; plan c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa.
- Operator separately approved worker activation, then two-port correction. Missing socket directory was created0700. Same-ID installation refused activation.artifact_conflict without overwriting v1. Installed immutable v2 (only id and two ports differ), digest74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Parked old label was unloaded; distinct .v2 label bootstrapped. This differs from R17a's requested v3 prepared set: R17 was only read during this publication turn. Fresh installed-policy inventory is retrospective evidence, not a claim of pre-activation verification; search scope is recorded.
- Worker ENABLED16:34:05Z. Agent4 authenticated and ran Runtime pipeline45/workflow115. Clone passed and full-go-gate started with pinned image. No successful gate/attestation is claimed.
- Capacity floor stopped worker; owner retained while execution was unresolved.128GiB minus96GiB reserve minus20% floor left only~6GiB real-use budget. Guest container exited137.
- Operator explicitly approved192GiB. Stopped only new orgVM after guest quiescence; detached mapped image, expanded, reattached, restarted. Actual volume UUID unchanged; reserve/floor unchanged; ~51GiB margin now. Clock custody/settledNTP pass. Pipeline45 cancellation via supported provider API read back terminal killed.
- Qualified reconcile refused after restart. Cloud-init logs show old SSH host keys deleted/recreated. Old fingerprint SHA256:duDG31DF1wteFyA5mG6quU76upJ9wQdEU/SPH+UCpQU; current SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU. Provisioning transport observation of new public key is not an admitted runtime pin.

## Current boundary and accountability

Worker paused/parked, owner retained, controller inactive. READINESS-07 never passed; controller preflight was attempted once but refused on absent readiness file before bootstrap dispatch. No unattended App attestation, merge, ruleset write or live bootstrap revocation. DuckTyper agent/claim/policy/service/secrets/guest untouched. PR132 current readback embedded. Deadline2026-10-03T00:00:00Z remains;718 separate,719 sequencing retained.

These steps were only reported in operator chat until now; that reporting failure left elders without the evidence. This single flat packet supplies complete amended scripts, install/readback/rehearsal records, failed attempts, port/capacity recovery and source needed to assess the blocker. Chat approvals are operator instructions in this session, not invented GitHub approvals.

Historical proposal notes may say pending; actual dispatch/readback files and this summary distinguish what subsequently executed. No credentials or private keys are included.

## Evidence 1: PROCEDURE.md

SHA256 `10ad41c9ec443ae4d347db9c64ccf855a1c64eaaf4ce9f9f5f9b0a0b3daab3d5`

```text
0001: # Standing authority/activation — concrete review packet, not executed
0002: 
0003: Ruling5750725022 accepts existing venue/configuration; C1/C2 evidence is in the parent packet. Image transfer now passed exact195bad14 identifier, archive hashes match, donor pipeline38 success. These scripts preserve R11's separate authority/activation/revocation actor rows. Provisioning approval was used for provisioning; no additional grant is inferred from these prepared files.
0004: 
0005: 1. AUTHORITY-05: `python3 authority-block-v2.py --install` after review. This binds UTC invocation time and exactly30days expiry, refuses an existing/revoked standing policy, verifies immutable prepared hashes and qualified binary, installs only the standing publisher under server-runtime, derives its digest from runtime-written canonical bytes, and configures lifecycle with matching plan/publisher digests. Stops before activation. Offline invocation already validated all typed documents; its timestamps/digest are examples, not the future live grant. First failure retains a create-once directory; reconcile before any retry.
0006: 2. WORKER-06: `python3 activate-reviewed-v2.py worker` after authority readback. Requires live binding, policy hash, no revocation, exact binary/Colima hashes, clock custody, actual volume UUID, exactimage, absent newvenueowner, stopped worker and empty newguest Docker inventory. Refuses an existing loaded label, creates one dispatch marker, bootstraps only the new worker plist, and stops for readback. Runtime controls its own admission, labels and scheduling; no manual unpause.
0007: 3. READINESS-07: Codex reads agent4/current worker observations/claim and actual provider pipeline evidence. Pipeline45 is a candidate, not assumed. Retain actual agent ID, repos2/3, pool, binary/process/config hashes and fresh heartbeat, observe real Runtime job. Only verified evidence creates readiness-07.json; never handwrite a passing marker without those reads. A launchd PID is insufficient.
0008: 4. CONTROLLER-08: `python3 activate-reviewed-v2.py controller` only after07. Same exact authority/binary/clock/volume/image checks plus verified readiness marker; bootstrap only standing controller label. N7 reboot runbook retained. Stop for independent lifecycle readback.
0009: 5. ATTEST-09: observe standing qualification/App4796237 result on exactPR132head58d06c7a. If a trigger is needed, use supported `zeo ci server request --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1 --pull 132 --generation <unique retained generation>` once, then reconcile. No handcrafted Appcheck. Preserve source/receipt/log/check chain. PRapproval and merge remain separate.
0010: 6. REVOKE-10: revoke-five-reviewed-v2.py only after independent live-attestation evidence. It requires installed policy bytes match the five inventory hashes in go-only-migration-20260911 before writing any revocation, reads exact revocation records and verifies policy lookup refuses before API use. Never target server-runtime for these five. No revocation executed. All five deadline2026-10-03T00:00:00Z; schedule standing-policy renewal atSOW02 opening before its actual30day expiry.
0011: 
0012: On partial failure preserve markers, owner state and records. No blind bootstrap replay, policy replacement, owner removal or automatic rollback. Use supported reconciliation only after reading actual state. No DuckTyper claim/service/secret mutation.718 separate acceptance remains open;719 opens after SOW01shipment/SOW02underway.
0013: 
0014: ## Amendments from review 5750978008
0015: 
0016: A-1: live plan exists with c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa. Authority v2 verifies existing canonical bytes instead of reinstalling. Offline roots exercise both absent and existing plan paths.
0017: A-2: activation rejects expired binding; controller requires installed lifecycle publisher digest to equal binding.
0018: After WORKER-06, read worker.stdout and worker.stderr: a BLOCKED line is the result, regardless of launchctl PID. After reading and fixing the cause, resume a parked worker with `launchctl kickstart -k gui/501/org.zeroemployee.zeo.ci.worker.org.20260920`; never re-bootstrap the plist.
0019: SOW-02: distinguish missing prerequisites from transient failures after admission, with bounded retry/backoff for the latter. Unattended reboot recovery requires both the volume attached and rodbot GUI session active; automatic login remains UNKNOWN.
0020: Lifecycle install validates actual publisher digest in internal/delivery/server_lifecycle.go:49 and :65 (qualified main source).
0021: Operator authority/worker/controller rows remain separate; this packet does not execute them.
0022: 
0023: A-3 rehearsal passed with the qualified binary in a new scratch root: install exit 0, revoke exit 0, exact record `{ "id": "issue-717-a3-rehearsal-20260920", "state": "REVOKED" }`, probe exit 1 with `delivery.policy_revoked`. Production v2 checks id/state as a subset and retains the same refusal token. No production revocation occurred.
0024: A-2 positive/negative checks execute the actual script assertions in isolation; no launchctl invocation.
```

## Evidence 2: a1-existing-plan-validation/authority-block-v2.py

SHA256 `cdc7ef7319ac33ecd3f6912820efb4728c77063b972b13edc2d2836a3a583c24`

```text
0001: #!/usr/bin/env python3
0002: # Default: offline typed validation only. --install is a separate authority act requiring review.
0003: from pathlib import Path
0004: import datetime,hashlib,json,os,subprocess,sys
0005: p=Path(__file__).resolve().parent
0006: live=len(sys.argv)==2 and sys.argv[1]=='--install'
0007: assert sys.argv[1:]==[] or live
0008: os.umask(0o077)
0009: b=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64')
0010: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
0011: subprocess.run(['shasum','-a','256','-c',str(p/'prepared.sha256')],check=True,stdout=subprocess.DEVNULL)
0012: root=Path('/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime') if live else p/'offline-authority-validation'
0013: if not live:root.mkdir(mode=0o700,exist_ok=True)
0014: assert root.is_dir() and root.stat().st_mode&0o077==0
0015: out=p/('authority-install-dispatched' if live else 'offline-results');out.mkdir(mode=0o700)
0016: policy=json.loads((p/'publisher-policy.input.json').read_text())
0017: assert not (root/'delivery-authority/policies'/(policy['id']+'.json')).exists()
0018: assert not (root/'delivery-authority/revocations'/(policy['id']+'.json')).exists()
0019: # The exact lifetime is fixed; timestamps are bound to this invocation.
0020: now=datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0)
0021: policy['issued_at']=now.isoformat().replace('+00:00','Z')
0022: policy['expires_at']=(now+datetime.timedelta(days=30)).isoformat().replace('+00:00','Z')
0023: (out/'publisher-policy.json').write_text(json.dumps(policy,indent=2)+'\n')
0024: def run(args,name):
0025:  r=subprocess.run([str(b)]+args+['--runtime-root',str(root)],capture_output=True,text=True)
0026:  (out/name).write_text(r.stdout+r.stderr)
0027:  if r.returncode:raise SystemExit('STOP: '+name+' failed; retain records; no automatic replay')
0028:  return json.loads(r.stdout)
0029: plan_path=root/'local-ci/plans/org-runtime-server-20260920-v1.json'
0030: if plan_path.exists():
0031:  assert hashlib.sha256(plan_path.read_bytes()).hexdigest()=='c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa', 'STOP: existing plan digest mismatch'
0032:  plan={'plan_digest':hashlib.sha256(plan_path.read_bytes()).hexdigest(),'state':'EXISTING_VERIFIED','path':str(plan_path)}
0033:  (out/'plan-install.json').write_text(json.dumps(plan,indent=2)+'\n')
0034: else:
0035:  plan=run(['ci','local','install','--file',str(p/'server-plan.json')],'plan-install.json')
0036: assert plan['plan_digest']=='c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa'
0037: run(['delivery','policy','install','--file',str(out/'publisher-policy.json')],'publisher-install.json')
0038: raw=(root/'delivery-authority/policies'/(policy['id']+'.json')).read_bytes();assert json.loads(raw)==policy
0039: # Runtime writes json.Marshal(struct), exactly the representation hashed by localci.Digest.
0040: digest=hashlib.sha256(raw).hexdigest()
0041: lifecycle=json.loads((p/'lifecycle-policy.input.json').read_text())
0042: lifecycle['template_digest']=plan['plan_digest'];lifecycle['publisher_digest']=digest
0043: (out/'lifecycle-policy.json').write_text(json.dumps(lifecycle,indent=2)+'\n')
0044: run(['ci','server','install','--file',str(out/'lifecycle-policy.json')],'lifecycle-install.json')
0045: (out/'binding.json').write_text(json.dumps({'live_install':live,'root':str(root),'issued_at':policy['issued_at'],'expires_at':policy['expires_at'],'publisher_digest':digest,'template_digest':plan['plan_digest'],'lifecycle_id':lifecycle['id']},indent=2)+'\n')
0046: print('LIVE AUTHORITY INSTALLED; STOP before activation' if live else 'OFFLINE VALIDATION PASSED; no live authority installed')
```

## Evidence 3: a1-existing-plan-validation/lifecycle-policy.input.json

SHA256 `9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d`

```text
0001: {
0002:   "schema": "zeo.server-lifecycle-policy/v1",
0003:   "id": "org-runtime-production-20260920-v1",
0004:   "template_plan_id": "org-runtime-server-20260920-v1",
0005:   "template_digest": null,
0006:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
0007:   "publisher_digest": null,
0008:   "first_pipeline": 1,
0009:   "max_candidates": 8,
0010:   "max_source_bytes": 268435456,
0011:   "max_requests": 64,
0012:   "max_stored_source_bytes": 4294967296,
0013:   "fetch_timeout_seconds": 300
0014: }
```

## Evidence 4: a1-existing-plan-validation/offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

SHA256 `ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c`

```text
0001: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:14:09Z","expires_at":"2026-10-20T16:14:09Z"}
```

## Evidence 5: a1-existing-plan-validation/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json

SHA256 `c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa`

```text
0001: {"schema":"zeo.ci-plan/v1","id":"org-runtime-server-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","check_name":"ci/zeo/runtime","colima":{"path":"","sha256":""},"profile":"","worker_binary":"","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","commands":null,"timeout_seconds":7200,"server":{"source":{"pipeline_number":0,"target_branch":"main","pull_request":0,"range_leaf":"runtime-full-go-gate"},"credential_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","url":"https://mac-mini.tail29b7b0.ts.net:8443","repository_id":2,"agent_id":4,"version":"3.18.1","workflow":"runtime-go-v1","configuration_sha256":"c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746","base_sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","event":"push","ref":"refs/heads/main","required_leaves":["git","runtime-full-go-gate"]}}
```

## Evidence 6: a1-existing-plan-validation/offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json

SHA256 `34424ecec159e27f9485194296e1a0df55a6268f29d87a2044c5488395d3a7c8`

```text
0001: {"schema":"zeo.server-lifecycle-policy/v1","id":"org-runtime-production-20260920-v1","template_plan_id":"org-runtime-server-20260920-v1","template_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","publisher_policy_id":"org-runtime-publisher-20260920-v1","publisher_digest":"ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c","first_pipeline":1,"max_candidates":8,"max_source_bytes":268435456,"max_requests":64,"max_stored_source_bytes":4294967296,"fetch_timeout_seconds":300}
```

## Evidence 7: a1-existing-plan-validation/offline-results/binding.json

SHA256 `41a15ea91875c02ede9e099fdff79c5a8c5732c862a6df682d084f99f146125a`

```text
0001: {
0002:   "live_install": false,
0003:   "root": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/a1-existing-plan-validation/offline-authority-validation",
0004:   "issued_at": "2026-09-20T16:14:09Z",
0005:   "expires_at": "2026-10-20T16:14:09Z",
0006:   "publisher_digest": "ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c",
0007:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0008:   "lifecycle_id": "org-runtime-production-20260920-v1"
0009: }
```

## Evidence 8: a1-existing-plan-validation/offline-results/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`

```text
0001: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
```

## Evidence 9: a1-existing-plan-validation/offline-results/lifecycle-policy.json

SHA256 `11f0465133c92980698559768d3a778d7997d5f4a4a6ed4405579b8b93bdefa6`

```text
0001: {
0002:   "schema": "zeo.server-lifecycle-policy/v1",
0003:   "id": "org-runtime-production-20260920-v1",
0004:   "template_plan_id": "org-runtime-server-20260920-v1",
0005:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0006:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
0007:   "publisher_digest": "ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c",
0008:   "first_pipeline": 1,
0009:   "max_candidates": 8,
0010:   "max_source_bytes": 268435456,
0011:   "max_requests": 64,
0012:   "max_stored_source_bytes": 4294967296,
0013:   "fetch_timeout_seconds": 300
0014: }
```

## Evidence 10: a1-existing-plan-validation/offline-results/plan-install.json

SHA256 `ef86575e203c95a3b2e18b4e4a1f9b48517608c9cfc180c19e99d58fd82a8bb1`

```text
0001: {
0002:   "plan_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0003:   "state": "EXISTING_VERIFIED",
0004:   "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/a1-existing-plan-validation/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json"
0005: }
```

## Evidence 11: a1-existing-plan-validation/offline-results/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`

```text
0001: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
```

## Evidence 12: a1-existing-plan-validation/offline-results/publisher-policy.json

SHA256 `7fd74a81cb17be709763af3d8e73bed440a3b2e53b748cac67d45f1fdb41189c`

```text
0001: {
0002:   "id": "org-runtime-publisher-20260920-v1",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": "2026-09-20T16:14:09Z",
0040:   "expires_at": "2026-10-20T16:14:09Z"
0041: }
```

## Evidence 13: a1-existing-plan-validation/prepared.sha256

SHA256 `383b32d617248a60c1502708c122f4b8c4e3579ff2fb6e29657a3c50b43736f2`

```text
0001: 9face280bac8032872105735e38ceb725daccbe61740b2aaff07b7f5e44667b8  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/authority-block-v2.py
0002: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/controller.plist
0003: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/publisher-policy.input.json
0005: 9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/lifecycle-policy.input.json
0006: a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/server-plan.json
0007: 170ee15c195b381f231d35430d376685c94cf5004cf6be5ce1650025ed44d06e  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker-policy.json
0008: 5080cbef6c55ba94147f049aa0908ae4ddec1e8407de83fbc63582346aea344b  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/reboot-recovery.md
```

## Evidence 14: a1-existing-plan-validation/publisher-policy.input.json

SHA256 `739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62`

```text
0001: {
0002:   "id": "org-runtime-publisher-20260920-v1",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": null,
0040:   "expires_at": null
0041: }
```

## Evidence 15: a1-existing-plan-validation/server-plan.json

SHA256 `a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963`

```text
0001: {
0002:   "schema": "zeo.ci-plan/v1",
0003:   "id": "org-runtime-server-20260920-v1",
0004:   "repository": "rodriveracom/zero-employee",
0005:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0006:   "check_name": "ci/zeo/runtime",
0007:   "colima": {
0008:     "path": "",
0009:     "sha256": ""
0010:   },
0011:   "profile": "",
0012:   "worker_binary": "",
0013:   "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0014:   "image": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0015:   "commands": null,
0016:   "timeout_seconds": 7200,
0017:   "server": {
0018:     "source": {
0019:       "pipeline_number": 0,
0020:       "target_branch": "main",
0021:       "pull_request": 0,
0022:       "range_leaf": "runtime-full-go-gate"
0023:     },
0024:     "credential_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0025:     "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0026:     "repository_id": 2,
0027:     "agent_id": 4,
0028:     "version": "3.18.1",
0029:     "workflow": "runtime-go-v1",
0030:     "configuration_sha256": "c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746",
0031:     "base_sha": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0032:     "event": "push",
0033:     "ref": "refs/heads/main",
0034:     "required_leaves": [
0035:       "git",
0036:       "runtime-full-go-gate"
0037:     ]
0038:   }
0039: }
```

## Evidence 16: a1-existing-plan-validation/validation.json

SHA256 `0c0443e981ca4ed92c5c1b26df0f83f21c83cb75c6978058de9076e3578e6d71`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "OFFLINE VALIDATION PASSED; no live authority installed\n",
0004:   "stderr": ""
0005: }
```

## Evidence 17: a1-live-readback.json

SHA256 `e9a9357e5cdef66ef3357174f047e63b096f408b5722737224c7d31c6025aebb`

```text
0001: {
0002:   "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/local-ci/plans/org-runtime-server-20260920-v1.json",
0003:   "sha256": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0004:   "observed_at": "2026-09-20T16:13:36.528616+00:00",
0005:   "standing_publisher_exists": false,
0006:   "standing_lifecycle_exists": false
0007: }
```

## Evidence 18: a2-guard-validation.json

SHA256 `b99c52edf6c8e0b4ba8bde6180937534edb04dc2f17bd1b351291efea1ca88e9`

```text
0001: {
0002:   "expiry-accept": "PASS",
0003:   "expiry-refuse": "PASS",
0004:   "publisher-accept": "PASS",
0005:   "publisher-refuse": "PASS"
0006: }
```

## Evidence 19: a3-revocation-rehearsal/install.json

SHA256 `643f4ad617369ea01070ecb811945be697aad1615b031c0dba309c8e7527384f`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "{\"policy_id\":\"issue-717-a3-rehearsal-20260920\",\"state\":\"INSTALLED\"}\n",
0004:   "stderr": ""
0005: }
```

## Evidence 20: a3-revocation-rehearsal/policy.json

SHA256 `08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674`

```text
0001: {
0002:   "id": "issue-717-a3-rehearsal-20260920",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": "2026-09-20T16:13:36Z",
0040:   "expires_at": "2026-10-20T16:13:36Z"
0041: }
```

## Evidence 21: a3-revocation-rehearsal/probe.json

SHA256 `2df34f8c62b08ccf8598762c21f787b21a75533f0acd69beaeb2f792263bb17d`

```text
0001: {
0002:   "exit_code": 1,
0003:   "stdout": "",
0004:   "stderr": "zeo: delivery.policy_revoked\n"
0005: }
```

## Evidence 22: a3-revocation-rehearsal/revocation-record.json

SHA256 `c3e04edd46a57239875cb0f204409a0784946cec7fa6a3aeb1ef7f117cfd2bee`

```text
0001: {"id":"issue-717-a3-rehearsal-20260920","state":"REVOKED"}
```

## Evidence 23: a3-revocation-rehearsal/revoke.json

SHA256 `0765c95806b10addb2925536a0666d0b35b8703c31ba49a46d8b52c83412f8be`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "",
0004:   "stderr": ""
0005: }
```

## Evidence 24: activate-reviewed-v2.py

SHA256 `8764d48cada24faf9eca6bf4f8ab76fc759dad2005c406747d835b55def77beb`

```text
0001: #!/usr/bin/env python3
0002: # Prepared activation rows. Not executed by packet preparation.
0003: from pathlib import Path
0004: import datetime,hashlib,json,os,plistlib,subprocess,sys
0005: p=Path(__file__).resolve().parent
0006: assert len(sys.argv)==2 and sys.argv[1] in ('worker','controller')
0007: kind=sys.argv[1];os.umask(0o077)
0008: subprocess.run(['shasum','-a','256','-c',str(p/'activation-prepared.sha256')],check=True,stdout=subprocess.DEVNULL)
0009: binding=json.loads((p/'authority-install-dispatched/binding.json').read_text())
0010: assert binding['live_install'] is True
0011: assert datetime.datetime.now(datetime.timezone.utc) < datetime.datetime.fromisoformat(binding['expires_at'].replace('Z','+00:00')), 'STOP: standing authority expired'
0012: cr=Path('/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime')
0013: assert binding['root']==str(cr)
0014: raw=(cr/'delivery-authority/policies/org-runtime-publisher-20260920-v1.json').read_bytes()
0015: assert hashlib.sha256(raw).hexdigest()==binding['publisher_digest']
0016: assert not (cr/'delivery-authority/revocations/org-runtime-publisher-20260920-v1.json').exists()
0017: plist=p/(kind+'.plist');doc=plistlib.loads(plist.read_bytes());b=Path(doc['ProgramArguments'][0])
0018: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
0019: colima='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
0020: assert hashlib.sha256(Path(colima).read_bytes()).hexdigest()=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
0021: env=os.environ.copy();env['COLIMA_HOME']='/Volumes/ZeoOrg20260920/runtime-ci/colima'
0022: clock=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh')
0023: subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-s'],input=clock.read_bytes(),env=env,check=True)
0024: vol=plistlib.loads(subprocess.check_output(['/usr/sbin/diskutil','info','-plist','/Volumes/ZeoOrg20260920']))
0025: assert vol['VolumeUUID']=='283DC34E-1271-47EF-A696-21AB1555BE35'
0026: image=json.loads(subprocess.check_output([colima,'ssh','--profile','wp-linux-org','--','docker','image','inspect','sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562'],env=env))
0027: assert image[0]['Id']=='sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562'
0028: if kind=='worker':
0029:  assert not Path(env['COLIMA_HOME']+'/.zeo-worker-admission-owner.json').exists()
0030:  subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c','set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"'],env=env,check=True)
0031: else:
0032:  lifecycle=json.loads((cr/'server-ci/policies/org-runtime-production-20260920-v1.json').read_text())
0033:  assert lifecycle['publisher_digest']==binding['publisher_digest'], 'STOP: lifecycle publisher digest mismatch'
0034:  # Written only from actual independent READINESS-07 provider/worker evidence.
0035:  r=json.loads((p/'readiness-07.json').read_text())
0036:  assert r['agent_id']==4 and r['repository_id']==2 and r['real_pipeline_observed'] is True and r['worker_state']=='ENABLED'
0037:  assert r['pool']=='zeo-org-20260920'
0038: domain='gui/'+str(os.getuid());label=doc['Label']
0039: prior=subprocess.run(['/bin/launchctl','print',domain+'/'+label],capture_output=True)
0040: assert prior.returncode!=0
0041: (p/(kind+'-activation-dispatched')).mkdir(mode=0o700)
0042: r=subprocess.run(['/bin/launchctl','bootstrap',domain,str(plist)],capture_output=True,text=True)
0043: (p/(kind+'-bootstrap.txt')).write_text(r.stdout+r.stderr)
0044: if r.returncode:raise SystemExit('STOP: bootstrap failed; reconcile before retry')
0045: r=subprocess.run(['/bin/launchctl','print',domain+'/'+label],capture_output=True,text=True)
0046: (p/(kind+'-launchd-readback.txt')).write_text(r.stdout+r.stderr)
0047: assert r.returncode==0
0048: print('BOOTSTRAPPED '+kind+'; STOP for independent runtime/provider readback; PID is not acceptance')
```

## Evidence 25: activation-prepared.sha256

SHA256 `1bdd1872e9df1cff90dd7ea0ba1db9f892c171a74c608ea1c6b8b9c447d4edd2`

```text
0001: 8764d48cada24faf9eca6bf4f8ab76fc759dad2005c406747d835b55def77beb  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/activate-reviewed-v2.py
0002: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/controller.plist
0003: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
```

## Evidence 26: authority-block-v2.py

SHA256 `9face280bac8032872105735e38ceb725daccbe61740b2aaff07b7f5e44667b8`

```text
0001: #!/usr/bin/env python3
0002: # Default: offline typed validation only. --install is a separate authority act requiring review.
0003: from pathlib import Path
0004: import datetime,hashlib,json,os,subprocess,sys
0005: p=Path(__file__).resolve().parent
0006: live=len(sys.argv)==2 and sys.argv[1]=='--install'
0007: assert sys.argv[1:]==[] or live
0008: os.umask(0o077)
0009: b=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64')
0010: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
0011: subprocess.run(['shasum','-a','256','-c',str(p/'prepared.sha256')],check=True,stdout=subprocess.DEVNULL)
0012: root=Path('/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime') if live else p/'offline-authority-validation'
0013: if not live:root.mkdir(mode=0o700)
0014: assert root.is_dir() and root.stat().st_mode&0o077==0
0015: out=p/('authority-install-dispatched' if live else 'offline-results');out.mkdir(mode=0o700)
0016: policy=json.loads((p/'publisher-policy.input.json').read_text())
0017: assert not (root/'delivery-authority/policies'/(policy['id']+'.json')).exists()
0018: assert not (root/'delivery-authority/revocations'/(policy['id']+'.json')).exists()
0019: # The exact lifetime is fixed; timestamps are bound to this invocation.
0020: now=datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0)
0021: policy['issued_at']=now.isoformat().replace('+00:00','Z')
0022: policy['expires_at']=(now+datetime.timedelta(days=30)).isoformat().replace('+00:00','Z')
0023: (out/'publisher-policy.json').write_text(json.dumps(policy,indent=2)+'\n')
0024: def run(args,name):
0025:  r=subprocess.run([str(b)]+args+['--runtime-root',str(root)],capture_output=True,text=True)
0026:  (out/name).write_text(r.stdout+r.stderr)
0027:  if r.returncode:raise SystemExit('STOP: '+name+' failed; retain records; no automatic replay')
0028:  return json.loads(r.stdout)
0029: plan_path=root/'local-ci/plans/org-runtime-server-20260920-v1.json'
0030: if plan_path.exists():
0031:  assert hashlib.sha256(plan_path.read_bytes()).hexdigest()=='c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa', 'STOP: existing plan digest mismatch'
0032:  plan={'plan_digest':hashlib.sha256(plan_path.read_bytes()).hexdigest(),'state':'EXISTING_VERIFIED','path':str(plan_path)}
0033:  (out/'plan-install.json').write_text(json.dumps(plan,indent=2)+'\n')
0034: else:
0035:  plan=run(['ci','local','install','--file',str(p/'server-plan.json')],'plan-install.json')
0036: assert plan['plan_digest']=='c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa'
0037: run(['delivery','policy','install','--file',str(out/'publisher-policy.json')],'publisher-install.json')
0038: raw=(root/'delivery-authority/policies'/(policy['id']+'.json')).read_bytes();assert json.loads(raw)==policy
0039: # Runtime writes json.Marshal(struct), exactly the representation hashed by localci.Digest.
0040: digest=hashlib.sha256(raw).hexdigest()
0041: lifecycle=json.loads((p/'lifecycle-policy.input.json').read_text())
0042: lifecycle['template_digest']=plan['plan_digest'];lifecycle['publisher_digest']=digest
0043: (out/'lifecycle-policy.json').write_text(json.dumps(lifecycle,indent=2)+'\n')
0044: run(['ci','server','install','--file',str(out/'lifecycle-policy.json')],'lifecycle-install.json')
0045: (out/'binding.json').write_text(json.dumps({'live_install':live,'root':str(root),'issued_at':policy['issued_at'],'expires_at':policy['expires_at'],'publisher_digest':digest,'template_digest':plan['plan_digest'],'lifecycle_id':lifecycle['id']},indent=2)+'\n')
0046: print('LIVE AUTHORITY INSTALLED; STOP before activation' if live else 'OFFLINE VALIDATION PASSED; no live authority installed')
```

## Evidence 27: authority-install-dispatched/binding.json

SHA256 `57b8da02697a81a7fde9351c3f12054342d73a3aa0c45cace42ab7ebc4e612b9`

```text
0001: {
0002:   "live_install": true,
0003:   "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
0004:   "issued_at": "2026-09-20T16:18:36Z",
0005:   "expires_at": "2026-10-20T16:18:36Z",
0006:   "publisher_digest": "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603",
0007:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0008:   "lifecycle_id": "org-runtime-production-20260920-v1"
0009: }
```

## Evidence 28: authority-install-dispatched/independent-readback.json

SHA256 `d73f4524eda604067b292b6de100427f732dc830ebfefe7b275d4f89242ef512`

```text
0001: {
0002:   "state": "AUTHORITY_INSTALLED_AND_INDEPENDENTLY_VERIFIED",
0003:   "observed_at": "2026-09-20T16:19:06.146414+00:00",
0004:   "binding": {
0005:     "live_install": true,
0006:     "root": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime",
0007:     "issued_at": "2026-09-20T16:18:36Z",
0008:     "expires_at": "2026-10-20T16:18:36Z",
0009:     "publisher_digest": "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603",
0010:     "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0011:     "lifecycle_id": "org-runtime-production-20260920-v1"
0012:   },
0013:   "install_records": {
0014:     "plan-install.json": {
0015:       "plan_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0016:       "state": "EXISTING_VERIFIED",
0017:       "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/local-ci/plans/org-runtime-server-20260920-v1.json"
0018:     },
0019:     "publisher-install.json": {
0020:       "policy_id": "org-runtime-publisher-20260920-v1",
0021:       "state": "INSTALLED"
0022:     },
0023:     "lifecycle-install.json": {
0024:       "id": "org-runtime-production-20260920-v1",
0025:       "state": "CONFIGURED"
0026:     }
0027:   },
0028:   "installed_files": {
0029:     "publisher": {
0030:       "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/delivery-authority/policies/org-runtime-publisher-20260920-v1.json",
0031:       "sha256": "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603",
0032:       "mode": "0o600",
0033:       "uid": 501
0034:     },
0035:     "plan": {
0036:       "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/local-ci/plans/org-runtime-server-20260920-v1.json",
0037:       "sha256": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0038:       "mode": "0o600",
0039:       "uid": 501
0040:     },
0041:     "lifecycle": {
0042:       "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-ci/policies/org-runtime-production-20260920-v1.json",
0043:       "sha256": "c6e28d2687f1e4fd8741938536e5c72f78a1160bc6a53c85b1b0dd2ffa1f829a",
0044:       "mode": "0o600",
0045:       "uid": 501
0046:     }
0047:   },
0048:   "services": {
0049:     "worker": {
0050:       "label": "org.zeroemployee.zeo.ci.worker.org.20260920",
0051:       "loaded": false,
0052:       "exit_code": 113,
0053:       "stdout": "",
0054:       "stderr": "Bad request.\nCould not find service \"org.zeroemployee.zeo.ci.worker.org.20260920\" in domain for user gui: 501\n"
0055:     },
0056:     "controller": {
0057:       "label": "org.zeroemployee.zeo.ci.controller.org.20260920",
0058:       "loaded": false,
0059:       "exit_code": 113,
0060:       "stdout": "",
0061:       "stderr": "Bad request.\nCould not find service \"org.zeroemployee.zeo.ci.controller.org.20260920\" in domain for user gui: 501\n"
0062:     }
0063:   },
0064:   "next": "WORKER-06; separate operator activation; no activation performed"
0065: }
```

## Evidence 29: authority-install-dispatched/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`

```text
0001: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
```

## Evidence 30: authority-install-dispatched/lifecycle-policy.json

SHA256 `337c09bcc6cf483019e6f36f4bb3f73703db93d592c4af0dea7d17686cafb3d0`

```text
0001: {
0002:   "schema": "zeo.server-lifecycle-policy/v1",
0003:   "id": "org-runtime-production-20260920-v1",
0004:   "template_plan_id": "org-runtime-server-20260920-v1",
0005:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0006:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
0007:   "publisher_digest": "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603",
0008:   "first_pipeline": 1,
0009:   "max_candidates": 8,
0010:   "max_source_bytes": 268435456,
0011:   "max_requests": 64,
0012:   "max_stored_source_bytes": 4294967296,
0013:   "fetch_timeout_seconds": 300
0014: }
```

## Evidence 31: authority-install-dispatched/plan-install.json

SHA256 `7b7fe5e0e118007bb95896077c10a97dc2ba153027b1088cbaa885ec500a245a`

```text
0001: {
0002:   "plan_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0003:   "state": "EXISTING_VERIFIED",
0004:   "path": "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/local-ci/plans/org-runtime-server-20260920-v1.json"
0005: }
```

## Evidence 32: authority-install-dispatched/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`

```text
0001: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
```

## Evidence 33: authority-install-dispatched/publisher-policy.json

SHA256 `130483b67ea266fcfe9f41c66845bc9a62ac6ad492855ed4488a22e6061a21a8`

```text
0001: {
0002:   "id": "org-runtime-publisher-20260920-v1",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": "2026-09-20T16:18:36Z",
0040:   "expires_at": "2026-10-20T16:18:36Z"
0041: }
```

## Evidence 34: capacity-expansion-192g/RESULT.md

SHA256 `e78265ecb6821cd0eb4d9eff641b2fb253258cd44e5a60e1b33f48c221d0d4b1`

```text
0001: # Issue717 — approved192GiB expansion complete; reboot host-key recovery blocked
0002: 
0003: Expanded the existing sparsebundle128→192GiB using hdiutil resize after proving guest quiescence, stopping only wp-linux-org and detaching its independently mapped image. Reattached and restarted the same venue. Volume UUID283DC34E-1271-47EF-A696-21AB1555BE35 unchanged, APFSContainerSize206158430208bytes. Existing96GiB reserve and20% floor unchanged; remaining margin approximately51GiB. Parent capacity passes. Settled clock readback passes with guestagent clock-setting capability absent.
0004: 
0005: Pipeline45 was independently read and canceled through the version3.18.1 documented POST /api/repos/2/pipelines/45/cancel route; readback terminal killed. Original pipeline/step evidence retained. This is reconciliation of the interrupted job, not a successful gate.
0006: 
0007: Qualified ci worker reconcile refused ci.worker_guest_observation_failed. Exact SSH diagnostic identified changed host key. Cloud-init log proves old host keys deleted and regenerated during restart; no speculation of a changed volume or new venue. Prior ED25519 fingerprint SHA256:duDG31DF1wteFyA5mG6quU76upJ9wQdEU/SPH+UCpQU; current SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU. Current public key observed through existing provisioning transport, not yet accepted by runtime.
0008: 
0009: Runtime deliberately keeps strict host checking and hash-pinned known_hosts. Installed policy is immutable, ownership names its exact digest74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Reconcile fences through the old SSH pin before releasing ownership (worker_admission.go:164); transition also checks old pinned inputs (worker_transition_host.go:86). Therefore merely installing a new key/policy cannot safely recover this existing claim through current qualified entry points. No known_hosts replacement, claim deletion, weakened SSH check, or further service start performed.
0010: 
0011: Next engineering action: establish persistent guest host keys across cloud-init reruns and provide a reviewed, qualified recovery path binding old ownership to independently attested new guest key, with provider/guest quiescence and exact-volume checks before any owner transition. Keep existing worker paused and controller inactive meanwhile. Capacity approval is fully executed; this is now a runtime recovery limitation, not a capacity or permission wait.
```

## Evidence 35: capacity-expansion-192g/attach.plist

SHA256 `54a1297afa62afbfcbd4308ae70a2d0eb773720ae8c8c2bc82da8ba7ab4d2b5b`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>system-entities</key>
0006: 	<array>
0007: 		<dict>
0008: 			<key>content-hint</key>
0009: 			<string>GUID_partition_scheme</string>
0010: 			<key>dev-entry</key>
0011: 			<string>/dev/disk11</string>
0012: 			<key>potentially-mountable</key>
0013: 			<false/>
0014: 			<key>unmapped-content-hint</key>
0015: 			<string>GUID_partition_scheme</string>
0016: 		</dict>
0017: 		<dict>
0018: 			<key>content-hint</key>
0019: 			<string>Apple_APFS</string>
0020: 			<key>dev-entry</key>
0021: 			<string>/dev/disk11s2</string>
0022: 			<key>potentially-mountable</key>
0023: 			<false/>
0024: 			<key>unmapped-content-hint</key>
0025: 			<string>7C3457EF-0000-11AA-AA11-00306543ECAC</string>
0026: 		</dict>
0027: 		<dict>
0028: 			<key>content-hint</key>
0029: 			<string>EFI</string>
0030: 			<key>dev-entry</key>
0031: 			<string>/dev/disk11s1</string>
0032: 			<key>potentially-mountable</key>
0033: 			<true/>
0034: 			<key>unmapped-content-hint</key>
0035: 			<string>C12A7328-F81F-11D2-BA4B-00A0C93EC93B</string>
0036: 			<key>volume-kind</key>
0037: 			<string>msdos</string>
0038: 		</dict>
0039: 		<dict>
0040: 			<key>content-hint</key>
0041: 			<string>41504653-0000-11AA-AA11-00306543ECAC</string>
0042: 			<key>dev-entry</key>
0043: 			<string>/dev/disk12s1</string>
0044: 			<key>mount-point</key>
0045: 			<string>/Volumes/ZeoOrg20260920</string>
0046: 			<key>potentially-mountable</key>
0047: 			<true/>
0048: 			<key>unmapped-content-hint</key>
0049: 			<string>41504653-0000-11AA-AA11-00306543ECAC</string>
0050: 			<key>volume-kind</key>
0051: 			<string>apfs</string>
0052: 		</dict>
0053: 		<dict>
0054: 			<key>content-hint</key>
0055: 			<string>EF57347C-0000-11AA-AA11-00306543ECAC</string>
0056: 			<key>dev-entry</key>
0057: 			<string>/dev/disk12</string>
0058: 			<key>potentially-mountable</key>
0059: 			<false/>
0060: 			<key>unmapped-content-hint</key>
0061: 			<string>EF57347C-0000-11AA-AA11-00306543ECAC</string>
0062: 		</dict>
0063: 	</array>
0064: </dict>
0065: </plist>
```

## Evidence 36: capacity-expansion-192g/cancel-response.json

SHA256 `adb95d098a2b6f8eec3ce1fd00dda8b9f41892c1ea98a93d6c6d59b78ad26fba`

```text
0001: {"status": 204, "body": ""}
```

## Evidence 37: capacity-expansion-192g/capacity-after.json

SHA256 `46eb48a9313d430e527c36355cbf4b237975973f7bcd5013691e72cb35e9b2e7`

```text
0001: [
0002:   {
0003:     "path": "/Volumes/ZeoOrg20260920",
0004:     "total_bytes": 206158430208,
0005:     "free_bytes": 199121240064,
0006:     "reserve_bytes": 103079215104,
0007:     "floor_bytes": 41231686042,
0008:     "margin_bytes": 54810338918
0009:   },
0010:   {
0011:     "path": "/Volumes/AIPEMedia1",
0012:     "total_bytes": 1000202272768,
0013:     "free_bytes": 646961381376,
0014:     "reserve_bytes": 171798691840,
0015:     "floor_bytes": 200040454554,
0016:     "margin_bytes": 275122234982
0017:   }
0018: ]
```

## Evidence 38: capacity-expansion-192g/clock-readback.txt

SHA256 `363d1a7a3616d7075ef2dd1f68b8e622014d8cb1d934b6804f0e01d0b9e374c8`

```text
0001: Clock-setting capability remains absent from lima-guestagent
0002:        Server: 185.125.190.56 (ntp.ubuntu.com)
0003: Poll interval: 2min 8s (min: 32s; max 34min 8s)
0004:          Leap: normal
0005:       Version: 4
0006:       Stratum: 2
0007:     Reference: 1D586304
0008:     Precision: 1us (-25)
0009: Root distance: 3.486ms (max: 5s)
0010:        Offset: +6.004ms
0011:         Delay: 97.992ms
0012:        Jitter: 32.576ms
0013:  Packet count: 3
0014:     Frequency: +284.130ppm
```

## Evidence 39: capacity-expansion-192g/detach.json

SHA256 `4a13a96be8f53a0635b5e3fcc09e30c52b8b66763b8bed3fb7d5c530232a6668`

```text
0001: {"exit_code": 0, "stdout": "\"disk11\" ejected.\n", "stderr": ""}
```

## Evidence 40: capacity-expansion-192g/image-before.json

SHA256 `95007694ff8cd440b15bd586ea9f5f94d88a34d7c2d80c45781db15466853a27`

```text
0001: {
0002:   "autodiskmount": true,
0003:   "blockcount": 268435456,
0004:   "blocksize": 512,
0005:   "diskimages2": false,
0006:   "hdid-pid": 27557,
0007:   "icon-path": "/System/Library/PrivateFrameworks/DiskImages.framework/Resources/CDiskImage.icns",
0008:   "image-encrypted": false,
0009:   "image-path": "/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle",
0010:   "image-type": "sparse bundle disk image",
0011:   "owner-uid": 501,
0012:   "removable": true,
0013:   "system-entities": [
0014:     {
0015:       "content-hint": "GUID_partition_scheme",
0016:       "dev-entry": "/dev/disk11"
0017:     },
0018:     {
0019:       "content-hint": "C12A7328-F81F-11D2-BA4B-00A0C93EC93B",
0020:       "dev-entry": "/dev/disk11s1"
0021:     },
0022:     {
0023:       "content-hint": "7C3457EF-0000-11AA-AA11-00306543ECAC",
0024:       "dev-entry": "/dev/disk11s2"
0025:     },
0026:     {
0027:       "content-hint": "EF57347C-0000-11AA-AA11-00306543ECAC",
0028:       "dev-entry": "/dev/disk12"
0029:     },
0030:     {
0031:       "content-hint": "41504653-0000-11AA-AA11-00306543ECAC",
0032:       "dev-entry": "/dev/disk12s1",
0033:       "mount-point": "/Volumes/ZeoOrg20260920"
0034:     }
0035:   ],
0036:   "writeable": true
0037: }
```

## Evidence 41: capacity-expansion-192g/pipeline45-after.json

SHA256 `2fe6f1b72f0159ee1d44cc1234255b7273f57cf96c4a579e58631be5d3012405`

```text
0001: {
0002:   "id": 370,
0003:   "number": 45,
0004:   "author": "matorclawson",
0005:   "parent": 0,
0006:   "event": "pull_request",
0007:   "event_reason": [
0008:     ""
0009:   ],
0010:   "status": "killed",
0011:   "errors": null,
0012:   "created": 1789908846,
0013:   "updated": 1789922446,
0014:   "started": 1789922046,
0015:   "finished": 1789922446,
0016:   "deploy_to": "",
0017:   "deploy_task": "",
0018:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0019:   "branch": "main",
0020:   "rerun_count": 0,
0021:   "ref": "refs/pull/137/merge",
0022:   "refspec": "principal/org-pool-r9-20260920:main",
0023:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
0024:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
0025:   "reviewed_by": "",
0026:   "reviewed": 0,
0027:   "cancel_info": {
0028:     "canceled_by_user": "profrod-principal"
0029:   },
0030:   "workflows": [
0031:     {
0032:       "id": 115,
0033:       "pipeline_id": 370,
0034:       "pid": 1,
0035:       "name": "runtime-go-v1",
0036:       "state": "running",
0037:       "started": 1789922046,
0038:       "agent_id": 4,
0039:       "children": [
0040:         {
0041:           "id": 460,
0042:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
0043:           "pipeline_id": 370,
0044:           "pid": 2,
0045:           "ppid": 1,
0046:           "name": "git",
0047:           "state": "success",
0048:           "exit_code": 0,
0049:           "started": 1789922047,
0050:           "finished": 1789922059,
0051:           "type": "clone"
0052:         },
0053:         {
0054:           "id": 461,
0055:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
0056:           "pipeline_id": 370,
0057:           "pid": 3,
0058:           "ppid": 1,
0059:           "name": "runtime-full-go-gate",
0060:           "state": "running",
0061:           "exit_code": 0,
0062:           "started": 1789922059,
0063:           "type": "commands"
0064:         }
0065:       ]
0066:     }
0067:   ],
0068:   "changed_files": [
0069:     ".release/org-pool-r9-20260920.md",
0070:     ".woodpecker/runtime-go-v1.yml",
0071:     "internal/localci/external_storage.go",
0072:     "internal/localci/worker_admission_host.go",
0073:     "internal/localci/worker_control_root_test.go",
0074:     "internal/localci/worker_live_preconditions_test.go"
0075:   ],
0076:   "pr_draft": true,
0077:   "version": "3.18.1",
0078:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0079:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0080:   "timestamp": 0,
0081:   "sender": "matorclawson",
0082:   "author_email": ""
0083: }
```

## Evidence 42: capacity-expansion-192g/pipeline45-before.json

SHA256 `f139f942e84937205448721eabb55848796b04fdaf1466aa546b66c6bdc899c4`

```text
0001: {
0002:   "id": 370,
0003:   "number": 45,
0004:   "author": "matorclawson",
0005:   "parent": 0,
0006:   "event": "pull_request",
0007:   "event_reason": [
0008:     ""
0009:   ],
0010:   "status": "running",
0011:   "errors": null,
0012:   "created": 1789908846,
0013:   "updated": 1789922046,
0014:   "started": 1789922046,
0015:   "finished": 0,
0016:   "deploy_to": "",
0017:   "deploy_task": "",
0018:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0019:   "branch": "main",
0020:   "rerun_count": 0,
0021:   "ref": "refs/pull/137/merge",
0022:   "refspec": "principal/org-pool-r9-20260920:main",
0023:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
0024:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
0025:   "reviewed_by": "",
0026:   "reviewed": 0,
0027:   "workflows": [
0028:     {
0029:       "id": 115,
0030:       "pipeline_id": 370,
0031:       "pid": 1,
0032:       "name": "runtime-go-v1",
0033:       "state": "running",
0034:       "started": 1789922046,
0035:       "agent_id": 4,
0036:       "children": [
0037:         {
0038:           "id": 460,
0039:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
0040:           "pipeline_id": 370,
0041:           "pid": 2,
0042:           "ppid": 1,
0043:           "name": "git",
0044:           "state": "success",
0045:           "exit_code": 0,
0046:           "started": 1789922047,
0047:           "finished": 1789922059,
0048:           "type": "clone"
0049:         },
0050:         {
0051:           "id": 461,
0052:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
0053:           "pipeline_id": 370,
0054:           "pid": 3,
0055:           "ppid": 1,
0056:           "name": "runtime-full-go-gate",
0057:           "state": "running",
0058:           "exit_code": 0,
0059:           "started": 1789922059,
0060:           "type": "commands"
0061:         }
0062:       ]
0063:     }
0064:   ],
0065:   "changed_files": [
0066:     ".release/org-pool-r9-20260920.md",
0067:     ".woodpecker/runtime-go-v1.yml",
0068:     "internal/localci/external_storage.go",
0069:     "internal/localci/worker_admission_host.go",
0070:     "internal/localci/worker_control_root_test.go",
0071:     "internal/localci/worker_live_preconditions_test.go"
0072:   ],
0073:   "pr_draft": true,
0074:   "version": "3.18.1",
0075:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0076:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0077:   "timestamp": 0,
0078:   "sender": "matorclawson",
0079:   "author_email": ""
0080: }
```

## Evidence 43: capacity-expansion-192g/reboot-host-key-and-quiescence.txt

SHA256 `e3244935803e8999d4318755b2f24a9bcd74471d441690d90d14bc18e28758cb`

```text
0001: colima-wp-linux-org
0002: 256 SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU root@colima-wp-linux-org (ED25519)
0003: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICLErEHIreEqKhfkLzQCNaBHZTG4MUIl7QSRphI7fbBO root@colima-wp-linux-org
0004: 1151:2026-09-20 15:13:31,731 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'rsa', '-N', '', '-f', '/etc/ssh/ssh_host_rsa_key'] with allowed return codes [0] (shell=False, capture=True)
0005: 1153:2026-09-20 15:13:32,291 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ecdsa', '-N', '', '-f', '/etc/ssh/ssh_host_ecdsa_key'] with allowed return codes [0] (shell=False, capture=True)
0006: 1154:2026-09-20 15:13:32,294 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ed25519', '-N', '', '-f', '/etc/ssh/ssh_host_ed25519_key'] with allowed return codes [0] (shell=False, capture=True)
0007: 1806:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ecdsa_key.pub
0008: 1807:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_rsa_key.pub
0009: 1808:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ed25519_key
0010: 1809:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_rsa_key
0011: 1810:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ecdsa_key
0012: 1811:2026-09-20 16:39:42,571 - util.py[DEBUG]: Attempting to remove /etc/ssh/ssh_host_ed25519_key.pub
0013: 1813:2026-09-20 16:39:42,571 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'rsa', '-N', '', '-f', '/etc/ssh/ssh_host_rsa_key'] with allowed return codes [0] (shell=False, capture=True)
0014: 1815:2026-09-20 16:39:43,003 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ecdsa', '-N', '', '-f', '/etc/ssh/ssh_host_ecdsa_key'] with allowed return codes [0] (shell=False, capture=True)
0015: 1816:2026-09-20 16:39:43,007 - subp.py[DEBUG]: Running command ['ssh-keygen', '-t', 'ed25519', '-N', '', '-f', '/etc/ssh/ssh_host_ed25519_key'] with allowed return codes [0] (shell=False, capture=True)
0016: MainPID=0
```

## Evidence 44: capacity-expansion-192g/reconcile.json

SHA256 `cfe62fa09d5444f8c2c8622ba8590180492d0d983a1dee410238271027ca9664`

```text
0001: {"exit_code": 1, "stdout": "", "stderr": "zeo: ci.worker_guest_observation_failed\n"}
```

## Evidence 45: capacity-expansion-192g/resize.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
0001: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## Evidence 46: capacity-expansion-192g/retained-owner.json

SHA256 `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`

```text
0001: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7"}
```

## Evidence 47: capacity-expansion-192g/vm-start.json

SHA256 `2a71698fcedd688a1f4b96890a301ffa9b39f14344ad23d7bc07a6fd5dc15392`

```text
0001: {"exit_code": 0, "stdout": "time=\"2026-09-20T17:39:37+01:00\" level=info msg=\"Using the existing instance `colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"Starting the instance `colima-wp-linux-org` with internal VM driver `vz`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] hostagent socket created at /Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ha.sock\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Starting VZ (hint: to watch the boot progress, see `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/serial*.log`)\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Mounting disk `colima-wp-linux-org` on `/mnt/lima-colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] Converting `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/_disks/colima-wp-linux-org/datadisk` (raw) to a raw disk `/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/_disks/colima-wp-linux-org/datadisk`\"\ntime=\"2026-09-20T17:39:38+01:00\" level=info msg=\"[hostagent] [VZ] - vm state change: running\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] SSH server does not seem to be running on vsock port, using usernet forwarder\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"SSH Local Port: 50874\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 1 of 3: `ssh`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 1 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 2 of 3: `user session is ready for ssh`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 2 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] Waiting for the essential requirement 3 of 3: `Explicitly start ssh ControlMaster`\"\ntime=\"2026-09-20T17:39:44+01:00\" level=info msg=\"[hostagent] The essential requirement 3 of 3 is satisfied\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Waiting for the guest agent to be running\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Forwarding `/var/run/docker.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/docker.sock` (host)\"\ntime=\"2026-09-20T17:39:45+01:00\" level=info msg=\"[hostagent] Forwarding `/var/run/containerd/containerd.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/containerd.sock` (host)\"\ntime=\"2026-09-20T17:39:45+01:00\" level=warning msg=\"[hostagent] guest agent events closed unexpectedly\" error=\"rpc error: code = Unavailable desc = connection error: desc = \\\"transport: Error while dialing: Error Domain=NSPOSIXErrorDomain Code=54 Description=\\\\\\\"The operation couldn\u2019t be completed. Connection reset by peer\\\\\\\" UserInfo={\\\\n}\\\"\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Guest agent is running\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Waiting for the final requirement 1 of 1: `boot scripts must have finished`\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Time sync: guest agent is alive, starting time synchronization\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Not forwarding TCP 0.0.0.0:22\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] Forwarding TCP from 127.0.0.1:53 to 127.0.0.1:53\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"[hostagent] The final requirement 1 of 1 is satisfied\"\ntime=\"2026-09-20T17:39:55+01:00\" level=info msg=\"READY. Run `limactl shell colima-wp-linux-org` to open the shell.\"\ninstalling: 386 OK\ninstalling: amd64 OK\n{\n  \"supported\": [\n    \"linux/arm64\",\n    \"linux/amd64\",\n    \"linux/386\"\n  ],\n  \"emulators\": [\n    \"python3.12\",\n    \"qemu-i386\",\n    \"qemu-x86_64\"\n  ]\n}\ncolima-wp-linux-org\nSuccessfully created context \"colima-wp-linux-org\"\n", "stderr": "time=\"2026-09-20T17:39:37+01:00\" level=info msg=\"starting colima [profile=wp-linux-org]\"\ntime=\"2026-09-20T17:39:37+01:00\" level=info msg=\"runtime: docker\"\ntime=\"2026-09-20T17:39:37+01:00\" level=info msg=\"starting ...\" context=vm\ntime=\"2026-09-20T17:39:56+01:00\" level=info msg=\"provisioning ...\" context=docker\ntime=\"2026-09-20T17:39:57+01:00\" level=info msg=\"starting ...\" context=docker\ntime=\"2026-09-20T17:39:58+01:00\" level=info msg=done\n"}
```

## Evidence 48: capacity-expansion-192g/vm-stop.json

SHA256 `3dbb040eb6470f612ce4f252df29ecc00f316fa77b3f01212b048ea55d911db9`

```text
0001: {"exit_code": 0, "stdout": "Stopping 'docker.service', but its triggering units are still active:\ndocker.socket\ncolima-wp-linux-org\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"Sending SIGINT to hostagent process 42481\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"Waiting for the host agent and the driver processes to shut down\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Received SIGINT, shutting down the host agent\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Shutting down the host agent\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Stopping forwarding `/var/run/docker.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/docker.sock` (host)\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Stopping forwarding `/var/run/containerd/containerd.sock` (guest) to `/Volumes/ZeoOrg20260920/runtime-ci/colima/wp-linux-org/containerd.sock` (host)\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Unmounting disk `colima-wp-linux-org`\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"[hostagent] Shutting down VZ\"\ntime=\"2026-09-20T17:39:07+01:00\" level=info msg=\"[hostagent] [VZ] - vm state change: stopped\"\ntime=\"2026-09-20T17:39:07+01:00\" level=info msg=\"Waiting for the instance to shut down\"\ntime=\"2026-09-20T17:39:08+01:00\" level=info msg=\"The instance colima-wp-linux-org has shut down\"\n", "stderr": "time=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping colima [profile=wp-linux-org]\"\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping ...\" context=docker\ntime=\"2026-09-20T17:39:06+01:00\" level=info msg=\"stopping ...\" context=vm\ntime=\"2026-09-20T17:39:08+01:00\" level=info msg=done\n"}
```

## Evidence 49: capacity-expansion-192g/volume-after.json

SHA256 `dcb7ec9584bbfc503bf90d5a63516995108213f52fe0c9fc23f1daf81f861c5f`

```text
0001: {
0002:   "APFSContainerFree": 199115870208,
0003:   "APFSContainerReference": "disk12",
0004:   "APFSContainerSize": 206158430208,
0005:   "APFSPhysicalStores": [
0006:     {
0007:       "APFSPhysicalStore": "disk11s2"
0008:     }
0009:   ],
0010:   "APFSSnapshot": false,
0011:   "Bootable": true,
0012:   "BusProtocol": "Disk Image",
0013:   "CanBeMadeBootable": false,
0014:   "CanBeMadeBootableRequiresDestroy": false,
0015:   "CapacityInUse": 6908919808,
0016:   "Content": "41504653-0000-11AA-AA11-00306543ECAC",
0017:   "DeviceBlockSize": 4096,
0018:   "DeviceIdentifier": "disk12s1",
0019:   "DeviceNode": "/dev/disk12s1",
0020:   "DeviceTreePath": "IODeviceTree:/",
0021:   "DiskUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
0022:   "Ejectable": true,
0023:   "EjectableMediaAutomaticUnderSoftwareControl": true,
0024:   "EjectableOnly": true,
0025:   "Encryption": false,
0026:   "EncryptionThisVolumeProper": false,
0027:   "FileVault": false,
0028:   "FilesystemName": "APFS",
0029:   "FilesystemType": "apfs",
0030:   "FilesystemUserVisibleName": "APFS",
0031:   "FreeSpace": 0,
0032:   "GlobalPermissionsEnabled": false,
0033:   "IOKitSize": 206158430208,
0034:   "IORegistryEntryName": "ZeoOrg20260920",
0035:   "Internal": false,
0036:   "Locked": false,
0037:   "MediaName": "",
0038:   "MediaType": "Generic",
0039:   "MountPoint": "/Volumes/ZeoOrg20260920",
0040:   "OSInternalMedia": false,
0041:   "ParentWholeDisk": "disk12",
0042:   "PartitionMapPartition": false,
0043:   "RAIDMaster": false,
0044:   "RAIDSlice": false,
0045:   "Removable": true,
0046:   "RemovableMedia": true,
0047:   "RemovableMediaOrExternalDevice": true,
0048:   "SMARTDeviceSpecificKeysMayVaryNotGuaranteed": {},
0049:   "SMARTStatus": "Not Supported",
0050:   "Sealed": "No",
0051:   "Size": 206158430208,
0052:   "SupportsGlobalPermissionsDisable": true,
0053:   "SystemImage": false,
0054:   "TotalSize": 206158430208,
0055:   "VolumeAllocationBlockSize": 4096,
0056:   "VolumeName": "ZeoOrg20260920",
0057:   "VolumeSize": 0,
0058:   "VolumeUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
0059:   "WholeDisk": false,
0060:   "Writable": true,
0061:   "WritableMedia": true,
0062:   "WritableVolume": true
0063: }
```

## Evidence 50: capacity-expansion-192g/volume-before.json

SHA256 `813e74d1adccab752591c74390d1df36d92efa25513536664542e77f1dd354a2`

```text
0001: {
0002:   "APFSContainerFree": 130193149952,
0003:   "APFSContainerReference": "disk12",
0004:   "APFSContainerSize": 137229197312,
0005:   "APFSPhysicalStores": [
0006:     {
0007:       "APFSPhysicalStore": "disk11s2"
0008:     }
0009:   ],
0010:   "APFSSnapshot": false,
0011:   "Bootable": true,
0012:   "BusProtocol": "Disk Image",
0013:   "CanBeMadeBootable": false,
0014:   "CanBeMadeBootableRequiresDestroy": false,
0015:   "CapacityInUse": 6908788736,
0016:   "Content": "41504653-0000-11AA-AA11-00306543ECAC",
0017:   "DeviceBlockSize": 4096,
0018:   "DeviceIdentifier": "disk12s1",
0019:   "DeviceNode": "/dev/disk12s1",
0020:   "DeviceTreePath": "IODeviceTree:/",
0021:   "DiskUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
0022:   "Ejectable": true,
0023:   "EjectableMediaAutomaticUnderSoftwareControl": true,
0024:   "EjectableOnly": true,
0025:   "Encryption": false,
0026:   "EncryptionThisVolumeProper": false,
0027:   "FileVault": false,
0028:   "FilesystemName": "APFS",
0029:   "FilesystemType": "apfs",
0030:   "FilesystemUserVisibleName": "APFS",
0031:   "FreeSpace": 0,
0032:   "GlobalPermissionsEnabled": false,
0033:   "IOKitSize": 137229197312,
0034:   "IORegistryEntryName": "ZeoOrg20260920",
0035:   "Internal": false,
0036:   "Locked": false,
0037:   "MediaName": "",
0038:   "MediaType": "Generic",
0039:   "MountPoint": "/Volumes/ZeoOrg20260920",
0040:   "OSInternalMedia": false,
0041:   "ParentWholeDisk": "disk12",
0042:   "PartitionMapPartition": false,
0043:   "RAIDMaster": false,
0044:   "RAIDSlice": false,
0045:   "Removable": true,
0046:   "RemovableMedia": true,
0047:   "RemovableMediaOrExternalDevice": true,
0048:   "SMARTDeviceSpecificKeysMayVaryNotGuaranteed": {},
0049:   "SMARTStatus": "Not Supported",
0050:   "Sealed": "No",
0051:   "Size": 137229197312,
0052:   "SupportsGlobalPermissionsDisable": true,
0053:   "SystemImage": false,
0054:   "TotalSize": 137229197312,
0055:   "VolumeAllocationBlockSize": 4096,
0056:   "VolumeName": "ZeoOrg20260920",
0057:   "VolumeSize": 0,
0058:   "VolumeUUID": "283DC34E-1271-47EF-A696-21AB1555BE35",
0059:   "WholeDisk": false,
0060:   "Writable": true,
0061:   "WritableMedia": true,
0062:   "WritableVolume": true
0063: }
```

## Evidence 51: capacity-failure-readback/RECOVERY.md

SHA256 `f2f2781e8f050903d0d067d4431a92141d6e204c09d86bec79019c49d1a4ea78`

```text
0001: # Capacity failure: recovery inputs and boundaries
0002: 
0003: Port correction is applied as immutable policy org-runtime-worker-20260920-v2, SHA256 74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Original v1 remains intact. Original parked launchd label was unloaded after readback; new label org.zeroemployee.zeo.ci.worker.org.20260920.v2 is loaded but parked.
0004: 
0005: Worker reached ENABLED and provider assigned Runtime pipeline45/workflow115 to agent4. The clone succeeded; runtime-full-go-gate started. The continuous storage check subsequently refused capacity and fenced transport/agent, retaining the owner because guest execution was unresolved during cleanup. Current guest unit MainPID=0, no running containers; retained container71842be83155 exited137. Provider still reports pipeline45 running. No successful job or attestation is claimed. READINESS-07 did not pass and no readiness marker exists; controller activation refused before dispatch.
0006: 
0007: 128GiB venue with96GiB reserve and20% floor leaves about6.2GiB for use. Current capacity margin is -331880039bytes. Parent reserve still has275167688294bytes margin. Merely retrying cannot work. Guest has a770518016byte transfer archive, but reclaiming that duplicate provides less than1GiB and does not establish enough headroom for the full gate. No files or claims were deleted.
0008: 
0009: Proposed recovery: increase the sparse venue to192GiB, retaining96GiB reserve and20% floor (approximately57.6GiB usable before filesystem overhead, around51GiB beyond current allocation). This exceeds the earlier explicit128GiB capacity decision and remains unapplied. Preserve current UUID where the storage tooling permits, otherwise follow configuration re-pin review; never assume identity preservation. Re-read actual parent capacity and image/device mapping before preparing exact resize operations.
0010: 
0011: Before any worker restart: reconcile pipeline45 through supported Woodpecker cancellation/terminal-state readback after proving guest execution ended; retain original logs and exit137. Use qualified zeo ci worker reconcile --runtime-root /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920 --plan org-runtime-worker-20260920-v2 to release ownership only once BOTH admitted repository inventories and guest quiescence pass. Never remove owner manually. Confirm clock/custody/capacity and image/worker digests, then kickstart the existing v2 label. Read live readiness before controller activation.
0012: 
0013: Standing authority remains installed, expires2026-10-20T16:18:36Z. Bootstrap revocations still due before2026-10-03T00:00:00Z after standing attestation. No production revocation, GitHub mutation, ruleset act, or DuckTyper workload change performed.
```

## Evidence 52: capacity-failure-readback/agent.json

SHA256 `b2f3dd35769c12d692d04d133d1f718f272e76d1781a8e851c8df063b375b226`

```text
0001: {
0002:   "id": 4,
0003:   "last_contact": 1789922094,
0004:   "no_schedule": true,
0005:   "custom_labels": {
0006:     "!pool": "zeo-org-20260920",
0007:     "platform": "linux/arm64",
0008:     "repo": "*"
0009:   },
0010:   "version": "3.18.1",
0011:   "platform": "linux/arm64",
0012:   "backend": "docker",
0013:   "capacity": 1
0014: }
```

## Evidence 53: capacity-failure-readback/capacity.json

SHA256 `180cf90ac638132c70ea352e0560a22a962c75ad6e03d6a425fbcb50f2aa6f3d`

```text
0001: [
0002:   {
0003:     "path": "/Volumes/ZeoOrg20260920",
0004:     "total_bytes": 137229197312,
0005:     "free_bytes": 130193174528,
0006:     "floor_bytes": 27445839463,
0007:     "reserve_bytes": 103079215104,
0008:     "margin_bytes": -331880039
0009:   },
0010:   {
0011:     "path": "/Volumes/AIPEMedia1",
0012:     "total_bytes": 1000202272768,
0013:     "free_bytes": 647006834688,
0014:     "floor_bytes": 200040454554,
0015:     "reserve_bytes": 171798691840,
0016:     "margin_bytes": 275167688294
0017:   }
0018: ]
```

## Evidence 54: capacity-failure-readback/guest.txt

SHA256 `3a341e59414464326e794c5ba4e8fde050ef23ee6a0f5a402ff75a0026f8a516`

```text
0001: MainPID=0
0002: 71842be83155 195bad14b6a0 Exited (137) About a minute ago
0003: 770518016 /home/rodbot.guest/org-worker-20260920/runtime-image.tar
0004: Filesystem      Size  Used Avail Use% Mounted on
0005: /dev/root        19G  2.0G   17G  11% /
```

## Evidence 55: capacity-failure-readback/observations.json

SHA256 `3ad197c11f89c93b175db065361426d6b8b0e4379436a3b12559b7c166d4b8f1`

```text
0001: [
0002:   {
0003:     "state": "PREPARING",
0004:     "at": "2026-09-20T16:33:55.676696Z"
0005:   },
0006:   {
0007:     "state": "ENABLED",
0008:     "at": "2026-09-20T16:34:05.81473Z"
0009:   },
0010:   {
0011:     "state": "BLOCKED",
0012:     "reason": "ci.storage_capacity_refused\nci.worker_guest_execution_unresolved",
0013:     "at": "2026-09-20T16:35:09.945824Z"
0014:   }
0015: ]
```

## Evidence 56: capacity-failure-readback/pipeline45.json

SHA256 `dc8403358700da00f57273468f09a43fca2d398850029988834c61978a970e75`

```text
0001: {
0002:   "id": 370,
0003:   "number": 45,
0004:   "author": "matorclawson",
0005:   "parent": 0,
0006:   "event": "pull_request",
0007:   "event_reason": [
0008:     ""
0009:   ],
0010:   "status": "running",
0011:   "errors": null,
0012:   "created": 1789908846,
0013:   "updated": 1789922046,
0014:   "started": 1789922046,
0015:   "finished": 0,
0016:   "deploy_to": "",
0017:   "deploy_task": "",
0018:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0019:   "branch": "main",
0020:   "rerun_count": 0,
0021:   "ref": "refs/pull/137/merge",
0022:   "refspec": "principal/org-pool-r9-20260920:main",
0023:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
0024:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
0025:   "reviewed_by": "",
0026:   "reviewed": 0,
0027:   "workflows": [
0028:     {
0029:       "id": 115,
0030:       "pipeline_id": 370,
0031:       "pid": 1,
0032:       "name": "runtime-go-v1",
0033:       "state": "running",
0034:       "started": 1789922046,
0035:       "agent_id": 4,
0036:       "children": [
0037:         {
0038:           "id": 460,
0039:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
0040:           "pipeline_id": 370,
0041:           "pid": 2,
0042:           "ppid": 1,
0043:           "name": "git",
0044:           "state": "success",
0045:           "exit_code": 0,
0046:           "started": 1789922047,
0047:           "finished": 1789922059,
0048:           "type": "clone"
0049:         },
0050:         {
0051:           "id": 461,
0052:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
0053:           "pipeline_id": 370,
0054:           "pid": 3,
0055:           "ppid": 1,
0056:           "name": "runtime-full-go-gate",
0057:           "state": "running",
0058:           "exit_code": 0,
0059:           "started": 1789922059,
0060:           "type": "commands"
0061:         }
0062:       ]
0063:     }
0064:   ],
0065:   "changed_files": [
0066:     ".release/org-pool-r9-20260920.md",
0067:     ".woodpecker/runtime-go-v1.yml",
0068:     "internal/localci/external_storage.go",
0069:     "internal/localci/worker_admission_host.go",
0070:     "internal/localci/worker_control_root_test.go",
0071:     "internal/localci/worker_live_preconditions_test.go"
0072:   ],
0073:   "pr_draft": true,
0074:   "version": "3.18.1",
0075:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0076:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0077:   "timestamp": 0,
0078:   "sender": "matorclawson",
0079:   "author_email": ""
0080: }
```

## Evidence 57: capacity-failure-readback/retained-owner.json

SHA256 `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`

```text
0001: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7"}
```

## Evidence 58: controller.plist

SHA256 `123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>EnvironmentVariables</key>
0006: 	<dict>
0007: 		<key>HOME</key>
0008: 		<string>/Users/rodbot</string>
0009: 		<key>LC_ALL</key>
0010: 		<string>C</string>
0011: 		<key>PATH</key>
0012: 		<string>/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
0013: 	</dict>
0014: 	<key>ExitTimeOut</key>
0015: 	<integer>40</integer>
0016: 	<key>KeepAlive</key>
0017: 	<dict>
0018: 		<key>SuccessfulExit</key>
0019: 		<false/>
0020: 	</dict>
0021: 	<key>Label</key>
0022: 	<string>org.zeroemployee.zeo.ci.controller.org.20260920</string>
0023: 	<key>ProgramArguments</key>
0024: 	<array>
0025: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
0026: 		<string>ci</string>
0027: 		<string>server</string>
0028: 		<string>serve</string>
0029: 		<string>--runtime-root</string>
0030: 		<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime</string>
0031: 		<string>--policy</string>
0032: 		<string>org-runtime-production-20260920-v1</string>
0033: 		<string>--interval</string>
0034: 		<string>60</string>
0035: 	</array>
0036: 	<key>RunAtLoad</key>
0037: 	<true/>
0038: 	<key>StandardErrorPath</key>
0039: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stderr</string>
0040: 	<key>StandardOutPath</key>
0041: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout</string>
0042: 	<key>ThrottleInterval</key>
0043: 	<integer>15</integer>
0044: </dict>
0045: </plist>
```

## Evidence 59: lifecycle-policy.input.json

SHA256 `9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d`

```text
0001: {
0002:   "schema": "zeo.server-lifecycle-policy/v1",
0003:   "id": "org-runtime-production-20260920-v1",
0004:   "template_plan_id": "org-runtime-server-20260920-v1",
0005:   "template_digest": null,
0006:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
0007:   "publisher_digest": null,
0008:   "first_pipeline": 1,
0009:   "max_candidates": 8,
0010:   "max_source_bytes": 268435456,
0011:   "max_requests": 64,
0012:   "max_stored_source_bytes": 4294967296,
0013:   "fetch_timeout_seconds": 300
0014: }
```

## Evidence 60: offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

SHA256 `24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d`

```text
0001: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:13:36Z","expires_at":"2026-10-20T16:13:36Z"}
```

## Evidence 61: offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json

SHA256 `c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa`

```text
0001: {"schema":"zeo.ci-plan/v1","id":"org-runtime-server-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","check_name":"ci/zeo/runtime","colima":{"path":"","sha256":""},"profile":"","worker_binary":"","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","commands":null,"timeout_seconds":7200,"server":{"source":{"pipeline_number":0,"target_branch":"main","pull_request":0,"range_leaf":"runtime-full-go-gate"},"credential_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","url":"https://mac-mini.tail29b7b0.ts.net:8443","repository_id":2,"agent_id":4,"version":"3.18.1","workflow":"runtime-go-v1","configuration_sha256":"c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746","base_sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","event":"push","ref":"refs/heads/main","required_leaves":["git","runtime-full-go-gate"]}}
```

## Evidence 62: offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json

SHA256 `5f3c021fef5f96cebb07ec302be82fa6615e1de6b2db4b789e310c13bc3952bd`

```text
0001: {"schema":"zeo.server-lifecycle-policy/v1","id":"org-runtime-production-20260920-v1","template_plan_id":"org-runtime-server-20260920-v1","template_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","publisher_policy_id":"org-runtime-publisher-20260920-v1","publisher_digest":"24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d","first_pipeline":1,"max_candidates":8,"max_source_bytes":268435456,"max_requests":64,"max_stored_source_bytes":4294967296,"fetch_timeout_seconds":300}
```

## Evidence 63: offline-results/binding.json

SHA256 `ec68f10ff15e78a08d6da516bba974f624468feb3b0cbc572800e932d03591d9`

```text
0001: {
0002:   "live_install": false,
0003:   "root": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/offline-authority-validation",
0004:   "issued_at": "2026-09-20T16:13:36Z",
0005:   "expires_at": "2026-10-20T16:13:36Z",
0006:   "publisher_digest": "24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d",
0007:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0008:   "lifecycle_id": "org-runtime-production-20260920-v1"
0009: }
```

## Evidence 64: offline-results/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`

```text
0001: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
```

## Evidence 65: offline-results/lifecycle-policy.json

SHA256 `d3c4fdebea2dbe9c12a89fc1de069d0b890bd6a0035e0c5866dcc468ebf6f315`

```text
0001: {
0002:   "schema": "zeo.server-lifecycle-policy/v1",
0003:   "id": "org-runtime-production-20260920-v1",
0004:   "template_plan_id": "org-runtime-server-20260920-v1",
0005:   "template_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0006:   "publisher_policy_id": "org-runtime-publisher-20260920-v1",
0007:   "publisher_digest": "24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d",
0008:   "first_pipeline": 1,
0009:   "max_candidates": 8,
0010:   "max_source_bytes": 268435456,
0011:   "max_requests": 64,
0012:   "max_stored_source_bytes": 4294967296,
0013:   "fetch_timeout_seconds": 300
0014: }
```

## Evidence 66: offline-results/plan-install.json

SHA256 `c093721e7e8993ff824b28106686f6d97a9ad127c36e5f179401d2a6b5e915ec`

```text
0001: {"id":"org-runtime-server-20260920-v1","plan_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","state":"CONFIGURED"}
```

## Evidence 67: offline-results/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`

```text
0001: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
```

## Evidence 68: offline-results/publisher-policy.json

SHA256 `55b1894b77598c1df412d9c5603076d6343a4359f5046004d68c3ed6a623e3af`

```text
0001: {
0002:   "id": "org-runtime-publisher-20260920-v1",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": "2026-09-20T16:13:36Z",
0040:   "expires_at": "2026-10-20T16:13:36Z"
0041: }
```

## Evidence 69: prepared.sha256

SHA256 `383b32d617248a60c1502708c122f4b8c4e3579ff2fb6e29657a3c50b43736f2`

```text
0001: 9face280bac8032872105735e38ceb725daccbe61740b2aaff07b7f5e44667b8  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/authority-block-v2.py
0002: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/controller.plist
0003: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/publisher-policy.input.json
0005: 9dd48ca5134d0e68330646c5d8ccb6af590bfde732c3946696a3d14a02c85d7d  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/lifecycle-policy.input.json
0006: a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/server-plan.json
0007: 170ee15c195b381f231d35430d376685c94cf5004cf6be5ce1650025ed44d06e  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker-policy.json
0008: 5080cbef6c55ba94147f049aa0908ae4ddec1e8407de83fbc63582346aea344b  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/reboot-recovery.md
```

## Evidence 70: publisher-policy.input.json

SHA256 `739a4b47f87567f2b6d72e015cc50e052bf5157e9f0c4e8ebe9b491cb8891b62`

```text
0001: {
0002:   "id": "org-runtime-publisher-20260920-v1",
0003:   "repository": "rodriveracom/zero-employee",
0004:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0005:   "base_branch": "main",
0006:   "author_logins": [
0007:     "profrod-principal",
0008:     "matorclawson"
0009:   ],
0010:   "reviewer_logins": [
0011:     "rodriveracom"
0012:   ],
0013:   "branch_prefixes": [
0014:     "principal/",
0015:     "codex/"
0016:   ],
0017:   "paths": [
0018:     "**"
0019:   ],
0020:   "identity": {
0021:     "app_id": "4796237",
0022:     "installation_id": 158299297,
0023:     "slug": "zeo-delivery",
0024:     "api_base_url": "https://api.github.com",
0025:     "expected_integration_id": 4796237
0026:   },
0027:   "keychain_service": "zeo-delivery",
0028:   "keychain_account": "app-4796237",
0029:   "ruleset_id": 21196807,
0030:   "required_checks": [
0031:     "ci/zeo/runtime"
0032:   ],
0033:   "check_publisher_id": 4796237,
0034:   "check_publishers": {
0035:     "ci/zeo/runtime": 4796237
0036:   },
0037:   "bypass_evidence_scope": "delivery_actor",
0038:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078",
0039:   "issued_at": null,
0040:   "expires_at": null
0041: }
```

## Evidence 71: readiness-07-evidence/agent.json

SHA256 `884f8fc3e91d7f4b13964457a64a5c423e1522fb82f4c67fced6f6c69ca0e42e`

```text
0001: {
0002:   "id": 4,
0003:   "last_contact": 1789922094,
0004:   "platform": "linux/arm64",
0005:   "backend": "docker",
0006:   "capacity": 1,
0007:   "version": "3.18.1",
0008:   "custom_labels": {
0009:     "!pool": "zeo-org-20260920",
0010:     "platform": "linux/arm64",
0011:     "repo": "*"
0012:   },
0013:   "no_schedule": true
0014: }
```

## Evidence 72: readiness-07-evidence/pipeline45.json

SHA256 `dc8403358700da00f57273468f09a43fca2d398850029988834c61978a970e75`

```text
0001: {
0002:   "id": 370,
0003:   "number": 45,
0004:   "author": "matorclawson",
0005:   "parent": 0,
0006:   "event": "pull_request",
0007:   "event_reason": [
0008:     ""
0009:   ],
0010:   "status": "running",
0011:   "errors": null,
0012:   "created": 1789908846,
0013:   "updated": 1789922046,
0014:   "started": 1789922046,
0015:   "finished": 0,
0016:   "deploy_to": "",
0017:   "deploy_task": "",
0018:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0019:   "branch": "main",
0020:   "rerun_count": 0,
0021:   "ref": "refs/pull/137/merge",
0022:   "refspec": "principal/org-pool-r9-20260920:main",
0023:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
0024:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
0025:   "reviewed_by": "",
0026:   "reviewed": 0,
0027:   "workflows": [
0028:     {
0029:       "id": 115,
0030:       "pipeline_id": 370,
0031:       "pid": 1,
0032:       "name": "runtime-go-v1",
0033:       "state": "running",
0034:       "started": 1789922046,
0035:       "agent_id": 4,
0036:       "children": [
0037:         {
0038:           "id": 460,
0039:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
0040:           "pipeline_id": 370,
0041:           "pid": 2,
0042:           "ppid": 1,
0043:           "name": "git",
0044:           "state": "success",
0045:           "exit_code": 0,
0046:           "started": 1789922047,
0047:           "finished": 1789922059,
0048:           "type": "clone"
0049:         },
0050:         {
0051:           "id": 461,
0052:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
0053:           "pipeline_id": 370,
0054:           "pid": 3,
0055:           "ppid": 1,
0056:           "name": "runtime-full-go-gate",
0057:           "state": "running",
0058:           "exit_code": 0,
0059:           "started": 1789922059,
0060:           "type": "commands"
0061:         }
0062:       ]
0063:     }
0064:   ],
0065:   "changed_files": [
0066:     ".release/org-pool-r9-20260920.md",
0067:     ".woodpecker/runtime-go-v1.yml",
0068:     "internal/localci/external_storage.go",
0069:     "internal/localci/worker_admission_host.go",
0070:     "internal/localci/worker_control_root_test.go",
0071:     "internal/localci/worker_live_preconditions_test.go"
0072:   ],
0073:   "pr_draft": true,
0074:   "version": "3.18.1",
0075:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0076:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
0077:   "timestamp": 0,
0078:   "sender": "matorclawson",
0079:   "author_email": ""
0080: }
```

## Evidence 73: reboot-recovery.md

SHA256 `5080cbef6c55ba94147f049aa0908ae4ddec1e8407de83fbc63582346aea344b`

```text
0001: # N7 reboot recovery — explicit manual recovery selected
0002: 
0003: Volume UUID: `283DC34E-1271-47EF-A696-21AB1555BE35`. Parent UUID: `8A5FA18C-96EE-3D0E-85CB-26CEF0389E85`.
0004: 
0005: The sparsebundle is not automatically attached on host boot. Admission must remain fail-closed until the same volume is mounted. This manual recovery cost is recorded for SOW02; this procedure does not claim unattended reboot recovery.
0006: 
0007: 1. Read `diskutil info -plist /Volumes/AIPEMedia1` and require the exact parent UUID above. Require the existing `/Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle`; never recreate it.
0008: 2. If `/Volumes/ZeoOrg20260920` is already mounted, verify its exact UUID. If absent, attach only the retained image:
0009: 
0010: ```sh
0011: hdiutil attach -nobrowse /Volumes/AIPEMedia1/zeo-org-20260920/venue.sparsebundle
0012: ```
0013: 
0014: 3. Read `diskutil info -plist /Volumes/ZeoOrg20260920`; require UUID `283DC34E-1271-47EF-A696-21AB1555BE35` before using its Colima home. An unexpected existing mount is a stop, not a reason to detach it or overwrite files.
0015: 4. Follow the final reviewed worker/controller recovery block with its qualified binary, immutable policy digest and actual ownership state. Do not manually remove the owner file or substitute a new policy. Recheck clock custody, storage reservations and service identity before enabling scheduling.
0016: 5. Preserve recovery evidence on717. Controller startup is held until this runbook is included in the reviewed activation packet. Exact launchd labels are in inert `worker.plist` and `controller.plist`; they have not been bootstrapped.
```

## Evidence 74: revoke-five-reviewed-v2.py

SHA256 `cc38f5551d3e68d056debb1e760eb22528c7e7d28876087c99c2b07bc7abc3fd`

```text
0001: #!/usr/bin/env python3
0002: # Prepared review block only. Execute only after verified standing attestation.
0003: from pathlib import Path
0004: import json,hashlib,subprocess,datetime,os
0005: p=Path(__file__).resolve().parent
0006: b=Path('/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64')
0007: assert hashlib.sha256(b.read_bytes()).hexdigest()=='54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1'
0008: # This evidence must be produced by the independent live readback, not this script.
0009: a=json.loads((p.parent/'standing-attestation-verified.json').read_text())
0010: assert a['standing_controller_live'] is True and a['worker_agent_id']==4 and a['publisher_app_id']==4796237 and a['conclusion']=='success'
0011: assert a['head_sha']=='58d06c7aed009c90b3fdf3458827a10d5e42e2a1'
0012: root=Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911')
0013: rows=[r for r in json.loads((p.parent/'bootstrap-root-inventory.json').read_text()) if r['root']==str(root)]
0014: assert len(rows)==5
0015: for r in rows:
0016:  f=root/'delivery-authority/policies'/(r['id']+'.json')
0017:  assert f.is_file() and hashlib.sha256(f.read_bytes()).hexdigest()==r['policy_sha256']
0018:  assert json.loads(f.read_text())['id']==r['id']
0019:  assert not (root/'delivery-authority/revocations'/(r['id']+'.json')).exists()
0020: os.umask(0o077);out=p/'revocation-dispatched';out.mkdir(mode=0o700)
0021: for r in rows:
0022:  subprocess.run([str(b),'delivery','policy','revoke','--runtime-root',str(root),'--id',r['id']],check=True)
0023:  doc=json.loads((root/'delivery-authority/revocations'/(r['id']+'.json')).read_text())
0024:  assert doc.get('id')==r['id'] and doc.get('state')=='REVOKED'
0025:  # Policy lookup refuses before any credential/client operation.
0026:  check=subprocess.run([str(b),'delivery','policy','probe','--runtime-root',str(root),'--id',r['id']],capture_output=True,text=True)
0027:  assert check.returncode!=0 and 'delivery.policy_revoked' in check.stderr
0028:  (out/(r['id']+'.json')).write_text(json.dumps({'id':r['id'],'root':str(root),'revocation':doc,'refusal':check.stderr.strip()})+'\n')
0029: print('All five exact-root revocations and refusal checks verified')
```

## Evidence 75: server-plan.json

SHA256 `a06462188b044024875d7488b82b4d2112ccdcc95c33fa1e6c1a30957a8f5963`

```text
0001: {
0002:   "schema": "zeo.ci-plan/v1",
0003:   "id": "org-runtime-server-20260920-v1",
0004:   "repository": "rodriveracom/zero-employee",
0005:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller",
0006:   "check_name": "ci/zeo/runtime",
0007:   "colima": {
0008:     "path": "",
0009:     "sha256": ""
0010:   },
0011:   "profile": "",
0012:   "worker_binary": "",
0013:   "worker_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0014:   "image": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0015:   "commands": null,
0016:   "timeout_seconds": 7200,
0017:   "server": {
0018:     "source": {
0019:       "pipeline_number": 0,
0020:       "target_branch": "main",
0021:       "pull_request": 0,
0022:       "range_leaf": "runtime-full-go-gate"
0023:     },
0024:     "credential_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0025:     "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0026:     "repository_id": 2,
0027:     "agent_id": 4,
0028:     "version": "3.18.1",
0029:     "workflow": "runtime-go-v1",
0030:     "configuration_sha256": "c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746",
0031:     "base_sha": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0032:     "event": "push",
0033:     "ref": "refs/heads/main",
0034:     "required_leaves": [
0035:       "git",
0036:       "runtime-full-go-gate"
0037:     ]
0038:   }
0039: }
```

## Evidence 76: worker-bootstrap.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
```

## Evidence 77: worker-launchd-readback.txt

SHA256 `7dc9883069b465283e2c168854fc8ed9cc3e8a5221560efeadc8a7f142230c65`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 	type = LaunchAgent
0005: 	state = xpcproxy
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v1
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	pid = 76357
0044: 	immediate reason = speculative
0045: 	forks = 0
0046: 	execs = 0
0047: 	initialized = 0
0048: 	trampolined = 0
0049: 	started suspended = 0
0050: 	proxy started suspended = 0
0051: 	checked allocations = 0 (queried = 0)
0052: 	checked allocations reason = no host
0053: 	checked allocations flags = 0x0
0054: 	last exit code = (never exited)
0055: 
0056: 	semaphores = {
0057: 		successful exit => 0
0058: 	}
0059: 
0060: 	resource coalition = {
0061: 		ID = 275577
0062: 		type = resource
0063: 		state = active
0064: 		active count = 1
0065: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0066: 	}
0067: 
0068: 	jetsam coalition = {
0069: 		ID = 275578
0070: 		type = jetsam
0071: 		state = active
0072: 		active count = 1
0073: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0074: 	}
0075: 
0076: 	spawn type = background (5)
0077: 	jetsam priority = 40
0078: 	jetsam memory limit (active) = (unlimited)
0079: 	jetsam memory limit (inactive) = (unlimited)
0080: 	jetsamproperties category = daemon
0081: 	jetsam thread limit = 32
0082: 	cpumon = default
0083: 
0084: 	properties = runatload | low priority i/o | inferred program
0085: }
```

## Evidence 78: worker-policy.json

SHA256 `170ee15c195b381f231d35430d376685c94cf5004cf6be5ce1650025ed44d06e`

```text
0001: {
0002:   "schema": "zeo.worker-admission-policy/v2",
0003:   "id": "org-runtime-worker-20260920-v1",
0004:   "repository": "",
0005:   "repository_id": 0,
0006:   "agent_id": 4,
0007:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0008:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0009:   "storage": {
0010:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
0011:     "mount_point": "/Volumes/ZeoOrg20260920",
0012:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
0013:     "reserved_bytes": 103079215104,
0014:     "parent_mount_point": "/Volumes/AIPEMedia1",
0015:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
0016:     "parent_reserved_bytes": 171798691840
0017:   },
0018:   "ssh": {
0019:     "path": "/usr/bin/ssh",
0020:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
0021:   },
0022:   "ssh_config": {
0023:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
0024:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
0025:   },
0026:   "known_hosts": {
0027:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
0028:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
0029:   },
0030:   "control_ssh_config": {
0031:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
0032:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
0033:   },
0034:   "control_ssh_host": "lima-colima-wp-control",
0035:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
0036:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
0037:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
0038:   "ssh_host": "lima-colima-wp-linux-org",
0039:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
0040:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0041:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
0042:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
0043:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0044:   "firewall": [
0045:     {
0046:       "family": "iptables",
0047:       "chain": "ZEO_CI_EGRESS",
0048:       "rules": [
0049:         [
0050:           "-m",
0051:           "conntrack",
0052:           "--ctstate",
0053:           "RELATED,ESTABLISHED",
0054:           "-j",
0055:           "RETURN"
0056:         ],
0057:         [
0058:           "-d",
0059:           "192.168.5.3/32",
0060:           "-p",
0061:           "udp",
0062:           "-m",
0063:           "udp",
0064:           "--dport",
0065:           "53",
0066:           "-j",
0067:           "RETURN"
0068:         ],
0069:         [
0070:           "-d",
0071:           "192.168.5.3/32",
0072:           "-p",
0073:           "tcp",
0074:           "-m",
0075:           "tcp",
0076:           "--dport",
0077:           "53",
0078:           "-j",
0079:           "RETURN"
0080:         ],
0081:         [
0082:           "-d",
0083:           "0.0.0.0/8",
0084:           "-j",
0085:           "REJECT",
0086:           "--reject-with",
0087:           "icmp-port-unreachable"
0088:         ],
0089:         [
0090:           "-d",
0091:           "10.0.0.0/8",
0092:           "-j",
0093:           "REJECT",
0094:           "--reject-with",
0095:           "icmp-port-unreachable"
0096:         ],
0097:         [
0098:           "-d",
0099:           "100.64.0.0/10",
0100:           "-j",
0101:           "REJECT",
0102:           "--reject-with",
0103:           "icmp-port-unreachable"
0104:         ],
0105:         [
0106:           "-d",
0107:           "127.0.0.0/8",
0108:           "-j",
0109:           "REJECT",
0110:           "--reject-with",
0111:           "icmp-port-unreachable"
0112:         ],
0113:         [
0114:           "-d",
0115:           "169.254.0.0/16",
0116:           "-j",
0117:           "REJECT",
0118:           "--reject-with",
0119:           "icmp-port-unreachable"
0120:         ],
0121:         [
0122:           "-d",
0123:           "172.16.0.0/12",
0124:           "-j",
0125:           "REJECT",
0126:           "--reject-with",
0127:           "icmp-port-unreachable"
0128:         ],
0129:         [
0130:           "-d",
0131:           "192.168.0.0/16",
0132:           "-j",
0133:           "REJECT",
0134:           "--reject-with",
0135:           "icmp-port-unreachable"
0136:         ],
0137:         [
0138:           "-d",
0139:           "224.0.0.0/4",
0140:           "-j",
0141:           "REJECT",
0142:           "--reject-with",
0143:           "icmp-port-unreachable"
0144:         ],
0145:         [
0146:           "-j",
0147:           "RETURN"
0148:         ]
0149:       ]
0150:     },
0151:     {
0152:       "family": "iptables",
0153:       "chain": "DOCKER-USER",
0154:       "rules": [
0155:         [
0156:           "-i",
0157:           "br+",
0158:           "-j",
0159:           "ZEO_CI_EGRESS"
0160:         ],
0161:         [
0162:           "-i",
0163:           "docker0",
0164:           "-j",
0165:           "ZEO_CI_EGRESS"
0166:         ]
0167:       ]
0168:     },
0169:     {
0170:       "family": "iptables",
0171:       "chain": "INPUT",
0172:       "rules": [
0173:         [
0174:           "-d",
0175:           "192.168.5.3/32",
0176:           "-i",
0177:           "br+",
0178:           "-p",
0179:           "tcp",
0180:           "-m",
0181:           "tcp",
0182:           "--dport",
0183:           "53",
0184:           "-j",
0185:           "ACCEPT"
0186:         ],
0187:         [
0188:           "-d",
0189:           "192.168.5.3/32",
0190:           "-i",
0191:           "br+",
0192:           "-p",
0193:           "udp",
0194:           "-m",
0195:           "udp",
0196:           "--dport",
0197:           "53",
0198:           "-j",
0199:           "ACCEPT"
0200:         ],
0201:         [
0202:           "-d",
0203:           "192.168.5.3/32",
0204:           "-i",
0205:           "docker0",
0206:           "-p",
0207:           "tcp",
0208:           "-m",
0209:           "tcp",
0210:           "--dport",
0211:           "53",
0212:           "-j",
0213:           "ACCEPT"
0214:         ],
0215:         [
0216:           "-d",
0217:           "192.168.5.3/32",
0218:           "-i",
0219:           "docker0",
0220:           "-p",
0221:           "udp",
0222:           "-m",
0223:           "udp",
0224:           "--dport",
0225:           "53",
0226:           "-j",
0227:           "ACCEPT"
0228:         ],
0229:         [
0230:           "-i",
0231:           "br+",
0232:           "-j",
0233:           "REJECT",
0234:           "--reject-with",
0235:           "icmp-port-unreachable"
0236:         ],
0237:         [
0238:           "-i",
0239:           "docker0",
0240:           "-j",
0241:           "REJECT",
0242:           "--reject-with",
0243:           "icmp-port-unreachable"
0244:         ]
0245:       ]
0246:     },
0247:     {
0248:       "family": "ip6tables",
0249:       "chain": "INPUT",
0250:       "rules": [
0251:         [
0252:           "-i",
0253:           "br+",
0254:           "-j",
0255:           "REJECT",
0256:           "--reject-with",
0257:           "icmp6-port-unreachable"
0258:         ],
0259:         [
0260:           "-i",
0261:           "docker0",
0262:           "-j",
0263:           "REJECT",
0264:           "--reject-with",
0265:           "icmp6-port-unreachable"
0266:         ]
0267:       ]
0268:     },
0269:     {
0270:       "family": "ip6tables",
0271:       "chain": "FORWARD",
0272:       "rules": [
0273:         [
0274:           "-i",
0275:           "br+",
0276:           "-j",
0277:           "REJECT",
0278:           "--reject-with",
0279:           "icmp6-port-unreachable"
0280:         ],
0281:         [
0282:           "-i",
0283:           "docker0",
0284:           "-j",
0285:           "REJECT",
0286:           "--reject-with",
0287:           "icmp6-port-unreachable"
0288:         ]
0289:       ]
0290:     }
0291:   ],
0292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0293:   "memory_bytes": 1610612736,
0294:   "cpu_quota": 150000,
0295:   "proxy_port": 49102,
0296:   "control_port": 49103,
0297:   "control_remote_port": 49000,
0298:   "worker_port": 49101,
0299:   "repositories": [
0300:     {
0301:       "repository": "rodriveracom/org-zeroemployeeorg",
0302:       "repository_id": 3
0303:     },
0304:     {
0305:       "repository": "rodriveracom/zero-employee",
0306:       "repository_id": 2
0307:     }
0308:   ],
0309:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima"
0310: }
```

## Evidence 79: worker-port-correction-v1/PROCEDURE.md

SHA256 `c4e38507874c5d7442005083a1aed72bca57b498074a6b0763dc0b744b35999c`

```text
0001: # Worker port correction — prepared, not applied
0002: 
0003: WORKER-06 bootstrapped once. First attempt blocked on missing configured socket directory; created exact directory with 0700/UID501 and resumed via reviewed kickstart. Second attempt blocked on control tunnel. Read-only lsof confirms DuckTyper owns 49103 (SSH PID18079) and 49102 (worker PID18058). Both proposed ports 49203/49202 were unoccupied.
0004: 
0005: Agent4 remains no_schedule=true,last_contact=0; owner absent. Worker parked, controller absent. Original observations/logs retained. No donor service/claim changed.
0006: 
0007: Proposed policy changes only proxy_port49102→49202 and control_port49103→49203, retaining guest worker port49101, control remote49000, all identities/digests/paths. Qualified binary offline install PASSED. Before live installation recheck old policy hash4e56ab5f54aa6a8b9ec376afcfc829cab8b3de58adec32384942949391e0c5a8, parked worker, absent owner, stopped guest unit and empty Docker inventory, paused agent4, and new ports free. Preserve installed original, install correction through ci worker install, independently compare canonical bytes and digest, then kickstart the existing loaded label once. No plist re-bootstrap. Read live runtime/provider readiness before any controller activation.
0008: 
0009: The prior reviewed procedure explicitly says no automatic policy replacement after failure. Operator approval of this concrete two-port correction is pending.
```

## Evidence 80: worker-port-correction-v1/controller-launchd.txt

SHA256 `2cfb4afd3f2135cf7a506dd827495334f472be0f65ac6bb3172b6d08e0abafda`

```text
0001: Bad request.
0002: Could not find service "org.zeroemployee.zeo.ci.controller.org.20260920" in domain for user gui: 501
```

## Evidence 81: worker-port-correction-v1/host-ports.txt

SHA256 `de7a7ccab7375d458ca6fbd5bb05cf297daea3de8e82273cfb6497f4ca954ed0`

```text
0001: COMMAND     PID   USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
0002: zeo-darwi 18058 rodbot   10u  IPv4 0x8ca2245911265461      0t0  TCP 127.0.0.1:49102 (LISTEN)
0003: ssh       18079 rodbot    4u  IPv4 0x9d5a9b1540728002      0t0  TCP 127.0.0.1:49103 (LISTEN)
```

## Evidence 82: worker-port-correction-v1/immutable-policy-reconciliation/install.json

SHA256 `c1e67a994b733b539e8df129e572275ac6686ad6c51ae52bf068ead00e9c0797`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "{\"id\":\"org-runtime-worker-20260920-v2\",\"policy_digest\":\"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7\",\"state\":\"CONFIGURED\"}\n",
0004:   "stderr": ""
0005: }
```

## Evidence 83: worker-port-correction-v1/immutable-policy-reconciliation/installed-policy.json

SHA256 `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v2","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 84: worker-port-correction-v1/immutable-policy-reconciliation/new-label-bootstrap.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
0001: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## Evidence 85: worker-port-correction-v1/immutable-policy-reconciliation/old-label-before.txt

SHA256 `c3b142e80e41957f95d741c893691bb480a136ca374515af0b7c5610397c1a2b`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
0002: 	active count = 0
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 	type = LaunchAgent
0005: 	state = not running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v1
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 2
0043: 	last exit code = 0
0044: 
0045: 	semaphores = {
0046: 		successful exit => 0
0047: 	}
0048: 
0049: 	resource coalition = {
0050: 		ID = 275577
0051: 		type = resource
0052: 		state = active
0053: 		active count = 1
0054: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0055: 	}
0056: 
0057: 	jetsam coalition = {
0058: 		ID = 275578
0059: 		type = jetsam
0060: 		state = active
0061: 		active count = 1
0062: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0063: 	}
0064: 
0065: 	spawn type = background (5)
0066: 	jetsam priority = 40
0067: 	jetsam memory limit (active) = (unlimited)
0068: 	jetsam memory limit (inactive) = (unlimited)
0069: 	jetsamproperties category = daemon
0070: 	jetsam thread limit = 32
0071: 	cpumon = default
0072: 
0073: 	properties = runatload | low priority i/o | inferred program
0074: }
```

## Evidence 86: worker-port-correction-v1/immutable-policy-reconciliation/old-label-bootout.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
0001: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## Evidence 87: worker-port-correction-v1/immutable-policy-reconciliation/provider-enabled.json

SHA256 `7d25cf11821f20ec1be1e9c78b7a7030a6feaf755120105ef4ade82758e267a2`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:34:25.816429+00:00",
0003:   "agent": {
0004:     "id": 4,
0005:     "name": "",
0006:     "paused": null,
0007:     "last_contact": 1789922064,
0008:     "platform": "linux/arm64",
0009:     "backend": "docker",
0010:     "capacity": 1,
0011:     "version": "3.18.1",
0012:     "custom_labels": {
0013:       "!pool": "zeo-org-20260920",
0014:       "platform": "linux/arm64",
0015:       "repo": "*"
0016:     },
0017:     "no_schedule": false,
0018:     "owner_id": 1
0019:   },
0020:   "pipelines": [
0021:     {
0022:       "id": 383,
0023:       "number": 47,
0024:       "status": "pending",
0025:       "event": "push",
0026:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0027:       "created": 1789913813,
0028:       "started": 0,
0029:       "finished": 0
0030:     },
0031:     {
0032:       "id": 370,
0033:       "number": 45,
0034:       "status": "running",
0035:       "event": "pull_request",
0036:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0037:       "created": 1789908846,
0038:       "started": 1789922046,
0039:       "finished": 0
0040:     },
0041:     {
0042:       "id": 354,
0043:       "number": 43,
0044:       "status": "canceled",
0045:       "event": "pull_request",
0046:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
0047:       "created": 1789872556,
0048:       "started": 0,
0049:       "finished": 1789908848
0050:     },
0051:     {
0052:       "id": 343,
0053:       "number": 42,
0054:       "status": "pending",
0055:       "event": "pull_request",
0056:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
0057:       "created": 1789868330,
0058:       "started": 0,
0059:       "finished": 0
0060:     },
0061:     {
0062:       "id": 337,
0063:       "number": 40,
0064:       "status": "canceled",
0065:       "event": "push",
0066:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
0067:       "created": 1789867188,
0068:       "started": 0,
0069:       "finished": 1789913815
0070:     },
0071:     {
0072:       "id": 335,
0073:       "number": 39,
0074:       "status": "pending",
0075:       "event": "pull_request",
0076:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
0077:       "created": 1789866559,
0078:       "started": 0,
0079:       "finished": 0
0080:     },
0081:     {
0082:       "id": 325,
0083:       "number": 38,
0084:       "status": "canceled",
0085:       "event": "push",
0086:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
0087:       "created": 1789860032,
0088:       "started": 0,
0089:       "finished": 1789867189
0090:     },
0091:     {
0092:       "id": 323,
0093:       "number": 37,
0094:       "status": "pending",
0095:       "event": "pull_request",
0096:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
0097:       "created": 1789858337,
0098:       "started": 0,
0099:       "finished": 0
0100:     },
0101:     {
0102:       "id": 320,
0103:       "number": 35,
0104:       "status": "canceled",
0105:       "event": "push",
0106:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
0107:       "created": 1789857989,
0108:       "started": 0,
0109:       "finished": 1789860034
0110:     },
0111:     {
0112:       "id": 309,
0113:       "number": 34,
0114:       "status": "canceled",
0115:       "event": "pull_request",
0116:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
0117:       "created": 1789849603,
0118:       "started": 0,
0119:       "finished": 1789858339
0120:     },
0121:     {
0122:       "id": 305,
0123:       "number": 33,
0124:       "status": "pending",
0125:       "event": "pull_request",
0126:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
0127:       "created": 1789848253,
0128:       "started": 0,
0129:       "finished": 0
0130:     },
0131:     {
0132:       "id": 298,
0133:       "number": 31,
0134:       "status": "canceled",
0135:       "event": "push",
0136:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
0137:       "created": 1789837914,
0138:       "started": 0,
0139:       "finished": 1789857990
0140:     },
0141:     {
0142:       "id": 296,
0143:       "number": 30,
0144:       "status": "pending",
0145:       "event": "pull_request",
0146:       "commit": "5929a466139177408d1718cd0175ff8320290699",
0147:       "created": 1789837689,
0148:       "started": 0,
0149:       "finished": 0
0150:     },
0151:     {
0152:       "id": 256,
0153:       "number": 29,
0154:       "status": "canceled",
0155:       "event": "pull_request",
0156:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
0157:       "created": 1789783125,
0158:       "started": 0,
0159:       "finished": 1789868332
0160:     },
0161:     {
0162:       "id": 253,
0163:       "number": 28,
0164:       "status": "canceled",
0165:       "event": "pull_request",
0166:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
0167:       "created": 1789782642,
0168:       "started": 0,
0169:       "finished": 1789848255
0170:     },
0171:     {
0172:       "id": 247,
0173:       "number": 27,
0174:       "status": "canceled",
0175:       "event": "pull_request",
0176:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
0177:       "created": 1789780405,
0178:       "started": 0,
0179:       "finished": 1789783126
0180:     },
0181:     {
0182:       "id": 242,
0183:       "number": 26,
0184:       "status": "canceled",
0185:       "event": "pull_request",
0186:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
0187:       "created": 1789779048,
0188:       "started": 0,
0189:       "finished": 1789780407
0190:     },
0191:     {
0192:       "id": 241,
0193:       "number": 25,
0194:       "status": "canceled",
0195:       "event": "pull_request",
0196:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
0197:       "created": 1789778663,
0198:       "started": 0,
0199:       "finished": 1789779050
0200:     },
0201:     {
0202:       "id": 170,
0203:       "number": 24,
0204:       "status": "pending",
0205:       "event": "pull_request",
0206:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
0207:       "created": 1789549529,
0208:       "started": 0,
0209:       "finished": 0
0210:     },
0211:     {
0212:       "id": 168,
0213:       "number": 23,
0214:       "status": "canceled",
0215:       "event": "pull_request",
0216:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
0217:       "created": 1789524292,
0218:       "started": 0,
0219:       "finished": 1789549531
0220:     },
0221:     {
0222:       "id": 166,
0223:       "number": 22,
0224:       "status": "canceled",
0225:       "event": "push",
0226:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
0227:       "created": 1789523802,
0228:       "started": 0,
0229:       "finished": 1789837916
0230:     },
0231:     {
0232:       "id": 164,
0233:       "number": 21,
0234:       "status": "pending",
0235:       "event": "pull_request",
0236:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
0237:       "created": 1789523733,
0238:       "started": 0,
0239:       "finished": 0
0240:     },
0241:     {
0242:       "id": 161,
0243:       "number": 20,
0244:       "status": "canceled",
0245:       "event": "push",
0246:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
0247:       "created": 1789521614,
0248:       "started": 0,
0249:       "finished": 1789523803
0250:     },
0251:     {
0252:       "id": 160,
0253:       "number": 19,
0254:       "status": "pending",
0255:       "event": "pull_request",
0256:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
0257:       "created": 1789520886,
0258:       "started": 0,
0259:       "finished": 0
0260:     },
0261:     {
0262:       "id": 156,
0263:       "number": 18,
0264:       "status": "pending",
0265:       "event": "pull_request",
0266:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
0267:       "created": 1789504252,
0268:       "started": 0,
0269:       "finished": 0
0270:     },
0271:     {
0272:       "id": 153,
0273:       "number": 17,
0274:       "status": "pending",
0275:       "event": "pull_request",
0276:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
0277:       "created": 1789503776,
0278:       "started": 0,
0279:       "finished": 0
0280:     },
0281:     {
0282:       "id": 151,
0283:       "number": 16,
0284:       "status": "canceled",
0285:       "event": "push",
0286:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
0287:       "created": 1789500486,
0288:       "started": 0,
0289:       "finished": 1789521616
0290:     },
0291:     {
0292:       "id": 149,
0293:       "number": 15,
0294:       "status": "pending",
0295:       "event": "pull_request",
0296:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
0297:       "created": 1789497266,
0298:       "started": 0,
0299:       "finished": 0
0300:     },
0301:     {
0302:       "id": 146,
0303:       "number": 14,
0304:       "status": "canceled",
0305:       "event": "pull_request",
0306:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
0307:       "created": 1789489806,
0308:       "started": 0,
0309:       "finished": 1789497268
0310:     },
0311:     {
0312:       "id": 143,
0313:       "number": 13,
0314:       "status": "canceled",
0315:       "event": "push",
0316:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
0317:       "created": 1789484353,
0318:       "started": 0,
0319:       "finished": 1789500487
0320:     },
0321:     {
0322:       "id": 140,
0323:       "number": 12,
0324:       "status": "pending",
0325:       "event": "pull_request",
0326:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
0327:       "created": 1789483215,
0328:       "started": 0,
0329:       "finished": 0
0330:     },
0331:     {
0332:       "id": 137,
0333:       "number": 11,
0334:       "status": "canceled",
0335:       "event": "push",
0336:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
0337:       "created": 1789482061,
0338:       "started": 0,
0339:       "finished": 1789484355
0340:     },
0341:     {
0342:       "id": 134,
0343:       "number": 10,
0344:       "status": "pending",
0345:       "event": "pull_request",
0346:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
0347:       "created": 1789481836,
0348:       "started": 0,
0349:       "finished": 0
0350:     },
0351:     {
0352:       "id": 133,
0353:       "number": 9,
0354:       "status": "canceled",
0355:       "event": "push",
0356:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
0357:       "created": 1789481421,
0358:       "started": 0,
0359:       "finished": 1789482063
0360:     },
0361:     {
0362:       "id": 131,
0363:       "number": 8,
0364:       "status": "pending",
0365:       "event": "pull_request",
0366:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
0367:       "created": 1789481188,
0368:       "started": 0,
0369:       "finished": 0
0370:     },
0371:     {
0372:       "id": 128,
0373:       "number": 7,
0374:       "status": "canceled",
0375:       "event": "push",
0376:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
0377:       "created": 1789480382,
0378:       "started": 0,
0379:       "finished": 1789481423
0380:     },
0381:     {
0382:       "id": 114,
0383:       "number": 5,
0384:       "status": "canceled",
0385:       "event": "pull_request",
0386:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
0387:       "created": 1789436913,
0388:       "started": 0,
0389:       "finished": 1789483217
0390:     },
0391:     {
0392:       "id": 111,
0393:       "number": 4,
0394:       "status": "canceled",
0395:       "event": "pull_request",
0396:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
0397:       "created": 1789435480,
0398:       "started": 0,
0399:       "finished": 1789436914
0400:     },
0401:     {
0402:       "id": 106,
0403:       "number": 3,
0404:       "status": "canceled",
0405:       "event": "pull_request",
0406:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
0407:       "created": 1789432944,
0408:       "started": 0,
0409:       "finished": 1789435481
0410:     },
0411:     {
0412:       "id": 101,
0413:       "number": 2,
0414:       "status": "canceled",
0415:       "event": "pull_request",
0416:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
0417:       "created": 1789428583,
0418:       "started": 0,
0419:       "finished": 1789432945
0420:     },
0421:     {
0422:       "id": 98,
0423:       "number": 1,
0424:       "status": "canceled",
0425:       "event": "pull_request",
0426:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
0427:       "created": 1789426747,
0428:       "started": 0,
0429:       "finished": 1789428585
0430:     }
0431:   ]
0432: }
```

## Evidence 88: worker-port-correction-v1/immutable-policy-reconciliation/worker-policy.json

SHA256 `b92860eec9622a2a5096abde78abafeb58801d92a10ebbac8cdc37c749e040b8`

```text
0001: {
0002:   "schema": "zeo.worker-admission-policy/v2",
0003:   "id": "org-runtime-worker-20260920-v2",
0004:   "repository": "",
0005:   "repository_id": 0,
0006:   "agent_id": 4,
0007:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0008:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0009:   "storage": {
0010:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
0011:     "mount_point": "/Volumes/ZeoOrg20260920",
0012:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
0013:     "reserved_bytes": 103079215104,
0014:     "parent_mount_point": "/Volumes/AIPEMedia1",
0015:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
0016:     "parent_reserved_bytes": 171798691840
0017:   },
0018:   "ssh": {
0019:     "path": "/usr/bin/ssh",
0020:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
0021:   },
0022:   "ssh_config": {
0023:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
0024:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
0025:   },
0026:   "known_hosts": {
0027:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
0028:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
0029:   },
0030:   "control_ssh_config": {
0031:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
0032:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
0033:   },
0034:   "control_ssh_host": "lima-colima-wp-control",
0035:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
0036:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
0037:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
0038:   "ssh_host": "lima-colima-wp-linux-org",
0039:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
0040:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0041:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
0042:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
0043:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0044:   "firewall": [
0045:     {
0046:       "family": "iptables",
0047:       "chain": "ZEO_CI_EGRESS",
0048:       "rules": [
0049:         [
0050:           "-m",
0051:           "conntrack",
0052:           "--ctstate",
0053:           "RELATED,ESTABLISHED",
0054:           "-j",
0055:           "RETURN"
0056:         ],
0057:         [
0058:           "-d",
0059:           "192.168.5.3/32",
0060:           "-p",
0061:           "udp",
0062:           "-m",
0063:           "udp",
0064:           "--dport",
0065:           "53",
0066:           "-j",
0067:           "RETURN"
0068:         ],
0069:         [
0070:           "-d",
0071:           "192.168.5.3/32",
0072:           "-p",
0073:           "tcp",
0074:           "-m",
0075:           "tcp",
0076:           "--dport",
0077:           "53",
0078:           "-j",
0079:           "RETURN"
0080:         ],
0081:         [
0082:           "-d",
0083:           "0.0.0.0/8",
0084:           "-j",
0085:           "REJECT",
0086:           "--reject-with",
0087:           "icmp-port-unreachable"
0088:         ],
0089:         [
0090:           "-d",
0091:           "10.0.0.0/8",
0092:           "-j",
0093:           "REJECT",
0094:           "--reject-with",
0095:           "icmp-port-unreachable"
0096:         ],
0097:         [
0098:           "-d",
0099:           "100.64.0.0/10",
0100:           "-j",
0101:           "REJECT",
0102:           "--reject-with",
0103:           "icmp-port-unreachable"
0104:         ],
0105:         [
0106:           "-d",
0107:           "127.0.0.0/8",
0108:           "-j",
0109:           "REJECT",
0110:           "--reject-with",
0111:           "icmp-port-unreachable"
0112:         ],
0113:         [
0114:           "-d",
0115:           "169.254.0.0/16",
0116:           "-j",
0117:           "REJECT",
0118:           "--reject-with",
0119:           "icmp-port-unreachable"
0120:         ],
0121:         [
0122:           "-d",
0123:           "172.16.0.0/12",
0124:           "-j",
0125:           "REJECT",
0126:           "--reject-with",
0127:           "icmp-port-unreachable"
0128:         ],
0129:         [
0130:           "-d",
0131:           "192.168.0.0/16",
0132:           "-j",
0133:           "REJECT",
0134:           "--reject-with",
0135:           "icmp-port-unreachable"
0136:         ],
0137:         [
0138:           "-d",
0139:           "224.0.0.0/4",
0140:           "-j",
0141:           "REJECT",
0142:           "--reject-with",
0143:           "icmp-port-unreachable"
0144:         ],
0145:         [
0146:           "-j",
0147:           "RETURN"
0148:         ]
0149:       ]
0150:     },
0151:     {
0152:       "family": "iptables",
0153:       "chain": "DOCKER-USER",
0154:       "rules": [
0155:         [
0156:           "-i",
0157:           "br+",
0158:           "-j",
0159:           "ZEO_CI_EGRESS"
0160:         ],
0161:         [
0162:           "-i",
0163:           "docker0",
0164:           "-j",
0165:           "ZEO_CI_EGRESS"
0166:         ]
0167:       ]
0168:     },
0169:     {
0170:       "family": "iptables",
0171:       "chain": "INPUT",
0172:       "rules": [
0173:         [
0174:           "-d",
0175:           "192.168.5.3/32",
0176:           "-i",
0177:           "br+",
0178:           "-p",
0179:           "tcp",
0180:           "-m",
0181:           "tcp",
0182:           "--dport",
0183:           "53",
0184:           "-j",
0185:           "ACCEPT"
0186:         ],
0187:         [
0188:           "-d",
0189:           "192.168.5.3/32",
0190:           "-i",
0191:           "br+",
0192:           "-p",
0193:           "udp",
0194:           "-m",
0195:           "udp",
0196:           "--dport",
0197:           "53",
0198:           "-j",
0199:           "ACCEPT"
0200:         ],
0201:         [
0202:           "-d",
0203:           "192.168.5.3/32",
0204:           "-i",
0205:           "docker0",
0206:           "-p",
0207:           "tcp",
0208:           "-m",
0209:           "tcp",
0210:           "--dport",
0211:           "53",
0212:           "-j",
0213:           "ACCEPT"
0214:         ],
0215:         [
0216:           "-d",
0217:           "192.168.5.3/32",
0218:           "-i",
0219:           "docker0",
0220:           "-p",
0221:           "udp",
0222:           "-m",
0223:           "udp",
0224:           "--dport",
0225:           "53",
0226:           "-j",
0227:           "ACCEPT"
0228:         ],
0229:         [
0230:           "-i",
0231:           "br+",
0232:           "-j",
0233:           "REJECT",
0234:           "--reject-with",
0235:           "icmp-port-unreachable"
0236:         ],
0237:         [
0238:           "-i",
0239:           "docker0",
0240:           "-j",
0241:           "REJECT",
0242:           "--reject-with",
0243:           "icmp-port-unreachable"
0244:         ]
0245:       ]
0246:     },
0247:     {
0248:       "family": "ip6tables",
0249:       "chain": "INPUT",
0250:       "rules": [
0251:         [
0252:           "-i",
0253:           "br+",
0254:           "-j",
0255:           "REJECT",
0256:           "--reject-with",
0257:           "icmp6-port-unreachable"
0258:         ],
0259:         [
0260:           "-i",
0261:           "docker0",
0262:           "-j",
0263:           "REJECT",
0264:           "--reject-with",
0265:           "icmp6-port-unreachable"
0266:         ]
0267:       ]
0268:     },
0269:     {
0270:       "family": "ip6tables",
0271:       "chain": "FORWARD",
0272:       "rules": [
0273:         [
0274:           "-i",
0275:           "br+",
0276:           "-j",
0277:           "REJECT",
0278:           "--reject-with",
0279:           "icmp6-port-unreachable"
0280:         ],
0281:         [
0282:           "-i",
0283:           "docker0",
0284:           "-j",
0285:           "REJECT",
0286:           "--reject-with",
0287:           "icmp6-port-unreachable"
0288:         ]
0289:       ]
0290:     }
0291:   ],
0292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0293:   "memory_bytes": 1610612736,
0294:   "cpu_quota": 150000,
0295:   "proxy_port": 49202,
0296:   "control_port": 49203,
0297:   "control_remote_port": 49000,
0298:   "worker_port": 49101,
0299:   "repositories": [
0300:     {
0301:       "repository": "rodriveracom/org-zeroemployeeorg",
0302:       "repository_id": 3
0303:     },
0304:     {
0305:       "repository": "rodriveracom/zero-employee",
0306:       "repository_id": 2
0307:     }
0308:   ],
0309:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima"
0310: }
```

## Evidence 89: worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist

SHA256 `ac3672e4cc5650d76ed27b65becba55b10f00a1629bfe0b19ee4e747985c2217`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>EnvironmentVariables</key>
0006: 	<dict>
0007: 		<key>HOME</key>
0008: 		<string>/Users/rodbot</string>
0009: 		<key>LC_ALL</key>
0010: 		<string>C</string>
0011: 		<key>PATH</key>
0012: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
0013: 	</dict>
0014: 	<key>ExitTimeOut</key>
0015: 	<integer>40</integer>
0016: 	<key>KeepAlive</key>
0017: 	<dict>
0018: 		<key>SuccessfulExit</key>
0019: 		<false/>
0020: 	</dict>
0021: 	<key>Label</key>
0022: 	<string>org.zeroemployee.zeo.ci.worker.org.20260920.v2</string>
0023: 	<key>LowPriorityIO</key>
0024: 	<true/>
0025: 	<key>ProcessType</key>
0026: 	<string>Background</string>
0027: 	<key>ProgramArguments</key>
0028: 	<array>
0029: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
0030: 		<string>ci</string>
0031: 		<string>worker</string>
0032: 		<string>serve</string>
0033: 		<string>--runtime-root</string>
0034: 		<string>/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920</string>
0035: 		<string>--plan</string>
0036: 		<string>org-runtime-worker-20260920-v2</string>
0037: 		<string>--resting-exit</string>
0038: 	</array>
0039: 	<key>RunAtLoad</key>
0040: 	<true/>
0041: 	<key>StandardErrorPath</key>
0042: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr</string>
0043: 	<key>StandardOutPath</key>
0044: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout</string>
0045: 	<key>ThrottleInterval</key>
0046: 	<integer>10</integer>
0047: </dict>
0048: </plist>
```

## Evidence 90: worker-port-correction-v1/live-dispatched/install.json

SHA256 `77ae15ca8ca448427d71bbcbeb03491a78c24f7a00a9d584d1162bda13c9dd97`

```text
0001: {
0002:   "exit_code": 1,
0003:   "stdout": "",
0004:   "stderr": "zeo: activation.artifact_conflict\n"
0005: }
```

## Evidence 91: worker-port-correction-v1/live-dispatched/launchd-before.txt

SHA256 `c3b142e80e41957f95d741c893691bb480a136ca374515af0b7c5610397c1a2b`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
0002: 	active count = 0
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 	type = LaunchAgent
0005: 	state = not running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v1
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 2
0043: 	last exit code = 0
0044: 
0045: 	semaphores = {
0046: 		successful exit => 0
0047: 	}
0048: 
0049: 	resource coalition = {
0050: 		ID = 275577
0051: 		type = resource
0052: 		state = active
0053: 		active count = 1
0054: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0055: 	}
0056: 
0057: 	jetsam coalition = {
0058: 		ID = 275578
0059: 		type = jetsam
0060: 		state = active
0061: 		active count = 1
0062: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0063: 	}
0064: 
0065: 	spawn type = background (5)
0066: 	jetsam priority = 40
0067: 	jetsam memory limit (active) = (unlimited)
0068: 	jetsam memory limit (inactive) = (unlimited)
0069: 	jetsamproperties category = daemon
0070: 	jetsam thread limit = 32
0071: 	cpumon = default
0072: 
0073: 	properties = runatload | low priority i/o | inferred program
0074: }
```

## Evidence 92: worker-port-correction-v1/live-dispatched/original-policy.json

SHA256 `4e56ab5f54aa6a8b9ec376afcfc829cab8b3de58adec32384942949391e0c5a8`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v1","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49102,"control_port":49103,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 93: worker-port-correction-v1/live-dispatched/provider-before.json

SHA256 `e8264704a9f4816db074a97760093bf86d830d7c3fb9ac7ec719ec301550998c`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:33:01.376169+00:00",
0003:   "agent": {
0004:     "id": 4,
0005:     "name": "",
0006:     "paused": null,
0007:     "last_contact": 0,
0008:     "platform": "",
0009:     "backend": "",
0010:     "capacity": 0,
0011:     "version": "",
0012:     "custom_labels": null,
0013:     "no_schedule": true,
0014:     "owner_id": 1
0015:   },
0016:   "pipelines": [
0017:     {
0018:       "id": 383,
0019:       "number": 47,
0020:       "status": "pending",
0021:       "event": "push",
0022:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0023:       "created": 1789913813,
0024:       "started": 0,
0025:       "finished": 0
0026:     },
0027:     {
0028:       "id": 370,
0029:       "number": 45,
0030:       "status": "pending",
0031:       "event": "pull_request",
0032:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0033:       "created": 1789908846,
0034:       "started": 0,
0035:       "finished": 0
0036:     },
0037:     {
0038:       "id": 354,
0039:       "number": 43,
0040:       "status": "canceled",
0041:       "event": "pull_request",
0042:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
0043:       "created": 1789872556,
0044:       "started": 0,
0045:       "finished": 1789908848
0046:     },
0047:     {
0048:       "id": 343,
0049:       "number": 42,
0050:       "status": "pending",
0051:       "event": "pull_request",
0052:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
0053:       "created": 1789868330,
0054:       "started": 0,
0055:       "finished": 0
0056:     },
0057:     {
0058:       "id": 337,
0059:       "number": 40,
0060:       "status": "canceled",
0061:       "event": "push",
0062:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
0063:       "created": 1789867188,
0064:       "started": 0,
0065:       "finished": 1789913815
0066:     },
0067:     {
0068:       "id": 335,
0069:       "number": 39,
0070:       "status": "pending",
0071:       "event": "pull_request",
0072:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
0073:       "created": 1789866559,
0074:       "started": 0,
0075:       "finished": 0
0076:     },
0077:     {
0078:       "id": 325,
0079:       "number": 38,
0080:       "status": "canceled",
0081:       "event": "push",
0082:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
0083:       "created": 1789860032,
0084:       "started": 0,
0085:       "finished": 1789867189
0086:     },
0087:     {
0088:       "id": 323,
0089:       "number": 37,
0090:       "status": "pending",
0091:       "event": "pull_request",
0092:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
0093:       "created": 1789858337,
0094:       "started": 0,
0095:       "finished": 0
0096:     },
0097:     {
0098:       "id": 320,
0099:       "number": 35,
0100:       "status": "canceled",
0101:       "event": "push",
0102:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
0103:       "created": 1789857989,
0104:       "started": 0,
0105:       "finished": 1789860034
0106:     },
0107:     {
0108:       "id": 309,
0109:       "number": 34,
0110:       "status": "canceled",
0111:       "event": "pull_request",
0112:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
0113:       "created": 1789849603,
0114:       "started": 0,
0115:       "finished": 1789858339
0116:     },
0117:     {
0118:       "id": 305,
0119:       "number": 33,
0120:       "status": "pending",
0121:       "event": "pull_request",
0122:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
0123:       "created": 1789848253,
0124:       "started": 0,
0125:       "finished": 0
0126:     },
0127:     {
0128:       "id": 298,
0129:       "number": 31,
0130:       "status": "canceled",
0131:       "event": "push",
0132:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
0133:       "created": 1789837914,
0134:       "started": 0,
0135:       "finished": 1789857990
0136:     },
0137:     {
0138:       "id": 296,
0139:       "number": 30,
0140:       "status": "pending",
0141:       "event": "pull_request",
0142:       "commit": "5929a466139177408d1718cd0175ff8320290699",
0143:       "created": 1789837689,
0144:       "started": 0,
0145:       "finished": 0
0146:     },
0147:     {
0148:       "id": 256,
0149:       "number": 29,
0150:       "status": "canceled",
0151:       "event": "pull_request",
0152:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
0153:       "created": 1789783125,
0154:       "started": 0,
0155:       "finished": 1789868332
0156:     },
0157:     {
0158:       "id": 253,
0159:       "number": 28,
0160:       "status": "canceled",
0161:       "event": "pull_request",
0162:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
0163:       "created": 1789782642,
0164:       "started": 0,
0165:       "finished": 1789848255
0166:     },
0167:     {
0168:       "id": 247,
0169:       "number": 27,
0170:       "status": "canceled",
0171:       "event": "pull_request",
0172:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
0173:       "created": 1789780405,
0174:       "started": 0,
0175:       "finished": 1789783126
0176:     },
0177:     {
0178:       "id": 242,
0179:       "number": 26,
0180:       "status": "canceled",
0181:       "event": "pull_request",
0182:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
0183:       "created": 1789779048,
0184:       "started": 0,
0185:       "finished": 1789780407
0186:     },
0187:     {
0188:       "id": 241,
0189:       "number": 25,
0190:       "status": "canceled",
0191:       "event": "pull_request",
0192:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
0193:       "created": 1789778663,
0194:       "started": 0,
0195:       "finished": 1789779050
0196:     },
0197:     {
0198:       "id": 170,
0199:       "number": 24,
0200:       "status": "pending",
0201:       "event": "pull_request",
0202:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
0203:       "created": 1789549529,
0204:       "started": 0,
0205:       "finished": 0
0206:     },
0207:     {
0208:       "id": 168,
0209:       "number": 23,
0210:       "status": "canceled",
0211:       "event": "pull_request",
0212:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
0213:       "created": 1789524292,
0214:       "started": 0,
0215:       "finished": 1789549531
0216:     },
0217:     {
0218:       "id": 166,
0219:       "number": 22,
0220:       "status": "canceled",
0221:       "event": "push",
0222:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
0223:       "created": 1789523802,
0224:       "started": 0,
0225:       "finished": 1789837916
0226:     },
0227:     {
0228:       "id": 164,
0229:       "number": 21,
0230:       "status": "pending",
0231:       "event": "pull_request",
0232:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
0233:       "created": 1789523733,
0234:       "started": 0,
0235:       "finished": 0
0236:     },
0237:     {
0238:       "id": 161,
0239:       "number": 20,
0240:       "status": "canceled",
0241:       "event": "push",
0242:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
0243:       "created": 1789521614,
0244:       "started": 0,
0245:       "finished": 1789523803
0246:     },
0247:     {
0248:       "id": 160,
0249:       "number": 19,
0250:       "status": "pending",
0251:       "event": "pull_request",
0252:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
0253:       "created": 1789520886,
0254:       "started": 0,
0255:       "finished": 0
0256:     },
0257:     {
0258:       "id": 156,
0259:       "number": 18,
0260:       "status": "pending",
0261:       "event": "pull_request",
0262:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
0263:       "created": 1789504252,
0264:       "started": 0,
0265:       "finished": 0
0266:     },
0267:     {
0268:       "id": 153,
0269:       "number": 17,
0270:       "status": "pending",
0271:       "event": "pull_request",
0272:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
0273:       "created": 1789503776,
0274:       "started": 0,
0275:       "finished": 0
0276:     },
0277:     {
0278:       "id": 151,
0279:       "number": 16,
0280:       "status": "canceled",
0281:       "event": "push",
0282:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
0283:       "created": 1789500486,
0284:       "started": 0,
0285:       "finished": 1789521616
0286:     },
0287:     {
0288:       "id": 149,
0289:       "number": 15,
0290:       "status": "pending",
0291:       "event": "pull_request",
0292:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
0293:       "created": 1789497266,
0294:       "started": 0,
0295:       "finished": 0
0296:     },
0297:     {
0298:       "id": 146,
0299:       "number": 14,
0300:       "status": "canceled",
0301:       "event": "pull_request",
0302:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
0303:       "created": 1789489806,
0304:       "started": 0,
0305:       "finished": 1789497268
0306:     },
0307:     {
0308:       "id": 143,
0309:       "number": 13,
0310:       "status": "canceled",
0311:       "event": "push",
0312:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
0313:       "created": 1789484353,
0314:       "started": 0,
0315:       "finished": 1789500487
0316:     },
0317:     {
0318:       "id": 140,
0319:       "number": 12,
0320:       "status": "pending",
0321:       "event": "pull_request",
0322:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
0323:       "created": 1789483215,
0324:       "started": 0,
0325:       "finished": 0
0326:     },
0327:     {
0328:       "id": 137,
0329:       "number": 11,
0330:       "status": "canceled",
0331:       "event": "push",
0332:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
0333:       "created": 1789482061,
0334:       "started": 0,
0335:       "finished": 1789484355
0336:     },
0337:     {
0338:       "id": 134,
0339:       "number": 10,
0340:       "status": "pending",
0341:       "event": "pull_request",
0342:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
0343:       "created": 1789481836,
0344:       "started": 0,
0345:       "finished": 0
0346:     },
0347:     {
0348:       "id": 133,
0349:       "number": 9,
0350:       "status": "canceled",
0351:       "event": "push",
0352:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
0353:       "created": 1789481421,
0354:       "started": 0,
0355:       "finished": 1789482063
0356:     },
0357:     {
0358:       "id": 131,
0359:       "number": 8,
0360:       "status": "pending",
0361:       "event": "pull_request",
0362:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
0363:       "created": 1789481188,
0364:       "started": 0,
0365:       "finished": 0
0366:     },
0367:     {
0368:       "id": 128,
0369:       "number": 7,
0370:       "status": "canceled",
0371:       "event": "push",
0372:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
0373:       "created": 1789480382,
0374:       "started": 0,
0375:       "finished": 1789481423
0376:     },
0377:     {
0378:       "id": 114,
0379:       "number": 5,
0380:       "status": "canceled",
0381:       "event": "pull_request",
0382:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
0383:       "created": 1789436913,
0384:       "started": 0,
0385:       "finished": 1789483217
0386:     },
0387:     {
0388:       "id": 111,
0389:       "number": 4,
0390:       "status": "canceled",
0391:       "event": "pull_request",
0392:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
0393:       "created": 1789435480,
0394:       "started": 0,
0395:       "finished": 1789436914
0396:     },
0397:     {
0398:       "id": 106,
0399:       "number": 3,
0400:       "status": "canceled",
0401:       "event": "pull_request",
0402:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
0403:       "created": 1789432944,
0404:       "started": 0,
0405:       "finished": 1789435481
0406:     },
0407:     {
0408:       "id": 101,
0409:       "number": 2,
0410:       "status": "canceled",
0411:       "event": "pull_request",
0412:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
0413:       "created": 1789428583,
0414:       "started": 0,
0415:       "finished": 1789432945
0416:     },
0417:     {
0418:       "id": 98,
0419:       "number": 1,
0420:       "status": "canceled",
0421:       "event": "pull_request",
0422:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
0423:       "created": 1789426747,
0424:       "started": 0,
0425:       "finished": 1789428585
0426:     }
0427:   ]
0428: }
```

## Evidence 94: worker-port-correction-v1/observations.json

SHA256 `fb315bdc4c5ec04c99945ac6577db57ae9ba5e39787a5010a6c491bd1e904f60`

```text
0001: [
0002:   {
0003:     "state": "BLOCKED",
0004:     "reason": "ci.worker_socket_directory_unsafe",
0005:     "at": "2026-09-20T16:21:04.358607Z"
0006:   },
0007:   {
0008:     "state": "PREPARING",
0009:     "at": "2026-09-20T16:21:50.828993Z"
0010:   },
0011:   {
0012:     "state": "BLOCKED",
0013:     "reason": "ci.worker_control_tunnel_failed",
0014:     "at": "2026-09-20T16:22:01.955071Z"
0015:   }
0016: ]
```

## Evidence 95: worker-port-correction-v1/offline-install.json

SHA256 `9f88ae156d5ead7492cf9f6443ba15789aa6aac54b15fc13a1d12bb94c90fe74`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "{\"id\":\"org-runtime-worker-20260920-v1\",\"policy_digest\":\"55a9858c47a141003637ae03b278497aff09321e0d0d426c8325cb68f3f35598\",\"state\":\"CONFIGURED\"}\n",
0004:   "stderr": ""
0005: }
```

## Evidence 96: worker-port-correction-v1/offline-runtime/local-ci/workers/org-runtime-worker-20260920-v1/policy.json

SHA256 `55a9858c47a141003637ae03b278497aff09321e0d0d426c8325cb68f3f35598`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v1","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 97: worker-port-correction-v1/provider-readback.json

SHA256 `bd8229edce39c9c59f54b01e9934bf8ebc13e3a46fb774f50fbf1c728c80a33d`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:23:37.045464+00:00",
0003:   "agent": {
0004:     "id": 4,
0005:     "name": "",
0006:     "paused": null,
0007:     "last_contact": 0,
0008:     "platform": "",
0009:     "backend": "",
0010:     "capacity": 0,
0011:     "version": "",
0012:     "custom_labels": null,
0013:     "no_schedule": true,
0014:     "owner_id": 1
0015:   },
0016:   "pipelines": [
0017:     {
0018:       "id": 383,
0019:       "number": 47,
0020:       "status": "pending",
0021:       "event": "push",
0022:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0023:       "created": 1789913813,
0024:       "started": 0,
0025:       "finished": 0
0026:     },
0027:     {
0028:       "id": 370,
0029:       "number": 45,
0030:       "status": "pending",
0031:       "event": "pull_request",
0032:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0033:       "created": 1789908846,
0034:       "started": 0,
0035:       "finished": 0
0036:     },
0037:     {
0038:       "id": 354,
0039:       "number": 43,
0040:       "status": "canceled",
0041:       "event": "pull_request",
0042:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
0043:       "created": 1789872556,
0044:       "started": 0,
0045:       "finished": 1789908848
0046:     },
0047:     {
0048:       "id": 343,
0049:       "number": 42,
0050:       "status": "pending",
0051:       "event": "pull_request",
0052:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
0053:       "created": 1789868330,
0054:       "started": 0,
0055:       "finished": 0
0056:     },
0057:     {
0058:       "id": 337,
0059:       "number": 40,
0060:       "status": "canceled",
0061:       "event": "push",
0062:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
0063:       "created": 1789867188,
0064:       "started": 0,
0065:       "finished": 1789913815
0066:     },
0067:     {
0068:       "id": 335,
0069:       "number": 39,
0070:       "status": "pending",
0071:       "event": "pull_request",
0072:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
0073:       "created": 1789866559,
0074:       "started": 0,
0075:       "finished": 0
0076:     },
0077:     {
0078:       "id": 325,
0079:       "number": 38,
0080:       "status": "canceled",
0081:       "event": "push",
0082:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
0083:       "created": 1789860032,
0084:       "started": 0,
0085:       "finished": 1789867189
0086:     },
0087:     {
0088:       "id": 323,
0089:       "number": 37,
0090:       "status": "pending",
0091:       "event": "pull_request",
0092:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
0093:       "created": 1789858337,
0094:       "started": 0,
0095:       "finished": 0
0096:     },
0097:     {
0098:       "id": 320,
0099:       "number": 35,
0100:       "status": "canceled",
0101:       "event": "push",
0102:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
0103:       "created": 1789857989,
0104:       "started": 0,
0105:       "finished": 1789860034
0106:     },
0107:     {
0108:       "id": 309,
0109:       "number": 34,
0110:       "status": "canceled",
0111:       "event": "pull_request",
0112:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
0113:       "created": 1789849603,
0114:       "started": 0,
0115:       "finished": 1789858339
0116:     },
0117:     {
0118:       "id": 305,
0119:       "number": 33,
0120:       "status": "pending",
0121:       "event": "pull_request",
0122:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
0123:       "created": 1789848253,
0124:       "started": 0,
0125:       "finished": 0
0126:     },
0127:     {
0128:       "id": 298,
0129:       "number": 31,
0130:       "status": "canceled",
0131:       "event": "push",
0132:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
0133:       "created": 1789837914,
0134:       "started": 0,
0135:       "finished": 1789857990
0136:     },
0137:     {
0138:       "id": 296,
0139:       "number": 30,
0140:       "status": "pending",
0141:       "event": "pull_request",
0142:       "commit": "5929a466139177408d1718cd0175ff8320290699",
0143:       "created": 1789837689,
0144:       "started": 0,
0145:       "finished": 0
0146:     },
0147:     {
0148:       "id": 256,
0149:       "number": 29,
0150:       "status": "canceled",
0151:       "event": "pull_request",
0152:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
0153:       "created": 1789783125,
0154:       "started": 0,
0155:       "finished": 1789868332
0156:     },
0157:     {
0158:       "id": 253,
0159:       "number": 28,
0160:       "status": "canceled",
0161:       "event": "pull_request",
0162:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
0163:       "created": 1789782642,
0164:       "started": 0,
0165:       "finished": 1789848255
0166:     },
0167:     {
0168:       "id": 247,
0169:       "number": 27,
0170:       "status": "canceled",
0171:       "event": "pull_request",
0172:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
0173:       "created": 1789780405,
0174:       "started": 0,
0175:       "finished": 1789783126
0176:     },
0177:     {
0178:       "id": 242,
0179:       "number": 26,
0180:       "status": "canceled",
0181:       "event": "pull_request",
0182:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
0183:       "created": 1789779048,
0184:       "started": 0,
0185:       "finished": 1789780407
0186:     },
0187:     {
0188:       "id": 241,
0189:       "number": 25,
0190:       "status": "canceled",
0191:       "event": "pull_request",
0192:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
0193:       "created": 1789778663,
0194:       "started": 0,
0195:       "finished": 1789779050
0196:     },
0197:     {
0198:       "id": 170,
0199:       "number": 24,
0200:       "status": "pending",
0201:       "event": "pull_request",
0202:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
0203:       "created": 1789549529,
0204:       "started": 0,
0205:       "finished": 0
0206:     },
0207:     {
0208:       "id": 168,
0209:       "number": 23,
0210:       "status": "canceled",
0211:       "event": "pull_request",
0212:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
0213:       "created": 1789524292,
0214:       "started": 0,
0215:       "finished": 1789549531
0216:     },
0217:     {
0218:       "id": 166,
0219:       "number": 22,
0220:       "status": "canceled",
0221:       "event": "push",
0222:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
0223:       "created": 1789523802,
0224:       "started": 0,
0225:       "finished": 1789837916
0226:     },
0227:     {
0228:       "id": 164,
0229:       "number": 21,
0230:       "status": "pending",
0231:       "event": "pull_request",
0232:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
0233:       "created": 1789523733,
0234:       "started": 0,
0235:       "finished": 0
0236:     },
0237:     {
0238:       "id": 161,
0239:       "number": 20,
0240:       "status": "canceled",
0241:       "event": "push",
0242:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
0243:       "created": 1789521614,
0244:       "started": 0,
0245:       "finished": 1789523803
0246:     },
0247:     {
0248:       "id": 160,
0249:       "number": 19,
0250:       "status": "pending",
0251:       "event": "pull_request",
0252:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
0253:       "created": 1789520886,
0254:       "started": 0,
0255:       "finished": 0
0256:     },
0257:     {
0258:       "id": 156,
0259:       "number": 18,
0260:       "status": "pending",
0261:       "event": "pull_request",
0262:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
0263:       "created": 1789504252,
0264:       "started": 0,
0265:       "finished": 0
0266:     },
0267:     {
0268:       "id": 153,
0269:       "number": 17,
0270:       "status": "pending",
0271:       "event": "pull_request",
0272:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
0273:       "created": 1789503776,
0274:       "started": 0,
0275:       "finished": 0
0276:     },
0277:     {
0278:       "id": 151,
0279:       "number": 16,
0280:       "status": "canceled",
0281:       "event": "push",
0282:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
0283:       "created": 1789500486,
0284:       "started": 0,
0285:       "finished": 1789521616
0286:     },
0287:     {
0288:       "id": 149,
0289:       "number": 15,
0290:       "status": "pending",
0291:       "event": "pull_request",
0292:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
0293:       "created": 1789497266,
0294:       "started": 0,
0295:       "finished": 0
0296:     },
0297:     {
0298:       "id": 146,
0299:       "number": 14,
0300:       "status": "canceled",
0301:       "event": "pull_request",
0302:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
0303:       "created": 1789489806,
0304:       "started": 0,
0305:       "finished": 1789497268
0306:     },
0307:     {
0308:       "id": 143,
0309:       "number": 13,
0310:       "status": "canceled",
0311:       "event": "push",
0312:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
0313:       "created": 1789484353,
0314:       "started": 0,
0315:       "finished": 1789500487
0316:     },
0317:     {
0318:       "id": 140,
0319:       "number": 12,
0320:       "status": "pending",
0321:       "event": "pull_request",
0322:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
0323:       "created": 1789483215,
0324:       "started": 0,
0325:       "finished": 0
0326:     },
0327:     {
0328:       "id": 137,
0329:       "number": 11,
0330:       "status": "canceled",
0331:       "event": "push",
0332:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
0333:       "created": 1789482061,
0334:       "started": 0,
0335:       "finished": 1789484355
0336:     },
0337:     {
0338:       "id": 134,
0339:       "number": 10,
0340:       "status": "pending",
0341:       "event": "pull_request",
0342:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
0343:       "created": 1789481836,
0344:       "started": 0,
0345:       "finished": 0
0346:     },
0347:     {
0348:       "id": 133,
0349:       "number": 9,
0350:       "status": "canceled",
0351:       "event": "push",
0352:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
0353:       "created": 1789481421,
0354:       "started": 0,
0355:       "finished": 1789482063
0356:     },
0357:     {
0358:       "id": 131,
0359:       "number": 8,
0360:       "status": "pending",
0361:       "event": "pull_request",
0362:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
0363:       "created": 1789481188,
0364:       "started": 0,
0365:       "finished": 0
0366:     },
0367:     {
0368:       "id": 128,
0369:       "number": 7,
0370:       "status": "canceled",
0371:       "event": "push",
0372:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
0373:       "created": 1789480382,
0374:       "started": 0,
0375:       "finished": 1789481423
0376:     },
0377:     {
0378:       "id": 114,
0379:       "number": 5,
0380:       "status": "canceled",
0381:       "event": "pull_request",
0382:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
0383:       "created": 1789436913,
0384:       "started": 0,
0385:       "finished": 1789483217
0386:     },
0387:     {
0388:       "id": 111,
0389:       "number": 4,
0390:       "status": "canceled",
0391:       "event": "pull_request",
0392:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
0393:       "created": 1789435480,
0394:       "started": 0,
0395:       "finished": 1789436914
0396:     },
0397:     {
0398:       "id": 106,
0399:       "number": 3,
0400:       "status": "canceled",
0401:       "event": "pull_request",
0402:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
0403:       "created": 1789432944,
0404:       "started": 0,
0405:       "finished": 1789435481
0406:     },
0407:     {
0408:       "id": 101,
0409:       "number": 2,
0410:       "status": "canceled",
0411:       "event": "pull_request",
0412:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
0413:       "created": 1789428583,
0414:       "started": 0,
0415:       "finished": 1789432945
0416:     },
0417:     {
0418:       "id": 98,
0419:       "number": 1,
0420:       "status": "canceled",
0421:       "event": "pull_request",
0422:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
0423:       "created": 1789426747,
0424:       "started": 0,
0425:       "finished": 1789428585
0426:     }
0427:   ]
0428: }
```

## Evidence 98: worker-port-correction-v1/result.json

SHA256 `6cbb3dc3e674a07a71dbf36a5e3658c6362bdac9d0ad0d9eb304412e77b2fe27`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:23:37.051677+00:00",
0003:   "worker_state": "BLOCKED",
0004:   "reason": "ci.worker_control_tunnel_failed",
0005:   "confirmed_collision": {
0006:     "control_port": 49103,
0007:     "listener_pid": 18079,
0008:     "proxy_port": 49102,
0009:     "listener_pid_proxy": 18058
0010:   },
0011:   "proposed_ports": {
0012:     "control_port": 49203,
0013:     "proxy_port": 49202
0014:   },
0015:   "owner_exists": false,
0016:   "agent": {
0017:     "id": 4,
0018:     "name": "",
0019:     "paused": null,
0020:     "last_contact": 0,
0021:     "platform": "",
0022:     "backend": "",
0023:     "capacity": 0,
0024:     "version": "",
0025:     "custom_labels": null,
0026:     "no_schedule": true,
0027:     "owner_id": 1
0028:   },
0029:   "offline_validation": "PASSED",
0030:   "live_policy_changed": false
0031: }
```

## Evidence 99: worker-port-correction-v1/worker-launchd.txt

SHA256 `c3b142e80e41957f95d741c893691bb480a136ca374515af0b7c5610397c1a2b`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
0002: 	active count = 0
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
0004: 	type = LaunchAgent
0005: 	state = not running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v1
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 2
0043: 	last exit code = 0
0044: 
0045: 	semaphores = {
0046: 		successful exit => 0
0047: 	}
0048: 
0049: 	resource coalition = {
0050: 		ID = 275577
0051: 		type = resource
0052: 		state = active
0053: 		active count = 1
0054: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0055: 	}
0056: 
0057: 	jetsam coalition = {
0058: 		ID = 275578
0059: 		type = jetsam
0060: 		state = active
0061: 		active count = 1
0062: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
0063: 	}
0064: 
0065: 	spawn type = background (5)
0066: 	jetsam priority = 40
0067: 	jetsam memory limit (active) = (unlimited)
0068: 	jetsam memory limit (inactive) = (unlimited)
0069: 	jetsamproperties category = daemon
0070: 	jetsam thread limit = 32
0071: 	cpumon = default
0072: 
0073: 	properties = runatload | low priority i/o | inferred program
0074: }
```

## Evidence 100: worker-port-correction-v1/worker-policy.json

SHA256 `8ed8cfdf9039eed38ebf31aca045df69cfb90c34ea7aae9c5ac459de06cf91ce`

```text
0001: {
0002:   "schema": "zeo.worker-admission-policy/v2",
0003:   "id": "org-runtime-worker-20260920-v1",
0004:   "repository": "",
0005:   "repository_id": 0,
0006:   "agent_id": 4,
0007:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0008:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0009:   "storage": {
0010:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
0011:     "mount_point": "/Volumes/ZeoOrg20260920",
0012:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
0013:     "reserved_bytes": 103079215104,
0014:     "parent_mount_point": "/Volumes/AIPEMedia1",
0015:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
0016:     "parent_reserved_bytes": 171798691840
0017:   },
0018:   "ssh": {
0019:     "path": "/usr/bin/ssh",
0020:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
0021:   },
0022:   "ssh_config": {
0023:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
0024:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
0025:   },
0026:   "known_hosts": {
0027:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
0028:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
0029:   },
0030:   "control_ssh_config": {
0031:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
0032:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
0033:   },
0034:   "control_ssh_host": "lima-colima-wp-control",
0035:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
0036:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
0037:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
0038:   "ssh_host": "lima-colima-wp-linux-org",
0039:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
0040:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0041:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
0042:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
0043:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0044:   "firewall": [
0045:     {
0046:       "family": "iptables",
0047:       "chain": "ZEO_CI_EGRESS",
0048:       "rules": [
0049:         [
0050:           "-m",
0051:           "conntrack",
0052:           "--ctstate",
0053:           "RELATED,ESTABLISHED",
0054:           "-j",
0055:           "RETURN"
0056:         ],
0057:         [
0058:           "-d",
0059:           "192.168.5.3/32",
0060:           "-p",
0061:           "udp",
0062:           "-m",
0063:           "udp",
0064:           "--dport",
0065:           "53",
0066:           "-j",
0067:           "RETURN"
0068:         ],
0069:         [
0070:           "-d",
0071:           "192.168.5.3/32",
0072:           "-p",
0073:           "tcp",
0074:           "-m",
0075:           "tcp",
0076:           "--dport",
0077:           "53",
0078:           "-j",
0079:           "RETURN"
0080:         ],
0081:         [
0082:           "-d",
0083:           "0.0.0.0/8",
0084:           "-j",
0085:           "REJECT",
0086:           "--reject-with",
0087:           "icmp-port-unreachable"
0088:         ],
0089:         [
0090:           "-d",
0091:           "10.0.0.0/8",
0092:           "-j",
0093:           "REJECT",
0094:           "--reject-with",
0095:           "icmp-port-unreachable"
0096:         ],
0097:         [
0098:           "-d",
0099:           "100.64.0.0/10",
0100:           "-j",
0101:           "REJECT",
0102:           "--reject-with",
0103:           "icmp-port-unreachable"
0104:         ],
0105:         [
0106:           "-d",
0107:           "127.0.0.0/8",
0108:           "-j",
0109:           "REJECT",
0110:           "--reject-with",
0111:           "icmp-port-unreachable"
0112:         ],
0113:         [
0114:           "-d",
0115:           "169.254.0.0/16",
0116:           "-j",
0117:           "REJECT",
0118:           "--reject-with",
0119:           "icmp-port-unreachable"
0120:         ],
0121:         [
0122:           "-d",
0123:           "172.16.0.0/12",
0124:           "-j",
0125:           "REJECT",
0126:           "--reject-with",
0127:           "icmp-port-unreachable"
0128:         ],
0129:         [
0130:           "-d",
0131:           "192.168.0.0/16",
0132:           "-j",
0133:           "REJECT",
0134:           "--reject-with",
0135:           "icmp-port-unreachable"
0136:         ],
0137:         [
0138:           "-d",
0139:           "224.0.0.0/4",
0140:           "-j",
0141:           "REJECT",
0142:           "--reject-with",
0143:           "icmp-port-unreachable"
0144:         ],
0145:         [
0146:           "-j",
0147:           "RETURN"
0148:         ]
0149:       ]
0150:     },
0151:     {
0152:       "family": "iptables",
0153:       "chain": "DOCKER-USER",
0154:       "rules": [
0155:         [
0156:           "-i",
0157:           "br+",
0158:           "-j",
0159:           "ZEO_CI_EGRESS"
0160:         ],
0161:         [
0162:           "-i",
0163:           "docker0",
0164:           "-j",
0165:           "ZEO_CI_EGRESS"
0166:         ]
0167:       ]
0168:     },
0169:     {
0170:       "family": "iptables",
0171:       "chain": "INPUT",
0172:       "rules": [
0173:         [
0174:           "-d",
0175:           "192.168.5.3/32",
0176:           "-i",
0177:           "br+",
0178:           "-p",
0179:           "tcp",
0180:           "-m",
0181:           "tcp",
0182:           "--dport",
0183:           "53",
0184:           "-j",
0185:           "ACCEPT"
0186:         ],
0187:         [
0188:           "-d",
0189:           "192.168.5.3/32",
0190:           "-i",
0191:           "br+",
0192:           "-p",
0193:           "udp",
0194:           "-m",
0195:           "udp",
0196:           "--dport",
0197:           "53",
0198:           "-j",
0199:           "ACCEPT"
0200:         ],
0201:         [
0202:           "-d",
0203:           "192.168.5.3/32",
0204:           "-i",
0205:           "docker0",
0206:           "-p",
0207:           "tcp",
0208:           "-m",
0209:           "tcp",
0210:           "--dport",
0211:           "53",
0212:           "-j",
0213:           "ACCEPT"
0214:         ],
0215:         [
0216:           "-d",
0217:           "192.168.5.3/32",
0218:           "-i",
0219:           "docker0",
0220:           "-p",
0221:           "udp",
0222:           "-m",
0223:           "udp",
0224:           "--dport",
0225:           "53",
0226:           "-j",
0227:           "ACCEPT"
0228:         ],
0229:         [
0230:           "-i",
0231:           "br+",
0232:           "-j",
0233:           "REJECT",
0234:           "--reject-with",
0235:           "icmp-port-unreachable"
0236:         ],
0237:         [
0238:           "-i",
0239:           "docker0",
0240:           "-j",
0241:           "REJECT",
0242:           "--reject-with",
0243:           "icmp-port-unreachable"
0244:         ]
0245:       ]
0246:     },
0247:     {
0248:       "family": "ip6tables",
0249:       "chain": "INPUT",
0250:       "rules": [
0251:         [
0252:           "-i",
0253:           "br+",
0254:           "-j",
0255:           "REJECT",
0256:           "--reject-with",
0257:           "icmp6-port-unreachable"
0258:         ],
0259:         [
0260:           "-i",
0261:           "docker0",
0262:           "-j",
0263:           "REJECT",
0264:           "--reject-with",
0265:           "icmp6-port-unreachable"
0266:         ]
0267:       ]
0268:     },
0269:     {
0270:       "family": "ip6tables",
0271:       "chain": "FORWARD",
0272:       "rules": [
0273:         [
0274:           "-i",
0275:           "br+",
0276:           "-j",
0277:           "REJECT",
0278:           "--reject-with",
0279:           "icmp6-port-unreachable"
0280:         ],
0281:         [
0282:           "-i",
0283:           "docker0",
0284:           "-j",
0285:           "REJECT",
0286:           "--reject-with",
0287:           "icmp6-port-unreachable"
0288:         ]
0289:       ]
0290:     }
0291:   ],
0292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0293:   "memory_bytes": 1610612736,
0294:   "cpu_quota": 150000,
0295:   "proxy_port": 49202,
0296:   "control_port": 49203,
0297:   "control_remote_port": 49000,
0298:   "worker_port": 49101,
0299:   "repositories": [
0300:     {
0301:       "repository": "rodriveracom/org-zeroemployeeorg",
0302:       "repository_id": 3
0303:     },
0304:     {
0305:       "repository": "rodriveracom/zero-employee",
0306:       "repository_id": 2
0307:     }
0308:   ],
0309:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima"
0310: }
```

## Evidence 101: worker-port-correction-v1/worker.stderr

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
```

## Evidence 102: worker-port-correction-v1/worker.stdout

SHA256 `a75fc286212481253f31228cc33d24a75aa6c9d1b8d7aa3da31eb7e0537c3901`

```text
0001: {"plan_id":"org-runtime-worker-20260920-v1","reason":"ci.worker_socket_directory_unsafe","state":"BLOCKED"}
0002: {"plan_id":"org-runtime-worker-20260920-v1","reason":"ci.worker_control_tunnel_failed","state":"BLOCKED"}
```

## Evidence 103: worker-readback-v1/initial-worker.stderr

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
```

## Evidence 104: worker-readback-v1/initial-worker.stdout

SHA256 `54a2f62a3f522c2744f02f98335851c1f8c633b8439f0bcb05deca184db19d2d`

```text
0001: {"plan_id":"org-runtime-worker-20260920-v1","reason":"ci.worker_socket_directory_unsafe","state":"BLOCKED"}
```

## Evidence 105: worker-readback-v1/kickstart.json

SHA256 `260f689cc9d4459f74dc76c0a8005f7ef9b47b353a6e2ab33cf24573d6ca5525`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "",
0004:   "stderr": ""
0005: }
```

## Evidence 106: worker-readback-v1/provider-worker-read.py

SHA256 `f5b3f7e0318d48219299debf22f99c9f146f0bedad73ef6d3e80cb3e488bd32b`

```text
0001: #!/usr/bin/env python3
0002: """Operator-run, read-only provider observation. Never prints credentials."""
0003: import json, os, stat, sys, urllib.request, urllib.error
0004: from pathlib import Path
0005: from datetime import datetime, timezone
0006: base='https://mac-mini.tail29b7b0.ts.net:8443'
0007: credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
0008: 
0009: fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
0010: try:
0011:  s=os.fstat(fd)
0012:  if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or s.st_mode&0o077 or s.st_size>16384: raise SystemExit('REFUSED: token-file custody/size mismatch')
0013:  token=os.read(fd,16385).decode().strip()
0014: finally: os.close(fd)
0015: if not token or '\n' in token or '\r' in token: raise SystemExit('REFUSED: token encoding')
0016: class NoRedirect(urllib.request.HTTPRedirectHandler):
0017:  def redirect_request(self,*a,**k): return None
0018: opener=urllib.request.build_opener(NoRedirect)
0019: def get(path):
0020:  req=urllib.request.Request(base+path,headers={'Authorization':'Bearer '+token},method='GET')
0021:  try:
0022:   with opener.open(req,timeout=15) as res:
0023:    data=res.read(1048577)
0024:  except urllib.error.HTTPError as e: raise SystemExit('REFUSED: provider HTTP '+str(e.code))
0025:  except Exception: raise SystemExit('REFUSED: provider request failed; no retry')
0026:  if len(data)>1048576: raise SystemExit('REFUSED: response exceeds bound')
0027:  return json.loads(data)
0028: 
0029: 
0030: p=Path(__file__).resolve().parent
0031: os.umask(0o077)
0032: a=get('/api/agents/4')
0033: agent={k:a.get(k) for k in ('id','name','paused','last_contact','platform','backend','capacity','version','custom_labels','no_schedule','owner_id')}
0034: rows=get('/api/repos/2/pipelines?per_page=10&page=1')
0035: public=[{k:r.get(k) for k in ('id','number','status','event','commit','created','started','finished')} for r in rows]
0036: out={'observed_at':datetime.now(timezone.utc).isoformat(),'agent':agent,'pipelines':public}
0037: print(json.dumps(out,indent=2))
```

## Evidence 107: worker-readback-v1/socket-directory-reconciliation.json

SHA256 `621f8cfe273f03ceca723f181ad7d4e8b3f2b1d317a0c3dea1fd80e8cfd98824`

```text
0001: {
0002:   "cause": "configured socket directory absent",
0003:   "path": "/Users/rodbot/.local/share/zeo/org-wps",
0004:   "uid": 501,
0005:   "mode": "0o700",
0006:   "at": "2026-09-20T16:21:48.193438+00:00",
0007:   "resume": "launchctl kickstart -k gui/501/org.zeroemployee.zeo.ci.worker.org.20260920"
0008: }
```

## Evidence 108: worker.plist

SHA256 `a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>EnvironmentVariables</key>
0006: 	<dict>
0007: 		<key>HOME</key>
0008: 		<string>/Users/rodbot</string>
0009: 		<key>LC_ALL</key>
0010: 		<string>C</string>
0011: 		<key>PATH</key>
0012: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
0013: 	</dict>
0014: 	<key>ExitTimeOut</key>
0015: 	<integer>40</integer>
0016: 	<key>KeepAlive</key>
0017: 	<dict>
0018: 		<key>SuccessfulExit</key>
0019: 		<false/>
0020: 	</dict>
0021: 	<key>Label</key>
0022: 	<string>org.zeroemployee.zeo.ci.worker.org.20260920</string>
0023: 	<key>LowPriorityIO</key>
0024: 	<true/>
0025: 	<key>ProcessType</key>
0026: 	<string>Background</string>
0027: 	<key>ProgramArguments</key>
0028: 	<array>
0029: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
0030: 		<string>ci</string>
0031: 		<string>worker</string>
0032: 		<string>serve</string>
0033: 		<string>--runtime-root</string>
0034: 		<string>/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920</string>
0035: 		<string>--plan</string>
0036: 		<string>org-runtime-worker-20260920-v1</string>
0037: 		<string>--resting-exit</string>
0038: 	</array>
0039: 	<key>RunAtLoad</key>
0040: 	<true/>
0041: 	<key>StandardErrorPath</key>
0042: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr</string>
0043: 	<key>StandardOutPath</key>
0044: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout</string>
0045: 	<key>ThrottleInterval</key>
0046: 	<integer>10</integer>
0047: </dict>
0048: </plist>
```

## Evidence 109: elders-publication-v1/controller-current.json

SHA256 `ce0db9d0a399fff334ff9eb524f6c3a85e3b7c0cd08a65e66a7069eec1958de7`

```text
0001: {
0002:   "exit_code": 113,
0003:   "stdout": "",
0004:   "stderr": "Bad request.\nCould not find service \"org.zeroemployee.zeo.ci.controller.org.20260920\" in domain for user gui: 501\n"
0005: }
```

## Evidence 110: elders-publication-v1/installed-worker-port-inventory.json

SHA256 `c1f24ebb8ba898b1226154c409c483d581a61c0652daa0af7e64e4ad36e79dd6`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:55:54.793004+00:00",
0003:   "search_root": "/Users/rodbot/.local/share/zeo",
0004:   "rows": [
0005:     {
0006:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-repository-filter/policy.json",
0007:       "id": "negative-repository-filter",
0008:       "agent_id": 1,
0009:       "proxy_port": 49002,
0010:       "control_port": 49003
0011:     },
0012:     {
0013:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-missing-mount/policy.json",
0014:       "id": "negative-missing-mount",
0015:       "agent_id": 1,
0016:       "proxy_port": 49002,
0017:       "control_port": 49003
0018:     },
0019:     {
0020:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-host-authentication/policy.json",
0021:       "id": "negative-host-authentication",
0022:       "agent_id": 1,
0023:       "proxy_port": 49002,
0024:       "control_port": 49003
0025:     },
0026:     {
0027:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-resource-limit/policy.json",
0028:       "id": "negative-resource-limit",
0029:       "agent_id": 1,
0030:       "proxy_port": 49002,
0031:       "control_port": 49003
0032:     },
0033:     {
0034:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-firewall-identity/policy.json",
0035:       "id": "negative-firewall-identity",
0036:       "agent_id": 1,
0037:       "proxy_port": 49002,
0038:       "control_port": 49003
0039:     },
0040:     {
0041:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-capacity/policy.json",
0042:       "id": "negative-capacity",
0043:       "agent_id": 1,
0044:       "proxy_port": 49002,
0045:       "control_port": 49003
0046:     },
0047:     {
0048:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-credential-unavailable/policy.json",
0049:       "id": "negative-credential-unavailable",
0050:       "agent_id": 1,
0051:       "proxy_port": 49002,
0052:       "control_port": 49003
0053:     },
0054:     {
0055:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-parent-identity/policy.json",
0056:       "id": "negative-parent-identity",
0057:       "agent_id": 1,
0058:       "proxy_port": 49002,
0059:       "control_port": 49003
0060:     },
0061:     {
0062:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-volume-identity/policy.json",
0063:       "id": "negative-volume-identity",
0064:       "agent_id": 1,
0065:       "proxy_port": 49002,
0066:       "control_port": 49003
0067:     },
0068:     {
0069:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v4/policy.json",
0070:       "id": "org-worker-20260914-v4",
0071:       "agent_id": 1,
0072:       "proxy_port": 49002,
0073:       "control_port": 49003
0074:     },
0075:     {
0076:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v3/policy.json",
0077:       "id": "org-worker-20260914-v3",
0078:       "agent_id": 1,
0079:       "proxy_port": 49002,
0080:       "control_port": 49003
0081:     },
0082:     {
0083:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v1/policy.json",
0084:       "id": "ducktyper-worker-20260919-v1",
0085:       "agent_id": 2,
0086:       "proxy_port": 49102,
0087:       "control_port": 49103
0088:     },
0089:     {
0090:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/zeoapp-worker-20260919-v1/policy.json",
0091:       "id": "zeoapp-worker-20260919-v1",
0092:       "agent_id": 3,
0093:       "proxy_port": 49202,
0094:       "control_port": 49203
0095:     },
0096:     {
0097:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2/policy.json",
0098:       "id": "ducktyper-worker-20260919-v2",
0099:       "agent_id": 2,
0100:       "proxy_port": 49102,
0101:       "control_port": 49103
0102:     },
0103:     {
0104:       "path": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v2/policy.json",
0105:       "id": "org-runtime-worker-20260920-v2",
0106:       "agent_id": 4,
0107:       "proxy_port": 49202,
0108:       "control_port": 49203
0109:     },
0110:     {
0111:       "path": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v1/policy.json",
0112:       "id": "org-runtime-worker-20260920-v1",
0113:       "agent_id": 4,
0114:       "proxy_port": 49102,
0115:       "control_port": 49103
0116:     },
0117:     {
0118:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-repository-filter/policy.json",
0119:       "id": "negative-repository-filter",
0120:       "agent_id": 1,
0121:       "proxy_port": 49002,
0122:       "control_port": 49003
0123:     },
0124:     {
0125:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-capacity/policy.json",
0126:       "id": "negative-capacity",
0127:       "agent_id": 1,
0128:       "proxy_port": 49002,
0129:       "control_port": 49003
0130:     },
0131:     {
0132:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-credential-unavailable/policy.json",
0133:       "id": "negative-credential-unavailable",
0134:       "agent_id": 1,
0135:       "proxy_port": 49002,
0136:       "control_port": 49003
0137:     },
0138:     {
0139:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-missing-mount/policy.json",
0140:       "id": "negative-missing-mount",
0141:       "agent_id": 1,
0142:       "proxy_port": 49002,
0143:       "control_port": 49003
0144:     },
0145:     {
0146:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-parent-identity/policy.json",
0147:       "id": "negative-parent-identity",
0148:       "agent_id": 1,
0149:       "proxy_port": 49002,
0150:       "control_port": 49003
0151:     },
0152:     {
0153:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-volume-identity/policy.json",
0154:       "id": "negative-volume-identity",
0155:       "agent_id": 1,
0156:       "proxy_port": 49002,
0157:       "control_port": 49003
0158:     },
0159:     {
0160:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-host-authentication/policy.json",
0161:       "id": "negative-host-authentication",
0162:       "agent_id": 1,
0163:       "proxy_port": 49002,
0164:       "control_port": 49003
0165:     },
0166:     {
0167:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-resource-limit/policy.json",
0168:       "id": "negative-resource-limit",
0169:       "agent_id": 1,
0170:       "proxy_port": 49002,
0171:       "control_port": 49003
0172:     },
0173:     {
0174:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-firewall-identity/policy.json",
0175:       "id": "negative-firewall-identity",
0176:       "agent_id": 1,
0177:       "proxy_port": 49002,
0178:       "control_port": 49003
0179:     }
0180:   ]
0181: }
```

## Evidence 111: elders-publication-v1/pr132-current.json

SHA256 `de834845e40edecdec2671187fc0b1b1d19603e760cc1a6b9599fc41d706ff67`

```text
0001: {"headRefOid":"58d06c7aed009c90b3fdf3458827a10d5e42e2a1","reviewDecision":"REVIEW_REQUIRED","state":"OPEN","statusCheckRollup":[]}
```

## Evidence 112: elders-publication-v1/provider-current.json

SHA256 `2cde587535afb9448c9cb345557cfcf0a2cabfee8dc4bf3c108e52a077fe15c2`

```text
0001: {
0002:   "observed_at": "2026-09-20T16:56:55.587369+00:00",
0003:   "agent": {
0004:     "id": 4,
0005:     "name": "",
0006:     "paused": null,
0007:     "last_contact": 1789922094,
0008:     "platform": "linux/arm64",
0009:     "backend": "docker",
0010:     "capacity": 1,
0011:     "version": "3.18.1",
0012:     "custom_labels": {
0013:       "!pool": "zeo-org-20260920",
0014:       "platform": "linux/arm64",
0015:       "repo": "*"
0016:     },
0017:     "no_schedule": true,
0018:     "owner_id": 1
0019:   },
0020:   "pipelines": [
0021:     {
0022:       "id": 383,
0023:       "number": 47,
0024:       "status": "pending",
0025:       "event": "push",
0026:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
0027:       "created": 1789913813,
0028:       "started": 0,
0029:       "finished": 0
0030:     },
0031:     {
0032:       "id": 370,
0033:       "number": 45,
0034:       "status": "killed",
0035:       "event": "pull_request",
0036:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
0037:       "created": 1789908846,
0038:       "started": 1789922046,
0039:       "finished": 1789922446
0040:     },
0041:     {
0042:       "id": 354,
0043:       "number": 43,
0044:       "status": "canceled",
0045:       "event": "pull_request",
0046:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
0047:       "created": 1789872556,
0048:       "started": 0,
0049:       "finished": 1789908848
0050:     },
0051:     {
0052:       "id": 343,
0053:       "number": 42,
0054:       "status": "pending",
0055:       "event": "pull_request",
0056:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
0057:       "created": 1789868330,
0058:       "started": 0,
0059:       "finished": 0
0060:     },
0061:     {
0062:       "id": 337,
0063:       "number": 40,
0064:       "status": "canceled",
0065:       "event": "push",
0066:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
0067:       "created": 1789867188,
0068:       "started": 0,
0069:       "finished": 1789913815
0070:     },
0071:     {
0072:       "id": 335,
0073:       "number": 39,
0074:       "status": "pending",
0075:       "event": "pull_request",
0076:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
0077:       "created": 1789866559,
0078:       "started": 0,
0079:       "finished": 0
0080:     },
0081:     {
0082:       "id": 325,
0083:       "number": 38,
0084:       "status": "canceled",
0085:       "event": "push",
0086:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
0087:       "created": 1789860032,
0088:       "started": 0,
0089:       "finished": 1789867189
0090:     },
0091:     {
0092:       "id": 323,
0093:       "number": 37,
0094:       "status": "pending",
0095:       "event": "pull_request",
0096:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
0097:       "created": 1789858337,
0098:       "started": 0,
0099:       "finished": 0
0100:     },
0101:     {
0102:       "id": 320,
0103:       "number": 35,
0104:       "status": "canceled",
0105:       "event": "push",
0106:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
0107:       "created": 1789857989,
0108:       "started": 0,
0109:       "finished": 1789860034
0110:     },
0111:     {
0112:       "id": 309,
0113:       "number": 34,
0114:       "status": "canceled",
0115:       "event": "pull_request",
0116:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
0117:       "created": 1789849603,
0118:       "started": 0,
0119:       "finished": 1789858339
0120:     },
0121:     {
0122:       "id": 305,
0123:       "number": 33,
0124:       "status": "pending",
0125:       "event": "pull_request",
0126:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
0127:       "created": 1789848253,
0128:       "started": 0,
0129:       "finished": 0
0130:     },
0131:     {
0132:       "id": 298,
0133:       "number": 31,
0134:       "status": "canceled",
0135:       "event": "push",
0136:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
0137:       "created": 1789837914,
0138:       "started": 0,
0139:       "finished": 1789857990
0140:     },
0141:     {
0142:       "id": 296,
0143:       "number": 30,
0144:       "status": "pending",
0145:       "event": "pull_request",
0146:       "commit": "5929a466139177408d1718cd0175ff8320290699",
0147:       "created": 1789837689,
0148:       "started": 0,
0149:       "finished": 0
0150:     },
0151:     {
0152:       "id": 256,
0153:       "number": 29,
0154:       "status": "canceled",
0155:       "event": "pull_request",
0156:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
0157:       "created": 1789783125,
0158:       "started": 0,
0159:       "finished": 1789868332
0160:     },
0161:     {
0162:       "id": 253,
0163:       "number": 28,
0164:       "status": "canceled",
0165:       "event": "pull_request",
0166:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
0167:       "created": 1789782642,
0168:       "started": 0,
0169:       "finished": 1789848255
0170:     },
0171:     {
0172:       "id": 247,
0173:       "number": 27,
0174:       "status": "canceled",
0175:       "event": "pull_request",
0176:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
0177:       "created": 1789780405,
0178:       "started": 0,
0179:       "finished": 1789783126
0180:     },
0181:     {
0182:       "id": 242,
0183:       "number": 26,
0184:       "status": "canceled",
0185:       "event": "pull_request",
0186:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
0187:       "created": 1789779048,
0188:       "started": 0,
0189:       "finished": 1789780407
0190:     },
0191:     {
0192:       "id": 241,
0193:       "number": 25,
0194:       "status": "canceled",
0195:       "event": "pull_request",
0196:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
0197:       "created": 1789778663,
0198:       "started": 0,
0199:       "finished": 1789779050
0200:     },
0201:     {
0202:       "id": 170,
0203:       "number": 24,
0204:       "status": "pending",
0205:       "event": "pull_request",
0206:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
0207:       "created": 1789549529,
0208:       "started": 0,
0209:       "finished": 0
0210:     },
0211:     {
0212:       "id": 168,
0213:       "number": 23,
0214:       "status": "canceled",
0215:       "event": "pull_request",
0216:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
0217:       "created": 1789524292,
0218:       "started": 0,
0219:       "finished": 1789549531
0220:     },
0221:     {
0222:       "id": 166,
0223:       "number": 22,
0224:       "status": "canceled",
0225:       "event": "push",
0226:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
0227:       "created": 1789523802,
0228:       "started": 0,
0229:       "finished": 1789837916
0230:     },
0231:     {
0232:       "id": 164,
0233:       "number": 21,
0234:       "status": "pending",
0235:       "event": "pull_request",
0236:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
0237:       "created": 1789523733,
0238:       "started": 0,
0239:       "finished": 0
0240:     },
0241:     {
0242:       "id": 161,
0243:       "number": 20,
0244:       "status": "canceled",
0245:       "event": "push",
0246:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
0247:       "created": 1789521614,
0248:       "started": 0,
0249:       "finished": 1789523803
0250:     },
0251:     {
0252:       "id": 160,
0253:       "number": 19,
0254:       "status": "pending",
0255:       "event": "pull_request",
0256:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
0257:       "created": 1789520886,
0258:       "started": 0,
0259:       "finished": 0
0260:     },
0261:     {
0262:       "id": 156,
0263:       "number": 18,
0264:       "status": "pending",
0265:       "event": "pull_request",
0266:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
0267:       "created": 1789504252,
0268:       "started": 0,
0269:       "finished": 0
0270:     },
0271:     {
0272:       "id": 153,
0273:       "number": 17,
0274:       "status": "pending",
0275:       "event": "pull_request",
0276:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
0277:       "created": 1789503776,
0278:       "started": 0,
0279:       "finished": 0
0280:     },
0281:     {
0282:       "id": 151,
0283:       "number": 16,
0284:       "status": "canceled",
0285:       "event": "push",
0286:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
0287:       "created": 1789500486,
0288:       "started": 0,
0289:       "finished": 1789521616
0290:     },
0291:     {
0292:       "id": 149,
0293:       "number": 15,
0294:       "status": "pending",
0295:       "event": "pull_request",
0296:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
0297:       "created": 1789497266,
0298:       "started": 0,
0299:       "finished": 0
0300:     },
0301:     {
0302:       "id": 146,
0303:       "number": 14,
0304:       "status": "canceled",
0305:       "event": "pull_request",
0306:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
0307:       "created": 1789489806,
0308:       "started": 0,
0309:       "finished": 1789497268
0310:     },
0311:     {
0312:       "id": 143,
0313:       "number": 13,
0314:       "status": "canceled",
0315:       "event": "push",
0316:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
0317:       "created": 1789484353,
0318:       "started": 0,
0319:       "finished": 1789500487
0320:     },
0321:     {
0322:       "id": 140,
0323:       "number": 12,
0324:       "status": "pending",
0325:       "event": "pull_request",
0326:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
0327:       "created": 1789483215,
0328:       "started": 0,
0329:       "finished": 0
0330:     },
0331:     {
0332:       "id": 137,
0333:       "number": 11,
0334:       "status": "canceled",
0335:       "event": "push",
0336:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
0337:       "created": 1789482061,
0338:       "started": 0,
0339:       "finished": 1789484355
0340:     },
0341:     {
0342:       "id": 134,
0343:       "number": 10,
0344:       "status": "pending",
0345:       "event": "pull_request",
0346:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
0347:       "created": 1789481836,
0348:       "started": 0,
0349:       "finished": 0
0350:     },
0351:     {
0352:       "id": 133,
0353:       "number": 9,
0354:       "status": "canceled",
0355:       "event": "push",
0356:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
0357:       "created": 1789481421,
0358:       "started": 0,
0359:       "finished": 1789482063
0360:     },
0361:     {
0362:       "id": 131,
0363:       "number": 8,
0364:       "status": "pending",
0365:       "event": "pull_request",
0366:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
0367:       "created": 1789481188,
0368:       "started": 0,
0369:       "finished": 0
0370:     },
0371:     {
0372:       "id": 128,
0373:       "number": 7,
0374:       "status": "canceled",
0375:       "event": "push",
0376:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
0377:       "created": 1789480382,
0378:       "started": 0,
0379:       "finished": 1789481423
0380:     },
0381:     {
0382:       "id": 114,
0383:       "number": 5,
0384:       "status": "canceled",
0385:       "event": "pull_request",
0386:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
0387:       "created": 1789436913,
0388:       "started": 0,
0389:       "finished": 1789483217
0390:     },
0391:     {
0392:       "id": 111,
0393:       "number": 4,
0394:       "status": "canceled",
0395:       "event": "pull_request",
0396:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
0397:       "created": 1789435480,
0398:       "started": 0,
0399:       "finished": 1789436914
0400:     },
0401:     {
0402:       "id": 106,
0403:       "number": 3,
0404:       "status": "canceled",
0405:       "event": "pull_request",
0406:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
0407:       "created": 1789432944,
0408:       "started": 0,
0409:       "finished": 1789435481
0410:     },
0411:     {
0412:       "id": 101,
0413:       "number": 2,
0414:       "status": "canceled",
0415:       "event": "pull_request",
0416:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
0417:       "created": 1789428583,
0418:       "started": 0,
0419:       "finished": 1789432945
0420:     },
0421:     {
0422:       "id": 98,
0423:       "number": 1,
0424:       "status": "canceled",
0425:       "event": "pull_request",
0426:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
0427:       "created": 1789426747,
0428:       "started": 0,
0429:       "finished": 1789428585
0430:     }
0431:   ]
0432: }
```

## Evidence 113: elders-publication-v1/worker-current.json

SHA256 `c8d65231a7ec02616857851615f0db7f9fb3c44472a1487510df75f5839ab6db`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v2 = {\n\tactive count = 0\n\tpath = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist\n\ttype = LaunchAgent\n\tstate = not running\n\n\tprogram = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64\n\targuments = {\n\t\t/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64\n\t\tci\n\t\tworker\n\t\tserve\n\t\t--runtime-root\n\t\t/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920\n\t\t--plan\n\t\torg-runtime-worker-20260920-v2\n\t\t--resting-exit\n\t}\n\n\tstdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout\n\tstderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr\n\tinherited environment = {\n\t\tSSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners\n\t}\n\n\tdefault environment = {\n\t\tPATH => /usr/bin:/bin:/usr/sbin:/sbin\n\t}\n\n\tenvironment = {\n\t\tOSLogRateLimit => 64\n\t\tPATH => /usr/bin:/bin:/usr/sbin:/sbin\n\t\tLC_ALL => C\n\t\tHOME => /Users/rodbot\n\t\tXPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v2\n\t}\n\n\tdomain = gui/501 [100037]\n\tasid = 100037\n\tminimum runtime = 10\n\texit timeout = 40\n\truns = 1\n\tlast exit code = 0\n\n\tsemaphores = {\n\t\tsuccessful exit => 0\n\t}\n\n\tresource coalition = {\n\t\tID = 275897\n\t\ttype = resource\n\t\tstate = active\n\t\tactive count = 1\n\t\tname = org.zeroemployee.zeo.ci.worker.org.20260920.v2\n\t}\n\n\tjetsam coalition = {\n\t\tID = 275898\n\t\ttype = jetsam\n\t\tstate = active\n\t\tactive count = 1\n\t\tname = org.zeroemployee.zeo.ci.worker.org.20260920.v2\n\t}\n\n\tspawn type = background (5)\n\tjetsam priority = 40\n\tjetsam memory limit (active) = (unlimited)\n\tjetsam memory limit (inactive) = (unlimited)\n\tjetsamproperties category = daemon\n\tjetsam thread limit = 32\n\tcpumon = default\n\n\tproperties = runatload | low priority i/o | inferred program\n}\n",
0004:   "stderr": ""
0005: }
```

## Evidence 114: elders-publication-v1/worker-policy-delta.json

SHA256 `8769596a114ac5fd3e03f5ee345a0f3636d5cee9a65b5b2e513a5d2c8a1bce97`

```text
0001: {
0002:   "id": {
0003:     "before": "org-runtime-worker-20260920-v1",
0004:     "after": "org-runtime-worker-20260920-v2"
0005:   },
0006:   "proxy_port": {
0007:     "before": 49102,
0008:     "after": 49202
0009:   },
0010:   "control_port": {
0011:     "before": 49103,
0012:     "after": 49203
0013:   }
0014: }
```

## Evidence 115: qualified-source/internal/localci/worker_admission.go

SHA256 `ed617241826b42790ffb27ecbe3d884d693a43326d81c76419ff31f62f3fec40`

```text
0001: package localci
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"fmt"
0007: 	"sync"
0008: 	"time"
0009: )
0010: 
0011: // WorkerAdmissionBackend owns the live boundaries. In particular Fence must
0012: // close the transport before attempting the provider pause: an unavailable
0013: // provider must not leave scheduling reachable. Reserve retains storage until
0014: // Quiescent proves that the old execution no longer owns it.
0015: type WorkerAdmissionBackend interface {
0016: 	Fence(context.Context) error
0017: 	Reserve(context.Context) (func(), error)
0018: 	PriorOwnership(context.Context) (bool, error)
0019: 	Claim(context.Context) error
0020: 	Prepare(context.Context) error
0021: 	Check(context.Context) error
0022: 	OpenTransport(context.Context, func(context.Context) error) error
0023: 	Enable(context.Context) error
0024: 	Quiescent(context.Context) error
0025: 	ReleaseOwnership(context.Context) error
0026: 	Record(context.Context, WorkerAdmissionState) error
0027: }
0028: 
0029: type WorkerAdmissionState struct {
0030: 	State  string    `json:"state"`
0031: 	Reason string    `json:"reason,omitempty"`
0032: 	At     time.Time `json:"at"`
0033: }
0034: 
0035: // WorkerAdmission is an admission gate, not a job scheduler. A durable claim
0036: // precedes every enable. A process crash closes the transport it owns, while
0037: // the claim survives to forbid an automatic second attempt.
0038: type WorkerAdmission struct {
0039: 	Backend  WorkerAdmissionBackend
0040: 	Interval time.Duration
0041: }
0042: 
0043: func (a WorkerAdmission) record(ctx context.Context, state string, cause error) error {
0044: 	s := WorkerAdmissionState{State: state, At: time.Now().UTC()}
0045: 	if cause != nil {
0046: 		s.Reason = cause.Error()
0047: 	}
0048: 	return a.Backend.Record(ctx, s)
0049: }
0050: 
0051: func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
0052: 	if a.Backend == nil || a.Interval < time.Second || a.Interval > 10*time.Second {
0053: 		return errors.New("ci.worker_admission_options_invalid")
0054: 	}
0055: 	b := a.Backend
0056: 	// This operation is deliberately first, even for an unreadable old claim.
0057: 	if err := b.Fence(ctx); err != nil {
0058: 		_ = a.record(ctx, "BLOCKED", err)
0059: 		return err
0060: 	}
0061: 	prior, err := b.PriorOwnership(ctx)
0062: 	if err != nil || prior {
0063: 		if err == nil {
0064: 			err = errors.New("ci.worker_prior_execution_requires_reconciliation")
0065: 		}
0066: 		_ = a.record(ctx, "BLOCKED", err)
0067: 		return err
0068: 	}
0069: 	release, err := b.Reserve(ctx)
0070: 	if err != nil {
0071: 		_ = a.record(ctx, "BLOCKED", err)
0072: 		return err
0073: 	}
0074: 	claimed := false
0075: 	var gate sync.Mutex
0076: 	closed := false
0077: 	defer func() {
0078: 		gate.Lock()
0079: 		closed = true
0080: 		gate.Unlock()
0081: 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
0082: 		defer cancel()
0083: 		fenceErr := b.Fence(cleanup)
0084: 		if claimed {
0085: 			// Even a successful pause says nothing about an already active job.
0086: 			if fenceErr == nil {
0087: 				fenceErr = b.Quiescent(cleanup)
0088: 			}
0089: 			if fenceErr == nil {
0090: 				fenceErr = b.ReleaseOwnership(cleanup)
0091: 			}
0092: 		}
0093: 		// The durable claim retains the reservation obligation after process
0094: 		// exit; every new reservation must consult it under the same lock.
0095: 		release()
0096: 		// A requested shutdown may interrupt a check already in flight. Only
0097: 		// that exact cancellation is a normal stop; cleanup failures still
0098: 		// block and retain ownership through the independent cleanup context.
0099: 		if result == context.Canceled && ctx.Err() == context.Canceled {
0100: 			result = nil
0101: 		}
0102: 		result = errors.Join(result, fenceErr)
0103: 		state := "STOPPED"
0104: 		if result != nil {
0105: 			state = "BLOCKED"
0106: 		}
0107: 		result = errors.Join(result, a.record(cleanup, state, result))
0108: 	}()
0109: 	if err = b.Quiescent(ctx); err != nil {
0110: 		return err
0111: 	}
0112: 	if err = b.Claim(ctx); err != nil {
0113: 		return err
0114: 	}
0115: 	claimed = true
0116: 	if err = a.record(ctx, "PREPARING", nil); err != nil {
0117: 		return err
0118: 	}
0119: 	if err = b.Prepare(ctx); err != nil {
0120: 		return err
0121: 	}
0122: 	check := func(c context.Context) error {
0123: 		gate.Lock()
0124: 		defer gate.Unlock()
0125: 		if closed {
0126: 			return errors.New("ci.worker_admission_closed")
0127: 		}
0128: 		return b.Check(c)
0129: 	}
0130: 	if err = check(ctx); err != nil {
0131: 		return err
0132: 	}
0133: 	if err = b.OpenTransport(ctx, check); err != nil {
0134: 		return err
0135: 	}
0136: 	// Check again after transport establishment; connecting is not admission.
0137: 	if err = check(ctx); err != nil {
0138: 		return err
0139: 	}
0140: 	if err = b.Enable(ctx); err != nil {
0141: 		return err
0142: 	}
0143: 	if err = a.record(ctx, "ENABLED", nil); err != nil {
0144: 		return err
0145: 	}
0146: 	ticker := time.NewTicker(a.Interval)
0147: 	defer ticker.Stop()
0148: 	for {
0149: 		select {
0150: 		case <-ctx.Done():
0151: 			return nil
0152: 		case <-ticker.C:
0153: 			if err = check(ctx); err != nil {
0154: 				return err
0155: 			}
0156: 		}
0157: 	}
0158: }
0159: 
0160: // Reconcile never starts work. It only retires the old durable claim after
0161: // fencing and independently proving the provider and venue are quiescent.
0162: func (a WorkerAdmission) Reconcile(ctx context.Context) error {
0163: 	if a.Backend == nil {
0164: 		return errors.New("ci.worker_admission_options_invalid")
0165: 	}
0166: 	b := a.Backend
0167: 	if err := b.Fence(ctx); err != nil {
0168: 		_ = a.record(ctx, "BLOCKED", err)
0169: 		return err
0170: 	}
0171: 	prior, err := b.PriorOwnership(ctx)
0172: 	if err != nil {
0173: 		return err
0174: 	}
0175: 	if !prior {
0176: 		return errors.New("ci.worker_no_prior_ownership")
0177: 	}
0178: 	// Reserve implementations distinguish reconciliation of their own claim
0179: 	// from competing reservations; neither path may ignore an active flock.
0180: 	release, err := b.Reserve(ctx)
0181: 	if err != nil {
0182: 		return err
0183: 	}
0184: 	defer release()
0185: 	if err = b.Quiescent(ctx); err != nil {
0186: 		_ = a.record(ctx, "BLOCKED", err)
0187: 		return fmt.Errorf("ci.worker_reconciliation_refused: %w", err)
0188: 	}
0189: 	if err = b.ReleaseOwnership(ctx); err != nil {
0190: 		return err
0191: 	}
0192: 	return a.record(ctx, "RECONCILED", nil)
0193: }
```

## Evidence 116: qualified-source/internal/localci/worker_admission_host.go

SHA256 `61af0cf80b7bba2c743104e148163fcbbef054baca773aa5282ac3f0c4579b7f`

```text
0001: package localci
0002: 
0003: import (
0004: 	"bytes"
0005: 	"context"
0006: 	"encoding/json"
0007: 	"errors"
0008: 	"fmt"
0009: 	"io"
0010: 	"net"
0011: 	"net/http"
0012: 	"net/url"
0013: 	"os"
0014: 	"os/exec"
0015: 	"path/filepath"
0016: 	"strconv"
0017: 	"strings"
0018: 	"sync"
0019: 	"time"
0020: 
0021: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0022: )
0023: 
0024: // WorkerPolicy is installed outside candidate workspaces. The fingerprints
0025: // bind the venue's executable, complete service/environment and firewall. The
0026: // explicit limits below are also checked semantically, not inferred from hashes.
0027: type WorkerPolicy struct {
0028: 	Schema           string                    `json:"schema"`
0029: 	ID               string                    `json:"id"`
0030: 	Repository       string                    `json:"repository"`
0031: 	RepositoryID     int64                     `json:"repository_id"`
0032: 	AgentID          int64                     `json:"agent_id"`
0033: 	URL              string                    `json:"url"`
0034: 	TokenFile        string                    `json:"token_file"`
0035: 	Storage          ExternalStorage           `json:"storage"`
0036: 	SSH              seatprofile.FileReference `json:"ssh"`
0037: 	SSHConfig        seatprofile.FileReference `json:"ssh_config"`
0038: 	KnownHosts       seatprofile.FileReference `json:"known_hosts"`
0039: 	ControlSSHConfig seatprofile.FileReference `json:"control_ssh_config"`
0040: 	ControlSSHHost   string                    `json:"control_ssh_host"`
0041: 	WorkerPortFile   string                    `json:"worker_port_file"`
0042: 	ControlPortFile  string                    `json:"control_port_file"`
0043: 	// ControlPortSourceRoot is read-only port data, never worker-owned storage.
0044: 	// Omission preserves the legacy single-home policy bytes and digest.
0045: 	ControlPortSourceRoot string                `json:"control_port_source_root,omitempty"`
0046: 	SocketDirectory       string                `json:"socket_directory"`
0047: 	SSHHost               string                `json:"ssh_host"`
0048: 	GuestRoot             string                `json:"guest_root"`
0049: 	AgentSHA256           string                `json:"agent_sha256"`
0050: 	EnvironmentSHA256     string                `json:"environment_sha256"`
0051: 	ServiceSHA256         string                `json:"service_sha256"`
0052: 	FirewallSHA256        string                `json:"firewall_sha256"`
0053: 	Firewall              []WorkerFirewallChain `json:"firewall"`
0054: 	Labels                string                `json:"labels"`
0055: 	MemoryBytes           int64                 `json:"memory_bytes"`
0056: 	CPUQuota              int64                 `json:"cpu_quota"`
0057: 	ProxyPort             int                   `json:"proxy_port"`
0058: 	ControlPort           int                   `json:"control_port"`
0059: 	ControlRemotePort     int                   `json:"control_remote_port"`
0060: 	WorkerPort            int                   `json:"worker_port"`
0061: 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
0062: 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
0063: 	// repo2). v1 policies leave it empty and keep the single Repository/
0064: 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
0065: 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
0066: 	Repositories []WorkerRepository `json:"repositories,omitempty"`
0067: }
0068: 
0069: // WorkerRepository is one admitted repository of a v2 bounded-admission plan.
0070: type WorkerRepository struct {
0071: 	Repository   string `json:"repository"`
0072: 	RepositoryID int64  `json:"repository_id"`
0073: }
0074: 
0075: // admittedRepositories returns the admission set in policy order regardless
0076: // of schema generation: v1 normalizes its single pair to a one-element list.
0077: // All verification and inventory paths iterate this list so v1 behavior is
0078: // byte-identical and v2 admits each listed repository exactly.
0079: func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
0080: 	if p.Schema == workerPolicySchemaV1 {
0081: 		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
0082: 	}
0083: 	return p.Repositories
0084: }
0085: 
0086: const (
0087: 	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
0088: 	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
0089: 	workerPolicyMaxRepository = 2
0090: )
0091: 
0092: func (p WorkerPolicy) validate() error {
0093: 	u, e := url.Parse(p.URL)
0094: 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
0095: 		return errors.New("ci.worker_policy_invalid")
0096: 	}
0097: 	if p.Schema == workerPolicySchemaV1 {
0098: 		// v1 keeps its exact original shape: one repository in the single
0099: 		// pair, no list. A v1 policy carrying a list is rejected rather than
0100: 		// silently reinterpreted.
0101: 		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
0102: 			return errors.New("ci.worker_policy_invalid")
0103: 		}
0104: 	} else {
0105: 		// v2 is the bounded set: 1..2 unique repositories, and the legacy
0106: 		// single pair must be zero so there is exactly ONE source of truth.
0107: 		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
0108: 			return errors.New("ci.worker_policy_invalid")
0109: 		}
0110: 		seenName, seenID := map[string]bool{}, map[int64]bool{}
0111: 		for _, r := range p.Repositories {
0112: 			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
0113: 				return errors.New("ci.worker_policy_invalid")
0114: 			}
0115: 			seenName[r.Repository] = true
0116: 			seenID[r.RepositoryID] = true
0117: 		}
0118: 	}
0119: 	if err := p.Storage.validate(); err != nil {
0120: 		return err
0121: 	}
0122: 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
0123: 		return errors.New("ci.worker_socket_directory_invalid")
0124: 	}
0125: 	controlRoot := p.Storage.ColimaHome
0126: 	if p.ControlPortSourceRoot != "" {
0127: 		controlRoot = p.ControlPortSourceRoot
0128: 		if !filepath.IsAbs(controlRoot) || filepath.Clean(controlRoot) != controlRoot || strings.ContainsAny(controlRoot, "\x00\r\n") || controlRoot == p.Storage.ColimaHome || p.ControlPortFile == p.WorkerPortFile {
0129: 			return errors.New("ci.worker_port_source_invalid")
0130: 		}
0131: 	}
0132: 	for _, source := range []struct{ path, root string }{{p.WorkerPortFile, p.Storage.ColimaHome}, {p.ControlPortFile, controlRoot}} {
0133: 		if !filepath.IsAbs(source.path) || filepath.Clean(source.path) != source.path || strings.ContainsAny(source.path, "\x00\r\n") || !strings.HasPrefix(source.path, source.root+"/_lima/") || filepath.Base(source.path) != "ssh.config" {
0134: 			return errors.New("ci.worker_port_source_invalid")
0135: 		}
0136: 	}
0137: 	if _, err := workerFirewallScript(p.Firewall); err != nil {
0138: 		return err
0139: 	}
0140: 	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
0141: 		if !digestPattern.MatchString(s) {
0142: 			return errors.New("ci.worker_pin_invalid")
0143: 		}
0144: 	}
0145: 	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
0146: 		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
0147: 			return errors.New("ci.worker_path_invalid")
0148: 		}
0149: 	}
0150: 	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
0151: 		return errors.New("ci.worker_limits_invalid")
0152: 	}
0153: 	seen := map[string]string{}
0154: 	for _, s := range strings.Split(p.Labels, ",") {
0155: 		pair := strings.SplitN(s, "=", 2)
0156: 		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
0157: 			return errors.New("ci.worker_labels_invalid")
0158: 		}
0159: 		seen[pair[0]] = pair[1]
0160: 	}
0161: 	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
0162: 		return errors.New("ci.worker_repository_filter_invalid")
0163: 	}
0164: 	if p.Schema == workerPolicySchemaV1 {
0165: 		if seen["repo"] != p.Repository || seen["pool"] == "" {
0166: 			return errors.New("ci.worker_repository_filter_invalid")
0167: 		}
0168: 	} else {
0169: 		// VERIFIED against Woodpecker 3.18.1's actual scheduler
0170: 		// (server/scheduler/filter.go createFilterFunc, run under test
0171: 		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
0172: 		// comma-joined repo value matches NOTHING. The bounded multi-repo
0173: 		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
0174: 		// only assigns tasks whose pipeline config carries that exact pool
0175: 		// label. Exact repository admission is enforced by the per-repo
0176: 		// host revalidation loop and the bounded server repository set;
0177: 		// the filter provides a pool scheduling boundary, not a repository fence.
0178: 		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
0179: 			return errors.New("ci.worker_repository_filter_invalid")
0180: 		}
0181: 	}
0182: 	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
0183: 		return errors.New("ci.worker_transport_policy_invalid")
0184: 	}
0185: 	return nil
0186: }
0187: 
0188: func (s Store) InstallWorker(p WorkerPolicy) error {
0189: 	if err := s.init(); err != nil {
0190: 		return err
0191: 	}
0192: 	if err := p.validate(); err != nil {
0193: 		return err
0194: 	}
0195: 	return write(s.dir("workers", p.ID, "policy.json"), p)
0196: }
0197: 
0198: func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
0199: 	var p WorkerPolicy
0200: 	if !namePattern.MatchString(id) {
0201: 		return p, errors.New("ci.worker_id_invalid")
0202: 	}
0203: 	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
0204: 		return p, err
0205: 	}
0206: 	if p.ID != id {
0207: 		return p, errors.New("ci.worker_policy_identity_mismatch")
0208: 	}
0209: 	return p, p.validate()
0210: }
0211: 
0212: type workerOwner struct {
0213: 	Schema       string `json:"schema"`
0214: 	Root         string `json:"root"`
0215: 	PolicyDigest string `json:"policy_digest"`
0216: }
0217: 
0218: const workerOwnerName = ".zeo-worker-admission-owner.json"
0219: 
0220: type hostWorker struct {
0221: 	s               Store
0222: 	p               WorkerPolicy
0223: 	client          *http.Client
0224: 	token           string
0225: 	mu              sync.Mutex
0226: 	listener        net.Listener
0227: 	connections     map[net.Conn]bool
0228: 	tunnel          *exec.Cmd
0229: 	tunnelDone      chan error
0230: 	controlTunnel   *exec.Cmd
0231: 	controlDone     chan error
0232: 	reserved        bool
0233: 	transportOpened time.Time
0234: 	// next is set ONLY by Store.TransitionWorker: the already-installed
0235: 	// incoming policy a bounded profile transition replaces p with.
0236: 	next             *WorkerPolicy
0237: 	previous         *WorkerPolicy
0238: 	transitionInputs *WorkerPolicy
0239: 	migrateLabels    bool
0240: }
0241: 
0242: func (s Store) workerBackend(id string) (*hostWorker, error) {
0243: 	p, err := s.WorkerPolicy(id)
0244: 	if err != nil {
0245: 		return nil, err
0246: 	}
0247: 	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
0248: 	if err != nil {
0249: 		return nil, errors.New("ci.worker_credential_unavailable")
0250: 	}
0251: 	token := strings.TrimSpace(string(b))
0252: 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
0253: 		return nil, errors.New("ci.worker_credential_invalid")
0254: 	}
0255: 	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
0256: }
0257: 
0258: func (s Store) ServeWorker(ctx context.Context, id string) error {
0259: 	b, err := s.workerBackend(id)
0260: 	if err != nil {
0261: 		return err
0262: 	}
0263: 	defer func() { b.token = "" }()
0264: 	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
0265: }
0266: func (s Store) ReconcileWorker(ctx context.Context, id string) error {
0267: 	b, err := s.workerBackend(id)
0268: 	if err != nil {
0269: 		return err
0270: 	}
0271: 	defer func() { b.token = "" }()
0272: 	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
0273: }
0274: 
0275: func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
0276: 	var input io.Reader
0277: 	if body != nil {
0278: 		raw, err := json.Marshal(body)
0279: 		if err != nil {
0280: 			return err
0281: 		}
0282: 		input = bytes.NewReader(raw)
0283: 	}
0284: 	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
0285: 	if err != nil {
0286: 		return err
0287: 	}
0288: 	req.Header.Set("Authorization", "Bearer "+b.token)
0289: 	req.Header.Set("Content-Type", "application/json")
0290: 	r, err := b.client.Do(req)
0291: 	if err != nil {
0292: 		if ctx.Err() != nil {
0293: 			return ctx.Err()
0294: 		}
0295: 		return errors.New("ci.worker_provider_unavailable")
0296: 	}
0297: 	defer r.Body.Close()
0298: 	if r.StatusCode != http.StatusOK {
0299: 		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
0300: 	}
0301: 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
0302: 	if err != nil || len(raw) >= 1<<20 {
0303: 		if ctx.Err() != nil {
0304: 			return ctx.Err()
0305: 		}
0306: 		return errors.New("ci.worker_provider_response_invalid")
0307: 	}
0308: 	if target != nil && json.Unmarshal(raw, target) != nil {
0309: 		return errors.New("ci.worker_provider_response_invalid")
0310: 	}
0311: 	return nil
0312: }
0313: 
0314: func (b *hostWorker) pause(ctx context.Context, value bool) error {
0315: 	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
0316: 	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
0317: 		return err
0318: 	}
0319: 	var actual struct {
0320: 		ID     int64 `json:"id"`
0321: 		Paused bool  `json:"no_schedule"`
0322: 	}
0323: 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
0324: 		return err
0325: 	}
0326: 	if actual.ID != b.p.AgentID || actual.Paused != value {
0327: 		return errors.New("ci.worker_pause_not_converged")
0328: 	}
0329: 	return nil
0330: }
0331: 
0332: func (b *hostWorker) Fence(ctx context.Context) error {
0333: 	b.mu.Lock()
0334: 	if b.listener != nil {
0335: 		_ = b.listener.Close()
0336: 		b.listener = nil
0337: 	}
0338: 	for c := range b.connections {
0339: 		_ = c.Close()
0340: 	}
0341: 	worker, control := b.tunnel, b.controlTunnel
0342: 	b.mu.Unlock()
0343: 	stopErr := b.stopTunnels(ctx)
0344: 	// Also cover interruption before SSH has created its control socket.
0345: 	for _, cmd := range []*exec.Cmd{worker, control} {
0346: 		if cmd != nil && cmd.Process != nil {
0347: 			_ = cmd.Process.Kill()
0348: 		}
0349: 	}
0350: 	pauseErr := b.pause(ctx, true)
0351: 	// Closing transport prevents new delivery, but a live agent may already
0352: 	// hold a workflow that has not created its first container. Fence that
0353: 	// executor before treating an empty Docker inventory as quiescence.
0354: 	workerErr := b.verifyWorkerInputs(ctx)
0355: 	if workerErr == nil {
0356: 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
0357: 	}
0358: 	return errors.Join(stopErr, pauseErr, workerErr)
0359: }
0360: 
0361: func (b *hostWorker) socketPath(kind string) string {
0362: 	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
0363: }
0364: 
0365: // OpenSSH's private control socket is the supported owner handle for an
0366: // orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
0367: func (b *hostWorker) stopTunnels(ctx context.Context) error {
0368: 	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
0369: 		return errors.New("ci.worker_socket_directory_unsafe")
0370: 	}
0371: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
0372: 		return err
0373: 	}
0374: 	for _, kind := range []string{"worker", "control"} {
0375: 		path := b.socketPath(kind)
0376: 		info, err := os.Lstat(path)
0377: 		if os.IsNotExist(err) {
0378: 			continue
0379: 		}
0380: 		if err != nil || info.Mode()&os.ModeSocket == 0 {
0381: 			return errors.New("ci.worker_tunnel_handle_unsafe")
0382: 		}
0383: 		c, cancel := context.WithTimeout(ctx, 5*time.Second)
0384: 		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
0385: 		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
0386: 		err = cmd.Run()
0387: 		cancel()
0388: 		if err != nil {
0389: 			// An interrupted master can leave its filesystem socket behind.
0390: 			// Remove only this unchanged, proved-unlistened owner handle.
0391: 			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
0392: 				return err
0393: 			}
0394: 		}
0395: 	}
0396: 	return nil
0397: }
0398: 
0399: func (b *hostWorker) owner() workerOwner {
0400: 	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
0401: }
0402: func (b *hostWorker) ownerPath() string {
0403: 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
0404: }
0405: func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
0406: 	_, err := os.Lstat(b.ownerPath())
0407: 	if os.IsNotExist(err) {
0408: 		return false, nil
0409: 	}
0410: 	if err != nil {
0411: 		return true, err
0412: 	}
0413: 	var old workerOwner
0414: 	if err = read(b.ownerPath(), &old); err != nil {
0415: 		return true, errors.New("ci.worker_owner_unreadable")
0416: 	}
0417: 	if old != b.owner() {
0418: 		return true, errors.New("ci.worker_foreign_ownership")
0419: 	}
0420: 	return true, nil
0421: }
0422: func (b *hostWorker) Reserve(context.Context) (func(), error) {
0423: 	return b.reserve(b.p.Storage.validateLive)
0424: }
0425: 
0426: func (b *hostWorker) reserve(validateStorage func() error) (func(), error) {
0427: 	release, err := reserveExternalStorageChecked(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)}, validateStorage)
0428: 	if err != nil {
0429: 		return nil, err
0430: 	}
0431: 	b.mu.Lock()
0432: 	b.reserved = true
0433: 	b.mu.Unlock()
0434: 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
0435: }
0436: func (b *hostWorker) Claim(context.Context) error {
0437: 	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
0438: }
0439: 
0440: // Runtime owns repair logic; independently installed policy supplies only
0441: // desired rules. The complete firewall fingerprint must still match afterward.
0442: func (b *hostWorker) Prepare(ctx context.Context) error {
0443: 	script, err := workerFirewallScript(b.p.Firewall)
0444: 	if err != nil {
0445: 		return err
0446: 	}
0447: 	if _, err = b.ssh(ctx, script); err != nil {
0448: 		return errors.New("ci.worker_firewall_repair_failed")
0449: 	}
0450: 	// A disconnected agent can exit successfully, so Restart=on-failure is
0451: 	// insufficient. Start it once under this admission claim after checking
0452: 	// all executable inputs. Scheduling and the owned transport remain closed.
0453: 	if err := b.verifyWorkerInputs(ctx); err != nil {
0454: 		return err
0455: 	}
0456: 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
0457: 		return errors.New("ci.worker_service_start_failed")
0458: 	}
0459: 	return nil
0460: }
0461: 
0462: func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
0463: 	inputs := b.p
0464: 	if b.transitionInputs != nil {
0465: 		inputs = *b.transitionInputs
0466: 	}
0467: 	root := inputs.GuestRoot
0468: 	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
0469: 	if err != nil {
0470: 		return err
0471: 	}
0472: 	lines := strings.Split(files, "\n")
0473: 	if len(lines) != 3 {
0474: 		return errors.New("ci.worker_guest_configuration_incomplete")
0475: 	}
0476: 	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
0477: 		if !strings.HasPrefix(lines[i], pin+" ") {
0478: 			return errors.New("ci.worker_guest_pin_mismatch")
0479: 		}
0480: 	}
0481: 	return nil
0482: }
0483: func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
0484: func (b *hostWorker) ReleaseOwnership(context.Context) error {
0485: 	var old workerOwner
0486: 	if err := read(b.ownerPath(), &old); err != nil {
0487: 		return err
0488: 	}
0489: 	if old != b.owner() {
0490: 		return errors.New("ci.worker_foreign_ownership")
0491: 	}
0492: 	if err := os.Remove(b.ownerPath()); err != nil {
0493: 		return err
0494: 	}
0495: 	d, err := os.Open(filepath.Dir(b.ownerPath()))
0496: 	if err != nil {
0497: 		return err
0498: 	}
0499: 	defer d.Close()
0500: 	return d.Sync()
0501: }
0502: func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
0503: 	dir := b.s.dir("workers", b.p.ID, "observations")
0504: 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
0505: 		return err
0506: 	}
0507: 	return b.recordSuperseded(state)
0508: }
0509: 
0510: func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
0511: func checkWorkerFile(ref seatprofile.FileReference) error {
0512: 	info, err := os.Lstat(ref.Path)
0513: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
0514: 		return errors.New("ci.worker_host_file_unsafe")
0515: 	}
0516: 	raw, err := os.ReadFile(ref.Path)
0517: 	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
0518: 		return errors.New("ci.worker_host_file_changed")
0519: 	}
0520: 	return nil
0521: }
0522: func workerSSHPort(raw []byte) (string, error) {
0523: 	port := ""
0524: 	for _, line := range strings.Split(string(raw), "\n") {
0525: 		fields := strings.Fields(line)
0526: 		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
0527: 			if len(fields) != 2 || port != "" {
0528: 				return "", errors.New("ci.worker_port_ambiguous")
0529: 			}
0530: 			v, err := strconv.Atoi(fields[1])
0531: 			if err != nil || v < 1024 || v > 65535 {
0532: 				return "", errors.New("ci.worker_port_invalid")
0533: 			}
0534: 			port = strconv.Itoa(v)
0535: 		}
0536: 	}
0537: 	if port == "" {
0538: 		return "", errors.New("ci.worker_port_unavailable")
0539: 	}
0540: 	return port, nil
0541: }
0542: 
0543: // Lima may choose a new localhost port on boot. Only that integer is consumed
0544: // as data; identity, commands and host authentication come from pinned policy.
0545: func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
0546: 	// A separate control root is a canonical read boundary, not an alias into
0547: 	// another tree. Existing single-home inputs retain their historical checks.
0548: 	if b.p.ControlPortSourceRoot != "" && portFile == b.p.ControlPortFile {
0549: 		canonical, err := filepath.EvalSymlinks(portFile)
0550: 		if err != nil || canonical != portFile {
0551: 			return nil, errors.New("ci.worker_port_source_unsafe")
0552: 		}
0553: 	}
0554: 
0555: 	info, err := os.Lstat(portFile)
0556: 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
0557: 		return nil, errors.New("ci.worker_port_source_unsafe")
0558: 	}
0559: 	raw, err := os.ReadFile(portFile)
0560: 	if err != nil {
0561: 		return nil, errors.New("ci.worker_port_unavailable")
0562: 	}
0563: 	port, err := workerSSHPort(raw)
0564: 	if err != nil {
0565: 		return nil, err
0566: 	}
0567: 	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
0568: }
0569: func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
0570: 	if err := b.checkHostFiles(); err != nil {
0571: 		return "", err
0572: 	}
0573: 	c, cancel := context.WithTimeout(ctx, 15*time.Second)
0574: 	defer cancel()
0575: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
0576: 	if err != nil {
0577: 		return "", err
0578: 	}
0579: 	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
0580: 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
0581: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
0582: 	var out workerBuffer
0583: 	cmd.Stdout = &out
0584: 	if err := cmd.Run(); err != nil {
0585: 		if ctx.Err() != nil {
0586: 			return "", ctx.Err()
0587: 		}
0588: 		return "", errors.New("ci.worker_guest_observation_failed")
0589: 	}
0590: 	return strings.TrimSpace(out.String()), nil
0591: }
0592: 
0593: func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
0594: func (b *hostWorker) check(ctx context.Context, registration bool) error {
0595: 	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
0596: }
0597: func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
0598: 	b.mu.Lock()
0599: 	reserved := b.reserved
0600: 	b.mu.Unlock()
0601: 	if !reserved {
0602: 		return errors.New("ci.worker_reservation_not_held")
0603: 	}
0604: 	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
0605: 		return errors.New("ci.worker_ownership_lost")
0606: 	}
0607: 	if err := storageCheck(); err != nil {
0608: 		return err
0609: 	}
0610: 	if err := b.checkHostFiles(); err != nil {
0611: 		return err
0612: 	}
0613: 	// EVERY admitted repository is revalidated exactly, in policy order —
0614: 	// a v2 plan is only as admitted as its weakest member.
0615: 	for _, admitted := range b.p.admittedRepositories() {
0616: 		var repo struct {
0617: 			ID       int64           `json:"id"`
0618: 			FullName string          `json:"full_name"`
0619: 			Active   bool            `json:"active"`
0620: 			Trusted  map[string]bool `json:"trusted"`
0621: 		}
0622: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
0623: 			return err
0624: 		}
0625: 		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
0626: 			return errors.New("ci.worker_repository_mismatch")
0627: 		}
0628: 	}
0629: 	var agent struct {
0630: 		ID          int64             `json:"id"`
0631: 		Version     string            `json:"version"`
0632: 		Platform    string            `json:"platform"`
0633: 		Backend     string            `json:"backend"`
0634: 		Capacity    int               `json:"capacity"`
0635: 		Labels      map[string]string `json:"custom_labels"`
0636: 		Paused      bool              `json:"no_schedule"`
0637: 		LastContact int64             `json:"last_contact"`
0638: 	}
0639: 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
0640: 		return err
0641: 	}
0642: 	// Only a paused, never-connected provider record may defer metadata.
0643: 	// No remembered mode: every connection re-reads this complete tuple.
0644: 	fresh := agent.Paused && agent.Version == "" && agent.Platform == "" && agent.Backend == "" && agent.Capacity == 0 && len(agent.Labels) == 0 && agent.LastContact == 0
0645: 	if agent.ID != b.p.AgentID || (!fresh && (agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3))) {
0646: 		return errors.New("ci.worker_agent_mismatch")
0647: 	}
0648: 	if (registration || b.next != nil) && !agent.Paused {
0649: 		return errors.New("ci.worker_authentication_pause_mismatch")
0650: 	}
0651: 	for _, label := range strings.Split(b.p.Labels, ",") {
0652: 		kv := strings.SplitN(label, "=", 2)
0653: 		if !fresh && !registration && agent.Labels[kv[0]] != kv[1] {
0654: 			return errors.New("ci.worker_repository_filter_mismatch")
0655: 		}
0656: 	}
0657: 	root := b.p.GuestRoot
0658: 	// A pinned unit file is insufficient if a drop-in or an already-running
0659: 	// different executable actually owns the service.
0660: 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
0661: 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
0662: 		return errors.New("ci.worker_running_identity_mismatch")
0663: 	}
0664: 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
0665: 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
0666: 		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
0667: 	out, err := b.ssh(ctx, script)
0668: 	if err != nil {
0669: 		return err
0670: 	}
0671: 	lines := strings.Split(out, "\n")
0672: 	if len(lines) != 12 {
0673: 		return errors.New("ci.worker_guest_configuration_incomplete")
0674: 	}
0675: 	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
0676: 		if !strings.HasPrefix(lines[i], pin+" ") {
0677: 			return errors.New("ci.worker_guest_pin_mismatch")
0678: 		}
0679: 	}
0680: 	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
0681: 	for _, line := range lines[3:] {
0682: 		kv := strings.SplitN(line, "=", 2)
0683: 		if len(kv) != 2 || want[kv[0]] != kv[1] {
0684: 			return errors.New("ci.worker_guest_limit_mismatch")
0685: 		}
0686: 		delete(want, kv[0])
0687: 	}
0688: 	if len(want) != 0 {
0689: 		return errors.New("ci.worker_guest_configuration_incomplete")
0690: 	}
0691: 	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
0692: 	if err != nil {
0693: 		return err
0694: 	}
0695: 	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
0696: 		return errors.New("ci.worker_firewall_mismatch")
0697: 	}
0698: 	b.mu.Lock()
0699: 	done := b.tunnelDone
0700: 	controlDone := b.controlDone
0701: 	b.mu.Unlock()
0702: 	if done != nil {
0703: 		select {
0704: 		case <-done:
0705: 			return errors.New("ci.worker_transport_lost")
0706: 		default:
0707: 		}
0708: 	}
0709: 	if controlDone != nil {
0710: 		select {
0711: 		case <-controlDone:
0712: 			return errors.New("ci.worker_control_transport_lost")
0713: 		default:
0714: 		}
0715: 	}
0716: 	return nil
0717: }
0718: 
0719: func (b *hostWorker) checkHostFiles() error {
0720: 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
0721: 		return err
0722: 	}
0723: 	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
0724: 		if err := checkWorkerFile(r); err != nil {
0725: 			return err
0726: 		}
0727: 	}
0728: 	return nil
0729: }
0730: 
0731: func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
0732: 	b.transportOpened = time.Now()
0733: 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
0734: 	if err != nil {
0735: 		return err
0736: 	}
0737: 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
0738: 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
0739: 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
0740: 	if err := control.Start(); err != nil {
0741: 		return errors.New("ci.worker_control_tunnel_start_failed")
0742: 	}
0743: 	controlDone := make(chan error, 1)
0744: 	b.mu.Lock()
0745: 	b.controlTunnel = control
0746: 	b.controlDone = controlDone
0747: 	b.mu.Unlock()
0748: 	go func() { controlDone <- control.Wait(); close(controlDone) }()
0749: 	select {
0750: 	case <-ctx.Done():
0751: 		return ctx.Err()
0752: 	case <-controlDone:
0753: 		return errors.New("ci.worker_control_tunnel_failed")
0754: 	case <-time.After(time.Second):
0755: 	}
0756: 	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
0757: 	if err != nil {
0758: 		return errors.New("ci.worker_transport_bind_failed")
0759: 	}
0760: 	b.mu.Lock()
0761: 	b.listener = ln
0762: 	b.mu.Unlock()
0763: 	go func() {
0764: 		for {
0765: 			c, err := ln.Accept()
0766: 			if err != nil {
0767: 				return
0768: 			}
0769: 			go b.proxy(ctx, c, check)
0770: 		}
0771: 	}()
0772: 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
0773: 	if err != nil {
0774: 		return err
0775: 	}
0776: 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
0777: 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
0778: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
0779: 	if err := cmd.Start(); err != nil {
0780: 		return errors.New("ci.worker_tunnel_start_failed")
0781: 	}
0782: 	done := make(chan error, 1)
0783: 	b.mu.Lock()
0784: 	b.tunnel = cmd
0785: 	b.tunnelDone = done
0786: 	b.mu.Unlock()
0787: 	go func() { done <- cmd.Wait(); close(done) }()
0788: 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
0789: 	select {
0790: 	case <-ctx.Done():
0791: 		return ctx.Err()
0792: 	case <-done:
0793: 		return errors.New("ci.worker_tunnel_failed")
0794: 	case <-time.After(time.Second):
0795: 	}
0796: 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
0797: 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
0798: 		return errors.New("ci.worker_tunnel_unavailable")
0799: 	}
0800: 	return nil
0801: }
0802: func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
0803: 	defer c.Close()
0804: 	if err := check(ctx); err != nil {
0805: 		return
0806: 	}
0807: 	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
0808: 	if err != nil {
0809: 		return
0810: 	}
0811: 	defer up.Close()
0812: 	b.mu.Lock()
0813: 	if b.listener == nil {
0814: 		b.mu.Unlock()
0815: 		return
0816: 	}
0817: 	b.connections[c] = true
0818: 	b.connections[up] = true
0819: 	b.mu.Unlock()
0820: 	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
0821: 	done := make(chan struct{})
0822: 	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
0823: 	_, _ = io.Copy(c, up)
0824: 	_ = c.Close()
0825: 	<-done
0826: }
0827: func (b *hostWorker) Enable(ctx context.Context) error {
0828: 	return b.enable(ctx, b.Check)
0829: }
0830: 
0831: // The check argument isolates storage hardware in fixtures; production always
0832: // supplies Check, including the provider metadata and complete venue checks.
0833: func (b *hostWorker) enable(ctx context.Context, check func(context.Context) error) error {
0834: 	if err := b.awaitAuthentication(ctx); err != nil {
0835: 		return err
0836: 	}
0837: 	// The bounded authentication wait must not make earlier admission checks stale.
0838: 	if err := check(ctx); err != nil {
0839: 		return err
0840: 	}
0841: 	return b.pause(ctx, false)
0842: }
0843: 
0844: func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
0845: 	if b.transportOpened.IsZero() {
0846: 		return errors.New("ci.worker_transport_not_opened")
0847: 	}
0848: 	// Woodpecker 3.18.1 updates last_contact only after authenticated
0849: 	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
0850: 	// while paused, rather than accepting historical registration metadata.
0851: 	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
0852: 	defer cancel()
0853: 	for {
0854: 		var actual struct {
0855: 			ID          int64 `json:"id"`
0856: 			Paused      bool  `json:"no_schedule"`
0857: 			LastContact int64 `json:"last_contact"`
0858: 		}
0859: 		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
0860: 			return err
0861: 		}
0862: 		if actual.ID != b.p.AgentID || !actual.Paused {
0863: 			return errors.New("ci.worker_authentication_pause_mismatch")
0864: 		}
0865: 		now := time.Now().Unix()
0866: 		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
0867: 			return nil
0868: 		}
0869: 		select {
0870: 		case <-bounded.Done():
0871: 			if ctx.Err() != nil {
0872: 				return ctx.Err()
0873: 			}
0874: 			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
0875: 		case <-time.After(time.Second):
0876: 		}
0877: 	}
0878: }
0879: func (b *hostWorker) Quiescent(ctx context.Context) error {
0880: 	// Repository-filtered venue: no running container can be discarded merely
0881: 	// because the provider lost its matching execution record.
0882: 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
0883: 	if err != nil {
0884: 		return err
0885: 	}
0886: 	if out != "" {
0887: 		return errors.New("ci.worker_guest_execution_unresolved")
0888: 	}
0889: 	// Inventory covers EVERY admitted repository: quiescence of one member
0890: 	// never proves quiescence of the set.
0891: 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
0892: 	if b.next != nil {
0893: 		repositories = append(repositories, b.next.admittedRepositories()...)
0894: 	}
0895: 	if b.previous != nil {
0896: 		repositories = append(repositories, b.previous.admittedRepositories()...)
0897: 	}
0898: 	seen := map[WorkerRepository]bool{}
0899: 	for _, admitted := range repositories {
0900: 		if seen[admitted] {
0901: 			continue
0902: 		}
0903: 		seen[admitted] = true
0904: 		if err := b.repositoryInventory(ctx, admitted); err != nil {
0905: 			return err
0906: 		}
0907: 	}
0908: 	return nil
0909: }
0910: 
0911: func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
0912: 	for page := 1; page <= 20; page++ {
0913: 		var runs []ServerPipeline
0914: 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
0915: 			return err
0916: 		}
0917: 		for _, r := range runs {
0918: 			switch r.Status {
0919: 			case "success", "failure", "error", "canceled", "killed":
0920: 			case "pending":
0921: 				var detail ServerPipeline
0922: 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
0923: 					return err
0924: 				}
0925: 				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
0926: 					return errors.New("ci.worker_pending_execution_unresolved")
0927: 				}
0928: 			default:
0929: 				return errors.New("ci.worker_provider_execution_unresolved")
0930: 			}
0931: 		}
0932: 		if len(runs) < 50 {
0933: 			return nil
0934: 		}
0935: 	}
0936: 	return errors.New("ci.worker_inventory_requires_reconciliation")
0937: }
0938: 
0939: func workerPipelineUnassigned(p ServerPipeline) bool {
0940: 	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
0941: 		return false
0942: 	}
0943: 	for _, w := range p.Workflows {
0944: 		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
0945: 			return false
0946: 		}
0947: 	}
0948: 	return true
0949: }
0950: 
0951: type workerBuffer struct{ bytes.Buffer }
0952: 
0953: func (b *workerBuffer) Write(p []byte) (int, error) {
0954: 	if b.Len()+len(p) > 1<<20 {
0955: 		return 0, errors.New("ci.worker_observation_limit")
0956: 	}
0957: 	return b.Buffer.Write(p)
0958: }
```

## Evidence 117: qualified-source/internal/localci/worker_transition_host.go

SHA256 `b7010434741c2e74d1169cb6a26d06c54a8d767f58c05ab27ce06a03728a143f`

```text
0001: package localci
0002: 
0003: import (
0004: 	"bytes"
0005: 	"context"
0006: 	"errors"
0007: 	"os"
0008: 	"path/filepath"
0009: 	"time"
0010: 
0011: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0012: )
0013: 
0014: // replaceOwnerBlob atomically REWRITES an existing owner record in place
0015: // (temp + rename + directory sync). It never deletes the record and refuses
0016: // to create one: rewriting is only legal over a proven-ours claim, creation
0017: // stays Claim's exclusive-create job.
0018: func replaceOwnerBlob(path string, b []byte) error {
0019: 	if len(b) > maxSourceBytes || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
0020: 		return errors.New("ci.blob_unsafe")
0021: 	}
0022: 	if _, err := os.Lstat(path); err != nil {
0023: 		return errors.New("ci.worker_owner_unreadable")
0024: 	}
0025: 	f, err := os.CreateTemp(filepath.Dir(path), ".ci-owner-*")
0026: 	if err != nil {
0027: 		return err
0028: 	}
0029: 	defer os.Remove(f.Name())
0030: 	if _, err := f.Write(b); err != nil {
0031: 		f.Close()
0032: 		return err
0033: 	}
0034: 	if err := f.Sync(); err != nil {
0035: 		f.Close()
0036: 		return err
0037: 	}
0038: 	if err := f.Close(); err != nil {
0039: 		return err
0040: 	}
0041: 	if err := os.Rename(f.Name(), path); err != nil {
0042: 		return err
0043: 	}
0044: 	dir, err := os.Open(filepath.Dir(path))
0045: 	if err != nil {
0046: 		return err
0047: 	}
0048: 	defer dir.Close()
0049: 	return dir.Sync()
0050: }
0051: 
0052: // OwnershipCertain reports whether the durable owner record is EXACTLY this
0053: // worker's own claim. An unreadable or mismatching record is UNCERTAIN or
0054: // FOREIGN — never an error to be retried into, and never touched.
0055: func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
0056: 	var old workerOwner
0057: 	if err := read(b.ownerPath(), &old); err != nil {
0058: 		return false, nil
0059: 	}
0060: 	return old == b.owner(), nil
0061: }
0062: 
0063: // TransitionPreflight proves the installed guest inputs before any fence. A
0064: // policy-only swap cannot migrate labels or executable inputs; refuse rather
0065: // than stop the worker and discover that gap after rewriting its owner.
0066: func (b *hostWorker) TransitionPreflight(ctx context.Context) error {
0067: 	if b.next == nil {
0068: 		return errors.New("ci.worker_transition_target_missing")
0069: 	}
0070: 	n := *b.next
0071: 	if err := n.validate(); err != nil {
0072: 		return err
0073: 	}
0074: 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
0075: 		return errors.New("ci.worker_transition_unbounded")
0076: 	}
0077: 	from := b.transitionSource()
0078: 	if n.Labels != from.Labels || n.EnvironmentSHA256 != from.EnvironmentSHA256 || n.AgentSHA256 != from.AgentSHA256 || n.ServiceSHA256 != from.ServiceSHA256 || n.FirewallSHA256 != from.FirewallSHA256 {
0079: 		return b.preflightLabelMigration(ctx)
0080: 	}
0081: 	if !workerLabelMigrationBounded(from, n) {
0082: 		return errors.New("ci.worker_transition_unbounded")
0083: 	}
0084: 	return b.verifyWorkerInputs(ctx)
0085: }
0086: 
0087: // ReplaceProfile performs the bounded v(N) -> v(N+1) swap while the caller
0088: // (WorkerAdmission.Transition) has already fenced scheduling, proven our
0089: // exact claim and proven set-wide quiescence. The venue identity is pinned:
0090: // only the admission set and exact labels/environment pin may change. The owner record is
0091: // atomically REWRITTEN to the incoming policy digest — the one global claim
0092: // continues, it is never deleted or duplicated. Idempotent: re-running after
0093: // a crash rewrites the same bytes and reinstalls the same immutable policy.
0094: func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
0095: 	if b.next == nil {
0096: 		return errors.New("ci.worker_transition_target_missing")
0097: 	}
0098: 	n := *b.next
0099: 	if err := n.validate(); err != nil {
0100: 		return err
0101: 	}
0102: 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
0103: 		return errors.New("ci.worker_transition_unbounded")
0104: 	}
0105: 	certain, err := b.OwnershipCertain(ctx)
0106: 	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
0107: 	if err != nil || !certain {
0108: 		return errors.New("ci.worker_foreign_ownership")
0109: 	}
0110: 	if b.migrateLabels {
0111: 		if err := b.migrateEnvironment(ctx); err != nil {
0112: 			return err
0113: 		}
0114: 	}
0115: 	if err := b.s.InstallWorker(n); err != nil {
0116: 		return err
0117: 	}
0118: 	raw := mustWorkerJSON(incoming)
0119: 	var current workerOwner
0120: 	if err := read(b.ownerPath(), &current); err != nil {
0121: 		return errors.New("ci.worker_owner_unreadable")
0122: 	}
0123: 	if current != b.owner() && current != incoming {
0124: 		return errors.New("ci.worker_foreign_ownership")
0125: 	}
0126: 	if current != incoming {
0127: 		if err := replaceOwnerBlob(b.ownerPath(), raw); err != nil {
0128: 			return err
0129: 		}
0130: 	} else if existing, err := readBlob(b.ownerPath(), maxSourceBytes); err != nil || !bytes.Equal(existing, raw) {
0131: 		// Same logical owner but different bytes would be an ambiguous
0132: 		// record; refuse rather than normalize someone else's write.
0133: 		if err == nil {
0134: 			err = errors.New("ci.worker_owner_unreadable")
0135: 		}
0136: 		return err
0137: 	}
0138: 	// From here the incoming policy IS the profile: the exact incoming
0139: 	// revalidation (Check) that Transition runs next grades v(N+1).
0140: 	b.p = n
0141: 	return nil
0142: }
0143: 
0144: // transitionAlreadySwapped is the interrupted-transition recovery predicate:
0145: // the durable owner record already names the incoming policy, so a crash
0146: // landed between the owner rewrite and completion and the re-run must
0147: // continue UNDER the incoming policy rather than refuse it as foreign.
0148: func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
0149: 	var old workerOwner
0150: 	return read(ownerPath, &old) == nil && old == workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: root, PolicyDigest: Digest(next)}
0151: }
0152: 
0153: // TransitionWorker replaces worker plan `id` with already-installed plan
0154: // `nextID` under the full SOW43 invariant set enforced by
0155: // WorkerAdmission.Transition. Recovery: if the durable owner record already
0156: // names the incoming policy (a crash landed between the owner rewrite and
0157: // completion), the transition re-runs UNDER the incoming policy — same one
0158: // claim, idempotent completion, no new admission.
0159: func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
0160: 	return s.transitionWorker(ctx, id, nextID, false)
0161: }
0162: 
0163: // TransitionWorkerLabels explicitly opts into the bounded guest label migration.
0164: func (s Store) TransitionWorkerLabels(ctx context.Context, id, nextID string) error {
0165: 	return s.transitionWorker(ctx, id, nextID, true)
0166: }
0167: func (s Store) transitionWorker(ctx context.Context, id, nextID string, migrate bool) error {
0168: 	if id == nextID {
0169: 		return errors.New("ci.worker_transition_target_invalid")
0170: 	}
0171: 	next, err := s.WorkerPolicy(nextID)
0172: 	if err != nil {
0173: 		return err
0174: 	}
0175: 	current, err := s.workerBackend(id)
0176: 	if err != nil {
0177: 		return err
0178: 	}
0179: 	defer func() { current.token = "" }()
0180: 	current.next = &next
0181: 	original := current.p
0182: 	current.previous = &original
0183: 	current.migrateLabels = migrate
0184: 	if transitionAlreadySwapped(current.ownerPath(), s.Root, next) {
0185: 		recovered, err := s.workerBackend(nextID)
0186: 		if err != nil {
0187: 			return err
0188: 		}
0189: 		defer func() { recovered.token = "" }()
0190: 		recovered.next = &next
0191: 		recovered.previous = &original
0192: 		recovered.migrateLabels = migrate
0193: 		return (WorkerAdmission{Backend: recovered, Interval: time.Second}).Transition(ctx)
0194: 	}
0195: 	return (WorkerAdmission{Backend: current, Interval: time.Second}).Transition(ctx)
0196: }
```

## Evidence 118: qualified-source/internal/localci/worker_transition.go

SHA256 `ac1a1820faf701c18239d833c076311b2091294ac8211f4788e383cc84a3a7de`

```text
0001: package localci
0002: 
0003: import (
0004: 	"context"
0005: 	"errors"
0006: 	"time"
0007: )
0008: 
0009: // WorkerTransitionBackend extends the admission backend for a bounded
0010: // profile transition (SOW43: replacing the installed plan, e.g. v4 -> v5,
0011: // without a second claim and without disturbing anything not provably ours).
0012: //
0013: // OwnershipCertain distinguishes OUR durable claim from a foreign or
0014: // uncertain one: a transition only ever proceeds on certain self-ownership.
0015: // ReplaceProfile atomically swaps the installed plan profile while the
0016: // worker is fenced and provably quiescent; it must be idempotent because an
0017: // interrupted transition is re-run from its durable TRANSITIONING record.
0018: type WorkerTransitionBackend interface {
0019: 	WorkerAdmissionBackend
0020: 	OwnershipCertain(context.Context) (bool, error)
0021: 	TransitionPreflight(context.Context) error
0022: 	ReplaceProfile(context.Context) error
0023: 	RegisterTransition(context.Context) error
0024: 	CloseTransition(context.Context) error
0025: }
0026: 
0027: // Transition replaces the worker's installed profile under the recorded
0028: // SOW43 invariants:
0029: //
0030: //   - ONE global claim: the existing durable claim is kept across the
0031: //     transition; Claim is never called here, and absence of prior
0032: //     ownership refuses the transition (that is an admission, not a
0033: //     transition).
0034: //   - Foreign or uncertain ownership is never disturbed: no mutation runs
0035: //     unless OwnershipCertain proves the claim is ours.
0036: //   - Paused registration: Fence closes scheduling FIRST; ReplaceProfile
0037: //     only runs after set-wide Quiescent proof. Registration then runs with
0038: //     scheduling paused. Its transport is closed and the guest stopped before
0039: //     terminal completion; only a separate Serve may enable scheduling.
0040: //   - Interrupted-transition recovery: a durable TRANSITIONING record is
0041: //     written BEFORE the profile swap; a crash between record and completion
0042: //     re-runs Transition, whose steps are idempotent.
0043: //   - Exact incoming revalidation: the replaced profile is revalidated via
0044: //     Check before the transition is recorded complete. Enable never runs
0045: //     here; enabling remains Serve's decision under its own checks.
0046: //   - No transition inside Check's mutex: this is a standalone operation,
0047: //     never invoked from the serve loop's check closure.
0048: func (a WorkerAdmission) Transition(ctx context.Context) (result error) {
0049: 	if a.Backend == nil {
0050: 		return errors.New("ci.worker_admission_options_invalid")
0051: 	}
0052: 	b, ok := a.Backend.(WorkerTransitionBackend)
0053: 	if !ok {
0054: 		return errors.New("ci.worker_transition_unsupported")
0055: 	}
0056: 	prior, err := b.PriorOwnership(ctx)
0057: 	if err != nil {
0058: 		return err
0059: 	}
0060: 	if !prior {
0061: 		// A transition without an existing claim would mint a second
0062: 		// admission path; refuse and leave admission to Serve.
0063: 		err = errors.New("ci.worker_transition_requires_ownership")
0064: 		_ = a.record(ctx, "BLOCKED", err)
0065: 		return err
0066: 	}
0067: 	certain, err := b.OwnershipCertain(ctx)
0068: 	if err != nil {
0069: 		return err
0070: 	}
0071: 	if !certain {
0072: 		// Never stop a foreign owner, never clear an uncertain claim.
0073: 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
0074: 		_ = a.record(ctx, "BLOCKED", err)
0075: 		return err
0076: 	}
0077: 	release, err := b.Reserve(ctx)
0078: 	if err != nil {
0079: 		_ = a.record(ctx, "BLOCKED", err)
0080: 		return err
0081: 	}
0082: 	defer release()
0083: 	// Recheck under the reservation before touching shared scheduling,
0084: 	// transport or the guest service. Ownership may change while reserving.
0085: 	certain, err = b.OwnershipCertain(ctx)
0086: 	if err != nil {
0087: 		return err
0088: 	}
0089: 	if !certain {
0090: 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
0091: 		_ = a.record(ctx, "BLOCKED", err)
0092: 		return err
0093: 	}
0094: 	if err := b.TransitionPreflight(ctx); err != nil {
0095: 		_ = a.record(ctx, "BLOCKED", err)
0096: 		return err
0097: 	}
0098: 	if err := b.Fence(ctx); err != nil {
0099: 		_ = a.record(ctx, "BLOCKED", err)
0100: 		return err
0101: 	}
0102: 	if err = b.Quiescent(ctx); err != nil {
0103: 		_ = a.record(ctx, "BLOCKED", err)
0104: 		return err
0105: 	}
0106: 	// Durable BEFORE the swap: this record is the interrupted-transition
0107: 	// recovery point. A re-run after a crash repeats from Fence and finds
0108: 	// the same certain claim.
0109: 	if err = a.record(ctx, "TRANSITIONING", nil); err != nil {
0110: 		return err
0111: 	}
0112: 	if err = b.ReplaceProfile(ctx); err != nil {
0113: 		_ = a.record(ctx, "BLOCKED", err)
0114: 		return err
0115: 	}
0116: 	// Registration may open transport or start a service. On every result,
0117: 	// close it under an independent context before recording completion.
0118: 	defer func() {
0119: 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
0120: 		defer cancel()
0121: 		result = errors.Join(result, b.CloseTransition(cleanup))
0122: 		if result != nil {
0123: 			_ = a.record(cleanup, "BLOCKED", result)
0124: 		} else {
0125: 			result = a.record(cleanup, "TRANSITIONED", nil)
0126: 		}
0127: 	}()
0128: 	if err = b.RegisterTransition(ctx); err != nil {
0129: 		return err
0130: 	}
0131: 	return b.Check(ctx)
0132: }
```

## Evidence 119: qualified-source/internal/localci/external_storage.go

SHA256 `ba0a207cd36c288ed9b3dc55f1136af8aa30607efc3511986340184072f3ae37`

```text
0001: package localci
0002: 
0003: import (
0004: 	"bytes"
0005: 	"context"
0006: 	"encoding/xml"
0007: 	"errors"
0008: 	"io"
0009: 	"math"
0010: 	"os"
0011: 	"os/exec"
0012: 	"path/filepath"
0013: 	"regexp"
0014: 	"runtime"
0015: 	"strings"
0016: 	"time"
0017: 
0018: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0019: 	"golang.org/x/sys/unix"
0020: )
0021: 
0022: // ExternalStorage makes the executor's storage location an explicit signed
0023: // plan input. An absent or substituted volume never falls back to the production
0024: // default Colima root. Both the private image and its parent backing filesystem
0025: // retain a twenty-percent floor in addition to their admitted growth reserves.
0026: type ExternalStorage struct {
0027: 	ColimaHome          string `json:"colima_home"`
0028: 	MountPoint          string `json:"mount_point"`
0029: 	VolumeUUID          string `json:"volume_uuid"`
0030: 	ReservedBytes       uint64 `json:"reserved_bytes"`
0031: 	ParentMountPoint    string `json:"parent_mount_point"`
0032: 	ParentVolumeUUID    string `json:"parent_volume_uuid"`
0033: 	ParentReservedBytes uint64 `json:"parent_reserved_bytes"`
0034: }
0035: 
0036: var volumeUUIDPattern = regexp.MustCompile(`^[A-Fa-f0-9]{8}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{12}$`)
0037: 
0038: func (s ExternalStorage) validate() error {
0039: 	for _, path := range []string{s.ColimaHome, s.MountPoint, s.ParentMountPoint} {
0040: 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || strings.ContainsAny(path, "\r\n\x00") {
0041: 			return errors.New("ci.storage_path_invalid")
0042: 		}
0043: 	}
0044: 	if !strings.HasPrefix(s.ColimaHome, s.MountPoint+string(filepath.Separator)) || s.MountPoint == "/" || s.ParentMountPoint == "/" || s.MountPoint == s.ParentMountPoint || !volumeUUIDPattern.MatchString(s.VolumeUUID) || !volumeUUIDPattern.MatchString(s.ParentVolumeUUID) || strings.EqualFold(s.VolumeUUID, s.ParentVolumeUUID) || s.ReservedBytes < 8<<30 || s.ParentReservedBytes < s.ReservedBytes || s.ParentReservedBytes > 1<<40 {
0045: 		return errors.New("ci.storage_policy_invalid")
0046: 	}
0047: 	return nil
0048: }
0049: 
0050: func storageCapacity(total, free, reserve uint64) error {
0051: 	if total == 0 || free > total || reserve > total {
0052: 		return errors.New("ci.storage_measurement_invalid")
0053: 	}
0054: 	floor := total / 5
0055: 	if total%5 != 0 {
0056: 		floor++
0057: 	}
0058: 	if free < floor || free-floor < reserve {
0059: 		return errors.New("ci.storage_capacity_refused")
0060: 	}
0061: 	return nil
0062: }
0063: 
0064: // Only the needed plist strings are accepted. Duplicate keys and malformed
0065: // documents refuse instead of choosing an ambiguous volume identity.
0066: func volumeStrings(raw []byte) (map[string]string, error) {
0067: 	d := xml.NewDecoder(bytes.NewReader(raw))
0068: 	values := map[string]string{}
0069: 	key := ""
0070: 	for {
0071: 		token, err := d.Token()
0072: 		if err == io.EOF {
0073: 			break
0074: 		}
0075: 		if err != nil {
0076: 			return nil, errors.New("ci.storage_identity_unavailable")
0077: 		}
0078: 		start, ok := token.(xml.StartElement)
0079: 		if !ok {
0080: 			continue
0081: 		}
0082: 		if start.Name.Local == "key" {
0083: 			if err := d.DecodeElement(&key, &start); err != nil {
0084: 				return nil, err
0085: 			}
0086: 		} else if start.Name.Local == "string" && (key == "VolumeUUID" || key == "MountPoint") {
0087: 			if _, exists := values[key]; exists {
0088: 				return nil, errors.New("ci.storage_identity_ambiguous")
0089: 			}
0090: 			var value string
0091: 			if err := d.DecodeElement(&value, &start); err != nil {
0092: 				return nil, err
0093: 			}
0094: 			values[key] = value
0095: 			key = ""
0096: 		}
0097: 	}
0098: 	if len(values) != 2 {
0099: 		return nil, errors.New("ci.storage_identity_unavailable")
0100: 	}
0101: 	return values, nil
0102: }
0103: 
0104: func validateVolume(path, uuid string, reserve uint64) error {
0105: 	if runtime.GOOS != "darwin" {
0106: 		return errors.New("ci.storage_platform_unsupported")
0107: 	}
0108: 	if info, err := os.Lstat(path); err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
0109: 		return errors.New("ci.storage_mount_unavailable")
0110: 	}
0111: 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
0112: 	defer cancel()
0113: 	cmd := exec.CommandContext(ctx, "/usr/sbin/diskutil", "info", "-plist", path)
0114: 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
0115: 	raw, err := cmd.Output()
0116: 	if err != nil || len(raw) > 1<<20 {
0117: 		return errors.New("ci.storage_identity_unavailable")
0118: 	}
0119: 	values, err := volumeStrings(raw)
0120: 	if err != nil || values["MountPoint"] != path || !strings.EqualFold(values["VolumeUUID"], uuid) {
0121: 		return errors.New("ci.storage_volume_mismatch")
0122: 	}
0123: 	var stat unix.Statfs_t
0124: 	if err := unix.Statfs(path, &stat); err != nil || stat.Bsize <= 0 {
0125: 		return errors.New("ci.storage_measurement_unavailable")
0126: 	}
0127: 	unit := uint64(stat.Bsize)
0128: 	if uint64(stat.Blocks) > math.MaxUint64/unit || uint64(stat.Bavail) > math.MaxUint64/unit {
0129: 		return errors.New("ci.storage_measurement_overflow")
0130: 	}
0131: 	return storageCapacity(uint64(stat.Blocks)*unit, uint64(stat.Bavail)*unit, reserve)
0132: }
0133: 
0134: func (s ExternalStorage) validateLive() error {
0135: 	if err := s.validate(); err != nil {
0136: 		return err
0137: 	}
0138: 	// No MkdirAll occurs before these checks: a missing mount stays missing.
0139: 	if err := validateVolume(s.MountPoint, s.VolumeUUID, s.ReservedBytes); err != nil {
0140: 		return err
0141: 	}
0142: 	if err := validateVolume(s.ParentMountPoint, s.ParentVolumeUUID, s.ParentReservedBytes); err != nil {
0143: 		return err
0144: 	}
0145: 	if err := seatprofile.ValidatePrivateDirectory(s.ColimaHome); err != nil {
0146: 		return errors.New("ci.storage_root_unsafe")
0147: 	}
0148: 	return nil
0149: }
0150: 
0151: func reserveExternalStorage(s *ExternalStorage) (func(), error) {
0152: 	return reserveExternalStorageForOwner(s, nil)
0153: }
0154: 
0155: func reserveExternalStorageForOwner(s *ExternalStorage, owner *workerOwner) (func(), error) {
0156: 	if s == nil {
0157: 		return func() {}, nil
0158: 	}
0159: 	return reserveExternalStorageChecked(s, owner, s.validateLive)
0160: }
0161: 
0162: // Keep volume probing at the boundary so fixtures exercise the real lock and
0163: // durable ownership checks without pretending to have an APFS host volume.
0164: func reserveExternalStorageChecked(s *ExternalStorage, owner *workerOwner, validateStorage func() error) (func(), error) {
0165: 
0166: 	if s == nil {
0167: 		return func() {}, nil
0168: 	}
0169: 	if err := validateStorage(); err != nil {
0170: 		return nil, err
0171: 	}
0172: 	file, err := os.OpenFile(filepath.Join(s.ColimaHome, ".zeo-ci-capacity.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
0173: 	if err != nil {
0174: 		return nil, err
0175: 	}
0176: 	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
0177: 		file.Close()
0178: 		return nil, errors.New("ci.storage_capacity_reserved")
0179: 	}
0180: 	release := func() { unix.Flock(int(file.Fd()), unix.LOCK_UN); file.Close() }
0181: 	// A crashed admission process loses its OS lock, but not the resources
0182: 	// owned by its uncertain jobs. Only its explicit reconciliation may take
0183: 	// the lock while this durable claim remains. Ordinary local CI refuses.
0184: 	claim := filepath.Join(s.ColimaHome, workerOwnerName)
0185: 	if _, err := os.Lstat(claim); !os.IsNotExist(err) {
0186: 		var actual workerOwner
0187: 		if err != nil || owner == nil || read(claim, &actual) != nil || actual != *owner {
0188: 			release()
0189: 			return nil, errors.New("ci.storage_worker_ownership_unreconciled")
0190: 		}
0191: 	}
0192: 	if err := validateStorage(); err != nil {
0193: 		release()
0194: 		return nil, err
0195: 	}
0196: 	return release, nil
0197: }
```

## Evidence 120: qualified-source/internal/localci/store.go

SHA256 `c4514809a6d3e305bb46d5f8899721ea85ec14e6d4c3c9053586c1eab06f09ce`

```text
0001: package localci
0002: 
0003: import (
0004: 	"context"
0005: 	"crypto/ed25519"
0006: 	"crypto/rand"
0007: 	"encoding/json"
0008: 	"errors"
0009: 	"os"
0010: 	"os/exec"
0011: 	"path/filepath"
0012: 	"strings"
0013: 	"time"
0014: 
0015: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0016: 	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
0017: )
0018: 
0019: type Store struct{ Root string }
0020: 
0021: func (s Store) dir(parts ...string) string {
0022: 	return filepath.Join(append([]string{s.Root, "local-ci"}, parts...)...)
0023: }
0024: func (s Store) init() error {
0025: 	if seatprofile.ValidatePrivateDirectory(s.Root) != nil {
0026: 		return errors.New("ci.root_unsafe")
0027: 	}
0028: 	return os.MkdirAll(s.dir(), 0700)
0029: }
0030: func write(path string, v any) error {
0031: 	if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
0032: 		return err
0033: 	}
0034: 	b, err := json.Marshal(v)
0035: 	if err != nil {
0036: 		return err
0037: 	}
0038: 	return terminalactivation.WritePrivateArtifact(path, b)
0039: }
0040: func read(path string, v any) error {
0041: 	b, err := seatprofile.ReadPrivateDocument(path)
0042: 	if err != nil {
0043: 		return err
0044: 	}
0045: 	return json.Unmarshal(b, v)
0046: }
0047: func (s Store) Install(p Plan) error {
0048: 	if err := s.init(); err != nil {
0049: 		return err
0050: 	}
0051: 	if err := p.Validate(); err != nil {
0052: 		return err
0053: 	}
0054: 	return write(s.dir("plans", p.ID+".json"), p)
0055: }
0056: func (s Store) Plan(id string) (Plan, error) {
0057: 	var p Plan
0058: 	if !namePattern.MatchString(id) {
0059: 		return p, errors.New("ci.plan_invalid")
0060: 	}
0061: 	if err := read(s.dir("plans", id+".json"), &p); err != nil {
0062: 		return p, err
0063: 	}
0064: 	if p.ID != id {
0065: 		return p, errors.New("ci.plan_invalid")
0066: 	}
0067: 	return p, p.validateShape()
0068: }
0069: func (s Store) key() (ed25519.PrivateKey, error) {
0070: 	if err := s.init(); err != nil {
0071: 		return nil, err
0072: 	}
0073: 	path := s.dir("receipt-signing-key")
0074: 	b, err := seatprofile.ReadPrivateDocument(path)
0075: 	if err != nil {
0076: 		if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
0077: 			return nil, errors.New("ci.signing_key_unavailable")
0078: 		}
0079: 		_, key, err := ed25519.GenerateKey(rand.Reader)
0080: 		if err != nil {
0081: 			return nil, err
0082: 		}
0083: 		if err := terminalactivation.WritePrivateArtifact(path, key); err != nil {
0084: 			// Another concurrent request may have installed the key. Read back custody.
0085: 			b, err = seatprofile.ReadPrivateDocument(path)
0086: 			if err != nil {
0087: 				return nil, errors.New("ci.signing_key_unavailable")
0088: 			}
0089: 		} else {
0090: 			b = key
0091: 		}
0092: 	}
0093: 	if len(b) != ed25519.PrivateKeySize {
0094: 		return nil, errors.New("ci.signing_key_invalid")
0095: 	}
0096: 	return ed25519.PrivateKey(b), nil
0097: }
0098: func (s Store) PublicKey() (ed25519.PublicKey, error) {
0099: 	key, err := s.key()
0100: 	if err != nil {
0101: 		return nil, err
0102: 	}
0103: 	return key.Public().(ed25519.PublicKey), nil
0104: }
0105: func git(ctx context.Context, path string, args ...string) (string, error) {
0106: 	cmd := exec.CommandContext(ctx, "git", append([]string{"-C", path, "-c", "core.hooksPath=/dev/null", "-c", "core.fsmonitor=false"}, args...)...)
0107: 	cmd.Env = []string{"PATH=" + os.Getenv("PATH"), "GIT_TERMINAL_PROMPT=0", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_CONFIG_NOSYSTEM=1", "LC_ALL=C"}
0108: 	b, err := cmd.Output()
0109: 	if err != nil {
0110: 		return "", errors.New("ci.git_observation_failed")
0111: 	}
0112: 	return strings.TrimSpace(string(b)), nil
0113: }
0114: func (s Store) Prepare(ctx context.Context, planID, head, base, generation string) (Request, error) {
0115: 	var r Request
0116: 	p, err := s.Plan(planID)
0117: 	if err != nil {
0118: 		return r, err
0119: 	}
0120: 	if !shaPattern.MatchString(head) || !shaPattern.MatchString(base) || !namePattern.MatchString(generation) {
0121: 		return r, errors.New("ci.candidate_invalid")
0122: 	}
0123: 	r = Request{Schema: "zeo.ci-request/v1", PlanID: p.ID, PlanDigest: Digest(p), Repository: p.Repository, HeadSHA: head, BaseSHA: base, Generation: generation, CreatedAt: time.Now().UTC()}
0124: 	r.ID = r.Key()
0125: 	dir := s.dir("requests", r.ID)
0126: 	path := filepath.Join(dir, "request.json")
0127: 	if old, err := s.Request(r.ID); err == nil {
0128: 		return old, nil
0129: 	} else if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
0130: 		return r, errors.New("ci.request_unreadable")
0131: 	}
0132: 	current, err := git(ctx, p.RepositoryPath, "rev-parse", "HEAD")
0133: 	if err != nil || current != head {
0134: 		return r, errors.New("ci.head_changed")
0135: 	}
0136: 	status, err := git(ctx, p.RepositoryPath, "status", "--porcelain", "--untracked-files=all")
0137: 	if err != nil || status != "" {
0138: 		return r, errors.New("ci.workspace_not_frozen")
0139: 	}
0140: 	remote, err := git(ctx, p.RepositoryPath, "remote", "get-url", "origin")
0141: 	if err != nil {
0142: 		return r, err
0143: 	}
0144: 	if remote != "https://github.com/"+p.Repository+".git" && remote != "https://github.com/"+p.Repository && remote != "git@github.com:"+p.Repository+".git" {
0145: 		return r, errors.New("ci.repository_binding_mismatch")
0146: 	}
0147: 	if _, err := git(ctx, p.RepositoryPath, "merge-base", "--is-ancestor", base, head); err != nil {
0148: 		return r, errors.New("ci.base_not_ancestor")
0149: 	}
0150: 	if err := os.MkdirAll(dir, 0700); err != nil {
0151: 		return r, err
0152: 	}
0153: 	// Export only committed Git bytes. No working files, local Git configuration,
0154: 	// credential stores or host directories cross into the executor.
0155: 	temp, err := os.CreateTemp(dir, ".bundle-*")
0156: 	if err != nil {
0157: 		return r, err
0158: 	}
0159: 	temp.Close()
0160: 	defer os.Remove(temp.Name())
0161: 	if _, err := git(ctx, p.RepositoryPath, "bundle", "create", temp.Name(), "HEAD"); err != nil {
0162: 		return r, err
0163: 	}
0164: 	b, err := os.ReadFile(temp.Name())
0165: 	if err != nil {
0166: 		return r, err
0167: 	}
0168: 	r.SourceDigest = BytesDigest(b)
0169: 	if err := writeBlob(filepath.Join(dir, "source.bundle"), b); err != nil {
0170: 		return r, err
0171: 	}
0172: 	if err := r.Validate(); err != nil {
0173: 		return r, err
0174: 	}
0175: 	return r, write(path, r)
0176: }
0177: func (s Store) Request(id string) (Request, error) {
0178: 	var r Request
0179: 	if !digestPattern.MatchString(id) {
0180: 		return r, errors.New("ci.request_invalid")
0181: 	}
0182: 	if err := read(s.dir("requests", id, "request.json"), &r); err != nil {
0183: 		return r, err
0184: 	}
0185: 	if r.ID != id {
0186: 		return r, errors.New("ci.request_invalid")
0187: 	}
0188: 	return r, r.Validate()
0189: }
0190: func (s Store) Requests() ([]Request, error) {
0191: 	entries, err := os.ReadDir(s.dir("requests"))
0192: 	if os.IsNotExist(err) {
0193: 		return []Request{}, nil
0194: 	}
0195: 	if err != nil {
0196: 		return nil, err
0197: 	}
0198: 	out := []Request{}
0199: 	for _, entry := range entries {
0200: 		if !entry.IsDir() {
0201: 			continue
0202: 		}
0203: 		r, err := s.Request(entry.Name())
0204: 		if err != nil {
0205: 			return nil, err
0206: 		}
0207: 		out = append(out, r)
0208: 	}
0209: 	return out, nil
0210: }
0211: func (s Store) Receipt(id string) (Receipt, error) {
0212: 	return s.receiptWithKey(id, s.PublicKey)
0213: }
0214: 
0215: func (s Store) receiptWithKey(id string, publicKey func() (ed25519.PublicKey, error)) (Receipt, error) {
0216: 	var r Receipt
0217: 	request, err := s.Request(id)
0218: 	if err != nil {
0219: 		return r, err
0220: 	}
0221: 	p, err := s.Plan(request.PlanID)
0222: 	if err != nil {
0223: 		return r, err
0224: 	}
0225: 	if _, err := os.Lstat(s.dir("requests", id, "recovery.json")); !os.IsNotExist(err) {
0226: 		return s.recoveredReceiptWithKey(id, request, p, publicKey)
0227: 	}
0228: 	if err := read(s.dir("requests", id, "receipt.json"), &r); err != nil {
0229: 		return r, err
0230: 	}
0231: 	pub, err := publicKey()
0232: 	if err != nil {
0233: 		return r, err
0234: 	}
0235: 	if Digest(r.Request) != Digest(request) {
0236: 		return r, errors.New("ci.receipt_request_mismatch")
0237: 	}
0238: 	if err := r.Verify(pub, p); err != nil {
0239: 		return r, err
0240: 	}
0241: 	b, err := readBlob(s.dir("requests", id, "output.log"), maxLogBytes)
0242: 	if err != nil || BytesDigest(b) != r.LogDigest || int64(len(b)) != r.LogBytes {
0243: 		return r, errors.New("ci.log_evidence_changed")
0244: 	}
0245: 	return r, nil
0246: }
0247: 
0248: func (s Store) Plans() ([]Plan, error) {
0249: 	entries, err := os.ReadDir(s.dir("plans"))
0250: 	if os.IsNotExist(err) {
0251: 		return []Plan{}, nil
0252: 	}
0253: 	if err != nil {
0254: 		return nil, err
0255: 	}
0256: 	out := []Plan{}
0257: 	for _, entry := range entries {
0258: 		if strings.HasSuffix(entry.Name(), ".json") {
0259: 			p, err := s.Plan(strings.TrimSuffix(entry.Name(), ".json"))
0260: 			if err != nil {
0261: 				return nil, err
0262: 			}
0263: 			out = append(out, p)
0264: 		}
0265: 	}
0266: 	return out, nil
0267: }
```

## Evidence 121: qualified-source/internal/terminalactivation/restoration.go

SHA256 `5ca00ba241d028cb6727a07ee5de3e5970f4debc43f8ac00b96c7f84ccde7528`

```text
0001: package terminalactivation
0002: 
0003: import (
0004: 	"bytes"
0005: 	"context"
0006: 	"encoding/json"
0007: 	"errors"
0008: 	"os"
0009: 	"path/filepath"
0010: 
0011: 	"github.com/zeroemployeeorg/zero-employee/internal/buildidentity"
0012: 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
0013: )
0014: 
0015: // RestorationPlan pins independent operator consoles. It neither replaces Principal nor
0016: // creates an actor endpoint, binding, provider allocation or effect authority.
0017: type RestorationPlan struct {
0018: 	Schema            string                     `json:"schema"`
0019: 	RuntimeRoot       string                     `json:"runtime_root"`
0020: 	RuntimeReleaseSHA string                     `json:"runtime_release_sha"`
0021: 	Master            seatprofile.FileReference  `json:"master"`
0022: 	Sparring          seatprofile.FileReference  `json:"sparring"`
0023: 	Principal         *seatprofile.FileReference `json:"principal,omitempty"`
0024: }
0025: 
0026: func (p RestorationPlan) Specs() ([]ConsoleSpec, error) {
0027: 	if (p.Schema != "zeo.console-restoration/v1" && p.Schema != "zeo.console-restoration/v2") || (p.Schema == "zeo.console-restoration/v1" && p.Principal != nil) || buildidentity.ValidateRevision(p.RuntimeReleaseSHA) != nil || seatprofile.ValidatePrivateDirectory(p.RuntimeRoot) != nil {
0028: 		return nil, errors.New("activation.restoration_invalid")
0029: 	}
0030: 	var specs []ConsoleSpec
0031: 	var profiles []seatprofile.Loaded
0032: 	for _, entry := range p.References() {
0033: 		ref := entry.Reference
0034: 		spec, digest, err := LoadSpec(ref.Path)
0035: 		if err != nil || digest != ref.SHA256 {
0036: 			return nil, errors.New("activation.restoration_spec_changed")
0037: 		}
0038: 		profile, err := seatprofile.Load(spec.ProfileFile)
0039: 		if err != nil || profile.Digest != spec.ProfileDigest || profile.Profile.Seat != entry.Seat {
0040: 			return nil, errors.New("activation.restoration_profile_mismatch")
0041: 		}
0042: 		specs = append(specs, spec)
0043: 		profiles = append(profiles, profile)
0044: 	}
0045: 	for i, leftSpec := range specs {
0046: 		for j := i + 1; j < len(specs); j++ {
0047: 			rightSpec := specs[j]
0048: 			if leftSpec.ID == rightSpec.ID || leftSpec.Session == rightSpec.Session || profiles[i].Profile.AccountID == profiles[j].Profile.AccountID || profiles[i].Profile.Account == profiles[j].Profile.Account || leftSpec.Tmux != rightSpec.Tmux {
0049: 				return nil, errors.New("activation.restoration_seats_not_independent")
0050: 			}
0051: 			for _, left := range leftSpec.Workspaces() {
0052: 				for _, right := range rightSpec.Workspaces() {
0053: 					if left.ReservationKey() == right.ReservationKey() || left.Worktree == right.Worktree {
0054: 						return nil, errors.New("activation.restoration_workspaces_overlap")
0055: 					}
0056: 				}
0057: 			}
0058: 		}
0059: 	}
0060: 	return specs, nil
0061: }
0062: 
0063: // Preparation is local-only. It cannot accidentally retry a failed provider
0064: // login or convert GitHub authentication into Claude authentication evidence.
0065: func (p RestorationPlan) VerifyLocal(ctx context.Context) error {
0066: 	specs, err := p.Specs()
0067: 	if err != nil {
0068: 		return err
0069: 	}
0070: 	for _, spec := range specs {
0071: 		if _, err := spec.VerifyLocal(ctx); err != nil {
0072: 			return err
0073: 		}
0074: 	}
0075: 	return nil
0076: }
0077: 
0078: func LoadRestoration(path string) (RestorationPlan, error) {
0079: 	data, err := seatprofile.ReadPrivateDocument(path)
0080: 	if err != nil {
0081: 		return RestorationPlan{}, errors.New("activation.restoration_unavailable")
0082: 	}
0083: 	var plan RestorationPlan
0084: 	if json.Unmarshal(data, &plan) != nil {
0085: 		return plan, errors.New("activation.restoration_invalid")
0086: 	}
0087: 	canonical, _ := json.Marshal(plan)
0088: 	if !bytes.Equal(canonical, data) {
0089: 		return plan, errors.New("activation.restoration_noncanonical")
0090: 	}
0091: 	_, err = plan.Specs()
0092: 	return plan, err
0093: }
0094: 
0095: // Publish a complete immutable private artifact, never a half-written target.
0096: // An interrupted temporary file is inert; existing destination bytes are kept.
0097: func WritePrivateArtifact(path string, data []byte) error {
0098: 	parent := filepath.Dir(path)
0099: 	if !filepath.IsAbs(path) || filepath.Clean(path) != path || seatprofile.ValidatePrivateDirectory(parent) != nil {
0100: 		return errors.New("activation.artifact_path_unsafe")
0101: 	}
0102: 	file, err := os.CreateTemp(parent, ".zeo-artifact-*")
0103: 	if err != nil {
0104: 		return errors.New("activation.artifact_create_failed")
0105: 	}
0106: 	temporary := file.Name()
0107: 	defer os.Remove(temporary)
0108: 	defer file.Close()
0109: 	if err := file.Chmod(0600); err != nil {
0110: 		return errors.New("activation.artifact_write_failed")
0111: 	}
0112: 	if _, err := file.Write(data); err != nil {
0113: 		return errors.New("activation.artifact_write_failed")
0114: 	}
0115: 	if file.Sync() != nil || file.Close() != nil {
0116: 		return errors.New("activation.artifact_write_failed")
0117: 	}
0118: 	if err := os.Link(temporary, path); err != nil {
0119: 		existing, readErr := seatprofile.ReadPrivateDocument(path)
0120: 		if readErr != nil || !bytes.Equal(existing, data) {
0121: 			return errors.New("activation.artifact_conflict")
0122: 		}
0123: 	}
0124: 	if err := os.Remove(temporary); err != nil {
0125: 		return errors.New("activation.artifact_sync_failed")
0126: 	}
0127: 	directory, err := os.Open(parent)
0128: 	if err != nil {
0129: 		return errors.New("activation.artifact_sync_failed")
0130: 	}
0131: 	defer directory.Close()
0132: 	if directory.Sync() != nil {
0133: 		return errors.New("activation.artifact_sync_failed")
0134: 	}
0135: 	return nil
0136: }
```
