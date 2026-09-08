"""PROVES: Focused facial feedback and native evidence round-trip with exact byte hashes.
PAID-FAILURE: General implementation packets obscured specific mouth silhouette defects.
proven-at: DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43 operator-reviewed clips.
"""
import base64, hashlib, json, pathlib, re, sys
org, code, evidence, output = map(pathlib.Path,sys.argv[1:])
records={}
def add(label,file):
    assert label not in records
    records[label]=file.read_bytes()
add('proposal.md',org/'projects/ducktyper/briefs/ducktyper-ir-bible-face-construction-v1-2026-09-08.md')
for f in sorted(evidence.iterdir()):
    if f.is_file():add('evidence/'+f.name,f)
for n in ['dtp3-face-feedback-evidence-v1.py','dtp3-face-review-packet-v1.py','dtp3-cast-speech-demo-v1.mts','dtp3-cast-episode-consumer-v1.mts']:
    add('instruments/'+n,org/'tools/stream-instruments'/n)
for n in ['mator.props.json','profrod.props.json','quackster.props.json','root.tsx']:
    add('consumer/'+n,code/'.llm/rigging/cast-consumer-v1'/n)
add('consumer/measured.json',org/'projects/ducktyper/briefs/evidence/cast-actual-episode-consumer-v2-2026-09-08.json')
header=r"""# Facial component construction — focused elders review

Created 2026-09-08. Operator-reviewed source: DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43.

This single Markdown file includes the complete proposal, all twelve original facial
source states, the three actual episode videos and screenshots, exact input IR with
bound sound, the historical extraction script and a diagnostic viewer. It contains
no newly generated or repaired facial artwork. Open evidence/review.html after extraction.
The viewer enlarges unmodified source pixels and overlays the historical crop rectangle.

Every embedded record has a path, byte count and SHA256. The file is self-contained for
visual/code inspection; rerunning the renderer additionally needs the pinned DuckTyper
checkout and its existing dependencies. No Nintendo art or ROMs are included. The cited
reverse-engineered source supports component/image changes, not a particular facial rig.

Extract using Python's standard library:

```python
import base64, hashlib, json, pathlib, re
text=pathlib.Path('packet.md').read_text()
root=pathlib.Path('face-review').resolve()
for m in re.finditer(r'^FACE_RECORD ([^
]+)
~~~~~~~~
(.*?)
~~~~~~~~
FACE_END$',text,re.M|re.S):
    meta=json.loads(m[1])
    raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode()
    assert len(raw)==meta['bytes'] and hashlib.sha256(raw).hexdigest()==meta['sha256']
    path=(root/meta['path']).resolve()
    assert path.is_relative_to(root)
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_bytes(raw)
```

"""
chunks=[header,records['proposal.md'].decode(),'\n## Embedded records\n']
for label,raw in records.items():
    try:
        payload=raw.decode();assert '\x00' not in payload and '~~~~~~~~' not in payload
        encoding='utf8'
    except (UnicodeDecodeError,AssertionError):payload=base64.b64encode(raw).decode();encoding='base64'
    meta={'path':label,'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),'encoding':encoding}
    chunks.append('\nFACE_RECORD '+json.dumps(meta)+'\n~~~~~~~~\n'+payload+'\n~~~~~~~~\nFACE_END\n')
text=''.join(chunks)
seen=set()
for m in re.finditer(r'^FACE_RECORD ([^\n]+)\n~~~~~~~~\n(.*?)\n~~~~~~~~\nFACE_END$',text,re.M|re.S):
    meta=json.loads(m[1]);raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode();assert raw==records[meta['path']];seen.add(meta['path'])
assert len(seen)==len(records)
raw=text.encode();assert len(raw)<95_000_000
with output.open('xb') as f:f.write(raw)
print(json.dumps({'path':str(output),'bytes':len(raw),'records':len(records),'sha256':hashlib.sha256(raw).hexdigest()}))
