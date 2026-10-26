import hashlib,json,os,subprocess
from pathlib import Path
from sovereign_agent import research,research_model,research_allowance,research_executor
from sovereign_agent.providers import base,claude
seat=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer');art=seat/'artifacts';source=seat/'research-vertical'
modules=[research,research_model,research_allowance,research_executor,base,claude]
for module in modules:
    installed=Path(module.__file__)
    expected=source/'src'/Path(*module.__name__.split('.')).with_suffix('.py')
    assert '/wheel-consumer-f65a13f/venv/lib/' in str(installed)
    assert installed.read_bytes()==expected.read_bytes(),module.__name__
env=base.allowed_environment('PATH','HOME','USER','LOGNAME','LANG','LC_ALL','TMPDIR')
env.update(CLAUDE_CODE_MAX_TURNS='1',CLAUDE_CODE_MAX_RETRIES='0',CLAUDE_CODE_MAX_OUTPUT_TOKENS='2000',MAX_STRUCTURED_OUTPUT_RETRIES='0')
provider=claude.ClaudeProvider();caps=provider.probe(env=env);assert caps.available
spec=provider.build_invocation(base.InvocationRequest(workspace=art,output=art/'unused-probe-output',prompt='NOT EXECUTED'),env=env);assert spec.env==env
cli=seat/'wheel-consumer-f65a13f/venv/bin/sovereign-agent';identifier='792db45a096b480790ec026bed33456d';results={}
for action in ('status','report'):
    p=subprocess.run([str(cli),'agent',action,'--profile','research','--root',str(art/'research-B-frontier-probe-20261024'),'--id',identifier],capture_output=True,text=True,timeout=15,cwd=seat/'wheel-consumer-f65a13f',env=env)
    assert p.returncode==0,p.stderr
    results[action]=json.loads(p.stdout)
    if action=='report':history_sha=hashlib.sha256(p.stdout.encode()).hexdigest()
context=results['status'];runtime=context['runtime'];old=json.loads((art/'wheel-existing-investigation-receipt.json').read_text())
assert history_sha==old['history_stdout_sha256']
assert (runtime['revision'],runtime['state'],runtime['calls'],runtime['tokens'],runtime['actions'],runtime['evaluations'])==(3,'STOPPED',6,5336,5,4)
assert all(c['state']=='EXPIRED' for c in context['allowances']['campaigns'])
wheel=art/'wheel-f65a13f/sovereign_agent-1.4.0-py3-none-any.whl'
r={'source_head':'f65a13fb97f4ec07c0e30c475b30d8b199898254','wheel_sha256':hashlib.sha256(wheel.read_bytes()).hexdigest(),'installed_module_hashes':{m.__name__:hashlib.sha256(Path(m.__file__).read_bytes()).hexdigest() for m in modules},'native_provider_version':caps.version,'native_probe_count':4,'explicit_environment':True,'original_investigation':identifier,'runtime':runtime,'observations':len(context['operations']),'history_events':len(results['report']),'history_sha256':history_sha,'history_unchanged_from_91_wheel':True,'new_inference_calls':0,'new_evaluations':0,'new_allowances':0,'published_or_deployed':False,'result':'PASS'}
(art/'probe-env-wheel-qualification.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({'result':'PASS','wheel_sha256':r['wheel_sha256'],'original_history_unchanged':True,'new_inference':0}))
