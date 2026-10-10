import pathlib,urllib.request,hashlib,json,datetime
s=pathlib.Path(__file__).resolve().parent;p=s/'venue-postgres-inputs';p.mkdir(mode=0o700,exist_ok=True)
base='https://ftp.postgresql.org/pub/source/v17.11/'
with urllib.request.urlopen(base+'postgresql-17.11.tar.bz2.sha256',timeout=40) as r:checksum=r.read(1024)
(p/'postgresql-17.11.tar.bz2.sha256').write_bytes(checksum);wanted=checksum.decode().split()[0];assert len(wanted)==64
url=base+'postgresql-17.11.tar.bz2'
with urllib.request.urlopen(url,timeout=60) as r:b=r.read(40*1024**2)
assert len(b)==21787224 and hashlib.sha256(b).hexdigest()==wanted
(p/'postgresql-17.11.tar.bz2').write_bytes(b)
files=[{'file':'postgresql-17.11.tar.bz2','bytes':len(b),'sha256':wanted,'url':url,'binding':'official upstream observed checksum over HTTPS; build NOT_RUN'}]
index=s.parent/'image-preparation/bookworm.Packages';text=index.read_text();db={}
for block in text.split('\n\n'):
 fields={}
 for line in block.splitlines():
  if not line.startswith(' ') and ': ' in line:
   k,v=line.split(': ',1);fields[k]=v
 if fields.get('Package') in ['libsodium-dev','libsodium23']:db[fields['Package']]=fields
assert len(db)==2
for name,d in sorted(db.items()):
 assert d['Architecture']=='arm64';url='https://deb.debian.org/debian/'+d['Filename'];size=int(d['Size']);assert size<1024**2
 with urllib.request.urlopen(url,timeout=40) as r:b=r.read(size+1)
 assert len(b)==size and hashlib.sha256(b).hexdigest()==d['SHA256']
 f=pathlib.PurePosixPath(d['Filename']).name;(p/f).write_bytes(b);files.append({'file':f,'package':name,'version':d['Version'],'architecture':d['Architecture'],'depends':d.get('Depends'),'bytes':size,'sha256':d['SHA256'],'url':url,'index_sha256':hashlib.sha256(index.read_bytes()).hexdigest(),'binding':'existing retained Bookworm package index; no install or extraction'})
report={'observed_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'status':'source/package bytes prepared; no host install or guest build','files':files,'vault_source_pin':'NOT_FETCHED: existing zgh refused supabase/vault outside allowlist; no alternate fetch or policy expansion attempted','base_build_inputs':{'gcc':'existing guest12.2.0','libssl-dev':'existing base3.0.20-1~deb12u2','libicu-dev':'existing base72.1-3+deb12u1'},'remaining':['approved exact vault0.3.1 source pin/handoff','pinned Hatchling build-tool dependencies','guest build/runtime qualification']}
(s/'venue-postgres-inputs-receipt.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({'files':len(files),'bytes':sum(x['bytes'] for x in files),'postgres_sha256':wanted}))
