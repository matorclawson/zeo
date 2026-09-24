import fcntl, hashlib, json, os, pathlib, shutil, subprocess, tarfile

os.umask(0o077)
root = pathlib.Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911')
packet = pathlib.Path('/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/capacity-recovery-v1')
archive = pathlib.Path('/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/pr133-capacity-recovery-20260919')
zeo = '/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64'
colima = '/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
helper_sha = '7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455'
helper = '/home/rodbot.guest/.local/lib/zeo-ci-guest/'+helper_sha+'/zeo-ci-guest'
ids = [
 'cade32e5cb3599d327cb947621d2a290e841bd0b375d95c5bc1726eeb8531151',
 '5a6985f8eecf0e68016f5c63cbb184cd71f675f196f21aa126d65d53272a5682',
 '6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca',
 '2d0c00405c9ffc3177e2b78e865dfbdcc1f4d4edbd80712157e41e66e2c1d14b',
 '7125c08f63736d53fb83edf69883792967aef5bde91836d8aaaccf4921dd8324',
]
def digest(path):
 with open(path,'rb') as f:
  h=hashlib.sha256()
  for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
 return h.hexdigest()
def run(args, timeout=30):
 return subprocess.run(args,check=True,capture_output=True,timeout=timeout).stdout
def guest(script):
 return run([colima,'ssh','--profile','zeoci','--','sh','-c',script])
def available():
 return int(guest('set -eu; test -z "$(docker ps -q)"; df -Pk "$HOME/zeo-ci-jobs"').splitlines()[-1].split()[3])
assert digest(zeo)=='98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8'
assert digest(colima)=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
assert guest('sha256sum '+helper).decode().split()[0]==helper_sha
assert pathlib.Path('/Volumes/AIPEMedia1').is_mount()
assert shutil.disk_usage('/Volumes/AIPEMedia1').free>2*1024**3
archive.mkdir(exist_ok=False)
results=[]
for id in ids:
 before=available()
 if before>=1310720: break
 d=root/'local-ci/requests'/id
 assert not (d/'retirement.json').exists() and not (d/'retirement-intent.json').exists()
 out=archive/id;out.mkdir()
 with open(d/'run.lock','r+b') as lock:
  fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
  raw=run([zeo,'ci','local','receipt','--runtime-root',str(root),'--id',id])
  r=json.loads(raw)
  assert r['request']['id']==id and r['request']['repository']=='rodriveracom/zero-employee'
  assert r['state'] in ('PASSED','FAILED') and r['exit_code'] is not None
  (out/'verified-receipt.json').write_bytes(raw)
  for f in d.iterdir():
   assert not f.is_symlink() and f.is_file(), str(f)
   if f.name!='run.lock': shutil.copy2(f,out/f.name)
  plan=root/'local-ci/plans'/(r['request']['plan_id']+'.json')
  shutil.copy2(plan,out/'plan.json')
  assert digest(out/'source.bundle')==r['request']['source_digest']
  assert digest(out/'output.log')==r['log_digest']
  with open(out/'guest-workspace.tar.gz','xb') as f:
   subprocess.run([colima,'ssh','--profile','zeoci','--','tar','--numeric-owner','-C','/home/rodbot.guest/zeo-ci-jobs','-czf','-','--',id],stdout=f,stderr=subprocess.PIPE,check=True,timeout=120)
   f.flush();os.fsync(f.fileno())
  members={}
  with tarfile.open(out/'guest-workspace.tar.gz','r:gz') as tar:
   for entry in tar:
    assert entry.name==id or entry.name.startswith(id+'/')
    if entry.isfile():
     f=tar.extractfile(entry);h=hashlib.sha256()
     for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
     members[entry.name]={'size':entry.size,'sha256':h.hexdigest()}
   assert members[id+'/source.bundle']['sha256']==r['request']['source_digest']
   assert tar.extractfile(id+'/outcome').read().decode().strip()==str(r['exit_code'])
  manifest={'request_id':id,'files':{f.name:digest(f) for f in out.iterdir() if f.is_file()},'guest_files':members,'state':'ARCHIVED_AND_REHASHED_BEFORE_RETIREMENT'}
  (out/'archive-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
  assert all(digest(out/name)==sha for name,sha in manifest['files'].items())
 # The supported controller reacquires run.lock and revalidates signed evidence.
 print('Verified complete archive; retiring',id,flush=True)
 (out/'retirement-dispatched.json').write_text(json.dumps({'id':id,'helper':helper,'sha256':helper_sha})+'\n')
 proc=subprocess.run([zeo,'ci','local','retire','--runtime-root',str(root),'--id',id,'--retirement-helper-binary',helper,'--retirement-helper-sha256',helper_sha],capture_output=True,timeout=210)
 (out/'retirement.stdout').write_bytes(proc.stdout);(out/'retirement.stderr').write_bytes(proc.stderr)
 assert proc.returncode==0, 'Supported retirement refused; reconcile before any retry: '+str(out)
 retired=json.loads(proc.stdout);assert retired['request_id']==id
 after=available()
 results.append({'id':id,'available_before_kib':before,'available_after_kib':after,'archive':str(out)})
 (packet/'result.json').write_text(json.dumps(results,indent=2)+'\n')
 print('Available staging KiB:',after,flush=True)
assert available()>=1310720,'Selected scope exhausted; retain hold, do not expand cleanup'
print('CAPACITY_RESTORED; qualification has not been dispatched',flush=True)
