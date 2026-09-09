# PROVES: Mechanical and playback evidence is a bounded flat file with verified native output hashes.
# PAID-FAILURE: Large review attachments and readiness-only checks obscured actual user-visible defects.
# proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import base64
import hashlib
import json
import sys
from pathlib import Path

org, media, packet = map(Path, sys.argv[1:4])
review = media / 'shutter-frame-review-v1'
outputs = []
for folder in ['mechanical-shutter-prepared-v1', 'mechanical-shutter-speech-v1', 'mechanical-shutter-episode-v1', 'shutter-frame-review-v1']:
    for file in sorted((media / folder).rglob('*')):
        if not file.is_file() or 'bundle' in file.parts:
            continue
        b = file.read_bytes()
        outputs.append({'file': str(file.relative_to(media)), 'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest()})
assert len({r['file'] for r in outputs}) == len(outputs)
ledger = review / 'outputs.json'
with ledger.open('x') as f:
    f.write(json.dumps({'root': str(media), 'outputs': outputs}, indent=2) + '\n')
records = [org / 'projects/ducktyper/briefs/ducktyper-ir-bible-face-construction-v4-2026-09-09.md']
records += [media / f for f in ['mechanical-shutter-prepared-v1/report.json', 'mechanical-shutter-prepared-v1/audit.json', 'mechanical-shutter-speech-v1/mator-100/report.json', 'mechanical-shutter-episode-v1/report.json', 'shutter-frame-review-v1/manifest.json', 'shutter-frame-review-v1/browser-audit.json', 'shutter-frame-review-v1/outputs.json']]
records += [media / f'mechanical-shutter-prepared-v1/mator/shutter-{n}.svg' for n in range(3)]
records += [review / f'{name}-compatibility.json' for name in ['mator', 'profrod', 'quackster']]
records += [org / 'tools/stream-instruments' / name for name in ['dtp3-mechanical-shutter-prepare-v1.mjs', 'dtp3-facial-speech-wire-v6.mts', 'dtp3-facial-episode-render-v6.mjs', 'dtp3-shutter-audit-v3.mjs', 'dtp3-frame-review-v1.mjs', 'dtp3-frame-review-browser-audit-v1.mjs']]
chunks = ['# DuckTyper — mechanical Mator and grey-video correction\n\n**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING\n\nMator is a1950s robot with a mechanical shutter. The organic mouth family is rejected. The primary review now uses embedded image frames and original audio, avoiding the reported grey-video decoder path. Compatible actual EpisodeComposition MP4 derivatives are also supplied locally. The exact operator-client failure cause is unknown; Chromium picture tests pass. This single flat file carries the new construction, browser evidence and output hashes. The large local playback HTML/videos are not forwarding attachments.\n\nThe contact image shows closed,half-open,open mechanical states. Raster checks do not supply the operator art verdict. Quackster retains bounded acceptance; ProfRod and this Mator remain candidates.\n']
image = (review / 'shutter-contact.jpg').read_bytes()
chunks.append(f'\nJPEG bytes: {len(image)}; SHA256: {hashlib.sha256(image).hexdigest()}\n\n<img alt="Mechanical shutter closed half open" src="data:image/jpeg;base64,{base64.b64encode(image).decode()}">\n\nIf the viewer suppresses data images, decode the JPEG payload locally.\n')
for file in records:
    b = file.read_bytes()
    name = str(file.relative_to(org)) if file.is_relative_to(org) else str(file.relative_to(media))
    chunks.append(f'\n## Embedded record: {name}\n\nBytes: {len(b)}; SHA256: {hashlib.sha256(b).hexdigest()}\n\n~~~~~~~~~~text\n{b.decode()}' + ('' if b.endswith(b'\n') else '\n') + '~~~~~~~~~~\n')
b = ''.join(chunks).encode()
assert len(b) < 1_000_000
with packet.open('xb') as f:
    f.write(b)
receipt = {'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest(), 'textRecords': len(records), 'images': 1, 'outputs': len(outputs)}
with (review / 'packet-receipt.json').open('x') as f:
    f.write(json.dumps(receipt, indent=2) + '\n')
print(json.dumps(receipt))
