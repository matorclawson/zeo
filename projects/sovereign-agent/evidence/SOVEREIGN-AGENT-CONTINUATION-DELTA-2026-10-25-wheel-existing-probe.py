import hashlib,json,os,subprocess
from pathlib import Path
base=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer')
cli=base/'wheel-consumer-91d0959/venv/bin/sovereign-agent'
root=base/'artifacts/research-B-frontier-probe-20261024'
identifier='792db45a096b480790ec026bed33456d'
env={k:os.environ[k] for k in ('PATH','HOME','USER','LANG','LC_ALL','TMPDIR') if k in os.environ}
outputs={}
for action in ('status','report'):
    argv=[str(cli),'agent',action,'--profile','research','--root',str(root),'--id',identifier]
    p=subprocess.run(argv,cwd=base/'wheel-consumer-91d0959',env=env,capture_output=True,text=True,timeout=15)
    assert p.returncode==0,p.stderr
    outputs[action]=json.loads(p.stdout)
    if action=='status':(base/'artifacts/wheel-existing-investigation-status.json').write_text(p.stdout)
    else: history_hash=hashlib.sha256(p.stdout.encode()).hexdigest()
context=outputs['status'];runtime=context['runtime']
assert runtime['id']==identifier and runtime['state']=='STOPPED' and runtime['revision']==3
assert (runtime['calls'],runtime['tokens'],runtime['actions'],runtime['evaluations'])==(6,5336,5,4)
assert len(context['operations'])==4
assert context['allowances']['unknown']==0 and context['allowances']['reserved']==0
assert all(row['state']=='EXPIRED' for row in context['allowances']['campaigns'])
receipt={'source_head':'91d095974122e1f8d98edbe10bc00525f1f0e9c8','investigation':identifier,'created_previous_day':True,'runtime':runtime,'observations':len(context['operations']),'history_events':len(outputs['report']),'history_stdout_sha256':history_hash,'allowances':context['allowances'],'additional_model_calls':0,'additional_evaluations':0,'allowance_grants':0,'commands':'installed wheel agent status/report only; no resume/live flag','root_mode':oct(root.stat().st_mode&0o777),'database_mode':oct((root/'agent.sqlite').stat().st_mode&0o777),'result':'PASS'}
(base/'artifacts/wheel-existing-investigation-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({k:receipt[k] for k in ('result','investigation','observations','history_events','additional_model_calls','additional_evaluations','database_mode')}))
