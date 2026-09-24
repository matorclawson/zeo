# Issue 717 — activation amendments A-1/A-2/A-3

Continuation of elder review https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750978008.

A-1: installed plan hash confirmed; v2 verifies rather than reinstalling. Both absent-plan and existing-plan offline paths passed.
A-2: binding expiry and lifecycle publisher digest checks added; accept/refuse assertions passed. Runbook records BLOCKED handling, supported kickstart recovery, GUI session and volume reboot prerequisites.
A-3: qualified binary scratch-only install/revoke/probe passed; all five production policies remain untouched.

No live authority installation, activation, production revocation, merge, ruleset change, or external message performed. PR132 remains OPEN, REVIEW_REQUIRED at 58d06c7aed009c90b3fdf3458827a10d5e42e2a1 with no checks. Next is the separately authorized AUTHORITY-05 installation, then independent readback before WORKER-06.

Offline timestamps are examples, not a live grant. Each embedded file includes its byte hash.

## 1. PROCEDURE.md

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

## 2. a1-existing-plan-validation/authority-block-v2.py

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

## 3. a1-existing-plan-validation/lifecycle-policy.input.json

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

## 4. a1-existing-plan-validation/offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

SHA256 `ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c`

```text
0001: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:14:09Z","expires_at":"2026-10-20T16:14:09Z"}
```

## 5. a1-existing-plan-validation/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json

SHA256 `c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa`

```text
0001: {"schema":"zeo.ci-plan/v1","id":"org-runtime-server-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","check_name":"ci/zeo/runtime","colima":{"path":"","sha256":""},"profile":"","worker_binary":"","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","commands":null,"timeout_seconds":7200,"server":{"source":{"pipeline_number":0,"target_branch":"main","pull_request":0,"range_leaf":"runtime-full-go-gate"},"credential_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","url":"https://mac-mini.tail29b7b0.ts.net:8443","repository_id":2,"agent_id":4,"version":"3.18.1","workflow":"runtime-go-v1","configuration_sha256":"c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746","base_sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","event":"push","ref":"refs/heads/main","required_leaves":["git","runtime-full-go-gate"]}}
```

## 6. a1-existing-plan-validation/offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json

SHA256 `34424ecec159e27f9485194296e1a0df55a6268f29d87a2044c5488395d3a7c8`

```text
0001: {"schema":"zeo.server-lifecycle-policy/v1","id":"org-runtime-production-20260920-v1","template_plan_id":"org-runtime-server-20260920-v1","template_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","publisher_policy_id":"org-runtime-publisher-20260920-v1","publisher_digest":"ca7fd91ab78936cd7cf309bf3602327d3afefc63cc0bdae183a28f119b19961c","first_pipeline":1,"max_candidates":8,"max_source_bytes":268435456,"max_requests":64,"max_stored_source_bytes":4294967296,"fetch_timeout_seconds":300}
```

## 7. a1-existing-plan-validation/offline-results/binding.json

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

## 8. a1-existing-plan-validation/offline-results/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`

```text
0001: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
```

## 9. a1-existing-plan-validation/offline-results/lifecycle-policy.json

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

## 10. a1-existing-plan-validation/offline-results/plan-install.json

SHA256 `ef86575e203c95a3b2e18b4e4a1f9b48517608c9cfc180c19e99d58fd82a8bb1`

```text
0001: {
0002:   "plan_digest": "c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa",
0003:   "state": "EXISTING_VERIFIED",
0004:   "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/a1-existing-plan-validation/offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json"
0005: }
```

## 11. a1-existing-plan-validation/offline-results/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`

```text
0001: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
```

## 12. a1-existing-plan-validation/offline-results/publisher-policy.json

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

## 13. a1-existing-plan-validation/prepared.sha256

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

## 14. a1-existing-plan-validation/publisher-policy.input.json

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

## 15. a1-existing-plan-validation/server-plan.json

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

## 16. a1-existing-plan-validation/validation.json

SHA256 `0c0443e981ca4ed92c5c1b26df0f83f21c83cb75c6978058de9076e3578e6d71`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "OFFLINE VALIDATION PASSED; no live authority installed\n",
0004:   "stderr": ""
0005: }
```

## 17. a1-live-readback.json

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

## 18. a2-guard-validation.json

SHA256 `b99c52edf6c8e0b4ba8bde6180937534edb04dc2f17bd1b351291efea1ca88e9`

```text
0001: {
0002:   "expiry-accept": "PASS",
0003:   "expiry-refuse": "PASS",
0004:   "publisher-accept": "PASS",
0005:   "publisher-refuse": "PASS"
0006: }
```

## 19. a3-revocation-rehearsal/install.json

SHA256 `643f4ad617369ea01070ecb811945be697aad1615b031c0dba309c8e7527384f`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "{\"policy_id\":\"issue-717-a3-rehearsal-20260920\",\"state\":\"INSTALLED\"}\n",
0004:   "stderr": ""
0005: }
```

## 20. a3-revocation-rehearsal/policy.json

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

## 21. a3-revocation-rehearsal/probe.json

SHA256 `2df34f8c62b08ccf8598762c21f787b21a75533f0acd69beaeb2f792263bb17d`

```text
0001: {
0002:   "exit_code": 1,
0003:   "stdout": "",
0004:   "stderr": "zeo: delivery.policy_revoked\n"
0005: }
```

## 22. a3-revocation-rehearsal/revocation-record.json

SHA256 `c3e04edd46a57239875cb0f204409a0784946cec7fa6a3aeb1ef7f117cfd2bee`

```text
0001: {"id":"issue-717-a3-rehearsal-20260920","state":"REVOKED"}
```

## 23. a3-revocation-rehearsal/revoke.json

SHA256 `0765c95806b10addb2925536a0666d0b35b8703c31ba49a46d8b52c83412f8be`

