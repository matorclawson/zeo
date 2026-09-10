#!/usr/bin/env python3
"""PROVES: a self-contained review file reconstructs every selected source and evidence byte.
PAID-FAILURE: external reviewers cannot inspect private repository links or hidden image bytes.
proven-at: candidate; exact source selection and extraction receipt are produced at execution.
"""
import ast,base64,hashlib,json,re,subprocess,sys,tempfile,textwrap
from pathlib import Path
root=Path(__file__).resolve().parents[2]
runtime=Path(sys.argv[1]).resolve()
evidence=root/"projects/zero-employee/evidence/native-operator-2026-09-09"
selection=json.loads((evidence/"source-selection-v1.json").read_text())
head=subprocess.check_output(["git","rev-parse","HEAD"],cwd=runtime,text=True).strip()
assert head==selection["code_commit"]
assert not subprocess.check_output(["git","status","--porcelain"],cwd=runtime,text=True).strip(), "bind a clean source tree"
fence="~"*32
tree=ast.parse((root/"tools/stream-instruments/zeo-unified-packet-v1.py").read_text())
extractor=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=="EXTRACTOR" for t in n.targets))
old="<h1>Zeo native study and historical evidence</h1><p>Current study images are hosted native layout renders. They are not live runtime proof or an accepted visual verdict.</p>"
assert extractor.count(old)==1
extractor=extractor.replace(old,"<h1>Zeo Operator engineering evidence</h1><p>The current desktop was locked. Hosted images are partial diagnostic compositions, not actual window screenshots or visual acceptance. v2 is INVALID as v2 proof. Read each caption and the failure record. Synthetic audio is test data, not a personal meeting.</p>")
parts=["# Zeo native Operator — one self-contained review file\n\n**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ENGINEERING REVIEW / native graphical qualification pending.\n\nApplication source: `"+head+"`. PR104: https://github.com/rodriveracom/zero-employee/pull/104 . Real qualified provider receipt: PR103. Issues614 and641 carry this file. No merge, human taste acceptance or end-to-end personal Rod operation is claimed.\n\n"]
parts.append((root/"projects/zero-employee/briefs/ZEO-APP-NATIVE-OPERATOR-REVIEW-NARRATIVE-2026-09-09-Rev-1.md").read_text())
parts.append("\n## Extract and inspect without repository access\n\nSave the following helper as `extract.py` and run `python3 extract.py PACKET.md extracted`. It checks every embedded digest and creates an offline gallery. It does not fetch the network or execute embedded application source. The AIFF is labelled synthetic and can be played from the extracted evidence directory.\n\n"+fence+"python\n"+extractor+"\n"+fence+"\n")
records=[];seen=set()
def embed(path,label,caption=None):
 assert label not in seen;seen.add(label)
 data=path.read_bytes();binary=path.suffix.lower() in [".png",".aiff",".wav",".mov"]
 meta={"path":label,"encoding":"base64" if binary else "utf-8","bytes":len(data),"sha256":hashlib.sha256(data).hexdigest()}
 if caption:meta["caption"]=caption
 payload="\n".join(textwrap.wrap(base64.b64encode(data).decode(),100)) if binary else data.decode()
 assert not re.search(r"^~{32}",payload,re.M)
 parts.append("\n### "+label+"\n\n<!-- ZEO-EMBED "+json.dumps(meta)+" -->\n"+fence+("base64" if binary else "text")+"\n"+payload+"\n"+fence+"\n")
 records.append(meta)
for name in selection["runtime_files"]:embed(runtime/name,"source/"+name)
for name in selection["corpus_files"]:
 path=root/name
 caption=None
 if path.suffix==".png":caption="PARTIAL HOSTED DIAGNOSTIC — "+path.name+" — sidebar/titlebar omitted; not a window screenshot; v2 INVALID as v2 evidence"
 embed(path,"corpus/"+name,caption)
for path in sorted(evidence.iterdir()):
 if path.is_file() and path.name not in ["packet-receipt-v1.json"]:
  label="corpus/"+str(path.relative_to(root))
  if label not in seen:
   caption=("PARTIAL HOSTED DIAGNOSTIC — "+path.name+" — no sidebar/titlebar; not an actual-window screenshot; v2 INVALID") if path.suffix==".png" else None
   embed(path,label,caption)
packet=root/"projects/zero-employee/briefs/ZEO-APP-NATIVE-OPERATOR-SINGLE-FILE-REVIEW-2026-09-09-Rev-1.md"
content="".join(parts).encode()
with packet.open("xb") as out:out.write(content)
with tempfile.TemporaryDirectory(prefix="zeo-native-packet-") as temp:
 helper=Path(temp)/"extract.py";helper.write_text(extractor)
 subprocess.run([sys.executable,str(helper),str(packet),str(Path(temp)/"out")],check=True)
receipt={"path":str(packet.relative_to(root)),"code_commit":head,"bytes":len(content),"sha256":hashlib.sha256(content).hexdigest(),"embedded_files":len(records)}
with (evidence/"packet-receipt-v1.json").open("x") as out:out.write(json.dumps(receipt,indent=2)+"\n")
print(json.dumps(receipt,indent=2))
