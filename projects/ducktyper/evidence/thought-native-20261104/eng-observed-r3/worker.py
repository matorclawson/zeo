from pathlib import Path
import subprocess,os,sys,json,hashlib,datetime,threading,time,re,socket
D=Path(__file__).parent
R=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104')
S=R/'ducktyper-dt-animationstudio'
NODEBIN=Path('/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin')
git=lambda *a:subprocess.check_output(['git','-C',str(S),*a],text=True).strip()
assert socket.gethostname().startswith('ENG-UK') and os.getuid()==503
assert git('rev-parse','HEAD')=='8a68e89df12719bbf355cff5d99976c999bb0cc6'
assert not git('status','--porcelain')
assert hashlib.sha256((NODEBIN/'node').read_bytes()).hexdigest()=='27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1'
assert hashlib.sha256((D/'observer.cjs').read_bytes()).hexdigest()=='3a10a77a6da8b8147bf56b8d419a25d3226017b3f8f999cbe2c339134bd14b05'
env=os.environ.copy();env.update(PATH=str(NODEBIN)+':/opt/homebrew/opt/make/libexec/gnubin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',SA_MEDIA_ROOT='/Users/rodbot/zeo/media-vault',SA_OUTPUT_ROOT=str(R/'runtime-provision-output'),NODE_OPTIONS='--require='+str(D/'observer.cjs'),TASK_POSTIZ_TRACE_PREFIX=str(D/'traces/native'))
env.pop('TASK_POSTIZ_CALIBRATION',None)
env['MAKEFLAGS']='SA_OUTPUT_ROOT='+env['SA_OUTPUT_ROOT']+' SA_MEDIA_ROOT='+env['SA_MEDIA_ROOT']
(D/'traces').mkdir()
r={'stage':'ENG_OBSERVED_FULL_GATE','host':socket.gethostname(),'uid':os.getuid(),'head':git('rev-parse','HEAD'),'tree':git('rev-parse','HEAD^{tree}'),'dirty_before':False,'started':datetime.datetime.now(datetime.timezone.utc).isoformat(),'node':subprocess.check_output([str(NODEBIN/'node'),'-v'],env=env,text=True).strip(),'npm':subprocess.check_output([str(NODEBIN/'npm'),'-v'],env=env,text=True).strip(),'source_mutations':0,'observer_sha256':hashlib.sha256((D/'observer.cjs').read_bytes()).hexdigest(),'source_lock_sha256':hashlib.sha256((S/'package-lock.json').read_bytes()).hexdigest()}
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
  child=subprocess.Popen(['make','verify'],cwd=S,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
  while True:
   chunk=child.stdout.read1(65536)
   if not chunk:break
   f.write(chunk);f.flush();sys.stdout.buffer.write(chunk);sys.stdout.buffer.flush()
  r['exit']=child.wait()
finally:
 stop.set();t.join(3)
 r.update(finished=datetime.datetime.now(datetime.timezone.utc).isoformat(),dirty_after=bool(git('status','--porcelain')),sampler_stopped=not t.is_alive(),log_sha256=hashlib.sha256((D/'full-verify.log').read_bytes()).hexdigest(),host_log_sha256=hashlib.sha256((D/'host-samples.jsonl').read_bytes()).hexdigest(),traces=[{'name':p.name,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}for p in (D/'traces').glob('*.jsonl')]);(D/'full-gate-receipt.json').write_text(json.dumps(r,indent=2)+'\n')
print(json.dumps(r),flush=True)
raise SystemExit(r['exit'])
