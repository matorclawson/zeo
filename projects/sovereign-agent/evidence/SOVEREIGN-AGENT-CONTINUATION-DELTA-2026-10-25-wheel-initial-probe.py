import hashlib,json,os,signal,subprocess,time,zipfile
from pathlib import Path
base=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer/wheel-consumer-91d0959')
cli=base/'venv/bin/sovereign-agent'
root=base/'research-state'
assert not root.exists(), 'retain prior evidence; do not reset an existing probe'
wheel=base.parent/'artifacts/wheel-91d0959/sovereign_agent-1.4.0-py3-none-any.whl'
env={k:os.environ[k] for k in ('PATH','HOME','USER','LANG','LC_ALL','TMPDIR') if k in os.environ}
commands=[]
def run(action,*args):
    argv=[str(cli),'agent',action,*args,'--profile','research','--root',str(root)]
    p=subprocess.run(argv,cwd=base,env=env,capture_output=True,text=True,timeout=15)
    commands.append({'argv':argv,'exit':p.returncode,'stdout':p.stdout,'stderr':p.stderr})
    assert p.returncode==0,p.stderr
    return json.loads(p.stdout)
run('init')
identifier=run('ask','Packaging fixture only: retain this objective; perform no inference')['investigation']
before=run('status','--id',identifier)
run('pause','--id',identifier)
run('redirect','Inspect persisted state only; scientific execution is not authorized by this probe','--id',identifier)
run('resume','--id',identifier)
run('work')
for _ in range(2):
    argv=[str(cli),'agent','serve','--profile','research','--root',str(root)]
    p=subprocess.Popen(argv,cwd=base,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    try:
        time.sleep(1.2)
        assert p.poll() is None
        p.send_signal(signal.SIGTERM)
        stdout,stderr=p.communicate(timeout=10)
        commands.append({'argv':argv,'exit':p.returncode,'stdout':stdout,'stderr':stderr,'operator_signal':'SIGTERM after1.2s'})
        assert p.returncode==0,stderr
    finally:
        if p.poll() is None:p.kill();p.wait()
after=run('status','--id',identifier)
history=run('report','--id',identifier)
assert after['revision']==before['revision']+1
for k in ('calls','tokens','actions','evaluations'):assert after[k]==before[k]==0,(k,after[k])
probe=subprocess.run([str(base/'venv/bin/python'),'-I','-c','import json,pydantic; from sovereign_agent import research,research_model,research_allowance,research_executor; print(json.dumps({"pydantic":pydantic.__version__,"modules":{m.__name__:m.__file__ for m in (research,research_model,research_allowance,research_executor)}}))'],capture_output=True,text=True,cwd=base,env=env,timeout=10)
assert probe.returncode==0,probe.stderr
modules=json.loads(probe.stdout)
assert all('/venv/lib/' in p for p in modules['modules'].values())
receipt={'source_head':'91d095974122e1f8d98edbe10bc00525f1f0e9c8','wheel':str(wheel),'wheel_sha256':hashlib.sha256(wheel.read_bytes()).hexdigest(),'installed_modules':modules,'commands':commands,'investigation':identifier,'history_events':len(history),'final_context':after,'model_calls':0,'scientific_evaluations':0,'campaign_grants_added':0,'live_service_installed':False,'publication':'NOT_RUN; local candidate wheel only','result':'PASS'}
(base.parent/'artifacts/wheel-consumer-91d0959.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({'result':'PASS','wheel_sha256':receipt['wheel_sha256'],'history_events':len(history),'revision':after['revision'],'model_calls':0,'scientific_evaluations':0,'pydantic':modules['pydantic']}))
