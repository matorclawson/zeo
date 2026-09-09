"""Build the single-file issue 602 correction packet from exact Git objects."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT=Path(__file__).resolve().parent
RUNTIME=Path("/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907")
RECOVERY=Path("/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage")
HEAD="296e92a12e94d7e8d3d7bb363d4e342752847619"
PREVIOUS="aae7fb06ce0f774e843da521619ed60a3a16caf0"
BASE="9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7"
def git(*args):return subprocess.check_output(["git","-C",str(RUNTIME),*args])
def sha(data):return hashlib.sha256(data).hexdigest()
def write(name,data):
 with (ROOT/name).open("xb") as out:out.write(data)
def fenced(data,language="text"):
 text=data.decode()
 assert text.endswith("\n")
 fence="`"*max(3,1+max((len(m.group()) for m in re.finditer(r"`+",text)),default=0))
 return fence+language+"\n"+text+fence+"\n\n"
changed=[line.split("\t",1) for line in git("diff","--name-status",BASE,HEAD).decode().splitlines()]
assert {kind for kind,_ in changed}<={"A","M"}
old=json.loads((ROOT.parent/"issue-602-aae7fb0-v1/source-manifest.json").read_text())
paths=sorted({path for _,path in changed}|{entry["path"] for entry in old["sources"]}|{".github/workflows/zeo.yml"})
sources=[]
for path in paths:
 data=git("show",HEAD+":"+path)
 for pattern in [rb"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----",rb"\b(?:gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{30,})",rb"/Users/[^\s\"\x27]+/\.ssh/[^\s\"\x27]+"]:
  assert not re.search(pattern,data),"credential-shaped source: "+path
 sources.append({"path":path,"sha256":sha(data),"bytes":len(data),"lines":len(data.splitlines()),"changed":path in {path for _,path in changed}})
body=(ROOT/"review-response-v3.md").read_text()+"\n\n## Complete embedded source index\n\n| File | Lines | SHA-256 |\n| --- | --- | --- |\n"
for entry in sources:body+="| `"+entry["path"]+"` | "+str(entry["lines"])+" | `"+entry["sha256"]+"` |\n"
body+="\n## Full external reviews of the previous head\n\n"
for name in ["external-review-1.md","external-review-2.md"]:
 body+="\n### "+name+"\n\n"+(ROOT/name).read_text()+"\n"
body+="\n## Corrected source at "+HEAD+"\n\n"
for entry in sources:
 data=git("show",HEAD+":"+entry["path"])
 block=fenced(data,"go" if entry["path"].endswith(".go") else "text")
 body+="### Source: `"+entry["path"]+"`\n\nSHA-256: `"+entry["sha256"]+"`. Original lines: 1–"+str(entry["lines"])+".\n\n"
 start=len(body.encode())+len(block.split("\n",1)[0].encode())+1
 body+=block
 entry["content_start_byte"]=start;entry["content_end_byte"]=start+len(data)
body+="## Exact correction patch from previous reviewed head\n\n"+fenced(git("diff","--no-ext-diff","--no-color","--unified=12",PREVIOUS,HEAD),"diff")
logs=[]
for name in ["issue-602-review-corrections-verify-v1.log","issue-602-supplemental-176944a.log","terminal-console-review-176944a.log","terminal-console-review-296e92a.log"]:
 raw=(RECOVERY/name).read_bytes()
 clean=re.sub(r"\x1b(?:\[[0-?]*[ -/]*[@-~]|\([A-Z])","",raw.decode()).encode()
 logs.append({"file":name,"original_sha256":sha(raw),"display_sha256":sha(clean),"transform":"ANSI terminal escapes removed only"})
 body+="## Actual log: "+name+"\n\nOriginal SHA-256: `"+sha(raw)+"`. ANSI escapes removed only.\n\n"+fenced(clean)
checks=json.loads(subprocess.check_output(["gh","pr","view","86","--repo","rodriveracom/zero-employee","--json","headRefOid,statusCheckRollup,url"],text=True))
assert checks["headRefOid"]==HEAD
body+="## GitHub CI snapshot\n\nCheck states below are a timestamped observation, not independent implementation approval. SKIPPED is not PASS.\n\n"+fenced((json.dumps(checks,indent=2)+"\n").encode(),"json")
old_checks=[]
for run in ["34143476430","34143476508"]:
 observed=json.loads(subprocess.check_output(["gh","run","view",run,"--repo","rodriveracom/zero-employee","--json","headSha,conclusion,jobs,url"],text=True))
 assert observed["headSha"]=="176944a835c942499a6d2ecb1769333e4e290152"
 old_checks.append(observed)
body+="## Earlier correction-head CI snapshot\n\nThese successful runs belong to 176944a, not the new merge revision.\n\n"+fenced((json.dumps(old_checks,indent=2)+"\n").encode(),"json")
body+="## Nonsecret profile expectations and original host interpretation\n\nThe following is retained from the earlier packet for profile-policy context; its older test descriptions are historical. The corrected canary logs above govern current evidence.\n\n"+(ROOT.parent/"issue-602-aae7fb0-v1/host-evidence.md").read_text()
data=body.encode()
for entry in sources:
 extracted=data[entry["content_start_byte"]:entry["content_end_byte"]]
 assert extracted==git("show",HEAD+":"+entry["path"])
 assert sha(extracted)==entry["sha256"]
name="zeo-runtime-issue-602-complete-review-v2.md"
write(name,data)
write("single-file-source-manifest-v2.json",(json.dumps({"head":HEAD,"previous":PREVIOUS,"base":BASE,"file":name,"sha256":sha(data),"bytes":len(data),"changed_files":changed,"sources":sources,"logs":logs,"all_embedded_source_bytes_match_git":True},indent=2)+"\n").encode())
print(json.dumps({"file":name,"bytes":len(data),"sha256":sha(data),"changed_files":len(changed),"source_files":len(sources)}))
