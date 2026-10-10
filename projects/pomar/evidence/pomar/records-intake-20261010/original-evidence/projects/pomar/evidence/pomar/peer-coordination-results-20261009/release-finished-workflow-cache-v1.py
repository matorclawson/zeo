from pathlib import Path
import subprocess,json,hashlib,shutil,datetime,os
p=Path(__file__).resolve().parent;c=p.parents[1];cache=p/'workflow/host/.build';backup=c.parent/('peer-coordination-native-preservation-'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'));assert shutil.disk_usage(c).free>1024**3
assert '=== make verify GREEN ===' in (p/'workflow-native.log').read_text();assert subprocess.check_output(['git','-C',str(p/'workflow'),'rev-parse','HEAD']).decode().strip()=='f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67';assert not subprocess.check_output(['git','-C',str(p/'workflow'),'status','--porcelain']);assert cache.is_dir() and not cache.is_symlink();assert cache.resolve().is_relative_to(p)
# Existing complete source bundle independently verified at the interim seal.
source=c.parent/'peer-coordination-preservation-20261009T042209Z/public-source.bundle';assert source.is_file()
logs=['workflow-native.log','manager-native.log','workflow-focused.log','manager-socket-stress.log','native-peer-feedback.log','feedback-native-qualification.json','manager-local-qualification.json']
backup.mkdir(mode=0o700)
for n in logs:shutil.copy2(p/n,backup/n);(backup/n).chmod(0o600);assert (backup/n).read_bytes()==(p/n).read_bytes()
check=subprocess.run(['/usr/sbin/lsof','-nP','+D',str(cache)],capture_output=True,text=True,timeout=30);assert check.returncode==1 and not check.stdout and not check.stderr,check.stderr
before=int(subprocess.check_output(['/usr/bin/du','-sk',str(cache)]).decode().split()[0])*1024
outputs=[]
for n in ['out/Products/Debug/pomar-host']:
 f=cache/n
 if f.is_file():outputs.append({'path':str(f),'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest(),'retention':'reproducible from complete source; no operational reference to this workflow binary'})
receipt={'observed_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'source_bundle':str(source),'source_bundle_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'source_head':'f8ac76ea3e53d0bf45e931ca04c26b0cc0474e67','completed_logs_private_backup':str(backup),'cache':str(cache),'allocated_before_bytes':before,'open_file_check':'lsof exit1, empty stdout/stderr','retained':'source, all private records/provider state; manager build and shared Go cache still needed by queued jobs','outputs':outputs}
shutil.rmtree(cache);assert not cache.exists();receipt['allocated_after_bytes']=0;receipt['released_allocated_bytes']=before
(p/'workflow-cache-release.json').write_text(json.dumps(receipt,indent=2)+'\n');shutil.copy2(p/'workflow-cache-release.json',backup/'workflow-cache-release.json')
entries=[]
for f in sorted(backup.iterdir()):f.chmod(0o600);entries.append({'path':f.name,'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()})
(backup/'manifest.json').write_text(json.dumps(entries,indent=2)+'\n');(backup/'manifest.json').chmod(0o600)
for e in entries:assert hashlib.sha256((backup/e['path']).read_bytes()).hexdigest()==e['sha256']
(backup/'SEAL.json').write_text(json.dumps({'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'manifest_sha256':hashlib.sha256((backup/'manifest.json').read_bytes()).hexdigest(),'files':len(entries),'bytes':sum(e['bytes'] for e in entries),'source_recovery':'retain the complete independently verified source bundle named in workflow-cache-release.json; this supplement is logs/retention evidence only'},indent=2)+'\n');(backup/'SEAL.json').chmod(0o600)
print(json.dumps(receipt,indent=2));print((backup/'SEAL.json').read_text())
