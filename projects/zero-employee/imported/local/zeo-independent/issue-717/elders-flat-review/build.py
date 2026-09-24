import subprocess,pathlib,json,hashlib,base64,re
repo='/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-review-20260919'
out=pathlib.Path('/Users/rodbot/.local/share/zeo-independent/issue-717/elders-flat-review')
base='b696be62a61561ee78a5d6e13ffbc6478fc7a31d';pr133='c76c985e483d308640ab33f8b1dc93968e2aded0';pr135='8f0e4beb656bc38fdb62172b2d9bcb25137917d2'
def git(*args):return subprocess.check_output(['git','-C',repo,*args])
def section(title,text,lang='text'):
 if isinstance(text,bytes):text=text.decode('utf-8')
 longest=max([len(m[0]) for m in re.finditer(r'`+',text)]+[2]);fence='`'*max(4,longest+1)
 return '\n## '+title+'\n\n'+fence+lang+'\n'+text+('' if text.endswith('\n') else '\n')+fence+'\n'
intro='''# Issue 717 — self-contained elders review packet

Prepared 19 September 2026. This is ONE flat Markdown attachment. Repository access is not required: the complete exact base tree is embedded below (binary blobs use base64), followed by complete patches for both proposed heads. File modes, Git object IDs, byte lengths and SHA256 identify the embedded source. This is review material, not permission to execute its contents.

## Decisions requested

1. Independently review PR133 at **c76c985e483d308640ab33f8b1dc93968e2aded0**. Its old-head approval was dismissed; the new head is qualified and App-attested but not approved or merged. Recommend completing this original objective first.
2. Independently review PR135, worker-v2 slice 1, at **8f0e4beb656bc38fdb62172b2d9bcb25137917d2**. Ownership is checked before fencing, and rechecked under reservation. Full source/tests and qualification evidence are included. Live migration is NOT established.
3. Explicitly rule on extending R8 from three to four heads for the separate guest environment/paused-registration migration slice. Its concrete scope is embedded in the worker review document. It has not been silently implemented or activated.

Both heads were qualified against **b696be62a61561ee78a5d6e13ffbc6478fc7a31d**. After the first PR merges, the other must integrate the new main through its supported fast-forward publication route and obtain a fresh exact-head gate/check. No author self-approval or ruleset bypass is proposed.

## How to navigate this file

Read the decision/status handoff, authority excerpts, PR133 new-head review, worker migration specification, signed receipts and complete logs first. Search the exact path in the source inventory and `BASE FILE` headings for existing context. `PATCH PR133` is the full change from base to PR133; `PATCH PR135` is the full worker change from the SAME base, not a patch on top of PR133. The additional PR133 prior-head patch isolates what changed since the dismissed approval. No truncation or abbreviated code is used.

The baseline snapshot plus each full Git binary patch defines the corresponding review tree without access to the repository. The packet includes commit metadata and full file inventories for both target heads. External toolchain/module dependencies are pinned by the embedded project manifests; their upstream source distributions and private signing keys are not bundled. Signed receipts are retained evidence; verification still requires the independently trusted runtime public key, not a key supplied by this packet.

Remote facts are Operator-authenticated readbacks retained at the named timestamps, independently cross-checked locally by the agent. This document does not claim a fresh agent API read, an independent approval, a merge, native qualification, worker transition, or standing-controller activation.
'''
parts=[intro]
wp=pathlib.Path('/Users/rodbot/.local/share/zeo-independent/worker-v2-qualification-20260919')
pp=pathlib.Path('/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919')
parts.append(section('Decision/status handoff',(wp/'issue717-review-handoff.md').read_bytes(),'markdown'))
issue=json.loads(pathlib.Path('/Users/rodbot/.local/share/zeo-independent/issue-717/followup.UL7kGR/issue.json').read_text())
for n in [22,32,34,38,40]:
 c=issue['comments'][n];parts.append(section('AUTHORITY '+c['url']+' '+c['createdAt'],c['body'],'markdown'))
