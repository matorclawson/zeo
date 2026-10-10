"""Read-only recovery acceptance; never submits, reruns or deploys a job."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
KEY = 'W3CPihxEdzuDGb3ND4DF2agK+BnOitR9ftWAy63q2cI='

def require(condition, message):
    if not condition:
        raise SystemExit('NOT ACCEPTED: ' + message)

binding = json.loads((ROOT / 'next-build-binding.json').read_text())
source = binding['source']
require(re.fullmatch('[a-f0-9]{40}', source), 'exact reviewed source required')
require(source not in {
    '0df8a1200497c0e4c041f26c026ee6e8f1a510db',
    '10f4f50ef6c2a4cea3cdff3ea994039c71ad7be5',
}, 'failed frozen source cannot be relabelled')
require(re.fullmatch('[a-z0-9][a-z0-9-]{0,39}', binding['attempt']), 'supported immutable attempt ID')
reply = ROOT / 'next-result.json'
subprocess.run(['/usr/local/libexec/pomar/pomar', 'result', 'verify', '-reply', str(reply), '-public-key', KEY], check=True)
envelope = json.loads(reply.read_text())
r = envelope['result']
require(envelope['key_id'] == 'bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0', 'key binding')
require(r['attempt'] == binding['attempt'], 'attempt binding')
require(r['sha'] == source and r['base_sha'] == source, 'source/base binding')
require(r['started_by_uid'] == 65020 and r['class']['name'] == 'ci-profrod-site', 'actual caller/class')
require(r['schema'] == 'pomar.result/v1' and r['mirror'] == 'profrod-site', 'result schema/mirror')
require(r['class']['vcpu'] == 2 and r['class']['memory_bytes'] == 8589934592
        and r['class']['concurrency'] == 1 and r['class']['time_limit_s'] == 10800
        and r['class']['disk_peak_bytes'] == 8589934592, 'unchanged approved class limits')
require(r['env']['uid'] == 1000 and r['env']['gid'] == 1000, 'guest build principal')
require(r['command'] == ['make', '--no-print-directory', 'hetzner-ci'], 'command binding')
pins = json.loads((ROOT / 'seven-independent-pins-check.json').read_text())['expected']
require(all(r.get(k) == v for k, v in pins.items()), 'seven independently retained execution pins')
require(r['inputs'] == binding['inputs'], 'fresh paired input binding')
require(r['state'] == 'exited' and r['exit_code'] == 0, 'successful terminal guest build required')
require(not r.get('host_condition') and not r.get('reason'), 'unresolved host/job condition')
log = (ROOT / 'next-build-log.txt').read_bytes()
require(not r['output_log'].get('truncated'), 'complete build log required')
require(len(log) == r['output_log']['bytes'] and hashlib.sha256(log).hexdigest() == r['output_log']['sha256'], 'full signed log bytes/hash')
outputs = [o for o in r['outputs'] if o['name'] == 'release.json.gz']
require(len(outputs) == 1 and outputs[0]['status'] == 'ok', 'release output must exist')
artifact = (ROOT / 'next-release.json.gz').read_bytes()
require(len(artifact) == outputs[0]['bytes'] and hashlib.sha256(artifact).hexdigest() == outputs[0]['sha256'], 'signed served artifact bytes/hash')
print('PASS signed reviewed-source guest build, seven pins, fresh inputs, complete log and exact release output; production artifact acceptance remains ProfRod-owned')
