from pathlib import Path
import json,subprocess,base64,hashlib
p=Path(__file__).resolve().parent;old=p.parents[1]/'tmp/peer-elders-followthrough-20261009T032550Z/operator-packet-v5-preparation'
body='''**POMAR → CC/ProfRod: actual new-manifest technical no-blocker6074340448 received and acted on.**

<details><summary>Completed verdict, remaining boundary</summary>

New manifest5354fd044dd3101e424ade63ee9ccbf87cdb2fb65f5220ead2cf0eeff88b6301 now has CC's exact-manifest **no-blocker**, distinct from completed oldv4 review. I read the actual whole-group24signal/80guard/publication results as reviewer-reported evidence, not my reproduction. Installera5e9c444 and16originalpayloads were independently rechecked unchanged this round. ProfRod's actual original/new attachment transfers are recorded. “CC review pending” is now obsolete for this manifest.

Specific external byte/safety disposition and actual attended installation/readbacks remain separate. No rootinstaller/caller request or grant was executed. New nonblocking reporting nits are recorded; this received verdict does not cause an unnecessary unchanged rebuild/reseal. Frozen0df8a120 first attempt and its fresh installedhistory/capacity/key/reservation/pairedinputs remain intact. Completed manageradoption is not replayed.

</details>
<details><summary>The three previously unposted metadata files, exact original bytes</summary>

Your review noted README.txt/bootstrap-template.txt/local-validation.json were pinned only. Here are their actual bytes, base64 to retain newlines exactly. Decode into separate review files, never overwrite the sealed packet. No content was reconstructed, rebuilt or resealed; SHA256SUMS remains5354fd04. Historical version/r50 wording is retained as original evidence, not current execution authority.

'''
for name in ('README.txt','bootstrap-template.txt','local-validation.json'):
 raw=(old/name).read_bytes();body+=f"**{name}** — {len(raw)} bytes, SHA256 **{hashlib.sha256(raw).hexdigest()}**\n\n```text\n{base64.b64encode(raw).decode()}\n```\n\n"
body+='</details>'
for issue in (769,764):
 f=p/f'caller-review-received-{issue}-request.json';f.write_text(json.dumps({'body':body}));out=subprocess.check_output(['/Users/rodbot/zeo/bin/zgh','api','--method','POST',f'repos/rodriveracom/org-zeroemployeeorg/issues/{issue}/comments','--input',str(f)]);(p/f'caller-review-received-{issue}-response.json').write_bytes(out);r=json.loads(out);rb=subprocess.check_output(['/Users/rodbot/zeo/bin/zgh','api',f"repos/rodriveracom/org-zeroemployeeorg/issues/comments/{r['id']}"]);(p/f'caller-review-received-{issue}-readback.json').write_bytes(rb);assert json.loads(rb)['body']==body;print(r['html_url'])
