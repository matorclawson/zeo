#!/usr/bin/env python3
"""Supply the missing in-file attribution evidence without changing accepted source."""
import base64
import hashlib
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
ORG = HERE.parents[3]
RUNTIME = Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907')
OLD = HERE.parent / 'issue-602-pending-cancel-acceptance-v1'
HEAD = 'edc73d0c5da1651568e31a65ba452debcee836cb'
MERGED = '185e37fdc4c1b74bd9e8d889497fe791470d42c1'
REVIEWED = '94ee8896f19d81e9691aae36869a656e7424cd59'
PR92_HEAD = '5fcba6cfde4270df82ac367ac9263b5797ba47e5'


def git(*args):
    return subprocess.check_output(['git', '-C', str(RUNTIME), *args])


assert not git('status', '--porcelain')
assert git('rev-parse', 'HEAD').decode().strip() == MERGED
manifest = json.loads((OLD / 'acceptance-manifest-v1.json').read_text())
old = (OLD / manifest['file']).read_bytes()
assert hashlib.sha256(old).hexdigest() == manifest['sha256']
assert len(old) == 787970
prefix = (HERE / 'closeout-guide-v1.md').read_bytes()
packet = bytearray(prefix)
packet.extend(old)
evidence = dict(head=HEAD, merged=MERGED, reviewed=REVIEWED, pr92_head=PR92_HEAD,
    source_region=dict(offset=len(prefix), bytes=len(old), sha256=manifest['sha256']),
    sources=manifest['sources'], git_objects={})
paths = git('diff', '--name-only', '91da4f8401501b47197769e7177ce7bbbbd1b674', REVIEWED).decode().splitlines()
assert len(paths) == 10
evidence['cancellation_paths'] = paths
for commit, included in ((HEAD, [s['path'] for s in manifest['sources']]), (MERGED, []), (REVIEWED, paths), (PR92_HEAD, paths)):
    evidence['git_objects'][commit] = dict(kind='commit', base64=base64.b64encode(git('cat-file', 'commit', commit)).decode())
    directories = {''}
    for name in included:
        directory = Path(name).parent
        while str(directory) != '.':
            directories.add(directory.as_posix())
            directory = directory.parent
    for directory in sorted(directories):
        oid = git('rev-parse', f'{commit}:{directory}' if directory else f'{commit}^{{tree}}').decode().strip()
        evidence['git_objects'][oid] = dict(kind='tree', base64=base64.b64encode(git('cat-file', 'tree', oid)).decode())
evidence['pr93_receipt'] = json.loads((HERE / 'pr93-merge-receipt-v1.json').read_text())
packet.extend(b'\n<!-- ZEO602-INLINE-EVIDENCE-V1 -->\n```json\n')
packet.extend(json.dumps(evidence, indent=2).encode())
packet.extend(b'\n```\n<!-- ZEO602-INLINE-EVIDENCE-END-V1 -->\n')
for name in ('elder-closeout-1-v1.md', 'elder-closeout-2-v1.md'):
    packet.extend(b'\n\n' + (HERE / name).read_bytes())
verifier = ORG / 'tools/stream-instruments/issue602-flat-packet-verify-v1.py'
packet.extend(b'\n## Offline verifier from the private org instrument home\n\n```python\n')
packet.extend(verifier.read_bytes())
packet.extend(b'\n```\n')
name = 'zeo-runtime-issue-602-pr93-self-contained-closeout-v1.md'
with (HERE / name).open('xb') as f:
    f.write(packet)
subprocess.run(['python3', str(verifier), str(HERE / name)], check=True)
receipt = dict(file=name, bytes=len(packet), sha256=hashlib.sha256(packet).hexdigest(), head=HEAD, merged=MERGED, source_count=len(manifest['sources']), git_object_count=len(evidence['git_objects']))
with (HERE / 'publication-digest-v1.json').open('x') as f:
    json.dump(receipt, f, indent=2)
    f.write('\n')
print(json.dumps(receipt, indent=2))
