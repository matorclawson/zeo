from pathlib import Path
import subprocess,json,base64,hashlib,concurrent.futures
p=Path(__file__).resolve().parent;gh='/Users/rodbot/zeo/bin/zgh';root='repos/zeroemployeeorg/pomar'
def api(route):return json.loads(subprocess.check_output([gh,'api',root+'/'+route]))
def read(n):
 pr=api('pulls/'+str(n));(p/f'pr{n}.json').write_text(json.dumps(pr,indent=2));files=api(f'pulls/{n}/files?per_page=100');assert len(files)<100
 (p/f'pr{n}-files.json').write_text(json.dumps(files,indent=2));tree=api('git/trees/'+pr['head']['sha']+'?recursive=1');assert not tree.get('truncated');(p/f'pr{n}-tree.json').write_text(json.dumps(tree,indent=2));entries={e['path']:e for e in tree['tree']};d=p/f'pr{n}-source';d.mkdir(exist_ok=False)
 wanted=[f['filename'] for f in files if f['status']!='removed']
 wanted +=[name for name in entries if name=='AGENTS.md' or name.endswith('/AGENTS.md')]
 for name in sorted(set(wanted)):
  e=entries[name];assert e['type']=='blob';v=api('git/blobs/'+e['sha']);raw=base64.b64decode(v['content']);assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==e['sha'];f=d/name;f.parent.mkdir(parents=True,exist_ok=True);f.write_bytes(raw)
 return {'pr':n,'head':pr['head']['sha'],'state':pr['state'],'merged':pr['merged_at'],'changed':[f['filename'] for f in files],'fetched':len(set(wanted))}
for result in concurrent.futures.ThreadPoolExecutor(max_workers=3).map(read,[105,106,103,104]):print(json.dumps(result),flush=True)
