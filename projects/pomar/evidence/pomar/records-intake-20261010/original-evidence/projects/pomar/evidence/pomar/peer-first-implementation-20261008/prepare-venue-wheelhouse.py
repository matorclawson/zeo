import pathlib,tomllib,json,hashlib,urllib.request,urllib.parse,concurrent.futures,re,datetime,os
s=pathlib.Path(__file__).resolve().parent;p=s/'venue-image-source-inputs';lock=p/'uv.lock';assert hashlib.sha256(lock.read_bytes()).hexdigest()=='2cb29d6b1a6380d3f206ad0c3be23be39adc5eb2e278853bb0eaa942ae948685'
out=s/'venue-wheelhouse';out.mkdir(mode=0o700,exist_ok=True);d=tomllib.loads(lock.read_text());chosen=[];missing=[]
def good(w):
 u=urllib.parse.urlsplit(w['url']);assert u.scheme=='https' and u.hostname=='files.pythonhosted.org' and not u.username and not u.password
 name=pathlib.PurePosixPath(u.path).name;py,abi,plat=name[:-4].rsplit('-',3)[-3:]
 python=any(t=='py3' or t=='cp314' or (abi=='abi3' and re.fullmatch(r'cp3\d+',t) and int(t[2:])<=314) for t in py.split('.'))
 if not python or abi not in ['none','abi3','cp314']:return False
 def platform(t):
  if t=='any':return True
  if not t.endswith('_aarch64'):return False
  if t.startswith('manylinux2014_'):return True
  m=re.match(r'manylinux_(\d+)_(\d+)_aarch64$',t);return bool(m and tuple(map(int,m.groups()))<=(2,36))
 return any(platform(t) for t in plat.split('.'))
for a in d['package']:
 if a['source'].get('editable')=='.':continue
 choices=[w for w in a.get('wheels',[]) if good(w)]
 if not choices:missing.append({'name':a['name'],'version':a['version']});continue
 w=sorted(choices,key=lambda w:(0 if w['url'].endswith('none-any.whl') else 1,w['size'],w['url']))[0];chosen.append({'package':a['name'],'version':a['version'],**w})
assert not missing,missing
assert sum(x['size'] for x in chosen)<200*1024**2
assert len(chosen)==len({pathlib.PurePosixPath(urllib.parse.urlsplit(w['url']).path).name for w in chosen})
def fetch(w):
 name=pathlib.PurePosixPath(urllib.parse.urlsplit(w['url']).path).name;dest=out/name;expected=w['hash'].split(':',1)[1]
 if dest.exists():b=dest.read_bytes()
 else:
  with urllib.request.urlopen(w['url'],timeout=45) as r:b=r.read(w['size']+1)
 assert len(b)==w['size'] and hashlib.sha256(b).hexdigest()==expected,name
 if not dest.exists():
  with dest.open('xb') as f:f.write(b)
 return {'package':w['package'],'version':w['version'],'filename':name,'bytes':len(b),'sha256':expected,'url':w['url']}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:files=list(pool.map(fetch,chosen))
report={'observed_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'source':'38a3fc444dfac8f6dd45237ebe210eaef66d8c88','lock_sha256':hashlib.sha256(lock.read_bytes()).hexdigest(),'target':'CPython3.14 non-free-threaded linux/aarch64 glibc<=2.36','files':files,'bytes':sum(f['bytes'] for f in files),'status':'locked candidate wheel bytes verified; NOT a guest dependency resolution or executed import test','remaining':['guest uv frozen/offline resolution against actual source','pin build-system hatchling and transitive build requirements, absent from uv.lock','PostgreSQL17/vault/pgcrypto build','image guest qualification']}
(s/'venue-wheelhouse-receipt.json').write_text(json.dumps(report,indent=2)+'\n');print(len(files),report['bytes'],'verified bytes; guest resolution NOT_RUN')
