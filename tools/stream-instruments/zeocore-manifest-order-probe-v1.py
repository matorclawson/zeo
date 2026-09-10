#!/usr/bin/env python3
# PROVES: Current set-valued requirement serialization is hash-seed-dependent; sorting declared set fields stabilizes it.
# PAID-FAILURE: Issue668 proposes manifest digests; JCS cannot repair unstable array order produced from frozensets.
# proven-at: profrodai/zeocore@57df48b8b361a7137b654ed1c00523cf5e5ab45d
import json
import os
from pathlib import Path
import subprocess
import sys

code = '''from zeo_core.contracts.capabilities.metadata import CapabilityRequirements
import json
value=CapabilityRequirements(services=frozenset({"service.alpha","service.beta","service.gamma","service.delta"}))
print(json.dumps(value.model_dump(mode="json"),sort_keys=True,separators=(",",":")))
'''
results=[]
for seed in ('1','2','3'):
    raw=subprocess.check_output([sys.argv[1],'-c',code],env={**os.environ,'PYTHONHASHSEED':seed},text=True).strip()
    value=json.loads(raw)
    normalized={**value,'services':sorted(value['services'])}
    results.append({'hash_seed':seed,'raw':raw,'normalized':json.dumps(normalized,sort_keys=True,separators=(',',':'))})
assert len({item['raw'] for item in results}) > 1
assert len({item['normalized'] for item in results}) == 1
print(json.dumps({'probe':'requirements.services only; not a complete manifest canonicalizer or Go/JCS conformance test','interpreter':str(Path(sys.argv[1])),'results':results,'unstable_raw':True,'stable_declared_set_projection':True},indent=2))
