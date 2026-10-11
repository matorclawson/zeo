from pathlib import Path
import subprocess,json,hashlib,shutil,tempfile,datetime
p=Path(__file__).resolve().parent;c=p.parents[1];root=c.parent;r=c/'org-pomar';b=root/'peer-coordination-preservation-20261009T042209Z'
assert shutil.disk_usage(c).free>5*1024**3;assert not b.exists();b.mkdir(mode=0o700)
g=c/'tmp/integration-20261007T0230Z/normal-interfaces-20261008/source.git'
subprocess.run(['git','--git-dir='+str(g),'bundle','create',str(b/'public-source.bundle'),'refs/heads/pomar-codex/review-dispatch-20261009','refs/heads/pomar-codex/manager-socket-ready-20261009','refs/remotes/recovery/pr92-20261009','refs/remotes/recovery/pr93-20261009'],check=True,capture_output=True)
with tempfile.TemporaryDirectory(dir=c/'tmp') as td:
 subprocess.run(['git','clone','--no-checkout',str(b/'public-source.bundle'),td],check=True,capture_output=True);subprocess.run(['git','-C',td,'fsck','--full','--strict'],check=True,capture_output=True)
 for n in ('workflow','manager','pr92','pr93'):
  sha=subprocess.check_output(['git','-C',str(p/n),'rev-parse','HEAD'],text=True).strip();assert not subprocess.check_output(['git','-C',str(p/n),'status','--porcelain'])
  for line in subprocess.check_output(['git','-C',str(p/n),'ls-tree','-rz',sha]).split(b'\0'):
   if not line:continue
   meta,name=line.split(b'\t');_,kind,oid=meta.split()
   if kind==b'blob':assert subprocess.check_output(['git','-C',td,'cat-file','blob',oid.decode()])==subprocess.check_output(['git','--git-dir='+str(g),'cat-file','blob',oid.decode()])
head=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD'],text=True).strip();assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain'])
subprocess.run(['git','-C',str(r),'bundle','create',str(b/'records-since-b3e94dc5.bundle'),'HEAD','^b3e94dc506b1e2aad435b02423a14597564f04ef'],check=True,capture_output=True)
base=root/'runner-completion-preservation-20261007T164249Z/org-pomar';chain=[root/'peer-corrections-preservation-20261008T172335Z/records-supplement/org-pomar-through-2ec09944.bundle',root/'peer-corrections-preservation-20261008T172335Z/records-late-peer/org-pomar-terminal-through-971b3467.bundle',root/'peer-implementation-preservation-20261008T2240Z/records-delta/org-pomar-through-da709927.bundle',root/'peer-followup-late-preservation-20261008T233030Z/org-pomar-through-58b35dd7.bundle',root/'peer-elders-preservation-20261009T032550Z/records-since-58b35dd7.bundle',b/'records-since-b3e94dc5.bundle']
with tempfile.TemporaryDirectory(dir=c/'tmp') as td:
 subprocess.run(['git','clone','--no-hardlinks','--no-checkout',str(base),td],check=True,capture_output=True);assert not Path(td,'.git/objects/info/alternates').exists()
 for f in chain:
  sha=subprocess.check_output(['git','bundle','list-heads',str(f)],text=True).splitlines()[0].split()[0];subprocess.run(['git','-C',td,'-c','gc.auto=0','fetch','--no-tags',str(f),sha+':refs/heads/recovered'],check=True,capture_output=True)
 assert subprocess.check_output(['git','-C',td,'rev-parse','refs/heads/recovered'],text=True).strip()==head
 fr=subprocess.run(['git','-C',td,'fsck','--full'],capture_output=True,text=True);(b/'private-recovery-fsck.json').write_text(json.dumps({'exit':fr.returncode,'stdout':fr.stdout,'stderr':fr.stderr},indent=2)+'\n');fr.check_returncode()
 names=subprocess.check_output(['git','-C',str(r),'diff','--name-only','b3e94dc506b1e2aad435b02423a14597564f04ef',head],text=True).splitlines()
 for n in names:assert subprocess.check_output(['git','-C',td,'show',head+':'+n])==(r/n).read_bytes()
(b/'verification.json').write_text(json.dumps({'records_head':head,'base':str(base),'ordered_chain':[{'path':str(f),'sha256':hashlib.sha256(f.read_bytes()).hexdigest()} for f in chain],'new_record_files_verified':len(names),'public':'independent complete bundle strict fsck and all four heads tracked blobs exact','private':'independent no-hardlinks base plus retained chain only; full fsck; every added file exact','active_writers':'two own normal-lock waiters; changing native logs/caches excluded; qualification NOT_DONE'},indent=2)+'\n')
files=b/'records';files.mkdir()
for f in p.iterdir():
 if f.is_file() and f.suffix in ('.py','.json','.txt','.go','.sh'):shutil.copy2(f,files/f.name)
# Completed small JS log is stable; native logs are still active and deliberately excluded.
shutil.copy2(p/'workflow-focused.log',files/'workflow-focused.log')
for n in ('workflow','manager','pr92','pr93'):
 d=b/'worktree-metadata'/n;d.mkdir(parents=True);shutil.copy2(p/n/'.git',d/'original-git-link.txt');gd=Path(subprocess.check_output(['git','-C',str(p/n),'rev-parse','--absolute-git-dir'],text=True).strip());shutil.copytree(gd,d/'admin')
(b/'RESTORE.txt').write_text('INTERIM SOURCE/RECORD RECOVERY; native jobs remain queued. Clone public-source.bundle into a new private path; recreate worktrees from commits, never execute archived absolute .git links. Private records are incremental: retain independently complete base plus ALL ordered bundles in verification.json. Clone base with no hardlinks, fetch chain in order to recovered, then checkout records_head. Independent full fsck/new bytes verified. Cache/image/provider state excluded; changing native logs intentionally not copied and pending checks are not PASS. Prior seals unchanged. No startup scripts executed automatically from backup.\n')
entries=[]
for f in sorted(b.rglob('*')):
 if f.is_file():f.chmod(0o600);entries.append({'path':str(f.relative_to(b)),'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()})
for d in b.rglob('*'):
 if d.is_dir():d.chmod(0o700)
(b/'manifest.json').write_text(json.dumps(entries,indent=2)+'\n');(b/'manifest.json').chmod(0o600)
for e in entries:assert hashlib.sha256((b/e['path']).read_bytes()).hexdigest()==e['sha256']
(b/'SEAL.json').write_text(json.dumps({'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'manifest_sha256':hashlib.sha256((b/'manifest.json').read_bytes()).hexdigest(),'files':len(entries),'bytes':sum(x['bytes'] for x in entries),'qualification':'PENDING; changing logs excluded'},indent=2)+'\n');(b/'SEAL.json').chmod(0o600);print(b);print((b/'SEAL.json').read_text())
