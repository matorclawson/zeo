from pathlib import Path
import subprocess,os,sys,json,hashlib,datetime,threading,time,re,socket
D=Path(__file__).parent
R=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104')
S=R/'ducktyper-dt-animationstudio'
NODEBIN=Path('/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin')
git=lambda *a:subprocess.check_output(['git','-C',str(S),*a],text=True).strip()
assert socket.gethostname().startswith('ENG-UK') and os.getuid()==503
assert git('rev-parse','HEAD')=='ac881f2eb547609cf2328d069419f5f9c9e796ec'
assert not git('status','--porcelain')
assert hashlib.sha256((NODEBIN/'node').read_bytes()).hexdigest()=='27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1'
assert not os.environ.get('DT_PRE_PUSH_BYPASS')
assert not os.environ.get('DT_HOST_LOCK_SKIP')
env=os.environ.copy();env.update(PATH=str(NODEBIN)+':/opt/homebrew/opt/make/libexec/gnubin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',SA_MEDIA_ROOT='/Users/rodbot/zeo/media-vault',SA_OUTPUT_ROOT=str(R/'runtime-provision-output'),DT_PUSH_GATE_DIR=str(D/'hook-store'))
env['SA_OUTPUT_ROOT']='/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output'
env.pop('TASK_POSTIZ_CALIBRATION',None);env.pop('NODE_OPTIONS',None);env.pop('TASK_POSTIZ_TRACE_PREFIX',None)
env['MAKEFLAGS']='SA_OUTPUT_ROOT='+env['SA_OUTPUT_ROOT']+' SA_MEDIA_ROOT='+env['SA_MEDIA_ROOT']
cmd=['git','-c','credential.helper=','-c','credential.helper=!gh auth git-credential','push','https://github.com/matorclawson/dt-animationstudio.git','refs/heads/ducktyper/mobile-ingestion-contract-20261104:refs/heads/ducktyper/mobile-ingestion-contract-20261104']
PUSH_REF='refs/heads/ducktyper/mobile-ingestion-contract-20261104'
EXPECTED='ac881f2eb547609cf2328d069419f5f9c9e796ec'
assert git('rev-parse','--verify',PUSH_REF)==EXPECTED
assert '/wip/' not in PUSH_REF
active=Path(git('rev-parse','--path-format=absolute','--git-path','hooks')).resolve()
assert active==(S/'.husky/_').resolve()
expected_hooks={'.husky/_/pre-push':('34fe496008be71d8fdd446b2cce81e4bb0406109c130eafc583fbd9fe33244e2',0o755),'.husky/_/h':('70200b200ca709b0622784f93839a5b2872333a917a09afddefd7dc2d8cdc680',0o644),'.husky/pre-push':('f54d435cee3db8b4c10afee4aed302303783447c5b90bfe7d22383cbd2a937e1',0o755),'.husky/pre-push.mjs':('8ff36d63950fe1e880898b30c77436539bfd00d4fbdd540c51e25542a5bc9fe6',0o644)}
hook_proof={}
for rel,(sha,mode) in expected_hooks.items():
 f=S/rel;assert f.is_file();assert hashlib.sha256(f.read_bytes()).hexdigest()==sha;assert f.stat().st_mode&0o777==mode
 hook_proof[rel]={'sha256':sha,'mode':oct(mode),'readable':os.access(f,os.R_OK),'executable':os.access(f,os.X_OK)}
