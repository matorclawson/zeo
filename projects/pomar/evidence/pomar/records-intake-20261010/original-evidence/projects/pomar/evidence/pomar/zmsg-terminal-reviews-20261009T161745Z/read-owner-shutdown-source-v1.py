from pathlib import Path
import json,subprocess,base64,hashlib
p=Path(__file__).resolve().parent;gh='/Users/rodbot/zeo/bin/zgh';repo='repos/rodriveracom/zero-employee';head='3158a52beb1858f1499c7de598d408f1353a6752'
t=json.loads(subprocess.check_output([gh,'api',repo+'/git/trees/'+head+'?recursive=1']));assert not t.get('truncated');(p/'rt3158-tree.json').write_text(json.dumps(t));items={e['path']:e for e in t['tree']}
names=[k for k in items if k.startswith('cmd/zeo/') and ('daemon' in k or k.endswith('/main.go'))];print('chosen',names)
for name in names:
 e=items[name];v=json.loads(subprocess.check_output([gh,'api',repo+'/git/blobs/'+e['sha']]));raw=base64.b64decode(v['content']);assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==e['sha'];f=p/'rt3158-source'/name;f.parent.mkdir(parents=True,exist_ok=True);f.write_bytes(raw)
