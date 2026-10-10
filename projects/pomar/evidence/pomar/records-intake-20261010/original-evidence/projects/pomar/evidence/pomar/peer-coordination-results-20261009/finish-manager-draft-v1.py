from pathlib import Path
import subprocess,json
p=Path(__file__).resolve().parent;out=p/'manager-publication';z='/Users/rodbot/zeo/bin/zgh';repo='repos/zeroemployeeorg/pomar';r=json.loads((out/'commit-response.json').read_text());head=r['sha'];assert head=='075e209bdd09919e4e1579f472b1d51a070181cd';assert r['tree']['sha']=='d34110b4055b5bd889e7a2116e7e31d1015f5a23'
def api(n,route,val):
 f=out/(n+'-request.json');f.write_text(json.dumps(val));r=subprocess.check_output([z,'api',repo+route,'--method','POST','--input',str(f)]);(out/(n+'-response.json')).write_bytes(r);return json.loads(r)
branch='pomar-codex/manager-socket-ready-20261009';r=api('ref','/git/refs',{'ref':'refs/heads/'+branch,'sha':head});assert r['object']['sha']==head
body='''Manager tests sometimes observe a Unix socket before the server finishes setting its permissions and accepting connections. Wait for the expected final mode and a successful bounded connection before making assertions. This addresses the connection-refused and transient-mode failures reported by POMAR-CC.

<details><summary>Change and validation</summary>

Only test helpers and their callers change. The readiness check requires a socket, its expected mode, and a connection; it has a bounded wait. Production server behavior, account permissions and running services are unchanged.

This is a draft at published head `075e209bdd09919e4e1579f472b1d51a070181cd`. Its source tree is byte-identical to local `d3a6ded312e63bb7a05c2c8b3abdaa90cd427e44`; GitHub normalised commit metadata during publication. The two affected tests passed 25 repetitions with race detection on the local head. Full native checks for the local head are running. A separate check of the actual published head and independent review will follow before readiness for merge is claimed.

</details>
'''
r=api('pr','/pulls',{'title':'Wait for manager socket permissions and connection in tests','head':branch,'base':'main','body':body,'draft':True});print(r['html_url']);rb=subprocess.check_output([z,'api',repo+'/pulls/'+str(r['number'])]);(out/'pr-readback.json').write_bytes(rb);assert json.loads(rb)['head']['sha']==head;assert json.loads(rb)['body']==body
