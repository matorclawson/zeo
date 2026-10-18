from pathlib import Path
import subprocess,json,base64
w=Path(__file__).resolve().parent;c=w.parents[1];o=c/'org-pomar';z='/Users/rodbot/zeo/bin/zgh';repo='rodriveracom/org-zeroemployeeorg'
def api(tag,path,body=None,method='POST'):
 args=[z,'api','repos/'+repo+path]
 if body is not None:
  p=w/(tag+'-request.json');p.write_text(json.dumps(body));args+=['--method',method,'--input',str(p)]
 raw=subprocess.check_output(args);(w/(tag+'-response.json')).write_bytes(raw);return json.loads(raw)
base=api('source-base','/commits/main');prefix='projects/pomar/tools/remote-guard-20261015/';local=subprocess.check_output(['git','-C',str(o),'rev-parse','HEAD']).decode().strip();names=subprocess.check_output(['git','-C',str(o),'ls-files',prefix]).decode().splitlines();assert len(names)==6
changes=[]
for i,name in enumerate(names):
 data=(o/name).read_bytes();blob=api('source-blob-'+str(i),'/git/blobs',{'content':base64.b64encode(data).decode(),'encoding':'base64'});assert blob['sha']==subprocess.check_output(['git','-C',str(o),'rev-parse',local+':'+name]).decode().strip();changes.append({'path':name,'mode':'100755' if name.endswith(('pomar-remote-check','pomar-gh-hook.sh')) else '100644','type':'blob','sha':blob['sha']})
tree=api('source-tree','/git/trees',{'base_tree':base['commit']['tree']['sha'],'tree':changes})
commit=api('source-commit','/git/commits',{'message':'Scope Pomar developer Git guard to its selected target\n\nSigned-off-by: Mator Clawson <261499607+matorclawson@users.noreply.github.com>','tree':tree['sha'],'parents':[base['sha']]})
branch='pomar/scoped-remote-hook-20261015';ref=api('source-ref','/git/refs',{'ref':'refs/heads/'+branch,'sha':commit['sha']});assert ref['object']['sha']==commit['sha']
body='''The developer hook scanned unrelated host clones and classified deliberate non-URL push guards as outside destinations, blocking POMAR-CC's approved fork operations. Resolve only the request repository and selected Git destination, recognize disabled push targets, and retain the existing allowlist, direct-gh and mirror-source refusals.

<details><summary>Implementation and validation</summary>

Standard-library Go helper, two shell entries and documentation. Literal cwd/-C, push defaults, pushurl sets and Git URL rewrite rules are covered. Unsupported dynamic/compound scope refuses with a simple-command instruction. No submitted shell command is evaluated or network operation executed. The existing allowlist and repository configs are unchanged.

13 Go race tests PASS; vet/build PASS;16 staged shell-hook cases PASS;4 installed request-only probes PASS, including POMAR-CC fork admission through the guard and outside-target refusal. The end-to-end test caught a JSON error-propagation regression before activation; corrected source and negative tests are included.

</details>

<details><summary>Activation and review scope</summary>

Operator explicitly approved local activation on15Oct. Only rodbot developer tools changed; originals and receipts are privately preserved. This draft requests Architect FIRST source review. No merge, Pomar service/account/grant/admission change or PR132 unfreeze is authorized. PR132 remains at0c4fbaac. SOW73 evidence/filing follows in the separate Ledger input lane.

This is a conservative local developer policy guard, not a complete shell parser or credential/sandbox security boundary. Runtime requires no Python or Go installation.

</details>
'''
pr=api('source-pr','/pulls',{'title':'Fix scoped Pomar developer remote checks and disabled push URLs','head':branch,'base':'main','body':body,'draft':True})
r={'repository':repo,'source_head':commit['sha'],'base':base['sha'],'local_source_head':local,'branch':branch,'PR':pr['html_url'],'number':pr['number'],'draft':pr['draft'],'exact_blob_identity':'PASS','files':changes,'review':'Architect first review pending; operator local activation approved'};(w/'source-publication.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({k:r[k] for k in ['source_head','PR','number','draft']}))
