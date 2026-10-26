import hashlib,json,os,signal,subprocess,time
from pathlib import Path
base=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer/wheel-consumer-91d0959')
a=base.parent/'artifacts'
cli=base/'venv/bin/sovereign-agent';root=base/'research-state'
env={k:os.environ[k] for k in ('PATH','HOME','USER','LANG','LC_ALL','TMPDIR') if k in os.environ}
receipt={'source_head':'91d095974122e1f8d98edbe10bc00525f1f0e9c8','commands':[],'result':'IN_PROGRESS','earlier_probe_error':"KeyError: 'revision': harness assumed flat status instead of runtime.revision; CLI commands had succeeded. Existing root and history retained; no recreation."}
output=a/'wheel-consumer-91d0959.json'
def save():output.write_text(json.dumps(receipt,indent=2)+'\n')
def run(action,*args):
    argv=[str(cli),'agent',action,*args,'--profile','research','--root',str(root)]
    p=subprocess.run(argv,cwd=base,env=env,capture_output=True,text=True,timeout=15)
    receipt['commands'].append({'argv':argv,'exit':p.returncode,'stdout':p.stdout,'stderr':p.stderr});save()
    assert p.returncode==0,p.stderr
    return json.loads(p.stdout)
try:
    rows=run('status');assert len(rows)==1
    identifier=rows[0]['id'];assert identifier=='8cf4f4766cd74e718030daf3c6ad2142'
    before=run('status','--id',identifier)
    assert before['runtime']['revision']==2
    history=run('report','--id',identifier)
    assert any('Inspect persisted state only' in json.dumps(row) for row in history)
    run('pause','--id',identifier);run('resume','--id',identifier);run('work')
    for _ in range(2):
        argv=[str(cli),'agent','serve','--profile','research','--root',str(root)]
        p=subprocess.Popen(argv,cwd=base,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
        try:
            time.sleep(1.2);assert p.poll() is None
            p.send_signal(signal.SIGTERM);stdout,stderr=p.communicate(timeout=10)
            receipt['commands'].append({'argv':argv,'exit':p.returncode,'stdout':stdout,'stderr':stderr,'operator_signal':'SIGTERM after1.2s'});save()
            assert p.returncode==0,stderr
        finally:
            if p.poll() is None:p.kill();p.wait()
    after=run('status','--id',identifier);history=run('report','--id',identifier)
    assert after['runtime']['revision']==before['runtime']['revision']==2
    for key in ('calls','tokens','actions','evaluations'):assert after['runtime'][key]==0
    assert len(run('status'))==1
    probe=subprocess.run([str(base/'venv/bin/python'),'-I','-c','import json,pydantic; from sovereign_agent import research,research_model,research_allowance,research_executor; print(json.dumps({"pydantic":pydantic.__version__,"modules":{m.__name__:m.__file__ for m in (research,research_model,research_allowance,research_executor)}}))'],capture_output=True,text=True,cwd=base,env=env,timeout=10)
    assert probe.returncode==0,probe.stderr
    modules=json.loads(probe.stdout);assert all('/venv/lib/' in path for path in modules['modules'].values())
    wheel=a/'wheel-91d0959/sovereign_agent-1.4.0-py3-none-any.whl'
    receipt.update(result='PASS',wheel_sha256=hashlib.sha256(wheel.read_bytes()).hexdigest(),installed_modules=modules,investigation=identifier,history_events=len(history),final_context=after,model_calls=0,scientific_evaluations=0,campaign_grants_added=0,live_service_installed=False,publication='NOT_RUN: local candidate wheel only')
except Exception as e:
    receipt.update(result='FAIL',error=repr(e));raise
finally:save()
print(json.dumps({k:receipt[k] for k in ('result','wheel_sha256','history_events','model_calls','scientific_evaluations')}))
