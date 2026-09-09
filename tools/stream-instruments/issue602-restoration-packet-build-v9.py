#!/usr/bin/env python3
# PROVES: Emits a flat review packet from exact committed runtime bytes for independent verification.
# PAID-FAILURE: Issue602 reviewers cannot follow private repository links or read unembedded dependencies.
# proven-at: rodriveracom/zero-employee@4bacf1a95acc52967dcedd02d7e52a7ae2c64df4
import base64
import hashlib
import json
from pathlib import Path
import subprocess
import sys

RUNTIME = Path(sys.argv[1]).resolve()
HERE = Path(sys.argv[2]).resolve()
HEAD = sys.argv[3]
BASE = sys.argv[4]
ROOTS = ('cmd', 'internal', 'contracts')
VERIFIER = Path(__file__).with_name('issue602-restoration-packet-verify-v1.py')


def git(*args):
    return subprocess.check_output(['git', '-C', str(RUNTIME), *args])


assert not git('status', '--porcelain')
assert git('rev-parse', 'HEAD').decode().strip() == HEAD
tracked = git('ls-tree', '-r', '--name-only', HEAD).decode().splitlines()
required = {'go.mod', 'go.sum', 'Makefile', '.release/terminal-restoration-lifecycle.md',
            'docs/operator-seat-restoration-v1.md', 'docs/operator-seat-restoration-v2.md', 'docs/operator-seat-restoration-v3.md', '.release/terminal-workflow-boundaries.md', 'docs/actor-lifecycle.md', 'docs/continuous-capacity-operations.md', '.release/continuous-capacity-operations.md', 'docs/github-app-delivery.md', 'docs/continuous-capacity-corrections-v1.md', 'docs/operator-gateway-v1.md', 'docs/continuous-capacity-corrections-v2.md'}
required |= {'pyproject.toml', 'uv.lock'}
source_roots = set(ROOTS) | {'src', 'tests', 'protocol', 'scripts', 'docs', '.github', '.release'}
paths = sorted(p for p in tracked if (p.split('/')[0] in source_roots or p in required)
               and not p.startswith('docs/reviewer-evidence/'))
assert required <= set(paths)
changed = git('diff', '--name-only', BASE, HEAD).decode().splitlines()
old_paths = [p for p in changed if subprocess.run(['git', '-C', str(RUNTIME), 'cat-file', '-e', f'{BASE}:{p}'], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0]
packet = bytearray((HERE / 'review-guide-v1.md').read_bytes())
manifest = dict(head=HEAD, base=BASE, complete_roots=list(ROOTS), sources=[], evidence=[], git_objects={})


def section(title, data, language='text'):
    fence = b'`' * max(5, max((len(x) for x in data.split() if x and set(x) == {96}), default=0) + 1)
    packet.extend(b'\n\n## ' + title.encode() + b'\n\n' + fence + language.encode() + b'\n')
    offset = len(packet)
    packet.extend(data)
    packet.extend(b'\n' + fence + b'\n')
    return dict(offset=offset, bytes=len(data), sha256=hashlib.sha256(data).hexdigest())


for revision, names in ((HEAD, paths), (BASE, old_paths)):
    for name in names:
        data = git('show', f'{revision}:{name}')
        mode = git('ls-tree', revision, '--', name).decode().split()[0]
        encoding = 'utf8'
        try:
            data.decode('utf-8')
        except UnicodeDecodeError:
            encoding = 'base64'
        content = data if encoding == 'utf8' else base64.b64encode(data)
        entry = section(f'{revision[:12]} — {name}', content)
        entry.update(path=name, revision=revision, mode=mode, encoding=encoding, sha256=hashlib.sha256(data).hexdigest())
        manifest['sources'].append(entry)

for commit in [BASE] + git('rev-list', f'{BASE}..{HEAD}').decode().splitlines():
    manifest['git_objects'][commit] = dict(kind='commit', base64=base64.b64encode(git('cat-file', 'commit', commit)).decode())
for revision, names in ((HEAD, paths), (BASE, old_paths)):
    directories = {''}
    for name in names:
        directory = Path(name).parent
        while directory.as_posix() != '.':
            directories.add(directory.as_posix())
            directory = directory.parent
    for directory in sorted(directories):
        oid = git('rev-parse', f'{revision}:{directory}' if directory else f'{revision}^{{tree}}').decode().strip()
        manifest['git_objects'][oid] = dict(kind='tree', base64=base64.b64encode(git('cat-file', 'tree', oid)).decode())

entry = section('Complete proposed diff against accepted main', git('diff', '--binary', BASE, HEAD), 'diff')
manifest['evidence'].append(dict(name='proposed-diff', **entry))
evidence_names = json.loads((HERE / 'evidence-index-v1.json').read_text())
assert isinstance(evidence_names, list) and all(isinstance(n, str) for n in evidence_names)
assert len(set(evidence_names)) == len(evidence_names)
for name in evidence_names:
    assert Path(name).name == name and name not in ('.', '..')
    entry = section(name, (HERE / name).read_bytes())
    manifest['evidence'].append(dict(name=name, **entry))
entry = section('Offline verifier — save this block as verify.py', VERIFIER.read_bytes(), 'python')
manifest['evidence'].append(dict(name=VERIFIER.name, **entry))
packet.extend(b'\n<!-- ZEO602-RESTORATION-MANIFEST-V1 -->\n```json\n')
packet.extend(json.dumps(manifest, indent=2).encode())
packet.extend(b'\n```\n<!-- ZEO602-RESTORATION-MANIFEST-END-V1 -->\n')
output = HERE / 'zeo-runtime-issue-602-complete-operating-proof-v1.md'
with output.open('xb') as file:
    file.write(packet)
subprocess.run([sys.executable, '-I', str(VERIFIER), str(output)], cwd=HERE, check=True)
receipt = dict(file=output.name, bytes=len(packet), sha256=hashlib.sha256(packet).hexdigest(), head=HEAD, base=BASE, source_count=len(manifest['sources']), git_object_count=len(manifest['git_objects']))
with (HERE / 'publication-digest-v1.json').open('x') as file:
    json.dump(receipt, file, indent=2)
    file.write('\n')
print(json.dumps(receipt, indent=2))
