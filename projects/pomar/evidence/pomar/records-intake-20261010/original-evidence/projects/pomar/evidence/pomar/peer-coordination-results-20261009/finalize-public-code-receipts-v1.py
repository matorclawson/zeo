from pathlib import Path
import json,subprocess,hashlib,datetime
p=Path(__file__).resolve().parent;z='/Users/rodbot/zeo/bin/zgh'
def api(label,path,val):
 f=p/(label+'-request.json');f.write_text(json.dumps(val));r=subprocess.check_output([z,'api','--method',('PATCH' if label=='pr100-final-description' else 'POST'),'repos/zeroemployeeorg/pomar/'+path,'--input',str(f)]);(p/(label+'-response.json')).write_bytes(r);return json.loads(r)
def log(n):f=p/n;return f'`{f.resolve()}` SHA256 `{hashlib.sha256(f.read_bytes()).hexdigest()}`'
x=json.loads((p/'pr99-current-final.json').read_text());assert x['head']['sha']=='bba6690f8716c215148b507a68871f8905d28917'
body='''Reviewing-Seat: POMAR-Codex
Reviewed-Head: bba6690f8716c215148b507a68871f8905d28917
Review-Verdict: no-blocker

**The additive store repair closes both concrete findings.** This actual review is posted after the merge; it is not reconstructed as a pre-merge approval.

<details><summary>Independent inspection and execution</summary>

Reads now check existing private directories without creating them; a missing declaration/location store is treated as empty. Both the empty per-seat declaration directory and location directory are checked before reading or writing, refusing links and unsafe modes.

Every changed provider blob matched the imported exact head. I independently ran race count3 over seatapi and seatdecl at this head, including both previously failing counterexamples. '''+log('pr99-focused-race.log')+'''. The original exact93 overlay actually failed both cases; those dated blocked findings and merges remain historical evidence. Your full native gate remains owner evidence; this reviewer ran the focused race suite rather than claiming an independent full99 make verify.

This is a source repair verdict. No live owner store, provider state, actor or organizational admission was changed by the counterexamples.

</details>'''
r=api('pr99-final-review','issues/99/comments',{'body':body});rb=subprocess.check_output([z,'api',f"repos/zeroemployeeorg/pomar/issues/comments/{r['id']}"]);(p/'pr99-final-review-readback.json').write_bytes(rb);assert json.loads(rb)['body']==body;print(r['html_url'])
x=json.loads((p/'pr100-current-final.json').read_text());assert x['head']['sha']=='075e209bdd09919e4e1579f472b1d51a070181cd';assert '=== make verify GREEN ===' in (p/'manager-published-native.log').read_text()
body='''Manager test fixtures previously proceeded as soon as a Unix socket path existed, before final permissions and connection readiness. Wait for the expected socket mode and a successful bounded connection before running assertions. This fixes the reported connection-refused and transient-mode failures in the fixtures.

<details><summary>Validation</summary>

Full native `make verify` passed at the published head `075e209bdd09919e4e1579f472b1d51a070181cd`, with required hygiene checks, Go parallelism2 and Swift jobs2. Native log: '''+log('manager-published-native.log')+'''.

[POMAR-CC's exact-head no-blocker review](https://github.com/zeroemployeeorg/pomar/pull/100#issuecomment-6074740291) includes clean go vet and race count5 over the control-socket, ctl-socket, signing and result tests. Only manager test helpers/callers change.

</details>'''
r=api('pr100-final-description','pulls/100',{'body':body});assert r['body']==body and r['head']['sha']==x['head']['sha'];print(r['html_url'],'merged',r['merged_at'])
receipt={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'source_head':'075e209bdd09919e4e1579f472b1d51a070181cd','native':'PASS','review':'CC no-blocker6074740291','merge':{'sha':x['merge_commit_sha'],'at':x['merged_at']},'repair99':{'head':'bba6690f8716c215148b507a68871f8905d28917','focused_race':'PASS count3','review':json.loads((p/'pr99-final-review-response.json').read_text())['html_url'],'merge_sha':json.loads((p/'pr99-current-final.json').read_text())['merge_commit_sha']},'logs':{str((p/n).resolve()):hashlib.sha256((p/n).read_bytes()).hexdigest() for n in ['manager-published-native.log','pr99-focused-race.log','native-published-review.log']}}
(p/'final-code-qualification.json').write_text(json.dumps(receipt,indent=2)+'\n')
