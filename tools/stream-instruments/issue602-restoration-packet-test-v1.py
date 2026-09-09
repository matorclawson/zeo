#!/usr/bin/env python3
# PROVES: Offline positive verification and refusal of source, attribution, coverage and Git-object corruption.
# PAID-FAILURE: Issue602 source attribution cannot depend on inaccessible repository files.
# proven-at: rodriveracom/zero-employee@9d1dd18427f5150d215e549008076657fca7c1b0
import base64
import copy
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile

verifier = Path(__file__).with_name('issue602-restoration-packet-verify-v1.py')
spec = importlib.util.spec_from_file_location('packet_verify', verifier)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
packet = Path(sys.argv[1]).resolve().read_bytes()
manifest, _ = module.verify(packet)
with tempfile.TemporaryDirectory() as directory:
    observed = subprocess.run([sys.executable, '-I', str(verifier), str(Path(sys.argv[1]).resolve())], cwd=directory, capture_output=True, text=True, check=True)
results = {'isolated_offline_cli': observed.stdout.strip()}


def replace_manifest(data):
    before, rest = packet.split(module.START, 1)
    _, after = rest.split(module.END, 1)
    return before + module.START + json.dumps(data).encode() + module.END + after


source = next(s for s in manifest['sources'] if s['revision'] == manifest['head'] and s['path'] == 'internal/service/terminal_stop.go')
changed = bytearray(packet)
changed[source['offset']] ^= 1
mutations = {'source_byte': bytes(changed)}
wrong = copy.deepcopy(manifest)
next(s for s in wrong['sources'] if s['path'] == source['path'])['path'] = 'internal/service/terminal.go'
mutations['source_attribution'] = replace_manifest(wrong)
missing = copy.deepcopy(manifest)
missing['sources'] = [s for s in missing['sources'] if s != source]
mutations['source_coverage'] = replace_manifest(missing)
object_change = copy.deepcopy(manifest)
obj = object_change['git_objects'][manifest['head']]
obj['base64'] = base64.b64encode(base64.b64decode(obj['base64']) + b'corruption').decode()
mutations['git_object'] = replace_manifest(object_change)
for name, changed in mutations.items():
    try:
        module.verify(changed)
    except (ValueError, KeyError):
        results[name] = 'REFUSED'
    else:
        raise AssertionError(f'{name} was accepted')
print(json.dumps(results, indent=2))
