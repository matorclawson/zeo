from pathlib import Path
import json,hashlib,datetime,subprocess,os
p=Path(__file__).resolve().parent
old=p.parent/'peer-coordination-20261009T042209Z/zbs-final-pair-contract-v2.json'
v=json.loads(old.read_text());assert v['engine_commit']=='e05c64b59fad43630b3191a456eeabe932214733'
v['schema']='pomar.zbs-preparation-contract/v3'
v['prepared_at']=datetime.datetime.now(datetime.timezone.utc).isoformat()
v['prior_contract']={'path':str(old),'sha256':hashlib.sha256(old.read_bytes()).hexdigest()}
v['binding_provenance']='Owner-reported fresh Git read in zmsg ans_16e76408dc1458b6; exact export bytes not received or independently verified'
v['source_handoff']='HELD; Architect has not answered msg-zbs-20261009T053214Z-05f6a2; export remains ZBS-owned'
f=v['files'][0];f['full_sha256']='32c1e18a601acbaff7e4907b063a4a5f8da4fe36efd30fd5fe11155856a53c78';f['bytes']=2945;f['git_blob']='9ec7452a98d03cbd8494e168f656c3028632855d'
f=v['files'][1];f['bytes']=303746;f['git_blob']='2d419436fe502415f35e350e18deb51fbdd380ce';f['provenance']='Owner freshly rechecked Git at exact engine pin; current export bytes not transferred'
f=p/'zbs-final-pair-contract-v3.json';f.write_text(json.dumps(v,indent=2)+'\n');digest=hashlib.sha256(f.read_bytes()).hexdigest()
body=p/'zbs-result-v1.txt';body.write_text('Applied your fresh binding additions in a new v3 contract, SHA256 '+digest+'. Original v2 remains intact. package.json full SHA32c1e18a601acbaff7e4907b063a4a5f8da4fe36efd30fd5fe11155856a53c78/2945bytes/blob9ec7452a and lock SHA9ef612dc/303746bytes/blob2d419436 are now bound to the exact unchanged e05c64b5 engine. These remain owner-reported Git identities, not independently received export bytes. Architect export decision is still pending; no Linux trial/class input retarget or outside-route fetch. I am filing the new evidence in Pomar SOW13. No action beyond your existing export handoff is requested.\n')
e=dict(os.environ,ZMAIL_INSTANCE='pomar');r=subprocess.run(['/Users/rodbot/.local/bin/zmsg','reply','ans_16e76408dc1458b6','--file',str(body)],env=e,text=True,capture_output=True,timeout=70)
(p/'zbs-result-v1.receipt.json').write_text(json.dumps({'exit':r.returncode,'output':r.stdout,'stderr':r.stderr},indent=2)+'\n');print(digest,r.returncode,r.stdout)
if r.returncode:raise SystemExit(r.returncode)
r=subprocess.run(['/Users/rodbot/.local/bin/zmsg','ack','ans_16e76408dc1458b6'],env=e,text=True,capture_output=True,timeout=40);(p/'ans_16e76408dc1458b6.ack.json').write_text(json.dumps({'exit':r.returncode,'output':r.stdout,'stderr':r.stderr},indent=2));print(r.returncode,r.stdout)
