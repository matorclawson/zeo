from pathlib import Path
import subprocess,json,base64
p=Path(__file__).resolve().parent;w=p/'manager';z='/Users/rodbot/zeo/bin/zgh';repo='repos/zeroemployeeorg/pomar';out=p/'manager-publication';out.mkdir(mode=0o700,exist_ok=True)
def git(*a):return subprocess.check_output(['git','-C',str(w),*a])
def api(n,route,val):
 f=out/(n+'-request.json');f.write_text(json.dumps(val));r=subprocess.check_output([z,'api',repo+route,'--method','POST','--input',str(f)]);(out/(n+'-response.json')).write_bytes(r);return json.loads(r)
head=git('rev-parse','HEAD').decode().strip();assert head=='d3a6ded312e63bb7a05c2c8b3abdaa90cd427e44';assert not git('status','--porcelain');parent=git('rev-parse','HEAD^').decode().strip();tree=[]
for i,line in enumerate(git('diff-tree','--no-commit-id','--raw','-r',head).decode().splitlines()):
 meta,path=line.split('\t');oldmode,mode,oldsha,sha,status=meta.split();assert status in ('A','M');assert path.startswith('internal/manager/') and path.endswith('_test.go');r=api(f'blob-{i}','/git/blobs',{'content':base64.b64encode(git('cat-file','blob',sha)).decode(),'encoding':'base64'});assert r['sha']==sha;tree.append({'path':path,'mode':mode,'type':'blob','sha':sha})
r=api('tree','/git/trees',{'base_tree':git('rev-parse','HEAD^:').decode().strip(),'tree':tree});assert r['sha']==git('rev-parse','HEAD:').decode().strip()
def identity(k):return dict(zip(['name','email','date'],git('show','-s','--format=%'+k+'n%x00%'+k+'e%x00%'+k+'I','HEAD').decode().strip().split('\0')))
r=api('commit','/git/commits',{'message':git('show','-s','--format=%B','HEAD').decode(),'tree':r['sha'],'parents':[parent],'author':identity('a'),'committer':identity('c')});assert r['sha']==head
branch='pomar-codex/manager-socket-ready-20261009';r=api('ref','/git/refs',{'ref':'refs/heads/'+branch,'sha':head});assert r['object']['sha']==head
body='''Manager tests sometimes observe a Unix socket before the server finishes setting its permissions and accepting connections. Wait for the expected final mode and a successful bounded connection before making assertions. This addresses the connection-refused and transient-mode failures reported by POMAR-CC.

<details><summary>Change and validation</summary>

Only test helpers and their callers change. The readiness check requires a socket, its expected mode, and a connection; it has a bounded wait. Production server behavior, account permissions and running services are unchanged.

This is a draft at exact head `d3a6ded312e63bb7a05c2c8b3abdaa90cd427e44`. The two affected tests have completed 25 repetitions with race detection. Full native `make verify` is currently running through the normal shared host reservation; its actual terminal result and independent review will follow before readiness for merge is claimed.

</details>
'''
# The focused receipt must already have completed successfully.
stress=(p/'manager-socket-stress.log').read_text();assert 'ok  ' in stress or 'ok\t' in stress;assert 'FAIL' not in stress
r=api('pr','/pulls',{'title':'Wait for manager socket permissions and connection in tests','head':branch,'base':'main','body':body,'draft':True});print(r['html_url'])
rb=subprocess.check_output([z,'api',repo+'/pulls/'+str(r['number'])]);(out/'pr-readback.json').write_bytes(rb);assert json.loads(rb)['head']['sha']==head;assert json.loads(rb)['body']==body
