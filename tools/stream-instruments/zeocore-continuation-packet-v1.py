#!/usr/bin/env python3
# PROVES: All selected committed source and evidence round-trip from one flat Markdown file.
# PAID-FAILURE: Source-blocked review needs complete bytes; prior transformed Kit fixture comparison falsely signaled drift.
# proven-at: profrodai/zeocore@57df48b8b361a7137b654ed1c00523cf5e5ab45d
"""Adapt the stored zeo-unified-packet-v1 extractor; never infer live acceptance."""
import ast
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
LOCAL = Path('/Users/rodbot/.local/share/zeo/zcp4-20260909')
PACKET = ROOT / 'projects/zeocore/reviews/principal-continuation-review-v1-20260909.md'
REPOS = {
    'zeocore': (Path('/Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-zcp4-meeting-20260909'), '75c0270396aaf1489396406d81f9e1159e88e048', '57df48b8b361a7137b654ed1c00523cf5e5ab45d', 'profrodai/zeocore', 65),
    'zeoconnect': (Path('/Users/rodbot/code/zeroemployeeorg/worktrees/zeoconnect-zcp4-native-20260909'), 'fc82b60c0d22c1e0cf4702142e4459f3ac28e198', 'c004d4ecfb526ec5c7d316012696fa14550c9df9', 'rodriveracom/zeoconnect', 5),
    'resources': (Path('/Users/rodbot/code/zeroemployeeorg/sovereign-agent-resources-worktrees/principal-zcp3-release-0100-20260909'), '11902167912fb0eef31089da3a75c2179971d4ed', '932f2ce27861d42fbb9ff1a3451849004cad011b', 'profrodai/sovereign-agent-resources', 17),
}

def git(root, *args):
    return subprocess.check_output(['git', *args], cwd=root)

# Reuse the stored parser, with byte-preserving reads and no unrelated image index.
original = ast.parse((ROOT / 'tools/stream-instruments/zeo-unified-packet-v1.py').read_text())
extractor = next(ast.literal_eval(node.value) for node in original.body if isinstance(node, ast.Assign) and any(isinstance(target, ast.Name) and target.id == 'EXTRACTOR' for target in node.targets))
extractor = extractor.replace('read_text()', "read_bytes().decode('utf-8')", 1)
extractor = extractor[:extractor.index("page = ['<!doctype html>")] + "print('Verified and extracted', len(seen), 'files')\n"
records = {}

def add(name, data, **metadata):
    assert name not in records, name
    data.decode('utf-8')
    assert not re.search(rb'^~{32}', data, re.M), name
    records[name] = (data, metadata)

for label, (root, base, head, repo, number) in REPOS.items():
    assert git(root, 'rev-parse', 'HEAD').decode().strip() == head
    assert not git(root, 'status', '--porcelain'), f'{label}: dirty candidate'
    changed = git(root, 'diff', '--name-only', base, head).decode().splitlines()
    tracked = git(root, 'ls-tree', '-r', '--name-only', head).decode().splitlines()
    selected = set(changed)
    if label == 'zeocore':
        selected.update(name for name in tracked if name.startswith('src/'))
        selected.update(name for name in tracked if name.startswith('tests/test_integrations/meetings/'))
        selected.update(name for name in tracked if name in {'pyproject.toml', 'uv.lock', 'Makefile', 'hygiene-grepbans.mk', '.importlinter', 'tests/conftest.py', 'tests/test_integrations/conftest.py', 'tests/test_integrations/kit/api_contract.json', 'tests/test_integrations/kit/conftest.py'})
    elif label == 'zeoconnect':
        selected.update(name for name in tracked if name.startswith(('app/', 'tests/', 'supabase/migrations/', 'scripts/')))
        selected.update(name for name in tracked if name in {'pyproject.toml', 'uv.lock', 'Makefile', 'README.md', 'vercel.json', '.env.example'})
    else:
        selected.update(name for name in tracked if name.startswith(('tools/', 'tests/', 'examples/zeocore-0100/')))
        selected.update(name for name in tracked if name in {'Makefile', 'pyproject.toml', 'uv.lock', 'AGENTS.md', 'SA_VERSION', 'ZEOCORE_VERSION'})
    for name in sorted(selected):
        assert name in tracked, f'deleted file needs explicit preservation: {name}'
        add(label + '/' + name, git(root, 'show', head + ':' + name), repo=repo, commit=head, git_blob=git(root, 'rev-parse', head + ':' + name).decode().strip())
    add('diffs/' + label + '.diff', git(root, 'diff', '--binary', base, head))
    add('commits/' + label + '.txt', git(root, 'show', '--no-patch', '--format=raw', head))
    receipt = subprocess.check_output(['gh', 'pr', 'view', str(number), '--repo', repo, '--json', 'url,state,headRefOid,baseRefOid,reviewDecision,mergeStateStatus,statusCheckRollup'])
    assert json.loads(receipt)['headRefOid'] == head
    add('receipts/' + label + '-pr.json', receipt)
    add('receipts/' + label + '-selection.json', (json.dumps({'base': base, 'head': head, 'changed': changed, 'included': sorted(selected)}, indent=2) + '\n').encode())

runtime = Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907')
runtime_head = '4bacf1a95acc52967dcedd02d7e52a7ae2c64df4'
for name in ['protocol/meeting-v1.schema.json', 'internal/meetings/types.go', 'internal/meetings/store.go', 'internal/service/api.go', 'internal/service/coordinator.go']:
    add('runtime/' + name, git(runtime, 'show', runtime_head + ':' + name), commit=runtime_head)
