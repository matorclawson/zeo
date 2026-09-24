# R19/R20 consolidated runbook: Act1 prepared; two predicate corrections

Governing runbook: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751751799
R20: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751660053

Act1 operator script prepared, syntax checked only. NOT EXECUTED. It pins Colima binary, exact volume UUID and expanded capacity, exact retained owner bytes/digest, absence of running orgworker/controller, guest unit stopped and empty Docker inventory. It records fingerprint, installs the root-owned0644 ssh_deletekeys:false drop-in, stops/starts only the org profile once, proves boot changed and fingerprint unchanged, checks second-boot key-generation/removal events, and stops before Act2. Failure retains records and refuses automatic replay. No keys are re-pinned, owner removed, credentials changed, or CI activated. This honors operator execution rows and R20; no agent-provisioned venue.

Two literal runbook predicates need correction before Act3:

1. 74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7 is the policy_digest FIELD in the owner document. SHA256 of exact owner-file bytes is5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6. Retained and current owner bytes match exactly. Act3 says the file hash must be74d31855; that cannot pass. Use exact raw-byte hash5467da3e plus the separate embedded policy-digest check, with fresh readback at the operator effect boundary.
2. Global pgrep -fl 'zeo-darwin-arm64 ci worker' returns protected DuckTyper PID18058. This does not prove the org worker is live and must not trigger any action against DuckTyper. Scope absence to the exact org runtime root/policy/service, while retaining the global output as context. Org ports49202/49203 have no listeners in this preliminary read.

Act2 evidence is preliminary only: complete predicates require the successful Act1 restart proof first. No operator-reconciliation approval marker or owner-removal command has been issued. R19 itself is not present among the issue comments fetched by this session; the posted consolidated runbook and R20 reference it. Please supply its authoritative text/link if it adds conditions.

## operator-act1.py

SHA256 `cd50cde905ca373c9382cc19c3d3ae6b2c203bbe8366a6bcbbe48584dce97607`