```text
0001: {
0002:   "exit_code": 0,
0003:   "stdout": "",
0004:   "stderr": ""
0005: }
```

## 24. a3-revocation-rehearsal/runtime/delivery-authority/policies/issue-717-a3-rehearsal-20260920.json

SHA256 `6b7c8fbd2be0887a5143c00114350fa22b3d813d4a9a766437d0d2555bc95a52`

```text
0001: {"id":"issue-717-a3-rehearsal-20260920","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:13:36Z","expires_at":"2026-10-20T16:13:36Z"}
```

## 25. a3-revocation-rehearsal/runtime/delivery-authority/revocations/issue-717-a3-rehearsal-20260920.json

SHA256 `c3e04edd46a57239875cb0f204409a0784946cec7fa6a3aeb1ef7f117cfd2bee`

```text
0001: {"id":"issue-717-a3-rehearsal-20260920","state":"REVOKED"}
```

## 26. activate-reviewed-v2.py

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

## 27. activation-prepared.sha256

SHA256 `1bdd1872e9df1cff90dd7ea0ba1db9f892c171a74c608ea1c6b8b9c447d4edd2`

```text
0001: 8764d48cada24faf9eca6bf4f8ab76fc759dad2005c406747d835b55def77beb  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/activate-reviewed-v2.py
0002: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/controller.plist
0003: a12d37e4d13325a222068bededc9f722b3fdbc1cdd54324833a9ea9bc9256722  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
```

## 28. authority-block-v2.py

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

## 29. controller.plist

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

## 30. lifecycle-policy.input.json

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

## 31. offline-authority-validation/delivery-authority/policies/org-runtime-publisher-20260920-v1.json

SHA256 `24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d`

```text
0001: {"id":"org-runtime-publisher-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","base_branch":"main","author_logins":["profrod-principal","matorclawson"],"reviewer_logins":["rodriveracom"],"branch_prefixes":["principal/","codex/"],"paths":["**"],"identity":{"app_id":"4796237","installation_id":158299297,"slug":"zeo-delivery","api_base_url":"https://api.github.com","expected_integration_id":4796237},"keychain_service":"zeo-delivery","keychain_account":"app-4796237","ruleset_id":21196807,"required_checks":["ci/zeo/runtime"],"check_publisher_id":4796237,"check_publishers":{"ci/zeo/runtime":4796237},"bypass_evidence_scope":"delivery_actor","evidence_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750398078","issued_at":"2026-09-20T16:13:36Z","expires_at":"2026-10-20T16:13:36Z"}
```

## 32. offline-authority-validation/local-ci/plans/org-runtime-server-20260920-v1.json

SHA256 `c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa`

```text
0001: {"schema":"zeo.ci-plan/v1","id":"org-runtime-server-20260920-v1","repository":"rodriveracom/zero-employee","repository_path":"/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller","check_name":"ci/zeo/runtime","colima":{"path":"","sha256":""},"profile":"","worker_binary":"","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","commands":null,"timeout_seconds":7200,"server":{"source":{"pipeline_number":0,"target_branch":"main","pull_request":0,"range_leaf":"runtime-full-go-gate"},"credential_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","url":"https://mac-mini.tail29b7b0.ts.net:8443","repository_id":2,"agent_id":4,"version":"3.18.1","workflow":"runtime-go-v1","configuration_sha256":"c8a8f459a31f0e0eef52f07bdbe8ec4e2fb2e4a974659b7633bd1d739c016746","base_sha":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","event":"push","ref":"refs/heads/main","required_leaves":["git","runtime-full-go-gate"]}}
```

## 33. offline-authority-validation/server-ci/policies/org-runtime-production-20260920-v1.json

SHA256 `5f3c021fef5f96cebb07ec302be82fa6615e1de6b2db4b789e310c13bc3952bd`

```text
0001: {"schema":"zeo.server-lifecycle-policy/v1","id":"org-runtime-production-20260920-v1","template_plan_id":"org-runtime-server-20260920-v1","template_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","publisher_policy_id":"org-runtime-publisher-20260920-v1","publisher_digest":"24205cb7c1eee2f6752a8b3d160df64ef264540f8618d13baee286dc8c48c40d","first_pipeline":1,"max_candidates":8,"max_source_bytes":268435456,"max_requests":64,"max_stored_source_bytes":4294967296,"fetch_timeout_seconds":300}
```

## 34. offline-results/binding.json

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

## 35. offline-results/lifecycle-install.json

SHA256 `3ee401fe011aa50659542a23da55811a700eca5050bc7d6b3394a9bd7642ece3`

```text
0001: {"id":"org-runtime-production-20260920-v1","state":"CONFIGURED"}
```

## 36. offline-results/lifecycle-policy.json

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

## 37. offline-results/plan-install.json

SHA256 `c093721e7e8993ff824b28106686f6d97a9ad127c36e5f179401d2a6b5e915ec`

```text
0001: {"id":"org-runtime-server-20260920-v1","plan_digest":"c1335ebb0852402bd0f749ddba5d4f42a8c26ea3106030dee3eeb4bc364a4eaa","state":"CONFIGURED"}
```

## 38. offline-results/publisher-install.json

SHA256 `08cdbb8523f727797d134190ba054aa2beceb38321ac34ff998dbd5ac4053dc7`

```text
0001: {"policy_id":"org-runtime-publisher-20260920-v1","state":"INSTALLED"}
```

## 39. offline-results/publisher-policy.json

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

## 40. prepared.sha256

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

## 41. publisher-policy.input.json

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

## 42. reboot-recovery.md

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

## 43. revoke-five-reviewed-v2.py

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

## 44. server-plan.json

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

## 45. worker-policy.json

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

## 46. worker.plist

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