for stream, number in [('native-zeoconnect-profile', 4), ('native-zeoconnect-profile', 5), ('meeting-adapters', 1), ('meeting-adapters', 2), ('principal-continuation', 2), ('kit-marketing', 7)]:
    matches = list((ROOT / 'projects/zeocore/sow' / stream).glob(f'*-SOW-{number:02d}-*.md'))
    assert len(matches) == 1
    add('sows/' + matches[0].name, matches[0].read_bytes())
for path in sorted(LOCAL.iterdir()):
    if path.is_file() and path.suffix in {'.log', '.json'}:
        add('evidence/' + path.name, path.read_bytes())
add('tools/extract.py', extractor.encode())

intro = '''**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# Zeocore Principal continuation — complete flat review packet

The inherited catalog migration, private member compatibility and meeting adapter implementation are ready for independent protected review. These are implementation candidates, not merged or live-qualified releases.

| Candidate | Exact head | Local validation |
|---|---|---|
| Resources PR17 | 932f2ce27861d42fbb9ff1a3451849004cad011b | All10 actual projects and strict metadata; four live-runner classifier tests |
| Private ZEOconnect PR5 | c004d4ecfb526ec5c7d316012696fa14550c9df9 | 95tests;90.97%coverage; released-client API/SQL/broker traversal |
| Zeocore PR65 | 57df48b8b361a7137b654ed1c00523cf5e5ab45d | 4080tests;4skipped;90.44%coverage; strict docs and unchanged pre-push |

## Scope and remaining conditions

Resources carries the guarded0.10 migration, ten verified resources, exact superseded Notion implementation, preserved Supabase, unchanged Sovereign Agent1.4 and immutable Creator0.9 transitive exception. The additional profile lab runs the same business function in three placements. The opt-in live Drive runner remains unexecuted; its offline tests cannot establish live acceptance.

Private member compatibility preserves seven routes and authenticates revision, pending pairing, version, body limits, rotation, account-bound artifacts and revocation. Docs returns the released client's plain-text shape. Broker service injection reaches the real API; the default production Web remains a health foundation. Actual distinct runtime identities, production service composition and browser consent/enrollment remain prerequisites for member-alpha acceptance.

Six closed meeting adapters now consume the existing runtime's exact authority and receipt API. They provide bounded reads, draft-only Gmail, Notion identity/content checks, no redispatch of ambiguity and post-admission observations. The guide is wired into the site and explicitly source-only beyond published0.10.0. Runtime authority and provider responses are controlled fixtures in the tests; no live lease, entitlement, recipient approval or delivery is inferred.

Kit's full published source is byte-identical to the September7pin. The initial comparator mistakenly treated fixture transformations as upstream differences; monitor-v2 corrects it using complete-document digest equality. Both records are retained. Today's check is not retroactive proof of pre-release timing. Repeat by2026-10-07 and before the next release. KitK1/K2/K3, HubSpotF2, entitlements, email rendering and designated recipient delivery still need credential-bound controlled qualification.

Normal independent review is still required on all three exact heads. No self-approval, admin bypass, account substitution, provider email or billable image action occurred. Source/gate success does not discharge the remaining live and integration conditions.

## How to review this file

Every changed consumer/source file is included verbatim, along with the full public src tree, complete private app/tests/migrations, resource checking machinery, relevant runtime schema/store/API, diffs, SOWs and complete passing/failing logs. Unchanged unrelated public test suites and third-party installations are not duplicated; this is a source-review packet, not a self-contained offline dependency distribution. Per-PR snapshots carry their fetch-time status. Historical failure logs remain failures; final gate logs identify the tested heads.

Each record carries path, exact byte count and SHA256; committed source also carries repo, commit and Git blob ID. The extractor is copied from the stored zeo-unified-packet-v1 parser with byte-preserving reads and its unrelated image index removed. It refuses duplicate/escaping paths and digest/length mismatch. Save the following script as extract.py, then run `python3 extract.py packet.md new-directory`. No archive or network is needed for review extraction.

```python
''' + extractor + '\n```\n'
parts = [intro]
for name, (data, metadata) in records.items():
    meta = {'path': name, 'encoding': 'utf-8', 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest(), **metadata}
    parts.append('\n### ' + name + '\n\n<!-- ZEO-EMBED ' + json.dumps(meta) + ' -->\n' + '~' * 32 + 'text\n' + data.decode() + '\n' + '~' * 32 + '\n')
packet = ''.join(parts).encode()
PACKET.parent.mkdir(parents=True, exist_ok=True)
with PACKET.open('xb') as output:
    output.write(packet)
with tempfile.TemporaryDirectory(prefix='zcp4-flat-') as directory:
    folder = Path(directory)
    helper = folder / 'extract.py'; helper.write_text(extractor)
    subprocess.run([sys.executable, str(helper), str(PACKET), str(folder / 'out')], check=True)
    for name, (data, _metadata) in records.items():
        assert (folder / 'out' / name).read_bytes() == data, name
    tampered = folder / 'tampered.md'
    first_name = next(iter(records)); first_data = records[first_name][0]
    assert first_data
    token = ('~' * 32 + 'text\n').encode() + first_data
    assert packet.count(token) == 1
    tampered.write_bytes(packet.replace(token, token[:-1] + bytes([token[-1] ^ 1]), 1))
    rejected = subprocess.run([sys.executable, str(helper), str(tampered), str(folder / 'rejected')], capture_output=True)
    assert rejected.returncode != 0, 'tampered packet passed'
print(json.dumps({'path': str(PACKET.relative_to(ROOT)), 'records': len(records), 'bytes': len(packet), 'sha256': hashlib.sha256(packet).hexdigest(), 'tamper_refused': True}, indent=2))