```text
0001: #!/usr/bin/env python3
0002: """R19 runbook Act1 only. Operator runs; never removes ownership or activates CI."""
0003: from pathlib import Path
0004: import datetime, hashlib, json, os, plistlib, subprocess
0005: os.umask(0o077)
0006: p=Path(__file__).resolve().parent
0007: out=p/'act1-dispatched'
0008: colima=Path('/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima')
0009: assert hashlib.sha256(colima.read_bytes()).hexdigest()=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
0010: root=Path('/Volumes/ZeoOrg20260920/runtime-ci/colima')
0011: v=plistlib.loads(subprocess.check_output(['/usr/sbin/diskutil','info','-plist','/Volumes/ZeoOrg20260920']))
0012: assert v['VolumeUUID']=='283DC34E-1271-47EF-A696-21AB1555BE35'
0013: assert v['APFSContainerSize']>190*(1<<30)
0014: owner=root/'.zeo-worker-admission-owner.json'
0015: owner_bytes=owner.read_bytes()
0016: assert hashlib.sha256(owner_bytes).hexdigest()=='5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6'
0017: assert json.loads(owner_bytes)['policy_digest']=='74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7'
0018: for label in ['org.zeroemployee.zeo.ci.worker.org.20260920.v2','org.zeroemployee.zeo.ci.controller.org.20260920']:
0019:  r=subprocess.run(['/bin/launchctl','print','gui/'+str(os.getuid())+'/'+label],capture_output=True,text=True)
0020:  assert r.returncode!=0 or 'state = not running' in r.stdout, 'STOP: service is running'
0021: out.mkdir(mode=0o700)
0022: env=os.environ.copy();env['COLIMA_HOME']=str(root)
0023: def run(args,name,input_text=None):
0024:  before=datetime.datetime.now(datetime.timezone.utc).isoformat()
0025:  r=subprocess.run(args,input=input_text,capture_output=True,text=True,env=env)
0026:  (out/name).write_text(r.stdout)
0027:  (out/(name+'.stderr')).write_text(r.stderr)
0028:  (out/(name+'.result.json')).write_text(json.dumps({'started_at':before,'finished_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'exit_code':r.returncode},indent=2)+'\n')
0029:  if r.returncode:raise SystemExit('STOP: '+name+' failed; preserve all records, do not replay')
0030:  return r.stdout
0031: ssh=[str(colima),'ssh','--profile','wp-linux-org','--','sh','-s']
0032: run(ssh,'guest-before.txt','set -eu\ntest "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0\ntest -z "$(docker ps -q)"\ncat /proc/sys/kernel/random/boot_id\n')
0033: run(ssh,'hostkey-before.txt','set -eu\nsudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub\n')
0034: run(ssh,'dropin-install.txt',r'''set -eu
0035: f=/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg
0036: expected=$(printf 'ssh_deletekeys: false\n' | sha256sum | cut -d' ' -f1)
0037: if sudo test -e "$f"; then
0038:  test "$(sudo sha256sum "$f" | cut -d' ' -f1)" = "$expected"
0039: else
0040:  t=$(mktemp)
0041:  printf 'ssh_deletekeys: false\n' > "$t"
0042:  sudo install -o root -g root -m 0644 "$t" "$f"
0043:  rm "$t"
0044: fi
0045: test "$(sudo stat -c '%u:%g:%a' "$f")" = '0:0:644'
0046: sudo sha256sum "$f"
0047: sudo ls -l "$f"
0048: ''')
0049: run([str(colima),'stop','--profile','wp-linux-org'],'stop.txt')
0050: run([str(colima),'start','--profile','wp-linux-org'],'start.txt')
0051: run(ssh,'hostkey-after.txt','set -eu\nsudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub\n')
0052: run(ssh,'guest-after.txt','set -eu\ntest "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0\ntest -z "$(docker ps -q)"\ncat /proc/sys/kernel/random/boot_id\n')
0053: assert (out/'guest-before.txt').read_bytes()!=(out/'guest-after.txt').read_bytes(), 'STOP: boot did not change'
0054: assert (out/'hostkey-before.txt').read_bytes()==(out/'hostkey-after.txt').read_bytes(), 'STOP: host key changed; do not pin'
0055: run(ssh,'second-boot-key-events.txt',r'''set -eu
0056: sudo journalctl -b --no-pager -o cat | awk '/cloud-init/ && /Generating public\/private|Attempting to remove \/etc\/ssh\/ssh_host|Running command.*ssh-keygen/ {print}'
0057: ''')
0058: # Cloud-init's detailed file uses UTC; bound inspection to the current boot.
0059: run(ssh,'second-boot-cloud-init-key-events.txt',r'''set -eu
0060: sudo python3 - <<'CHECK'
0061: from pathlib import Path
0062: import datetime
0063: btime=next(int(line.split()[1]) for line in Path('/proc/stat').read_text().splitlines() if line.startswith('btime '))
0064: for line in Path('/var/log/cloud-init.log').read_text().splitlines():
0065:  try:dt=datetime.datetime.strptime(line[:23],'%Y-%m-%d %H:%M:%S,%f').replace(tzinfo=datetime.timezone.utc)
0066:  except ValueError:continue
0067:  if dt.timestamp()>=btime and ('Attempting to remove /etc/ssh/ssh_host' in line or ('Running command' in line and 'ssh-keygen' in line)):print(line)
0068: CHECK
0069: ''')
0070: assert not (out/'second-boot-key-events.txt').read_text().strip(), 'STOP: key generation event on second boot'
0071: assert not (out/'second-boot-cloud-init-key-events.txt').read_text().strip(), 'STOP: cloud-init changed keys on second boot'
0072: assert owner.read_bytes()==owner_bytes, 'STOP: ownership changed'
0073: (out/'PASS.json').write_text(json.dumps({'act':1,'state':'HOST_KEY_PERSISTENCE_PROVED','fingerprint':(out/'hostkey-after.txt').read_text().strip(),'owner_unchanged':True,'at':datetime.datetime.now(datetime.timezone.utc).isoformat()},indent=2)+'\n')
0074: print('ACT1 PASSED. STOP: Codex must retain readback and perform Act2. Owner untouched; no CI activation.')
```