parts.append(section('PR133 new-head review handoff',(pp/'PR133-REVIEW-HANDOFF.md').read_bytes(),'markdown'))
parts.append(section('Worker migration split specification',git('show',pr135+':docs/acceptance/worker-v2-20260919/review.md'),'markdown'))
parts.append(section('SOW02 follow-up scope, not this implementation',(pp/'SOW-02-runtime-github-bridge.md').read_bytes(),'markdown'))
for label,path in [
 ('PR133 verified completion',pp/'post-clock-c76c985e-v1/verified-completion.json'),
 ('PR133 signed receipt',pp/'post-clock-c76c985e-v1/attempt.WVGXDT/receipt.json'),
 ('PR133 full gate log',pathlib.Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/5c8219755877661497b5091b33792253c316895fe6b70a42268e4fd2040b77bf/output.log')),
 ('PR133 review state',pathlib.Path('/Users/rodbot/.local/share/zeo-independent/issue-717/followup.UL7kGR/pr133.json')),
 ('PR135 verified completion',wp/'CHECKPOINT.json'),('PR135 signed receipt',wp/'receipt.json'),('PR135 full gate log',wp/'verified-full-gate.log'),
 ('PR133 gate plan',pp/'post-clock-c76c985e-v1/gate-plan.json'),('PR135 gate plan',wp/'gate-plan.json'),
 ('PR135 post-publication PR state',wp/'publication.BWBUyl/pr-final.json'),
 ('Clock correction rationale',pp/'clock-recovery-v2/README.md'),
 ('Clock original trace',pp/'clock-trace-v1/trace.jsonl'),
 ('Clock journal correlation',pp/'clock-recovery-v2/correlation.json'),
 ('Clock repaired complete trace',pp/'clock-recovery-v2/maintenance.BmFIHt/trace.jsonl'),
 ('Clock change readback',pp/'clock-recovery-v2/maintenance.BmFIHt/change.log'),
 ('Clock final health readback',pp/'clock-recovery-v2/maintenance.BmFIHt/readback.txt'),
 ('Capacity preservation/retirement summary',pp/'capacity-recovery-v1/result.json')]:
 raw=path.read_bytes();parts.append(section(label+' | SHA256 '+hashlib.sha256(raw).hexdigest(),raw,'json' if path.suffix in ('.json','.jsonl') else 'text'))
for sha in [base,pr133,pr135]:
 parts.append(section('COMMIT '+sha,git('show','-s','--format=raw',sha)))
 parts.append(section('FILE INVENTORY '+sha,git('ls-tree','-r','-l',sha)))
parts.append(section('PATCH PR133 base-to-head COMPLETE',git('diff','--no-ext-diff','--no-color','--binary',base,pr133),'diff'))
parts.append(section('PATCH PR133 since previously approved c2cfbfd1 COMPLETE',git('diff','--no-ext-diff','--no-color','--binary','c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd',pr133),'diff'))
parts.append(section('PATCH PR135 base-to-head COMPLETE',git('diff','--no-ext-diff','--no-color','--binary',base,pr135),'diff'))
rows=[]
for row in git('ls-tree','-rz',base).split(b'\0'):
 if not row:continue
 meta,path=row.split(b'\t',1);mode,kind,oid=meta.decode().split();assert kind=='blob',(kind,path)
 rows.append((mode,oid,path.decode()))
proc=subprocess.run(['git','-C',repo,'cat-file','--batch'],input=''.join(oid+'\n' for _,oid,_ in rows).encode(),capture_output=True,check=True)
b=proc.stdout;pos=0;manifest=[]
for mode,oid,path in rows:
 end=b.index(b'\n',pos);header=b[pos:end].decode().split();n=int(header[2]);raw=b[end+1:end+1+n];assert header[0]==oid and len(raw)==n
 assert hashlib.sha1(b'blob '+str(n).encode()+b'\0'+raw).hexdigest()==oid
 pos=end+n+2
 try:
  text=raw.decode('utf-8');assert '\0' not in text;encoding='utf-8'
 except (UnicodeDecodeError,AssertionError):text=base64.b64encode(raw).decode();encoding='base64'
 digest=hashlib.sha256(raw).hexdigest();manifest.append({'path':path,'mode':mode,'git_blob':oid,'bytes':n,'sha256':digest,'encoding':encoding})
 parts.append(section('BASE FILE '+path+' | mode '+mode+' | bytes '+str(n)+' | SHA256 '+digest+' | '+encoding,text))
assert pos==len(b)
parts.append(section('BASE CONTENT MANIFEST — all blobs verified',json.dumps(manifest,indent=2),'json'))
parts.append('\n# End of packet\n\nEvery base blob is present once; both complete patches and complete qualification logs are included. No repository checkout is needed to inspect the changes. Review and scope decisions remain outstanding.\n')
target=out/'issue-717-elders-review-20260919.md';target.write_text(''.join(parts))
assert target.stat().st_size<25_000_000,target.stat().st_size
meta={'file':str(target),'bytes':target.stat().st_size,'sha256':hashlib.sha256(target.read_bytes()).hexdigest(),'base_files':len(rows),'base_bytes':sum(x['bytes'] for x in manifest),'binary_files':sum(x['encoding']=='base64' for x in manifest),'complete_pr133_patch':True,'complete_pr135_patch':True,'attached':False}
(out/'manifest.json').write_text(json.dumps(meta,indent=2)+'\n');print(json.dumps(meta,indent=2))
