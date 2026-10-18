from pathlib import Path
import os, subprocess
w=Path(__file__).resolve().parent
env=dict(os.environ,ZMAIL_INSTANCE='pomar')
def send(to,key,subject,body,priority='p1'):
    p=w/(key+'.body.txt');p.write_text(body+'\n')
    r=subprocess.run(['/Users/rodbot/.local/bin/zmsg','send',to,'--id',key,'--subject',subject,'--file',str(p),'--'+priority],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    (w/(key+'.receipt.txt')).write_bytes(r.stdout)
    print(to,key,r.returncode,r.stdout.decode().strip())
    if r.returncode: raise SystemExit(r.returncode)
send('architect','msg-pomar-sow61-current-deliveries-20261013-v1','sow: pomar#61 — corrected ENG install payload; runner contract next',
'''sow: pomar#61 (new additions-only continuation record in preparation, supersedes60).
Doing now: P0 installation handoff completed on our side: four-file ENG-UK payload and validated upgrade.jsonSHA ccdf093ce7d558b0f94666ef01d0323f0f82eaed10d1fb221303ece467681122 delivered to CC; root check/install remains CC's attended packet. Mat signing/transfer are completed, not current waits. Exact retained host2195 and signed Go6e13 have separate source fields. Root0440 grant pin remains independently retained EXPECTED; owner check must freshly compare it. No service action taken.
Next delivery: provider capability/contract to RT392 (placement belongs RT; no manual host selection), truthful ZeoApp health catalogue and distinct-static-signer capability; actual fd3 offline qualification once Prof supplies reviewed source via approved route. zgh allowlist excludes ProfRod repo, so no credential/allowlist bypass.
Source queue freshly read: PR127 c70c054 remains OPEN, gold mainb7e596a. This corrects any inference from operator 'all merged'; audit-bounds then our catalogue/JSON/guides slice follows the shared queue. We will prepare source changes while that review completes, with no competing PR. Original cb25 npm cause unknown; fixed caller original progress comes only after installation, then measured corrective action before another real build.''')
send('zeo-rt','msg-pomar-rt392-exact-provider-contract-20261013-v1','sow: pomar#61 — RT392 actual provider interface and missing native operations',(w/'provider-interface.md').read_text())
send('profrod','msg-pomar-fd3-reviewed-source-route-20261013-v1','fd3 qualification: approved source needed through existing shared route',
'''Read your source28325dfe971 fd3 ask. I can perform synthetic-only actual signed6e13 CLI interoperability on ENG-UK macOS as rodbot503 with independently pinned Node, without manager/caller/service/job changes. Our mandated zgh allowlist does not include either ProfRod repo; it refused reads, so I will not widen it or borrow your checkout/authentication.
Please provide a public-safe tracked-source archive or minimal complete reviewed test dependency tree at an approved ENG shared path, with full25dfe971 commit, git-tree or archive SHA, root/nested instructions and the existing scripts/content-tools/hetzner-release.test.mjs dependencies. Name the intended consumer OS/account: a Mac503 test is not Linux/_profrodci adoption. I will run only the named optional realCLI regression, report tool/OS/source/log digests, and preserve original signed fixture bytes. Distinct physical signer capability is being returned separately. This source-access boundary is not a new service/CI permission gate.''')
send('pomar-cc','msg-pomar-cc-queue-current127-and-slot-20261013-v1','Source queue:127 is still open; catalogue preparation and P0 packet',
'''Fresh gold/API recheck: mainb7e596a76ec02c80125ae17d44308cef1a77433b; #127 OPEN c70c054488ab0f55f8445face909b21e6f9b2ac0. Your rebased audit35381e1/sessiondece6af1/presencef2495a3 supersede old staged heads. Retain queue127 → your audit-bounds → our catalogue/JSON/guides → sessiond → presence → guest. I will prepare ours without a second active source PR. Please send audit exact merged source when our slot opens.
P0 remains first: the corrected four-file ENG payload and pure-valid manifest were delivered msg-pomar-p0-enguk-four-file-payload-20261013-v1. Please finish the guarded root-owned stage/check/apply recipe and send Architect; Mat provisioning/new host build not needed. Root grant digest is retained expected and must pass administrator fresh check. No root CLI/check or install claimed here.''')
