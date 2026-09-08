#!/usr/bin/env python3
# PROVES: The flat packet carries 121 source bytes bound to the stated Git commit trees and PR93 receipt.
# PAID-FAILURE: Issue602 comment5578275000 found the source manifest and final-head receipt outside the flat file.
# proven-at: rodriveracom/zero-employee@185e37fdc4c1b74bd9e8d889497fe791470d42c1
import base64
import hashlib
import json
from pathlib import Path
import sys


def require(ok, message):
    if not ok:
        raise ValueError(message)


def object_id(kind, data):
    return hashlib.sha1(kind.encode() + b' ' + str(len(data)).encode() + b'\0' + data).hexdigest()


def verify(packet):
    start = b'\n<!-- ZEO602-INLINE-EVIDENCE-V1 -->\n```json\n'
    end = b'\n```\n<!-- ZEO602-INLINE-EVIDENCE-END-V1 -->'
    require(packet.count(start) == 1 and packet.count(end) == 1, 'unique inline evidence required')
    evidence = json.loads(packet.split(start, 1)[1].split(end, 1)[0])
    region = evidence['source_region']
    old = packet[region['offset']:region['offset'] + region['bytes']]
    require(hashlib.sha256(old).hexdigest() == region['sha256'], 'retained packet mismatch')
    objects = {}
    for oid, obj in evidence['git_objects'].items():
        data = base64.b64decode(obj['base64'], validate=True)
        require(object_id(obj['kind'], data) == oid, 'Git object hash mismatch')
        objects[oid] = (obj['kind'], data)

    def tree_for(commit):
        kind, data = objects[commit]
        require(kind == 'commit' and data.startswith(b'tree '), 'commit object required')
        return data.splitlines()[0][5:].decode()

    def path_blob(commit, path):
        oid = tree_for(commit)
        for segment in path.split('/'):
            kind, data = objects[oid]
            require(kind == 'tree', 'directory tree required')
            entries = {}
            while data:
                header, data = data.split(b'\0', 1)
                mode, name = header.split(b' ', 1)
                require(len(data) >= 20, 'truncated tree')
                entries[name.decode()] = data[:20].hex()
                data = data[20:]
            require(segment in entries, 'source missing from tree')
            oid = entries[segment]
        return oid

    sources = evidence['sources']
    require(len(sources) == 121 and len({s['path'] for s in sources}) == 121, '121 unique sources required')
    require(tree_for(evidence['head']) == tree_for(evidence['merged']), 'PR93 merge changed tree')
    for source in sources:
        a, b = source['content_start_byte'], source['content_end_byte']
        require(0 <= a <= b <= len(old), 'source range invalid')
        data = old[a:b]
        require(hashlib.sha256(data).hexdigest() == source['sha256'], 'source digest mismatch')
        require(object_id('blob', data) == path_blob(evidence['head'], source['path']), 'source not bound to Git tree')
    for source in evidence['cancellation_paths']:
        require(path_blob(evidence['reviewed'], source) == path_blob(evidence['pr92_head'], source), 'PR92 cancellation source changed')
    receipt = evidence['pr93_receipt']
    require(receipt['state'] == 'MERGED' and receipt['headRefOid'] == evidence['head'] and receipt['mergeCommit']['oid'] == evidence['merged'], 'PR93 receipt mismatch')
    passed = {x['name'] for x in receipt['statusCheckRollup'] if x['status'] == 'COMPLETED' and x['conclusion'] == 'SUCCESS'}
    require({'go', 'python', 'macos-unit1', 'zeo'} <= passed, 'required CI evidence absent')
    require(any(r['state'] == 'APPROVED' and r['commit']['oid'] == evidence['head'] for r in receipt['reviews']), 'exact-head approval absent')
    return evidence


if __name__ == '__main__':
    try:
        result = verify(Path(sys.argv[1]).read_bytes())
    except (ValueError, KeyError, IndexError) as exc:
        raise SystemExit(f'FAIL: {exc}')
    print(f"PASS: 121 sources bound to {result['head']}; identical merged tree; PR92 cancellation equality; PR93 merge and checks embedded")
