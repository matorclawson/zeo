#!/usr/bin/env python3
"""Append the PR92 acceptance evidence without rewriting the reviewed packet."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
RUNTIME = Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907')
LOG = Path('/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage/pr92-acceptance-verify-v2.log')
OLD = ROOT.parent / 'issue-602-pending-cancel-v1'
REVIEWED = '94ee8896f19d81e9691aae36869a656e7424cd59'
HEAD = sys.argv[1]
MERGE = '39284d881a7ee2a71cbc7b84e6f90e64a6ea2c93'

def git(*args):
    return subprocess.check_output(['git', '-C', str(RUNTIME), *args])

def digest(data):
    return hashlib.sha256(data).hexdigest()

assert git('rev-parse', 'HEAD').decode().strip() == HEAD
assert not git('status', '--porcelain')
previous = json.loads((OLD / 'source-manifest-v1.json').read_text())
old_packet = (OLD / previous['file']).read_bytes()
assert len(old_packet) == 652328
assert digest(old_packet) == 'a94c0e94744662c17fb037c9c6a33c1dc81a70b8987743336b3737d905590ba3'
correction = git('diff', '--name-only', MERGE, HEAD).decode().splitlines()
assert correction == ['docs/terminal-pending-cancellation-20260907.md', 'internal/service/launchd/launchd_test.go']
merge_receipt = json.loads((ROOT / 'pr92-merge-receipt-v1.json').read_text())
assert merge_receipt['state'] == 'MERGED'
assert merge_receipt['mergeCommit']['oid'] == MERGE
log = LOG.read_bytes()
assert b'=== make verify GREEN (registry + active projects) ===' in log
packet = bytearray((ROOT / 'acceptance-guide-v2.md').read_bytes())
for name in ('external-review-1-v1.md', 'external-review-2-v1.md'):
    packet.extend(b'\n\n' + (ROOT / name).read_bytes())
packet.extend(b'\n\n## PR92 merge and final-head checks\n\n```json\n')
packet.extend((ROOT / 'pr92-merge-receipt-v1.json').read_bytes())
packet.extend(b'\n```\n\n## Historical reviewed packet, preserved in full\n\nThe following packet is historical evidence at 94ee8896. Its then-open merge and review status is superseded by the acceptance above. The current-source replacements after it include the final PR91 integration and the documentation correction; its original canaries remain scoped to 94ee8896.\n\n')
shift = len(packet)
packet.extend(old_packet)
sources = {s['path']: dict(s, content_start_byte=s['content_start_byte']+shift, content_end_byte=s['content_end_byte']+shift) for s in previous['sources']}
packet.extend(b'\n\n## Complete changes since the reviewed head\n\n```diff\n')
packet.extend(git('diff', REVIEWED, HEAD))
packet.extend(b'\n```\n\n## Current complete replacement and additional files\n')
paths = set(git('diff', '--name-only', REVIEWED, HEAD).decode().splitlines())
paths.update(git('ls-files', 'internal/service/launchd').decode().splitlines())
for path in sorted(paths):
    data = git('show', f'{HEAD}:{path}')
    packet.extend(f'\n### {path}\n\nSHA-256: {digest(data)}\n\n``````text\n'.encode())
    start = len(packet)
    packet.extend(data)
    end = len(packet)
    packet.extend(b'\n``````\n')
    sources[path] = dict(path=path, sha256=digest(data), content_start_byte=start, content_end_byte=end)
packet.extend(b'\n## Initial failed gate and focused fixture regression evidence\n')
for name in ('pr92-acceptance-verify-v1.log', 'pr92-acceptance-launchd-umask077-v1.log', 'pr92-acceptance-launchd-umask022-v1.log'):
    packet.extend(f'\n### {name}\n\n```text\n'.encode())
    packet.extend((LOG.parent / name).read_bytes())
    packet.extend(b'\n```\n')
packet.extend(b'\n## Successful local full verification of the final correction source tree\n\n```text\n')
packet.extend(log)
packet.extend(b'\n```\n')
for s in sources.values():
    data = bytes(packet[s['content_start_byte']:s['content_end_byte']])
    assert digest(data) == s['sha256']
    assert data == git('show', f"{HEAD}:{s['path']}")
name = 'zeo-runtime-issue-602-pr92-acceptance-complete-v1.md'
manifest = dict(head=HEAD, merged=MERGE, reviewed=REVIEWED, file=name, bytes=len(packet), sha256=digest(packet), sources=sorted(sources.values(), key=lambda s: s['path']))
with (ROOT / name).open('xb') as f:
    f.write(packet)
with (ROOT / 'acceptance-manifest-v1.json').open('x') as f:
    json.dump(manifest, f, indent=2)
    f.write('\n')
print(json.dumps({k:v for k,v in manifest.items() if k != 'sources'}, indent=2))
print('Verified complete current sources:', len(sources))
