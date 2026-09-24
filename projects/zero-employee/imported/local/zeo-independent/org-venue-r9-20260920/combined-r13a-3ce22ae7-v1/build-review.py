from pathlib import Path
import hashlib,json,subprocess
p=Path(__file__).resolve().parent
w=Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920')
run=p/'attempt.NiXvnR';r=json.loads((run/'receipt.json').read_text())
assert r['state']=='PASSED' and r['exit_code']==0 and r['request']['head_sha']=='3ce22ae73ad5207f599b7a7284351188c9877416'
log=(run/'verified-full-gate.log').read_bytes();assert len(log)==r['log_bytes'] and hashlib.sha256(log).hexdigest()==r['log_digest']
ref=json.loads((p/'published-ref.json').read_text());assert ref['object']['sha']==r['request']['head_sha']
pr=json.loads((p/'pr-readback.json').read_text());assert pr['headRefOid']==r['request']['head_sha'] and not pr['isDraft']
text='''# Issue717 — combined PR137 fresh-venue candidate3ce22ae7

R12 accepted source at5052965b is preserved without rewriting. R13a is implemented at3ce22ae73ad5207f599b7a7284351188c9877416. The combined head passed the full isolated gate, was fast-forward published by the trusted receipt-gated publisher, and PR137 is ready for review. App attestation and independent approval of this new head remain separate requirements; prior approval is not claimed as review of these additions.

## R13a implementation and proof

Optional control_port_source_root is omitted from old policy JSON. When set, it must be canonical and absolute, different from Storage.ColimaHome; the control file must be canonical under its _lima directory, named ssh.config, and distinct from the worker file. WorkerPortFile remains in the worker home. Explicit cross-home reads resolve symlinks and refuse aliases; existing leaf/private-mode checks and port-only parse retain the pinned SSH identity and host-key options. Another worker's control-source home is permitted and never claimed.

The policy refusal matrix covers relative/unclean roots and paths, equal-home explicit pin, missing pin for an external file, out-of-root and prefix-collision paths, wrong basename and worker/control confusion. Serialized legacy policy bytes/digests are compared with a frozen pre-R13 struct layout for ordinary and DuckTyper-shaped single-home fixtures. The port-data fixture retains strict host-key options, ignores hostile SSH directives and refuses writable and symlinked inputs. Full Serve uses the production file lock and ownership persistence, populates agent metadata through the production proxy, verifies the worker claim and reservation while enabled, and leaves the complete control-home tree and preexisting foreign claim unchanged.

A private storage-validation seam permits that full reservation fixture to run on isolated Linux. Production Reserve still supplies Storage.validateLive, with both before/after volume probes, same lock path, flock and durable-owner check. This is analogous to the accepted checkVenue/Enable seams; no live guard was removed.

One Woodpecker wp-control server remains the org-wide singleton; per-worker VMs connect through runtime-owned transport. F17, separating the singleton's home from the currently worker-owned home, is recorded for SOW02. No relocation occurs now.

## Gate and publication

'''
text+=f"Request {r['request']['id']}; PASSED/0; plan {r['request']['plan_id']}; plan digest {r['plan_digest']}; base {r['request']['base_sha']}. Log {r['log_bytes']} bytes SHA256 {r['log_digest']}. Named R12/R13a fixtures ran under race detection, followed by20 cutover repetitions and full make verify. Source and log digests were independently reconciled through the trusted receipt reader.\n\n"
text+='''## Remaining actor boundary and sequence

The exact fifth-bootstrap policy and operator script are reproduced below and checksum-bound in bootstrap/prepared.sha256. They are prepared, statically checked, and NOT executed. Policy ci-fresh-venue-bootstrap-20260920-v1 is bound to this worktree, existing App4796237/Keychain/R3 seats, expiry2026-10-03T00:00:00Z. The script verifies this clean head, current main, published PR137, successful receipt/source/log, unused policy and valid expiry, then installs authority and posts/independently reads the App check. It performs no source push, PR creation, merge, ruleset write, activation or revocation. A persistent claim prevents blind rerun after an uncertain result.

R11 says: “Codex prepares the whole sequence as one reviewed procedure document with block-ids and expected readbacks, files it, and stops at each operator row.” delivery policy install is the authority row; R14 grants the fifth work item with those actor boundaries. The prepared script is therefore a reviewed operator act, not an agent action silently executed with existing terminal access.

After the new-head App check and independent approval, merge PR137, qualify a fresh merged-main binary, derive the new venue document, and merge main into PR132 without additional edits. PR132's descendant receives fresh qualification/publication and the first unattended standing App check. New venue/credential/activation acts remain in R11's actor table. All five bootstrap policies are revoked when standing authority is live, by Oct3. Standing publisher expiry is30days from its actual install, with renewal scheduled at SOW02 opening. Issue719 remains after SOW01 SHIPPED and SOW02 underway.

## Prepared operator invocation (after procedure review)

```sh
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/combined-r13a-3ce22ae7-v1/bootstrap
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-authorize-attest.sh"
'
```

## Combined delta against main

```diff
'''
text+=subprocess.check_output(['git','-C',str(w),'diff','aa59e0440963e09e66784baf53d285c1fe13b36d','HEAD'],text=True)+'```\n'
files=[]
for n in ['worker_admission_host.go','external_storage.go','worker_control_root_test.go','worker_live_preconditions_test.go']:files.append((n,w/'internal/localci'/n))
for n,f in [('receipt.json',run/'receipt.json'),('full-gate.log',run/'verified-full-gate.log')]:files.append((n,f))
for n in ['source-publication.json','published-ref.json','pr-readback.json','reviews.json','check-runs.json','PROCEDURE-v3.md','bootstrap/bootstrap-policy.json','bootstrap/operator-authorize-attest.sh','bootstrap/prepared.sha256']:files.append((n,p/n))
for n,f in files:
 raw=f.read_bytes();text+='\n## '+n+'\n\nSHA256 '+hashlib.sha256(raw).hexdigest()+'; bytes '+str(len(raw))+'.\n\n````text\n'+''.join(f'{n}:{i}: {line}\n' for i,line in enumerate(raw.decode().splitlines(),1))+'````\n'
text+='\n```text\ngit rev-parse HEAD\neab2b32b1b46989eee514de90f52275e72d21145\ngit status --short\n(no output)\n```\n'
f=p/'issue-717-pr137-combined-3ce22ae7-review-v1.md';f.write_text(text);print(f);print(hashlib.sha256(f.read_bytes()).hexdigest(),len(f.read_bytes()))