## org-port-listeners.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
```

## owner-predicate-preliminary.json

SHA256 `4fb418207b1aec888e70d9ccf244b190e368685d978e4fd431ebf7ee4fc9a0cc`

```text
0001: {
0002:   "path": "/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json",
0003:   "raw_sha256": "5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6",
0004:   "document": {
0005:     "schema": "zeo.worker-admission-owner/v1",
0006:     "root": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920",
0007:     "policy_digest": "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7"
0008:   },
0009:   "matches_retained_bytes": true
0010: }
```

## ruling-5751660053.json

SHA256 `eb8bcccf45ec8ff03f66fcfe7d7f5001ebee9925476a23805f087810909e0928`

```text
0001: {"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751660053","html_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751660053","issue_url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/717","id":5751660053,"node_id":"IC_kwDOS8zl5M8AAAABVtNeFQ","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"created_at":"2026-09-20T18:11:53Z","updated_at":"2026-09-20T18:11:53Z","author_association":"OWNER","body":"# R-20 — operator directive: no agent-provisioned venues until the runtime owns them; R-18's interim standing rule is withdrawn\n\n**Created:** 2026-09-20 · **Status:** `FINDING` (directive recorded; R-18 interim rule `SUPERSEDED-BY` this document; R-18's decision on #723 stands as executed history) · **Basis:** the operator's statement in chat and the profrod-site session transcript for issue 131 / PR 93 / #723 (chat copy). No host claims.\n\n## What happened, in order\n\nR-18 approved option 1 for #723 with bounds and issued an interim standing rule letting any agent session create one ephemeral dev venue within those bounds. The profrod-site session then did the following, each step correctly reported: it refused to act on a pasted decision until the operator confirmed it in his own words and the ruling was posted on #723; it measured the internal disk (10.0 GiB free of 460, 98% used), stopped, and put four options back to the steward rather than proceed under an unaccepted risk; when the operator named `AIPEMedia1` and said run, it ran a reduced Supabase stack there under an explicit Docker context, executed the signed-in access steps, recorded start (17:14:12Z) and delete (17:20:32Z), left `coolify`, `zeoci`, every `wp-*` context and every `/Volumes/Zeo*` path untouched, and posted the evidence to PR 93 (`ecf61d1`), issue 131 and #723. It also reported that `colima delete` without `--data` left ~20 GB in `/Volumes/AIPEMedia1/dpi131`, that its own attempt to remove it was declined, and it did not try another way.\n\nThat is exemplary agent conduct. It is also exactly the cost the governing metric counts: two rulings, one disk measurement, one placement change, one interim rule, and a 20 GB folder that now needs a human to delete it — to run a forty-minute check. The operator's judgement is that this is the DuckTyper pattern again, tape and glue around a capability the runtime should own, and he is right.\n\n## The directive (operator, standing, effective now)\n\nAgent sessions do not provision, start, borrow or resize local execution environments — Colima profiles, Docker contexts, VMs, container stacks — on the shared workstation. Not for tests, not for checks, not under bounds. A check that needs a container runtime and has no runtime-owned venue to run in is reported as **not done, environment unavailable**, and handed to a human tester or held for the runtime's venue service. R-18's interim standing rule (\"any agent may create one ephemeral dev venue…\") is withdrawn; R-18's decision on #723 stands as history of an executed, bounded act and is not to be reused as precedent.\n\nThis does not change the runtime's own venues: the org worker venue on `/Volumes/ZeoOrg20260920` and its recovery under R-19 are operator rows, not agent provisioning.\n\n## Consequences\n\n**PR 93 / issue 131.** The signed-in access evidence was collected under the operator's explicit direction at the time and is not retroactively invalid; it stays on PR 93 with its stated caveats (synthetic session, not a real login; step 8 with a human). The merge decision is the operator's. Going forward, checks of this class for profrod-site wait for a runtime venue or a human tester.\n\n**The leftover.** `/Volumes/AIPEMedia1/dpi131` (~20 GB, only this session's images and a synthetic local database) is deleted by the operator, once, and recorded on #723; the folder name is unique to that run. Nothing else on `AIPEMedia1` is touched. #723 is then closed by the operator with a pointer to this ruling.\n\n**SOW-02 item one is confirmed and sharpened.** The ephemeral venue service is the only sanctioned way an agent will ever get a container runtime on this machine: `zeo venue request` with capacity, disk-placement and port checks, a runtime-owned home on a runtime-chosen volume (never the internal disk at 98%), a TTL, and a teardown that removes the data disk — the `--data` omission that produced today's leftover becomes a runtime guarantee, not an operator chore. Until it ships, the answer to \"may I run this locally\" is no, by rule, and no memo is needed to say so.\n\n**Order unchanged:** SOW-01 ships on PR 132's first unattended attestation after the R-19 recovery; SOW-02 opens with F-19 on the canary VM (in DuckTyper's window), F-20, then the venue service, then DuckTyper onto the gate, then the rest.","reactions":{"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751660053/reactions","total_count":0,"+1":0,"-1":0,"laugh":0,"hooray":0,"confused":0,"heart":0,"rocket":0,"eyes":0},"performed_via_github_app":null,"minimized":null,"pin":null}
```

## ruling-5751751799.json

SHA256 `317cfcc97e1f0690e9aa833b75619b0b742d0ebaa451bb05cc4c2c9b3e3c6dd5`

```text
0001: {"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751751799","html_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751751799","issue_url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/717","id":5751751799,"node_id":"IC_kwDOS8zl5M8AAAABVtTEdw","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"created_at":"2026-09-20T18:28:08Z","updated_at":"2026-09-20T18:28:08Z","author_association":"OWNER","body":"# Issue 717 — runbook: the remaining acts, in order, one page\n\n**Created:** 2026-09-20 · **Status:** `ACTIVE` · **Supersedes nothing** — this consolidates R-16, R-17, R-19 and R-20 into one ordered list. Where this page and a ruling disagree, the ruling wins and the disagreement is reported. Where this page and the repo disagree, the repo wins.\n\n**Rules that hold on every line below:** Codex writes no rulesets and no credentials. The App private key never leaves the runtime Keychain on mac-mini. No App key, Woodpecker token or GitHub token appears in a repo, pipeline YAML, secret store, log or evidence file. Ruleset edits are operator-only from printed JSON. An auth failure (`401`, `Not authenticated`) is a pause, never a retry. Every claim in a packet cites `file:line` or says UNKNOWN. Nobody touches DuckTyper's agent, claim, policy, service, secrets or guest (R-9). No agent session provisions, starts, borrows or resizes a local venue (R-20). Owner file removal happens exactly once, by the operator, under act 3 and nowhere else.\n\n**Who does what:** *Codex* prepares reads, documents, scripts and the packet, and runs routine agent-owned acts (CI plan registration, isolated qualification, PR creation, branch updates). *Operator* performs authority acts: anything that touches the Keychain, a ruleset, an activation script, a revocation, or the owner file. Each act ends with a readback that is pasted into the packet before the next act starts. If a readback does not match, stop at that line and report; do not proceed to the next act to \"see if it clears.\"\n\n---\n\n## Act 1 — R-19a: make the org guest's host keys survive a restart, and prove it\n\n**Who:** Codex prepares the drop-in and the before/after reads; operator runs the restart. **Target:** the org VM (`lima-colima-wp-linux-org`) only. Not the canary VM.\n\n1. Inside the org guest, over the provisioning transport, record the current fingerprint:\n   `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → save the line as `hostkey-before.txt`.\n2. Install `/etc/cloud/cloud.cfg.d/99-zeo-host-keys.cfg` containing `ssh_deletekeys: false`, root-owned, mode 0644, the same way the clock drop-in was installed. Record `sha256sum` of the file and `ls -l`.\n3. Operator: `colima stop` then `colima start` of the **org profile only**. Record both timestamps.\n4. After the guest is up: `sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` → `hostkey-after.txt`; and `grep -n ssh-keygen /var/log/cloud-init.log` (or the file that showed the regeneration in Evidence 43) for the second boot.\n\n**Readback that passes:** `hostkey-before.txt` and `hostkey-after.txt` are byte-identical, and the cloud-init log shows no key removal or `ssh-keygen` at the second boot.\n**Readback that fails:** fingerprint changed. Stop. The cause is then not `ssh_deletekeys`; Codex reads the generated cidata (instance-id per start) and reports. Nothing is pinned until one restart has been survived.\n\n## Act 2 — R-19b predicate reads (Codex prepares, all retained as evidence)\n\nNo mutation in this act. Six reads, each saved under a stated filename in the packet.\n\n1. **Owner bytes.** `sha256sum ColimaHome/.zeo-worker-admission-owner.json` and `cat` it. Must equal the retained v2 owner record (`retained-owner.json`, digest `74d31855…`) exactly. Anything else: this ruling does not apply; stop and report.\n2. **Provider.** Agent 4 via the Woodpecker API: `no_schedule` must be `true`. Retain the JSON.\n3. **Guest** (after act 1, over the provisioning transport): `systemctl show zeo-woodpecker-agent.service -p MainPID` → `MainPID=0`; `docker ps -q` → empty output. Retain both.\n4. **Repository inventory** for repos 2 and 3, every page until fewer than 50 rows: each pipeline in {`success`, `failure`, `error`, `canceled`, `killed`}, or `pending` with every workflow `agent_id=0`, `state=pending`, `started=0`, `finished=0` (the `workerPipelineUnassigned` predicate, `worker_admission_host.go:911-949`). Pipeline 45 reads `killed`. Retain the raw JSON per page.\n5. **Host process and ports.** `pgrep -fl 'zeo-darwin-arm64 ci worker'` → nothing; `lsof -nP -iTCP:49202 -iTCP:49203 -sTCP:LISTEN` → nothing.\n6. **Control sockets** under `~/.local/share/zeo/org-wps`: `ls -la`; for each socket present, `ssh -O check -S <socket> <alias>` must fail (not live). Retain output. Then remove only those dead socket files (the `stopTunnels` logic by hand, `:367-397`).\n\n**Readback that passes:** all six as stated. Codex assembles `operator-reconciliation-20260920.json` listing the six reads, their filenames and hashes, ready for the operator's one line.\n**Readback that fails:** any one item. Stop. A live container, a listener, an assigned pending pipeline or a non-v2 owner means the claim is not provably quiescent and the owner stays.\n\n## Act 3 — operator removes the owner file (once)\n\n**Who:** operator, in his own shell, after reading act 2's packet.\n\n```\nls -l ColimaHome/.zeo-worker-admission-owner.json && sha256sum ColimaHome/.zeo-worker-admission-owner.json\nrm ColimaHome/.zeo-worker-admission-owner.json\nls -la ColimaHome/ | grep -E 'admission-owner|capacity.lock'\n```\n\n**Readback that passes:** the hash printed before `rm` is `74d31855…`; after, the owner file is absent and `.zeo-ci-capacity.lock` is still present (it is inert; leave it). The operator adds the timestamp and his hostname to `operator-reconciliation-20260920.json`. Nothing is written into the runtime's `observations/` directory.\n\n## Act 4 — v3 worker policy, plist and activation script (Codex prepares; operator activates)\n\n1. **`org-runtime-worker-20260920-v3`**: differs from v2 in exactly two things: `id`, and `known_hosts` (new path, new hash). The new `known_hosts` contains the act-1 ED25519 key for `lima-colima-wp-linux-org` and the `lima-colima-wp-control` line copied **byte-for-byte** from the pinned v2 file (the control VM did not restart; its key must not change). Evidence: `diff` of v2 and v3 policy showing only those fields; `diff` of the two `known_hosts` files showing only the org line changed.\n2. Validate offline; cross-policy port grep across every installed worker policy on the host (49202/49203 remain the org's; `zeoapp-worker-20260919-v1` holding the same numbers is the recorded N-12 latent collision and is not activated tonight).\n3. Install with `ci worker install`; v2 stays on disk. New plist with a `.v3` label and `--plan` pointing at v3; new `activation-prepared.sha256`.\n4. `activate-reviewed-v3.py` with the same guards as v2 (owner absent, agent stopped, no containers, image `sha256:195bad14…`, volume UUID `283DC34E-1271-47EF-A696-21AB1555BE35`, clock, binding `645e7bca…` with `now < expires_at 2026-10-20T16:18:36Z`) and the v3 prepared hashes. Codex prints the script; operator reads it and runs it.\n\n**Readback that passes:** install record for v3; both diffs as stated; the activation script's guards all pass and it prints the plist it loaded.\n\n## Act 5 — WORKER-06 (again), under v3\n\nOperator (or the activation script) loads the plist; then `launchctl print gui/501/<v3 label>` and the worker's log.\n\n**Readback that passes:** states `PREPARING` → `ENABLED` with timestamps; no park. If it parks: read the reason before anything else. `ci.worker_socket_directory_unsafe` should not recur (directory exists 0700, F-18); `ci.worker_control_tunnel_failed` means a port or the control pin — check `known_hosts` control line first; a capacity park means the reserve is the knob, not the volume (SC-4). Resume after a fix only via `launchctl kickstart -k gui/501/<label>`.\n\n## Act 6 — READINESS-07 (fresh)\n\nMarker requires **both**: the worker reads `ENABLED` now, and one real pipeline is observed being assigned to agent 4 and running under the v3 worker (agent 4 `no_schedule=false`, Woodpecker shows the assignment, the clone step and the gate start). The pre-park evidence from pipeline 45 is history, not this marker.\n\n**Readback that passes:** pipeline id, workflow id, `agent_id=4`, step logs showing the gate running, and the capacity margin after the job writes (expect roughly the ~54.8 GB margin less the job's footprint; a negative margin is a stop).\n\n## Act 7 — CONTROLLER-08\n\nController starts under lifecycle `org-runtime-production-20260920-v1`; it asserts the lifecycle's `publisher_digest` equals the binding (A-2). App key stays in Keychain custody; the controller reads it there.\n\n**Readback that passes:** controller log shows the lifecycle configured, the binding assertion passing, and a check run created (or the PR queued for one) on `rodriveracom/zero-employee`. A `401` anywhere is a pause for the operator, named exactly.\n\n## Act 8 — ATTEST-09 on PR 132 (`58d06c7a`)\n\nCodex issues `ci server request` for the PR if the automatic path does not pick it up (accepted in R-16). The pipeline runs under the v3 worker; the controller posts the check through the receipt-gated publisher.\n\n**Readback that passes:** GitHub shows a check on `58d06c7a` posted by the App, status success, and the receipt in the runtime's own record matches the check id. That is SOW-01's first unattended attestation. The operator's GitHub approval of `58d06c7a` is separate and his; a passing check does not merge anything.\n\n## Act 9 — REVOKE-10, before `2026-10-03T00:00:00Z`\n\nOperator runs `revoke-five-reviewed-v2.py` (rehearsed in A-3) against the five bootstraps in `go-only-migration-20260911`. Each readback is `{\"id\":…,\"state\":\"REVOKED\"}` (subset check), then `delivery policy probe` returns exit 1 with `delivery.policy_revoked` for each.\n\n**Readback that passes:** five revoked records, five probes refusing. Nothing else on the host is touched.\n\n---\n\n## Two operator rows that are not in the chain\n\n- Delete `/Volumes/AIPEMedia1/dpi131` (~20 GB, unique to the #723 run), record it on #723, close #723 with a pointer to R-20. Nothing else on `AIPEMedia1`.\n- Approve `58d06c7a` on GitHub when he chooses; it is not gated by anything above.\n\n## After act 9 — SOW-01 SHIPPED; SOW-02 opens, in this order\n\nF-19 on the canary VM in DuckTyper's operator window (its restart is the cost) · F-20 `ci worker reconcile --next` with `ci.worker_host_key_changed` · ephemeral venue service (runtime-owned volume, TTL, teardown removes the data disk) · DuckTyper onto the gate, agent 2 retired only after one attested DuckTyper PR · N-7 plus gui-domain reboot recovery · F-18 socket directory at install · N-12 cross-policy port uniqueness · C-1 BLOCKED/transient split · publisher renewal before 2026-10-20 · F-11, F-13, F-14, F-15, F-17, N-6 · zeoapp venue (meets N-12 first) · 718 · then 719.\n\n## Stopping points\n\nThe system is safe parked at the end of any act: the worker is not running, the org VM can stay up or down, DuckTyper is unaffected, and no authority has been consumed. The only clock is REVOKE-10's deadline.","reactions":{"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751751799/reactions","total_count":0,"+1":0,"-1":0,"laugh":0,"hooray":0,"confused":0,"heart":0,"rocket":0,"eyes":0},"performed_via_github_app":null,"minimized":null,"pin":null}
```

## worker-processes.txt

SHA256 `d211dccfd715dbfff8e954ed247cc745db182091c5dfe9c784362e5870869b5e`

```text
0001: 18058 /Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/qualified-worker-unit/zeo-darwin-arm64 ci worker serve --runtime-root /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1 --plan ducktyper-worker-20260919-v2 --resting-exit
```
