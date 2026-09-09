# PROVES: Standing-acting evidence is one bounded flat Markdown with source, geometry, renderer and CLI receipts.
# PAID-FAILURE: Large local videos and HTML cannot be forwarded to the elders as attachments.
# proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import base64
import hashlib
import json
import sys
from pathlib import Path
org, media, packet = map(Path, sys.argv[1:4])
roots = ['standing-cast-v5', 'standing-episode-v4', 'standing-ir-v1', 'standing-review-v6']
ledger = []
for root in roots:
    for file in sorted((media / root).rglob('*')):
        if file.is_file() and 'bundle' not in file.parts:
            b = file.read_bytes()
            ledger.append({'file': str(file.relative_to(media)), 'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest()})
ledger_file = media / 'standing-review-v6/outputs.json'
with ledger_file.open('x') as f:
    f.write(json.dumps({'root': str(media), 'outputs': ledger}, separators=(',', ':')) + '\n')
records = [org / 'projects/ducktyper/briefs/ducktyper-ir-bible-standing-acting-v2-2026-09-09.md']
records += [media / p for p in ['standing-cast-v5/report.json', 'standing-cast-v5/independent-audit-v2.json', 'standing-episode-v4/report.json', 'standing-ir-v1/report.json', 'standing-review-v6/manifest.json', 'standing-review-v6/browser-audit/report.json', 'standing-review-v6/outputs.json']]
records += [media / f'standing-cast-v5/{id}/construction.json' for id in ['mator', 'profrod', 'quackster']]
records += [org / 'tools/stream-instruments' / p for p in ['dtp3-standing-profiles-v2.json', 'dtp3-standing-build-v5.mts', 'dtp3-standing-independent-audit-v4.mts', 'dtp3-standing-episode-render-v2.mjs', 'dtp3-standing-export-v1.mts', 'dtp3-standing-review-v3.mts', 'dtp3-standing-browser-audit-v4.mjs']]
chunks = ['''# DuckTyper — blinking and standing acting for all three characters

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

The operator accepted all three speaking faces and authorized independent blinking and small paper-cutout standing tilts. This delivery implements both for Mator, ProfRod and Quackster, including six admitted IR performances, 747 native frames, six actual EpisodeComposition movies and a decoder-independent combined conversation review. Each character has different timing and restrained movement. Original asset bytes and speech timing remain intact. The new motion is a visual candidate; numerical evidence does not certify naturalness.

This is the only forwarding attachment. Large local players, PNG sequences, audio and videos are represented by hashes, not embedded media. The document includes the current Bible, executable authoring/review instruments, profiles, machine checks and full output ledger. Canonical source assets and audio must still be obtained through the authorized local workspace for full replay; hashes establish identity, not independent external access.

Review focus: do the blink timing and small rigid leans read as living paper cutouts; does the standing cel avoid visible seams; does each character retain identity and a stable ground line? Look for pupil remnants and beak interference in Quackster, and for a lost mechanical lower face in Mator. The original articulated body state is retained and independently reconstructs the accepted resting pixels exactly.

The contact image shows each character during a closed-eye speech exposure, followed by enlarged facial detail. The local player also contains every intervening and open-eye pose with pause, scrub and frame stepping.
''']
b = (media / 'standing-cast-v5/standing-contact.jpg').read_bytes()
chunks.append(f'\nImage bytes: {len(b)}; SHA256: {hashlib.sha256(b).hexdigest()}\n\n<img alt="Mator ProfRod Quackster standing and blink detail" src="data:image/jpeg;base64,{base64.b64encode(b).decode()}">\n')
for file in records:
    b = file.read_bytes()
    name = str(file.relative_to(org)) if file.is_relative_to(org) else str(file.relative_to(media))
    chunks.append(f'\n## Embedded record: {name}\n\nBytes: {len(b)}; SHA256: {hashlib.sha256(b).hexdigest()}\n\n~~~~~~~~~~text\n{b.decode()}' + ('' if b.endswith(b'\n') else '\n') + '~~~~~~~~~~\n')
b = ''.join(chunks).encode()
assert len(b) < 1_000_000, len(b)
with packet.open('xb') as f:
    f.write(b)
receipt = {'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest(), 'textRecords': len(records), 'images': 1, 'outputs': len(ledger)}
with (media / 'standing-review-v6/packet-receipt.json').open('x') as f:
    f.write(json.dumps(receipt, indent=2) + '\n')
print(json.dumps(receipt))
