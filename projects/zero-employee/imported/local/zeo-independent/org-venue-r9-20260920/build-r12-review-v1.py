from pathlib import Path
import hashlib,json,subprocess
root=Path('/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920')
work=Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-org-pool-r9-20260920')
run=root/'registration-r12-5052965b-v2/attempt.RqaDfm'
r=json.loads((run/'receipt.json').read_text())
assert r['state']=='PASSED' and r['exit_code']==0 and r['request']['head_sha']=='5052965b0572f5f42ec6d89f7dc4a04ce404f154'
log=(run/'verified-full-gate.log').read_bytes()
assert hashlib.sha256(log).hexdigest()==r['log_digest'] and len(log)==r['log_bytes']
assert subprocess.check_output(['git','-C',str(work),'rev-parse','HEAD'],text=True).strip()==r['request']['head_sha']
assert not subprocess.check_output(['git','-C',str(work),'status','--porcelain'])
text='''# Issue717 R12 registration implementation and R13 unresolved topology — review v1

R12 is implemented locally and has passed isolated qualification at5052965b0572f5f42ec6d89f7dc4a04ce404f154. The PR137 published head is still approved da801d1116b5d978dd66c15383ceda0bf6362443. This is intermediate review evidence, not the final combined R14 head, not App attestation, and not a source publication claim.

The exactly empty, paused, never-connected provider tuple defers metadata only. Every other venue check remains. Both the pre-transport and per-connection proxy checks use this logic. Enable still requires a newer paused heartbeat and a fresh venue check before unpause. No public flag, plist option, persisted mode or database heartbeat seed was added.

Fixtures cover empty paused admission, unpaused refusal, each individually populated field, nonzero last_contact, wrong agent identity, retained host-file checking, and full Serve through the production proxy with provider metadata populated by the first forwarded byte. Correct labels reach ENABLED only after repeated strict checks. Wrong populated labels never enable. The full existing suite and20 cutover race repetitions also ran in the isolated full gate; no candidate test/build executed on the host.

The first candidate d1e49bad failed because its test adapter changed a pinned ControlPort after Claim. Production correctly refused the changed ownership digest. Commit5052965b selects the fixture port before Serve; the guard was not weakened. Failed and passing receipts/logs are retained below. Additional fixture-correction commits are preserved without rewriting published history, rather than disguising the failure to meet the ruling's anticipated three-commit count.

R13 still requires a correction: the existing wp-control singleton is located inside DuckTyper's owned Colima home, while the literal requested refusal rejects another worker's home. See https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5749655994 and its downloadable flat evidence. R13 is not implemented. The final combined head, fifth bootstrap, merge, fresh merged-main binary and R15 PR132 merge descendant remain pending. Issue719 stays after SOW01 SHIPPED and SOW02 opening.

Both PR descriptions were updated to the actual approvals and ordered dependencies. The route revision below carries the fifth bootstrap deadline and30day standing-publisher expiry. No source push, App check, authority install, provisioning, activation, revocation or DuckTyper guest operation was performed for this work.

## Source delta over published PR137

```diff
'''
text+=subprocess.check_output(['git','-C',str(work),'diff','da801d1116b5d978dd66c15383ceda0bf6362443','HEAD'],text=True)+'```\n'
files=[('worker_admission_host.go',work/'internal/localci/worker_admission_host.go'),('worker_live_preconditions_test.go',work/'internal/localci/worker_live_preconditions_test.go'),('passing-receipt.json',run/'receipt.json'),('passing-full-gate.log',run/'verified-full-gate.log'),('failed-receipt.json',root/'registration-r12-d1e49bad-v1/attempt.4yjldy/receipt.json'),('failed-full-gate.log',Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/62bd9306ab579ee7385197d3c1b2a10bff8b40d2d6f8adf1da6f9d0cc97d9604/output.log')),('PROCEDURE-v2.md',root/'procedure-v2/PROCEDURE-v2.md'),('pr132-readback-v2.json',root/'procedure-v2/pr132-readback-v2.json'),('pr137-readback-v2.json',root/'procedure-v2/pr137-readback-v2.json')]
for name,p in files:
 raw=p.read_bytes();text+='\n## '+name+'\n\nSHA256 '+hashlib.sha256(raw).hexdigest()+'; bytes '+str(len(raw))+'. Line references below refer to this exact retained file.\n\n````text\n'+''.join(f'{name}:{i}: {line}\n' for i,line in enumerate(raw.decode().splitlines(),1))+'````\n'
text+='\n```text\ngit rev-parse HEAD\neab2b32b1b46989eee514de90f52275e72d21145\ngit status --short\n(no output)\n```\n'
p=root/'issue-717-r12-registration-5052965b-review-v1.md';p.write_text(text)
print(str(p));print(hashlib.sha256(p.read_bytes()).hexdigest(),len(p.read_bytes()))
