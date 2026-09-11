# PROVES: Every delivered payload has a digest and the ZIP round-trips those exact bytes.
# PAID-FAILURE: A local rendered artifact without a verified downloadable bundle is not durable delivery.
# proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import hashlib
import json
import sys
import zipfile
from pathlib import Path

root = Path(sys.argv[1])
archive = root / 'profrod-native-hair-v1.zip'
assert not archive.exists()
for name in ['hair-review-verification-v1.json', 'hair-verification-v1.json', 'hair-geometry-v1.json']:
    assert json.loads((root / name).read_text())['passed'], name
files = sorted(p for p in root.rglob('*') if p.is_file())
manifest = {'created': '2026-09-10', 'renderer': 'rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7', 'source': 'candidate-v3', 'initialFrame': 138, 'files': [{'path': str(p.relative_to(root)), 'bytes': p.stat().st_size, 'sha256': hashlib.sha256(p.read_bytes()).hexdigest()} for p in files]}
(root / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
files.append(root / 'manifest.json')
with zipfile.ZipFile(archive, 'x', zipfile.ZIP_DEFLATED) as z:
    for p in files:
        z.write(p, str(p.relative_to(root)))
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
    for f in manifest['files']:
        assert hashlib.sha256(z.read(f['path'])).hexdigest() == f['sha256'], f['path']
    assert len(z.namelist()) == len(files)
print(json.dumps({'path': str(archive), 'members': len(files), 'bytes': archive.stat().st_size, 'sha256': hashlib.sha256(archive.read_bytes()).hexdigest()}))
