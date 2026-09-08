"""PROVES: Consolidated review stays below 1 MB and preserves all prior code records exactly once.
PAID-FAILURE: 35/76/14 MB archives could not be forwarded to elders.
proven-at: source packet c8f0a5dbdb6b3c7183e7d03888046c68d38fe9442869c023108bacd0ec863447.
"""
import pathlib,hashlib,json,re,base64,sys
org, images, output=map(pathlib.Path,sys.argv[1:])
old=org/'projects/ducktyper/briefs/evidence/ducktyper-paper-performance-elders-v2-2026-09-08.md'
b=old.read_bytes();assert hashlib.sha256(b).hexdigest()=='c8f0a5dbdb6b3c7183e7d03888046c68d38fe9442869c023108bacd0ec863447'
records={}; source_count=0;source_bytes=0
for m in re.finditer(r'^PAPER_RECORD ([^\n]+)\n~~~~~~~~\n(.*?)\n~~~~~~~~\nPAPER_END$',b.decode(),re.M|re.S):
    meta=json.loads(m[1]);label=meta['path']
    if not label.startswith(('code/','zeocore/')):continue
    raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode()
    assert len(raw)==meta['bytes'] and hashlib.sha256(raw).hexdigest()==meta['sha256']
    assert label not in records;records[label]=raw;source_count+=1;source_bytes+=len(raw)
assert source_bytes==577273
for n in ['faces.jpg','joints.jpg']:records['images/'+n]=(images/n).read_bytes()
records['images/provenance.json']=(images/'images.json').read_bytes()
records['review/face-construction.md']=(org/'projects/ducktyper/briefs/ducktyper-ir-bible-face-construction-v1-2026-09-08.md').read_bytes()
records['instruments/compact-images.mjs']=(org/'tools/stream-instruments/dtp3-compact-review-images-v1.mjs').read_bytes()
intro=r"""This is the forwarding replacement for all three earlier large packets. Hard size cap:
1,000,000 bytes. Read the brief first; the searchable source appendix is for counterexamples.
The only binary records are two compressed diagnostic JPEGs. No video, audio or duplicated
inline media IR is embedded. Source records retain their exact original hashes.

To inspect the two figures and source files, save this single file as packet.md and run:

```python
import pathlib,re,json,base64,hashlib
text=pathlib.Path('packet.md').read_text()
root=pathlib.Path('compact-review').resolve()
for m in re.finditer(r'^REVIEW_RECORD ([^
]+)
~~~~~~~~
(.*?)
~~~~~~~~
REVIEW_END$',text,re.M|re.S):
    meta=json.loads(m[1])
    raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode()
    assert len(raw)==meta['bytes'] and hashlib.sha256(raw).hexdigest()==meta['sha256']
    p=(root/meta['path']).resolve()
    assert p.is_relative_to(root)
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_bytes(raw)
```

"""
brief=(org/'projects/ducktyper/briefs/ducktyper-elders-review-brief-v1-2026-09-09.md').read_text()
chunks=[brief,'\n## Forwarding and extraction\n\n',intro,'\n## Source and visual evidence appendix\n']
for label,raw in records.items():
    try:
        content=raw.decode();assert '\x00' not in content and '~~~~~~~~' not in content
        encoding='utf8'
    except(UnicodeDecodeError,AssertionError):content=base64.b64encode(raw).decode();encoding='base64'
    meta={'path':label,'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),'encoding':encoding}
    chunks.append('\nREVIEW_RECORD '+json.dumps(meta,separators=(',',':'))+'\n~~~~~~~~\n'+content+'\n~~~~~~~~\nREVIEW_END\n')
text=''.join(chunks);seen=set()
for m in re.finditer(r'^REVIEW_RECORD ([^\n]+)\n~~~~~~~~\n(.*?)\n~~~~~~~~\nREVIEW_END$',text,re.M|re.S):
    meta=json.loads(m[1]);raw=base64.b64decode(m[2],validate=True) if meta['encoding']=='base64' else m[2].encode();assert raw==records[meta['path']];seen.add(meta['path'])
assert len(seen)==len(records)
payload=text.encode();assert len(payload)<1_000_000,len(payload)
with output.open('xb')as f:f.write(payload)
print(json.dumps({'file':str(output),'bytes':len(payload),'records':len(records),'sourceRecords':source_count,'sourceBytes':source_bytes,'sha256':hashlib.sha256(payload).hexdigest()}))
