# PROVES: Every source, movie and review payload round-trips the portable archive.
# PAID-FAILURE: Download links are not proof that a review package contains working payloads.
# proven-at: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997
import hashlib
import json
import sys
import zipfile
from pathlib import Path
root = Path(sys.argv[1])
revision = sys.argv[2]
assert json.loads((root / 'verification-browser.json').read_text())['passed']
archive = root / 'quackster-expression-v1.zip'
assert not archive.exists() and not (root / 'manifest.json').exists()
files = sorted(p for p in root.rglob('*') if p.is_file())
manifest = {'created': '2026-09-11', 'renderer': revision, 'source': 'approved Quackster with continuous native head deformation, blink drawing variants and bilateral foot taps; unchanged approved Mator and ProfRod', 'files': [{'path': str(p.relative_to(root)), 'bytes': p.stat().st_size, 'sha256': hashlib.sha256(p.read_bytes()).hexdigest()} for p in files]}
with (root / 'manifest.json').open('x') as f:
    f.write(json.dumps(manifest, indent=2) + '\n')
files.append(root / 'manifest.json')
with zipfile.ZipFile(archive, 'x', zipfile.ZIP_DEFLATED) as z:
    for p in files:
        z.write(p, str(p.relative_to(root)))
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
    for f in manifest['files']:
        assert hashlib.sha256(z.read(f['path'])).hexdigest() == f['sha256']
print(json.dumps({'path': str(archive), 'members': len(files), 'bytes': archive.stat().st_size, 'sha256': hashlib.sha256(archive.read_bytes()).hexdigest()}))
