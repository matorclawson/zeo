from pathlib import Path
import subprocess,json,base64,hashlib
w=Path(__file__).resolve().parent;s=w/'codex-seat-source';z='/Users/rodbot/zeo/bin/zgh'
def git(*a):return subprocess.check_output(['git','-C',str(s),*a])
def api(tag,path,body,method="POST"):
 p=w/(tag+'-request.json');p.write_text(json.dumps(body));raw=subprocess.check_output([z,'api',path,'--method',method,'--input',str(p)]);(w/(tag+'-response.json')).write_bytes(raw);return json.loads(raw)
head=git('rev-parse','HEAD').decode().strip();gate=json.loads((w/'codex132-n-gate-result.json').read_text());assert gate['head']==head and gate['exit_code']==0 and gate['source_stable_clean'];assert git('status','--porcelain')==b''
parent='dc0e4e9361dd48923a3ae957e137687f0a6251bb'
# Publish both local commits exactly, preserving the staged source parent.
commits=git('rev-list','--reverse',parent+'..'+head).decode().splitlines()
for n,sha in enumerate(commits):
 old=git('rev-parse',sha+'^').decode().strip();paths=git('diff-tree','--no-commit-id','--name-only','-r',old,sha).decode().splitlines();changes=[]
 for i,name in enumerate(paths):
  assert name.startswith(('cmd/pomar/','cmd/pomar-agent-guest/','host/Sources/PomarHostCore/','host/Tests/PomarHostTests/','internal/agentenv/','internal/codexseat/','internal/seatdecl/','docs/'))
  data=git('show',sha+':'+name);r=api('codex132-n-%d-blob-%d'%(n,i),'repos/matorclawson/pomar/git/blobs',{'encoding':'base64','content':base64.b64encode(data).decode()});assert r['sha']==git('rev-parse',sha+':'+name).decode().strip();changes.append({'path':name,'mode':'100644','type':'blob','sha':r['sha']})
 tree=api('codex132-n-%d-tree'%n,'repos/matorclawson/pomar/git/trees',{'base_tree':git('rev-parse',old+'^{tree}').decode().strip(),'tree':changes});assert tree['sha']==git('rev-parse',sha+'^{tree}').decode().strip()
 who=git('show','-s','--format=%an%n%ae%n%aI%n%cn%n%ce%n%cI',sha).decode().splitlines();msg=git('cat-file','commit',sha).split(b'\n\n',1)[1].decode();r=api('codex132-n-%d-commit'%n,'repos/matorclawson/pomar/git/commits',{'message':msg,'tree':tree['sha'],'parents':[old],'author':dict(zip(['name','email','date'],who[:3])),'committer':dict(zip(['name','email','date'],who[3:]))});assert r['sha']==sha
branch='pomar/codex-vm-seats-20261014';api('codex132-n-ref','repos/matorclawson/pomar/git/refs/heads/'+branch,{'sha':head,'force':False},'PATCH')
logsha=hashlib.sha256((w/gate['log']).read_bytes()).hexdigest()
body=(w/'codex132-n-pr-template.txt').read_text().replace('@HEAD@',head).replace('@DURATION@',str(gate['duration_seconds'])).replace('@LOGSHA@',logsha)
(w/'codex132-n-pr-body.txt').write_text(body)
r=api('codex132-n-pr','repos/zeroemployeeorg/pomar/pulls/132',{'body':body},'PATCH')
receipt={'head':head,'parent':parent,'commits':commits,'branch':branch,'PR':r['html_url'],'number':r['number'],'draft':r['draft'],'log_sha256':logsha,'exact_objects':'PASS','gate':gate,'receiving_effects':False};(w/'codex132-n-publication.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:receipt[k] for k in ['head','PR','number','draft','log_sha256']}))
