from pathlib import Path
import subprocess,json,base64,hashlib,concurrent.futures
w=Path(__file__).resolve().parent;o=w.parents[1]/'org-pomar';z='/Users/rodbot/zeo/bin/zgh';repo='rodriveracom/org-zeroemployeeorg'
def git(*args):return subprocess.check_output(['git','-C',str(o),*args])
def api(tag,path,body=None):
 args=[z,'api','repos/'+repo+path]
 if body is not None:
  p=w/(tag+'-request.json');p.write_text(json.dumps(body));args+=['--method','POST','--input',str(p)]
 raw=subprocess.check_output(args);(w/(tag+'-response.json')).write_bytes(raw);return json.loads(raw)
local=git('rev-parse','HEAD').decode().strip();before=git('rev-parse','HEAD^').decode().strip();assert before=='db930319a1b49c1f94e2ca22e825e7a641d7d4a2'
rows=git('diff-tree','--no-commit-id','--name-status','-r',before,local).decode().splitlines();assert rows and all(r.startswith('A\tprojects/pomar/') for r in rows)
parent='d83fdd26f15a83ad9c9203275de7705aac3747be';base=api('records67b-base','/git/commits/'+parent)
def blob(item):
 i,row=item;name=row.split('\t',1)[1];data=git('show',local+':'+name);r=api('records67b-blob-%02d'%i,'/git/blobs',{'encoding':'base64','content':base64.b64encode(data).decode()});assert r['sha']==git('rev-parse',local+':'+name).decode().strip()
 return {'path':name,'mode':'100644','type':'blob','sha':r['sha']},{'path':name,'sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data),'git_blob':r['sha']}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:result=list(pool.map(blob,enumerate(rows)))
tree=api('records67b-tree','/git/trees',{'base_tree':base['tree']['sha'],'tree':[r[0] for r in result]})
commit=api('records67b-commit','/git/commits',{'message':'Add checksum inventory for exact review and approval-label errata','tree':tree['sha'],'parents':[parent]})
branch='pomar/records-review67b-index-sealed-input-20261014';ref=api('records67b-ref','/git/refs',{'ref':'refs/heads/'+branch,'sha':commit['sha']});assert ref['object']['sha']==commit['sha']
receipt={'repository':repo,'branch':branch,'head':commit['sha'],'parent':parent,'local_records_head':local,'new_files':len(result),'new_bytes':sum(r[1]['bytes'] for r in result),'changes':'additions-only; historical records unchanged','review':'PENDING exact interim review; source PR first review by Architect','canonical_integration':'PENDING Ledger','manifest':[r[1] for r in result]}
(w/'records67b-publication.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:receipt[k] for k in ['head','branch','new_files','new_bytes','review']}))
