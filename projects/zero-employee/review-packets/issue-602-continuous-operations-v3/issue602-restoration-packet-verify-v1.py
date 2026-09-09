#!/usr/bin/env python3
# PROVES: Every included runtime source is bound to its Git tree, with complete cmd/internal/contracts coverage.
# PAID-FAILURE: Issue602 required source bytes and attribution evidence inside one downloadable file.
# proven-at: rodriveracom/zero-employee@9d1dd18427f5150d215e549008076657fca7c1b0
"""Offline verifier; adapted from issue602-flat-packet-verify-v1.py, without approval claims."""
import base64
import hashlib
import json
from pathlib import Path, PurePosixPath
import sys

START = b'\n<!-- ZEO602-RESTORATION-MANIFEST-V1 -->\n```json\n'
END = b'\n```\n<!-- ZEO602-RESTORATION-MANIFEST-END-V1 -->'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def object_id(kind, data):
    return hashlib.sha1(kind.encode() + b' ' + str(len(data)).encode() + b'\0' + data).hexdigest()


def verify(packet):
    require(packet.count(START) == 1 and packet.count(END) == 1, 'unique manifest required')
    manifest = json.loads(packet.split(START, 1)[1].split(END, 1)[0])
    objects = {}
    for oid, entry in manifest['git_objects'].items():
        data = base64.b64decode(entry['base64'], validate=True)
        require(object_id(entry['kind'], data) == oid, 'Git object hash mismatch')
        objects[oid] = (entry['kind'], data)

    def tree_for(commit):
        kind, data = objects[commit]
        require(kind == 'commit' and data.startswith(b'tree '), 'commit object required')
        return data.splitlines()[0][5:].decode()

    def entries(oid):
        kind, data = objects[oid]
        require(kind == 'tree', 'tree object required')
        result = {}
        while data:
            header, data = data.split(b'\0', 1)
            mode, name = header.split(b' ', 1)
            require(len(data) >= 20, 'truncated tree')
            result[name.decode()] = (mode.decode(), data[:20].hex())
            data = data[20:]
        return result

    def locate(commit, path):
        oid = tree_for(commit)
        mode = '40000'
        for part in path.split('/'):
            require(part not in ('', '.', '..'), 'unsafe source path')
            mode, oid = entries(oid)[part]
        return mode, oid

    sources = {}
    for source in manifest['sources']:
        key = (source['revision'], source['path'])
        require(key not in sources, 'duplicate source')
        start, size = source['offset'], source['bytes']
        require(0 <= start <= start + size <= len(packet), 'source range invalid')
        data = packet[start:start + size]
        if source['encoding'] == 'base64':
            data = base64.b64decode(data, validate=True)
        else:
            require(source['encoding'] == 'utf8', 'unknown source encoding')
        require(hashlib.sha256(data).hexdigest() == source['sha256'], 'source digest mismatch')
        mode, oid = locate(*key)
        require(source['mode'] == mode and object_id('blob', data) == oid, 'source not bound to Git tree')
        sources[key] = data

    def walk(oid, prefix):
        paths = set()
        for name, (mode, child) in entries(oid).items():
            path = prefix + '/' + name
            if mode == '40000':
                paths |= walk(child, path)
            else:
                paths.add(path)
        return paths

    head, base = manifest['head'], manifest['base']
    require(set(manifest['complete_roots']) == {'cmd', 'internal', 'contracts'}, 'coverage roots changed')
    required = set()
    for root in manifest['complete_roots']:
        mode, oid = locate(head, root)
        require(mode == '40000', 'coverage root is not a tree')
        required |= walk(oid, root)
    included = {path for revision, path in sources if revision == head}
    require(required <= included, 'runtime source coverage incomplete')
    require({'go.mod', 'go.sum', 'Makefile', 'docs/operator-seat-restoration-v1.md'} <= included, 'build/runbook source absent')
    visited, pending = set(), [head]
    while pending:
        oid = pending.pop()
        if oid in visited:
            continue
        visited.add(oid)
        if oid == base:
            break
        kind, data = objects[oid]
        require(kind == 'commit', 'history commit required')
        pending.extend(line[7:].decode() for line in data.splitlines() if line.startswith(b'parent ') and line[7:].decode() in objects)
    require(base in visited, 'base ancestry not established')
    for entry in manifest['evidence']:
        data = packet[entry['offset']:entry['offset'] + entry['bytes']]
        require(hashlib.sha256(data).hexdigest() == entry['sha256'], 'evidence bytes changed')
    return manifest, sources


if __name__ == '__main__':
    try:
        manifest, sources = verify(Path(sys.argv[1]).read_bytes())
        if len(sys.argv) == 3:
            destination = Path(sys.argv[2])
            destination.mkdir(exist_ok=False)
            for (revision, name), data in sources.items():
                if revision != manifest['head']:
                    continue
                relative = PurePosixPath(name)
                require(not relative.is_absolute() and '..' not in relative.parts, 'unsafe export path')
                target = destination.joinpath(*relative.parts)
                target.parent.mkdir(parents=True, exist_ok=True)
                with target.open('xb') as file:
                    file.write(data)
        print(f"PASS: {len(sources)} sources bound to Git trees; complete runtime roots; head {manifest['head']}; base ancestry and evidence hashes verified. No review/merge approval inferred.")
    except (ValueError, KeyError, IndexError, OSError) as exc:
        raise SystemExit(f'FAIL: {exc}')
