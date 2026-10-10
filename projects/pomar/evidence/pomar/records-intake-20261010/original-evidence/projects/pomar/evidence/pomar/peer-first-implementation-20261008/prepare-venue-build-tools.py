import pathlib,urllib.request,json,hashlib,datetime,tomllib
s=pathlib.Path(__file__).resolve().parent;p=s/'venue-build-tools';p.mkdir(mode=0o700,exist_ok=True);report=[]
for name,version in [('hatchling','1.32.4'),('tomlkit',None),('trove-classifiers',None)]:
 url='https://pypi.org/pypi/'+name+('/'+version if version else '')+'/json'
 with urllib.request.urlopen(url,timeout=30) as r:b=r.read(2*1024**2)
 d=json.loads(b);version=d['info']['version'];(p/(name+'-'+version+'-metadata.json')).write_bytes(b)
 if name!='hatchling':assert not d['info']['requires_dist'],(name,d['info']['requires_dist'])
 wheels=[w for w in d['urls'] if w['filename'].endswith('-py3-none-any.whl')];assert len(wheels)==1
 w=wheels[0];assert w['url'].startswith('https://files.pythonhosted.org/');size=w['size'];assert size<2*1024**2
 with urllib.request.urlopen(w['url'],timeout=30) as r:b=r.read(size+1)
 assert len(b)==size and hashlib.sha256(b).hexdigest()==w['digests']['sha256'];(p/w['filename']).write_bytes(b)
 report.append({'name':name,'version':version,'requires_python':d['info']['requires_python'],'requires_dist':d['info']['requires_dist'],'filename':w['filename'],'bytes':size,'sha256':w['digests']['sha256'],'url':w['url']})
result={'observed_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'role':'separate image build tools; no project lock edits','files':report,'shared_locked_dependencies':{'packaging':'26.3','pathspec':'1.1.1','pluggy':'1.6.0'},'tomli':'not selected: marker python_version<3.11 false on intended3.14','status':'artifact bytes verified; guest resolution/editable installation NOT_RUN'};(s/'venue-build-tools-receipt.json').write_text(json.dumps(result,indent=2)+'\n');print([(x['name'],x['version']) for x in report])
