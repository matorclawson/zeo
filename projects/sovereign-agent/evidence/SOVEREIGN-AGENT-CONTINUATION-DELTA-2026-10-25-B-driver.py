"""Operator choreography only; all scientific proposals come from the live CLI model."""
import datetime
import hashlib
import json
import os
import subprocess
import time
from pathlib import Path

BASE=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer/artifacts')
SOURCE=Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer/research-vertical')
ROOT=BASE/'research-B-frontier-probe-20261024'
INV='792db45a096b480790ec026bed33456d'
command=[str(SOURCE/'.venv/bin/sovereign-agent'),'agent']
env=dict(os.environ,TMPDIR=str(BASE.parent/'tmp'),CLAUDE_CODE_TMPDIR=str(BASE.parent/'tmp'))
prior=json.loads((BASE/'continuation-B-first-call-failure.json').read_text())
manifest={'investigation':INV,'root':str(ROOT),'selected_model':'claude-fable-5-1',
 'authorization':'Architect msg-architect-architect-sovereign-b-model-operator-20261024 / SOW01rev8, operator subscription route',
 'literal_zero_flag':'omitted per actual governing approval; no positive budget or API key',
 'source_files':{p:hashlib.sha256((SOURCE/p).read_bytes()).hexdigest() for p in ['src/sovereign_agent/research.py','src/sovereign_agent/research_model.py','src/sovereign_agent/research_allowance.py']},
 'commands':[], 'interventions':[], 'started':datetime.datetime.now(datetime.timezone.utc).isoformat()}
start=time.monotonic(); remaining_total=600-(time.time()-datetime.datetime.fromisoformat(prior['started']).timestamp()); deadline=start+remaining_total
manifest['prior_failed_turn_evidence']='continuation-B-first-call-failure.json'
manifest['total_qualification_started']=prior['started']

def call(*args):
    remaining=deadline-time.monotonic()
    if remaining<=1: raise RuntimeError('qualification wall allowance exhausted')
    result=subprocess.run(command+list(args)+['--profile','research','--root',str(ROOT)],
        cwd=SOURCE,env=env,capture_output=True,text=True,timeout=min(125,remaining))
    manifest['commands'].append({'args':list(args),'exit':result.returncode,'stdout':result.stdout,'stderr':result.stderr})
    if result.returncode: raise RuntimeError('CLI refused: '+result.stderr[-500:])
    return json.loads(result.stdout)

def save():
    manifest['wall_seconds']=time.monotonic()-start
    (BASE/'continuation-B-live-successor.json').write_text(json.dumps(manifest,indent=2)+'\n')

try:
    manifest['before']=call('status','--id',INV)
    call('redirect','Preserve the research question. Evidence fields must use exact completed operation IDs; the scientific next action remains your choice.','--id',INV)
    manifest['interventions'].append({'kind':'citation schema clarification after rejected first turn; no scientific action supplied'})
    for phase,limit in [(1,2),(2,6)]:
        if phase==2:
            question=('Focus on what the measured values warrant about improvement over x=0. '
                      'Quantify observed differences and uncertainty; distinguish measurements '
                      'from interpolation, and do not claim global optimality. Choose whether '
                      'another bounded check is worthwhile or a supported conclusion is enough.')
            call('redirect',question,'--id',INV)
            manifest['interventions'].append({'kind':'operator redirection','question':question})
        if phase==2:
            call('allow','--id',INV,'--key',f'B-live-session-{phase}-20261025',
                 '--campaign-seconds',str(max(1,min(600,int(deadline-time.monotonic())))),
                 '--campaign-calls',str(limit),
                 '--evidence','operator22:34 Fable B grant; Council25Oct subsequent-session continuity')
        call('resume','--id',INV)
        while True:
            call('work','--live','--research-provider','claude-subscription')
            state=call('status','--id',INV)
            manifest[f'session_{phase}_last']=state
            save()
            if any(w['status']=='BLOCKED' for w in state['work']):
                raise RuntimeError('live runtime held; inspect persisted provider/usage evidence')
            if state['runtime']['state'] in ('STOPPED','ESCALATED','WAITING_ALLOWANCE'):
                break
            time.sleep(.2)
        call('work')  # Collect without inference before the next authorization.
        manifest[f'session_{phase}_boundary']=call('status','--id',INV)
    manifest['outcome']='completed two-session live scenario; scientific judgment needs independent assessment'
except Exception as error:
    manifest['outcome']='NOT PASSED: '+str(error)
finally:
    try:
        manifest['final']=call('status','--id',INV)
        manifest['history']=call('report','--id',INV)
    except Exception as error:
        manifest['final_collection_error']=str(error)
    save()
    print(json.dumps({'outcome':manifest['outcome'],'wall_seconds':manifest['wall_seconds']},indent=2))
