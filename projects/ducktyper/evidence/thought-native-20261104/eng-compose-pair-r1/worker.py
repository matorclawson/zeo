from pathlib import Path
import os,subprocess,json,hashlib,time,datetime,socket,sys
D=Path(__file__).parent
R=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104')
S=R/'ducktyper-dt-animationstudio'
base='86b15ea4a8690cad627c6fb945018300a65f335d';head='8a68e89df12719bbf355cff5d99976c999bb0cc6'
branch='ducktyper/eng-studio15-8a68-20261104'
def git(*a):return subprocess.check_output(['git','-C',str(S),*a],text=True).strip()
assert socket.gethostname().startswith('ENG-UK') and os.getuid()==503
assert git('rev-parse','HEAD')==head and not git('status','--porcelain')
assert git('show',base+':package-lock.json')==git('show',head+':package-lock.json')
env=os.environ.copy();env['PATH']='/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin:/opt/homebrew/opt/make/libexec/gnubin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin'
env.pop('NODE_OPTIONS',None);env.pop('UPDATE_COMPOSE_SCREENSHOTS',None)
env['MAKEFLAGS']='SA_OUTPUT_ROOT='+str(R/'runtime-provision-output')+' SA_MEDIA_ROOT=/Users/rodbot/zeo/media-vault'
results=[]
try:
 with (D/'full-verify.log').open('ab') as raw:
  for label,commit in [('main',base),('candidate',head)]:
   subprocess.run(['git','-C',str(S),'checkout','--detach',commit],check=True)
   assert not git('status','--porcelain')
   r={'label':label,'head':commit,'tree':git('rev-parse','HEAD^{tree}'),'dirty_before':False,'start':datetime.datetime.now(datetime.timezone.utc).isoformat(),'command':['make','--no-print-directory','composition-compose-smoke']}
   with (D/(label+'.log')).open('wb') as log:
    p=subprocess.Popen(r['command'],cwd=S,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    while True:
     chunk=p.stdout.read1(65536)
     if not chunk:break
     log.write(chunk);log.flush();raw.write(chunk);raw.flush();sys.stdout.buffer.write(chunk);sys.stdout.buffer.flush()
    r['exit']=p.wait()
   r.update(end=datetime.datetime.now(datetime.timezone.utc).isoformat(),dirty_after=bool(git('status','--porcelain')),log_sha256=hashlib.sha256((D/(label+'.log')).read_bytes()).hexdigest())
   results.append(r);(D/'pair-result.json').write_text(json.dumps(results,indent=2)+'\n')
   assert not r['dirty_after'],'STAGE_LEFT_DIRTY_SOURCE'
finally:
 subprocess.run(['git','-C',str(S),'checkout',branch],check=True)
 assert git('rev-parse','HEAD')==head and not git('status','--porcelain')
(D/'pair-decision.json').write_text(json.dumps({'results':results,'classification':'both-pass-intermittent' if all(r['exit']==0 for r in results) else 'both-fail-route-runtime' if all(r['exit']!=0 for r in results) else 'candidate-only-fail-witness' if results[0]['exit']==0 else 'baseline-only-fail-primary-disposition','source_restored':True,'authority':'ans_bad30cdfb5ee8bef'},indent=2)+'\n')
# A completed comparison is distinct from either test outcome.
raise SystemExit(0)
