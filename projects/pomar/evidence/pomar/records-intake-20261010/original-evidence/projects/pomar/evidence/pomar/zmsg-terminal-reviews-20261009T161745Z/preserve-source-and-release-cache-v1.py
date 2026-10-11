from pathlib import Path
import datetime,json,subprocess,hashlib,shutil,tempfile,os
p=Path(__file__).resolve().parent;c=p.parents[1];r=c.parent;b=r/'zmsg-coordination-preservation-20261009T161745Z';assert not b.exists();assert shutil.disk_usage(c).free>1024**3;b.mkdir(mode=0o700)
g=c/'tmp/integration-20261007T0230Z/normal-interfaces-20261008/source.git';head='dec51f49a4341b8aa0d64c331f314fd4ecd98a96';prior=r/'peer-coordination-result-preservation-20261009T0558Z/public-source.bundle';delta=b/'public-since-075e209b.bundle'
assert not subprocess.check_output(['git','-C',str(p/'pr106'),'status','--porcelain'])
subprocess.run(['git','-C',str(g),'bundle','create',str(delta),'refs/heads/pomar-codex/pr106-readonly-review','^075e209bdd09919e4e1579f472b1d51a070181cd'],check=True,capture_output=True)
with tempfile.TemporaryDirectory(dir=c/'tmp') as td:
 target=Path(td)/'public.git';subprocess.run(['git','clone','--bare','--no-hardlinks',str(prior),str(target)],check=True,capture_output=True)
 assert not (target/'objects/info/alternates').exists()
 subprocess.run(['git','-C',str(target),'-c','gc.auto=0','fetch','--no-tags',str(delta),head+':refs/heads/recovered'],check=True,capture_output=True)
 subprocess.run(['git','-C',str(target),'fsck','--full','--strict'],check=True,capture_output=True)
 names=subprocess.check_output(['git','-C',str(p/'pr106'),'ls-files','-z']).decode().split('\0');names=[x for x in names if x]
 for n in names:
  f=p/'pr106'/n;raw=os.readlink(f).encode() if f.is_symlink() else f.read_bytes();assert subprocess.check_output(['git','-C',str(target),'show',head+':'+n])==raw
 for n in (103,104,105):
  sha=json.loads((p/f'pr{n}.json').read_text())['head']['sha'];assert subprocess.check_output(['git','-C',str(target),'cat-file','-t',sha]).strip()==b'commit'
meta=b/'worktree-metadata';meta.mkdir(mode=0o700)
(meta/'linked-git-file.txt').write_bytes((p/'pr106/.git').read_bytes());admin=Path(subprocess.check_output(['git','-C',str(p/'pr106'),'rev-parse','--absolute-git-dir']).decode().strip())
for n in ['HEAD','index','commondir','gitdir']:
 if (admin/n).exists():shutil.copy2(admin/n,meta/n)
(meta/'ORIGIN.txt').write_text('Metadata is historical. Recover source through prior complete public-source.bundle plus this exact new delta, then recreate checkout/worktree paths. A linked .git file alone is not recoverability.\n')
logs=b/'completed-review-logs';logs.mkdir(mode=0o700)
for n in ['pr106-existing-focused.log','pr106-input-counterexample.log','pr106-input-counterexample-v2.log','pr103-source-binding-counterexample.log','native-focused-review.log','native-input-review-v2.log','focused-review-result.json','input-review-result-v2.json','seatterm-review-overlay-test.go','seatterm-review-overlay-test-v2.go','seat-up-review-overlay-test.go','review-overlay.json','review-overlay-v2.json']:shutil.copy2(p/n,logs/n)
proof={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'head':head,'prior_public_bundle':str(prior),'prior_sha256':hashlib.sha256(prior.read_bytes()).hexdigest(),'delta_sha256':hashlib.sha256(delta.read_bytes()).hexdigest(),'independent_full_strict_fsck':'PASS','tracked_checkout_files_byte_compared':len(names),'other_review_heads_present':[103,104,105],'originals_changed':False}
(b/'source-verification.json').write_text(json.dumps(proof,indent=2)+'\n');(p/'source-preservation-result.json').write_text(json.dumps({'backup':str(b),**proof},indent=2)+'\n')
cache=p/'go-cache';assert cache.is_dir() and not cache.is_symlink();allocated=sum(x.stat().st_blocks*512 for x in cache.rglob('*') if x.is_file());openfiles=subprocess.run(['/usr/sbin/lsof','+D',str(cache)],capture_output=True,text=True);assert openfiles.returncode==1 and not openfiles.stdout.strip() and not openfiles.stderr.strip()
assert 'released by pomar-zmsg-exact-review' in (p/'native-focused-review.log').read_text();assert 'released by pomar-zmsg-input-fixture-v2' in (p/'native-input-review-v2.log').read_text()
shutil.rmtree(cache)
release={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'path':str(cache),'allocated_bytes_before':allocated,'allocated_bytes_after':0,'open_files':'NONE_IN_COMPLETED_BOUNDED_OBSERVATION','retention_basis':'own completed reproducible Go cache; independent source/object/log recovery verified first','source_backup':str(b),'foreign_or_provider_state_removed':False};(p/'review-cache-release.json').write_text(json.dumps(release,indent=2)+'\n');print(json.dumps(proof));print(json.dumps(release))
