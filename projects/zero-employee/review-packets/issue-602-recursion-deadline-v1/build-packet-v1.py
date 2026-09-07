"""Export a self-contained follow-up packet, validating exact source bytes."""
import hashlib,json,re,subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parent
RUNTIME=Path("/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907")
RECOVERY=Path("/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage")
HEAD,PR=sys.argv[1:]
BASE="9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7"
PREVIOUS="eaa3238e50a5e7bef6ed1661d98567f9fa37d3a8"
def git(*args):return subprocess.check_output(["git","-C",str(RUNTIME),*args])
def sha(data):return hashlib.sha256(data).hexdigest()
def fence(data,lang="text"):
 text=data.decode();assert text.endswith("\n")
 delim="`"*max(3,max((len(x.group())+1 for x in re.finditer(r"`+",text)),default=3))
 return delim+lang+"\n"+text+delim+"\n\n"
assert git("rev-parse","HEAD").decode().strip()==HEAD
assert not git("status","--porcelain").strip()
checks=json.loads(subprocess.check_output(["gh","pr","view",PR,"--repo","rodriveracom/zero-employee","--json","headRefOid,statusCheckRollup,url"],text=True))
assert checks["headRefOid"]==HEAD
assert all(x["status"]=="COMPLETED" for x in checks["statusCheckRollup"])
assert all(x["conclusion"] in ["SUCCESS","SKIPPED"] for x in checks["statusCheckRollup"])
old=json.loads((ROOT.parent/"issue-602-tag-following-v1/source-manifest-v1.json").read_text())
changed=git("diff","--name-only",BASE,HEAD).decode().splitlines()
paths=sorted(set(changed)|{x["path"] for x in old["sources"]})
body="# Current follow-up head: "+HEAD+"\n\nPR: "+checks["url"]+"\n\n"+(ROOT/"review-guide-v1.md").read_text()+"\n"
for name in ["external-review-1-v1.md","external-review-2-v1.md"]:body+="\n## Full external review: "+name+"\n\n"+(ROOT/name).read_text()+"\n"
body+="\n## Complete current source\n\n"
sources=[]
for path in paths:
 data=git("show",HEAD+":"+path)
 for pattern in [rb"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----",rb"\b(?:gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{30,})",rb"/Users/[^\s\"\x27]+/\.ssh/[^\s\"\x27]+"]:assert not re.search(pattern,data),path
 block=fence(data,"go" if path.endswith(".go") else "text")
 body+="### Source: `"+path+"`\n\nSHA-256: `"+sha(data)+"`. Full file, "+str(len(data.splitlines()))+" original lines.\n\n"
 start=len(body.encode())+len(block.split("\n",1)[0])+1
 body+=block
 sources.append({"path":path,"sha256":sha(data),"content_start_byte":start,"content_end_byte":start+len(data)})
body+="## Exact correction patch from merged PR 88\n\n"+fence(git("diff","--no-ext-diff","--no-color","--unified=12",PREVIOUS,HEAD),"diff")
for name in ["recursion-deadline-red-v1.log","recursion-deadline-green-v2.log","recursion-deadline-verify-v1.log","recursion-deadline-canary-"+HEAD[:7]+".log"]:
 raw=(RECOVERY/name).read_bytes();clean=re.sub(r"\x1b(?:\[[0-?]*[ -/]*[@-~]|\([A-Z])","",raw.decode()).encode()
 body+="## Actual evidence: "+name+"\n\nOriginal SHA-256: `"+sha(raw)+"`. ANSI escapes removed only.\n\n"+fence(clean)
body+="## Final exact-head CI snapshot\n\nSKIPPED is not PASS. Host canaries are separate, opt-in checks.\n\n"+fence((json.dumps(checks,indent=2)+"\n").encode(),"json")
data=body.encode()
for entry in sources:assert data[entry["content_start_byte"]:entry["content_end_byte"]]==git("show",HEAD+":"+entry["path"])
name="zeo-runtime-issue-602-recursion-deadline-complete-v1.md"
with (ROOT/name).open("xb") as out:out.write(data)
manifest={"head":HEAD,"base":BASE,"previous":PREVIOUS,"file":name,"bytes":len(data),"sha256":sha(data),"changed_file_count":len(changed),"sources":sources,"all_source_bytes_verified":True}
with (ROOT/"source-manifest-v1.json").open("x") as out:json.dump(manifest,out,indent=2);out.write("\n")
print(json.dumps({k:v for k,v in manifest.items() if k!="sources"}))
