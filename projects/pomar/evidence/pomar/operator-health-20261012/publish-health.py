from pathlib import Path
import json,subprocess
w=Path(__file__).resolve().parent;repo=w/'source';z='/Users/rodbot/zeo/bin/zgh';r='repos/matorclawson/pomar'
def git(*args): return subprocess.check_output(['git','-C',str(repo),*args])
def api(tag,path,body=None,method='POST'):
    args=[z,'api',r+path]
    if body is not None:
        p=w/(tag+'-request.json');p.write_text(json.dumps(body));args+=['--method',method,'--input',str(p)]
    raw=subprocess.check_output(args);(w/(tag+'-response.json')).write_bytes(raw);return json.loads(raw)
head=git('rev-parse','HEAD').decode().strip();parent=git('rev-parse','HEAD^').decode().strip();tree=git('rev-parse','HEAD^{tree}').decode().strip()
assert head=='bb84becf7befe3389f7b757962feec165eb624b3' and parent=='6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25'
assert not git('status','--porcelain').strip()
proof=json.loads((w/'native-verification.json').read_text());assert proof['head']==head and proof['result']=='PASS'
changes=[]
for path in git('diff-tree','--no-commit-id','--name-only','-r',parent,head).decode().splitlines():
    mode,kind,blob=git('ls-tree',head,'--',path).decode().split('\t')[0].split()
    changes.append({'path':path,'mode':mode,'type':kind,'content':git('show',head+':'+path).decode()})
t=api('source-tree','/git/trees',{'base_tree':git('rev-parse',parent+'^{tree}').decode().strip(),'tree':changes});assert t['sha']==tree
who=git('show','-s','--format=%an%n%ae%n%aI%n%cn%n%ce%n%cI',head).decode().splitlines();message=git('cat-file','commit',head).split(b'\n\n',1)[1].decode()
commit=api('source-commit','/git/commits',{'message':message,'tree':tree,'parents':[parent],'author':dict(zip(['name','email','date'],who[:3])),'committer':dict(zip(['name','email','date'],who[3:]))});assert commit['sha']==head
branch='pomar/health-20261012'
ref=api('source-ref','/git/refs',{'ref':'refs/heads/'+branch,'sha':head});assert ref['object']['sha']==head
body='Operators need a clear overview before deciding whether to submit work or investigate a wait. Add `pomar health` with a concise human report and versioned JSON, using the existing authorized capacity and signing-key reads.\n\n<details><summary>Behavior and evidence boundaries</summary>\n\nReport manager response status, selected socket, client version/source, configured budget, disk, known attempts, current caller-visible class fits and numerical deficits. Drain remains a separate admission fence. Legacy idle fit never becomes current room. Optional expected public-key ID comes from an independent binding; matching bytes does not authenticate endpoint possession or execution. Physical pressure, external/retained claims, installed service signature, guest/helper execution and fleet queues remain explicit unknowns.\n\nA shared eight-second deadline and one-MiB response limits bound the two existing GETs; no redirects, alternate socket, privileged file reads, retry, submission, grant or service changes. The human and JSON views share the same observations. Existing doctor/status/jobs behavior stays compatible.\n\n</details>\n\n<details><summary>Qualification and operator roadmap</summary>\n\nExact head passed full native make verify and manager/npmproxy/CLI race tests. Scenario tests cover current typed deficits, legacy missing current-fit evidence, drain with mismatched expected key, denied/malformed/oversized/redirect replies, shared deadlines and explicit target selection; only the two GET routes are called.\n\nREADME and operations point to a single health/diagnostics guide covering client checks, capacity, job progress, final signed results and scoped storage. Wider host/release, live logs, waits, retained-state health, support bundles and fleet views stay on the documented I2/I5/shared-release plan. This is source only: the separate approved6e13 diagnostic manager signing/owner rollout remains the immediate original npm-stall dependency, and this client does not repair that stall or install a service.\n\n</details>\n'
p=w/'source-pr-request.json';p.write_text(json.dumps({'title':'Explain Pomar health and current admission with bounded diagnostics','head':'matorclawson:'+branch,'base':'main','body':body,'draft':False}))
raw=subprocess.check_output([z,'api','repos/zeroemployeeorg/pomar/pulls','--method','POST','--input',str(p)]);(w/'source-pr-response.json').write_bytes(raw);pr=json.loads(raw)
assert pr['head']['sha']==head
receipt={'head':head,'parent':parent,'tree':tree,'number':pr['number'],'url':pr['html_url'],'source_repository':'matorclawson/pomar','branch':branch,'gold_source_push':False,'exact_objects':'PASS','Architect_first_review':'PENDING'}
(w/'source-publication.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt))