assert os.access(active/'pre-push',os.X_OK) and os.access(S/'.husky/pre-push',os.X_OK)
assert env.get('HUSKY')!='0'
assert not (Path(env.get('XDG_CONFIG_HOME',str(Path.home()/'.config')))/'husky/init.sh').exists(),'UNINSPECTED_USER_HOOK_INIT'
assert not (D/'hook-store').exists(),'HOOK_STORE_NOT_FRESH'
login=subprocess.check_output(['gh','api','user','--jq','.login'],cwd=S,env=env,text=True).strip();assert login=='matorclawson'
remote_before=subprocess.run(['gh','api','repos/matorclawson/dt-animationstudio/git/ref/heads/ducktyper/mobile-ingestion-contract-20261104'],cwd=S,env=env,capture_output=True,text=True)
assert remote_before.returncode!=0 and '404' in remote_before.stderr+remote_before.stdout,'REMOTE_REF_ALREADY_EXISTS_OR_UNCERTAIN'
(D/'hook-preflight.json').write_text(json.dumps({'local_ref':PUSH_REF,'tip':EXPECTED,'active_hooks':str(active),'files':hook_proof,'user_init_absent':True,'fresh_hook_store':True,'github_actor':login,'remote_ref_absent':True,'authority':'msg-architect-msg-architect-ducktyper-a519-ingestion-schema-20261104'},indent=2)+'\n')
(D/'traces').mkdir()
r={'stage':'ENG_NORMAL_PUSH_FRESH_FULL_HOOK','host':socket.gethostname(),'uid':os.getuid(),'head':git('rev-parse','HEAD'),'tree':git('rev-parse','HEAD^{tree}'),'dirty_before':False,'started':datetime.datetime.now(datetime.timezone.utc).isoformat(),'node':subprocess.check_output([str(NODEBIN/'node'),'-v'],env=env,text=True).strip(),'npm':subprocess.check_output([str(NODEBIN/'npm'),'-v'],env=env,text=True).strip(),'source_mutations':0,'observer':'none; ordinary unmodified hook','command':cmd,'make_root_assignments':env['MAKEFLAGS'],'hook_path':git('config','--get','core.hooksPath'),'source_lock_sha256':hashlib.sha256((S/'package-lock.json').read_bytes()).hexdigest()}
stop=threading.Event()
def sampler():
 with (D/'host-samples.jsonl').open('w') as f:
  while not stop.is_set():
   a={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'monotonic':time.monotonic(),'loadavg':os.getloadavg(),'cores':os.cpu_count()}
   try:
    v=subprocess.run(['/usr/bin/vm_stat'],capture_output=True,text=True,timeout=1);m=re.search(r'page size of (\d+) bytes',v.stdout);size=int(m.group(1)) if m else None;fields={k:int(n) for k,n in re.findall(r'^(Pages free|Pages inactive|Pages wired down):\s+(\d+)\.',v.stdout,re.M)};a.update(page_size=size,memory_pages=fields,free_bytes=fields.get('Pages free',0)*size if size else None,vm_stat_exit=v.returncode)
   except Exception as error:a['sampler_error']=str(error)
   f.write(json.dumps(a)+'\n');f.flush();stop.wait(2)
t=threading.Thread(target=sampler);t.start()
try:
 with (D/'full-verify.log').open('wb') as f:
  child=subprocess.Popen(cmd,cwd=S,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
  while True:
   chunk=child.stdout.read1(65536)
   if not chunk:break
   f.write(chunk);f.flush();sys.stdout.buffer.write(chunk);sys.stdout.buffer.flush()
  r['exit']=child.wait()
finally:
 stop.set();t.join(3)
 r.update(finished=datetime.datetime.now(datetime.timezone.utc).isoformat(),dirty_after=bool(git('status','--porcelain')),sampler_stopped=not t.is_alive(),log_sha256=hashlib.sha256((D/'full-verify.log').read_bytes()).hexdigest(),host_log_sha256=hashlib.sha256((D/'host-samples.jsonl').read_bytes()).hexdigest(),traces=[{'name':p.name,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}for p in (D/'traces').glob('*.jsonl')]);(D/'full-gate-receipt.json').write_text(json.dumps(r,indent=2)+'\n')
remote=subprocess.run(['gh','api','repos/matorclawson/dt-animationstudio/git/ref/heads/ducktyper/mobile-ingestion-contract-20261104'],cwd=S,env=env,capture_output=True,text=True);r['remote_readback']={'exit':remote.returncode,'stdout':remote.stdout,'stderr':remote.stderr};records=[]
for path in (D/'hook-store'/'evidence'/EXPECTED).glob('*.json'):
 if '/evidence/' not in str(path):continue
 try:record=json.loads(path.read_text())
 except Exception:continue
 if record.get('schema')=='ducktyper-push-gate/v1':records.append({'path':str(path.relative_to(D)),'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'record':record})
r['hook_records']=records
try:remote_sha=json.loads(remote.stdout)['object']['sha'] if remote.returncode==0 else None
except Exception:remote_sha=None
passed=[x for x in records if x['record'].get('result')=='pass' and x['record'].get('failedStep') is None and x['record'].get('inputs',{}).get('commit')==EXPECTED and x['record'].get('inputs',{}).get('tree')==r['tree'] and x['record'].get('checkout',{}).get('cleanBeforeGate') is True and x['record'].get('checkout',{}).get('head')==EXPECTED and any(step.get('name')=='make-verify' and step.get('exitCode')==0 for step in x['record'].get('steps',[]))]
r['accepted_fresh_exact_full_hook_and_remote']=bool(r['exit']==0 and passed and remote_sha==EXPECTED and not r['dirty_after'])
(D/'full-gate-receipt.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r),flush=True)
raise SystemExit(r['exit'] if r['exit'] else (0 if r['accepted_fresh_exact_full_hook_and_remote'] else 2))
