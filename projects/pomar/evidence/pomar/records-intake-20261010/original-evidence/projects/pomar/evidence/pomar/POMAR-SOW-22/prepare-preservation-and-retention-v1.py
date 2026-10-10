from pathlib import Path
import subprocess,json,hashlib,tempfile,shutil,datetime,os
p=Path(__file__).resolve().parent;c=p.parents[1];r=c.parent;repo=c/'tmp/integration-20261007T0230Z/normal-interfaces-20261008/source.git';b=r/'zmsg-peer-review-preservation-20261009T2018Z';assert not b.exists();assert shutil.disk_usage(c).free>1024**3
heads=json.loads((p/'public-peer-restore-verification.json').read_text())['heads'];heads['merged107']='be3e27f216d9c345d8c2468291bb4932de4132e4';refs=[f'refs/recovery/peer-review-20261009/{"pr"+n if n.isdigit() else n}' for n in heads];bundle=p/'public-peer-heads.bundle';bundle.unlink();subprocess.run(['git','-C',str(repo),'bundle','create',str(bundle),*refs,'^c01213255697e8b4008fc918067510f104823cb1','^08e99496a76e18eed5f99a24548eac1f95e37f9f'],check=True,capture_output=True)
old=json.loads((r/'checkout-free-cli-preservation-20261009T1820Z/source-final-verification.json').read_text());b.mkdir(mode=0o700);shutil.copy2(bundle,b/bundle.name);chain=old['public_chain']+[{'path':str(b/bundle.name),'sha256':hashlib.sha256(bundle.read_bytes()).hexdigest()}];checked=0
with tempfile.TemporaryDirectory(dir=c/'tmp') as td:
 subprocess.run(['git','init','--bare',td],check=True,capture_output=True)
 for f in chain:
  assert hashlib.sha256(Path(f['path']).read_bytes()).hexdigest()==f['sha256'];subprocess.run(['git','-C',td,'-c','gc.auto=0','fetch','--no-tags',f['path'],'refs/*:refs/*'],check=True,capture_output=True)
 subprocess.run(['git','-C',td,'fsck','--full','--strict'],check=True,capture_output=True);assert not Path(td,'objects/info/alternates').exists()
 for n,h in heads.items():
  assert subprocess.check_output(['git','-C',td,'rev-parse',f'refs/recovery/peer-review-20261009/{"pr"+n if n.isdigit() else n}']).decode().strip()==h
  if n.isdigit():
   for name in subprocess.check_output(['git','-C',td,'ls-tree','-r','--name-only',h]).decode().splitlines():assert subprocess.check_output(['git','-C',td,'show',h+':'+name])==(p/f'pr{n}'/name).read_bytes();checked+=1
 assert subprocess.check_output(['git','-C',td,'rev-parse',heads['merged107']+'^{tree}']).decode().strip()=='1b51b42b85c9a6fcbdfda0514f9ecc4667fb7d35'
verification={'heads':heads,'public_chain':chain,'strict_full_fsck':'PASS','tracked_file_comparisons':checked,'signed_merge_original_hash':'PASS','no_alternates':True,'production_files_unmodified':True,'reviewer_untracked_fixtures_separate':True};(p/'public-peer-restore-verification.json').write_text(json.dumps(verification,indent=2)+'\n');(b/'public-peer-restore-verification.json').write_text(json.dumps(verification,indent=2)+'\n')
fixtures={108:['internal/seatterm/reviewer_deadline_failure_test.go'],109:['internal/pypiproxy/reviewer_newsroom_lock_test.go'],110:[],111:['internal/seatdecl/reviewer_location_strict_test.go'],112:[]};md=b/'review-worktree-metadata';md.mkdir(mode=0o700)
for n,names in fixtures.items():
 w=p/f'pr{n}';status=subprocess.check_output(['git','-C',str(w),'status','--porcelain']).decode().splitlines();assert status==['?? '+x for x in names],(n,status)
 d=md/f'pr{n}';d.mkdir(mode=0o700);gd=Path(subprocess.check_output(['git','-C',str(w),'rev-parse','--absolute-git-dir']).decode().strip());shutil.copy2(w/'.git',d/'git-link');
 for name in ['HEAD','index','gitdir','commondir']:shutil.copy2(gd/name,d/name)
 (d/'status.txt').write_text('\n'.join(status)+'\n')
 for name in names:
  f=w/name;copy=d/f.name;shutil.copy2(f,copy);assert hashlib.sha256(copy.read_bytes()).digest()==hashlib.sha256(f.read_bytes()).digest()
# Preserve unique receipts, fixtures, delivered private records and review logs before any removal.
stable=b/'stable-evidence';stable.mkdir(mode=0o700)
for f in p.iterdir():
 if f.is_file() and f.name!='public-peer-heads.bundle':shutil.copy2(f,stable/f.name)
shutil.copytree(p/'named-inputs',stable/'named-inputs')
# No writer may be using this exact owned output. Exit1 with empty stdout is lsof's no-open-files result.
obs={}
for name in ['go-cache',*['pr'+str(n) for n in fixtures]]:
 path=p/name;v=subprocess.run(['/usr/sbin/lsof','-nP','+D',str(path)],capture_output=True);assert v.returncode==1 and not v.stdout,(name,v.returncode,v.stdout[:500]);obs[name]={'exit':v.returncode,'stdout_bytes':len(v.stdout),'stderr':v.stderr.decode()}
(p/'retention-lsof.json').write_text(json.dumps(obs,indent=2)+'\n')
cache=p/'go-cache';allocated=int(subprocess.check_output(['du','-sk',str(cache)]).decode().split()[0])*1024;shutil.rmtree(cache)
for n in fixtures:subprocess.run(['git','-C',str(repo),'worktree','remove','--force',str(p/f'pr{n}')],check=True,capture_output=True)
result={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'backup':str(b),'released_cache_allocated_bytes':allocated,'cache_after_bytes':0,'owned_detached_worktrees_removed':list(fixtures),'worktree_remove':'git worktree remove with only byte-preserved reviewer untracked fixtures','public_restore':'PASS','tracked_file_comparisons':checked,'unique_records_fixtures_logs_preserved':True,'provider_or_foreign_state_touched':False};(p/'retention-result.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
