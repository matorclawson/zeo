"""Qualification harness only: existing runtime + existing Claude CLI provider.

Not an installed adapter or a scientific decision script. No model answer is
provided by this harness. Native subscription auth remains with the provider.
"""
import hashlib
import json
import os
import resource
import subprocess
import time
from pathlib import Path

from sovereign_agent import assistant_work as queue
from sovereign_agent import research
from sovereign_agent.model_turn import ModelError, ModelTurn
from sovereign_agent.providers.base import InvocationRequest
from sovereign_agent.providers.claude import ClaudeProvider

BASE = Path('/Volumes/ZeoWork02/rodbot/sovereign-agent-maintainer/artifacts')
ROOT = BASE / 'research-B-frontier-probe-20261024'
ROOT.mkdir(mode=0o700)
MODEL = 'claude-fable-5-1'
manifest = {'model': MODEL, 'provider': 'existing ClaudeProvider / Claude Code 2.1.310',
            'access': 'native claude.ai Max subscription; no credential copying',
            'api_spending_guard_usd': 0, 'api_spending_usd': 0,
            'inference_call_ceiling':12,'output_token_ceiling':12000,'action_ceiling':24,
            'evaluation_ceiling':12,'context_bytes_ceiling':32768,'wall_seconds_ceiling':600,
            'sequential_requests':1,'provider_tools':[], 'calls':[],
            'human_interventions':['Operator fixture control x=0.0, before any model turn'],
            'scientific_quality_status':'NOT ESTABLISHED'}

class ExistingProviderProbe:
    def complete(self, messages, tools, *, timeout, max_output_tokens):
        assert not tools
        provider = ClaudeProvider()
        prompt = messages[-1]['content']
        spec = provider.build_invocation(InvocationRequest(
            workspace=ROOT, output=ROOT/'provider-output', prompt=prompt))
        argv = spec.argv[:-1] + ['--model', MODEL, '--safe-mode', '--restricted',
             '--tools', '', '--strict-mcp-config', '--mcp-config', '{"mcpServers":{}}',
             '--disable-slash-commands', '--no-session-persistence', '--max-budget-usd', '0',
             '--system-prompt', messages[0]['content'], spec.argv[-1]]
        env = dict(os.environ, **spec.env)
        env.update(CLAUDE_CODE_MAX_TURNS='1', CLAUDE_CODE_MAX_RETRIES='0',
                   CLAUDE_CODE_MAX_OUTPUT_TOKENS=str(max_output_tokens),
                   MAX_STRUCTURED_OUTPUT_RETRIES='0',
                   TMPDIR=str(BASE.parent/'tmp'), CLAUDE_CODE_TMPDIR=str(BASE.parent/'tmp'))
        entry = {'max_output_tokens':max_output_tokens, 'context_bytes':len(json.dumps(messages).encode()),
                 'request_timeout_seconds':timeout,'started':time.time()}
        manifest['calls'].append(entry)
        start = time.monotonic()
        try:
            result = subprocess.run(argv,cwd=spec.cwd,env=env,capture_output=True,text=True,
                                    timeout=max(0.1,timeout-2))
        except subprocess.TimeoutExpired:
            entry.update(status='CLIENT_TIMEOUT',wall_seconds=time.monotonic()-start)
            raise ModelError('native provider timeout') from None
        entry.update(exit=result.returncode,wall_seconds=time.monotonic()-start,
                     stderr=result.stderr[:4000],stdout_sha256=hashlib.sha256(result.stdout.encode()).hexdigest())
        events=[provider.parse_event(line) for line in result.stdout.splitlines()]
        entry['events']=[{'kind':e.kind,'terminal':e.terminal,'succeeded':e.succeeded,
                           'usage':e.usage,'model':e.payload.get('model'),
                           'subtype':e.payload.get('subtype'),'result':e.payload.get('result')}
                          for e in events if e is not None]
        terminal=next((e for e in events if e and e.terminal),None)
        if result.returncode or not terminal or not terminal.succeeded:
            entry['status']='PROVIDER_REFUSED_OR_FAILED'
            raise ModelError('native subscription zero-budget provider did not complete')
        payload=terminal.payload
        tokens=terminal.usage.get('output_tokens')
        content=payload.get('result')
        if type(tokens) is not int or not 0<=tokens<=max_output_tokens or not isinstance(content,str):
            entry['status']='INVALID_USAGE_OR_CONTENT'
            raise ModelError('native provider usage/content validation failed')
        entry.update(status='COMPLETED',output_tokens=tokens)
        return ModelTurn(content=content,output_tokens=tokens)

start=time.monotonic()
db=research.open_agent(ROOT)
identifier=research.revise(db,'Investigate the unknown deterministic objective on [-2,2]. '
    'Find a lower measured value than the control at x=0 if the evidence warrants it. '
    'Choose useful sampling or replication, explain uncertainty, and stop or escalate '
    'if further measurement is not worthwhile. Do not assume the hidden formula.')
claim=queue.claim(db,'operator-control-fixture',role='investigation')
research.apply(db,ROOT,claim,research.Proposal(action='evaluate',x=0.0,evidence=[],
    reason='Operator-selected fixed experimental control',belief='No observations yet'))
queue.finish(db,claim,'DONE','Control launched; not a model research decision')
deadline=time.monotonic()+10
while not research.reconcile(db,ROOT):
    assert time.monotonic()<deadline
    time.sleep(.02)
try:
    manifest['runtime_result']=research.wake(db,ROOT,ExistingProviderProbe(),owner='bounded-model-probe')
finally:
    manifest.update(investigation=identifier,wall_seconds=time.monotonic()-start,
                    runtime=research.head(db,identifier),history=research.history(db,identifier),
                    controller_max_rss=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
    (BASE/'research-B-frontier-probe-evidence.json').write_text(json.dumps(manifest,indent=2)+'\n')
print(json.dumps({k:v for k,v in manifest.items() if k not in ('history','calls')},indent=2))
