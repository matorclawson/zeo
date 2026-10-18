from pathlib import Path
import subprocess,os,json,shutil,hashlib,datetime
w=Path(__file__).resolve().parent;c=w.parents[1];r=c.parent
assert shutil.disk_usage(r).free > 2*(1<<30)
d=r/('continuation-preservation-20261014T'+datetime.datetime.now(datetime.timezone.utc).strftime('%H%M%SZ'));d.mkdir(mode=0o700)
src=c/'tmp/continuation-20261013/catalogue-source';org=c/'org-pomar'
heads={str(p):subprocess.check_output(['git','-C',str(p),'rev-parse','HEAD']).decode().strip() for p in [src,org,w/'provider-source',w/'charter-public-source',w/'charter-source']}
for repo,target in [(src,d/'source.git'),(org,d/'records.git')]:
 subprocess.check_call(['/bin/cp','-cR',str(repo/'.git'),str(target)])
 target.chmod(0o700)
 assert (repo/'.git/HEAD').stat().st_ino != (target/'HEAD').stat().st_ino
 assert not (target/'objects/info/alternates').exists()
 subprocess.check_call(['git','--git-dir='+str(target),'fsck','--full'],stdout=(d/(target.name+'-fsck.log')).open('w'),stderr=subprocess.STDOUT)
# Preserve complete checked-out source plus linked-worktree pointer and dirty files,
# excluding ignored reproducible build caches. Full Git objects above hold all records.
repos=[src,w/'provider-source',w/'charter-public-source',w/'charter-source',c/'tmp/continuation-20261013/provider-source']
for i,repo in enumerate(repos):
 out=d/('source-worktree-'+str(i));out.mkdir(mode=0o700)
 files=subprocess.check_output(['git','-C',str(repo),'ls-files','-z','--cached','--others','--exclude-standard']).split(b'\0')
 for raw in files:
  if not raw:continue
  rel=raw.decode();p=repo/rel;q=out/rel;q.parent.mkdir(parents=True,exist_ok=True)
  if p.is_symlink():q.symlink_to(os.readlink(p))
  elif p.is_file():shutil.copy2(p,q)
 if (repo/'.git').is_file():shutil.copy2(repo/'.git',out/'.git')
 (out/'ORIGINAL.json').write_text(json.dumps({'worktree':str(repo),'head':subprocess.check_output(['git','-C',str(repo),'rev-parse','HEAD']).decode().strip(),'status':subprocess.check_output(['git','-C',str(repo),'status','--porcelain']).decode()},indent=2)+'\n')
# Unique task files only; no new image/payload/node/cache copies.
ev=d/'task-evidence';ev.mkdir(mode=0o700)
for p in w.iterdir():
 if p.is_file() and p.suffix in ['.txt','.json','.py','.log','.md','.index']:shutil.copy2(p,ev/p.name)
for name in ['install-review','install-review-v3','install-product-source-6e13']:shutil.copytree(w/name,ev/name)
# Independent restore checks, then release generated verification copies.
v=d/'restore-check';v.mkdir(mode=0o700)
subprocess.check_call(['git','clone','--no-hardlinks','--branch','pomar/provider-fences-20261014',str(d/'source.git'),str(v/'source')],stdout=(d/'source-restore.log').open('w'),stderr=subprocess.STDOUT)
subprocess.check_call(['git','-C',str(v/'source'),'fsck','--full'],stdout=(d/'source-restore-fsck.log').open('w'),stderr=subprocess.STDOUT)
assert subprocess.check_output(['git','-C',str(v/'source'),'rev-parse','HEAD']).decode().strip()==heads[str(w/'provider-source')]
for name in subprocess.check_output(['git','-C',str(w/'provider-source'),'ls-files']).decode().splitlines():
 assert (v/'source'/name).read_bytes()==(w/'provider-source'/name).read_bytes()
subprocess.check_call(['/bin/cp','-cR',str(d/'records.git'),str(v/'records.git')])
subprocess.check_call(['git','--git-dir='+str(v/'records.git'),'fsck','--full'],stdout=(d/'records-restore-fsck.log').open('w'),stderr=subprocess.STDOUT)
new=subprocess.check_output(['git','-C',str(org),'diff','--name-only','90f460bc4ce3573a93822f887b9966de9f2e9510','HEAD']).decode().splitlines()
for name in new:
 assert subprocess.check_output(['git','--git-dir='+str(v/'records.git'),'show','HEAD:'+name])==(org/name).read_bytes()
shutil.rmtree(v)
for repo,head in heads.items():assert subprocess.check_output(['git','-C',repo,'rev-parse','HEAD']).decode().strip()==head
manifest=[]
for p in sorted(d.rglob('*')):
 if p.is_file() and not p.is_symlink():manifest.append({'path':str(p.relative_to(d)),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'bytes':p.stat().st_size})
(d/'SHA256SUMS').write_text(''.join(x['sha256']+'  '+x['path']+'\n' for x in manifest))
receipt={'backup':str(d),'heads':heads,'source_full_git':'PASS complete objects/refs/indexes/logs/worktree metadata','records_full_git':'PASS APFS independent clone, not hard links/alternates','source_independent_clone_fsck_and_all_tracked_bytes':'PASS','records_independent_clone_fsck_and_new_record_bytes':'PASS','input_heads_stable':'PASS','files':len(manifest),'logical_bytes':sum(x['bytes'] for x in manifest),'retention':'own generated restore copies released after PASS; Go/Swift/images and previously backed unchanged payloads excluded'}
(d/'SEAL.json').write_text(json.dumps(receipt,indent=2)+'\n');(w/'preservation-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt))
