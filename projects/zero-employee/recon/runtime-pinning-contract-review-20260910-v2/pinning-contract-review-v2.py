"""Container-only pin publication contract review; no live service or host artifacts.
Uses a deterministic compiler double to isolate publication/reuse validation.
Does not certify the production Go toolchain or macOS launchd.
"""
import os,json,sys,tempfile,subprocess,traceback
from pathlib import Path

SCRIPT=Path(sys.argv[1]).resolve()
def run(argv,env=None,cwd=None):
    return subprocess.run(argv,env=env,cwd=cwd,text=True,capture_output=True,timeout=35)
def fixture():
    base=Path(tempfile.mkdtemp(prefix="pin-contract-"))
    repo=base/"source";repo.mkdir()
    commands=base/"commands";commands.mkdir()
    (commands/"go").write_text("#!/usr/bin/env python3\nimport sys,pathlib\na=sys.argv[1:]\nif a[0]=='build':\n p=pathlib.Path(a[a.index('-o')+1]);p.write_text('#!/bin/sh\\nprintf compiler-artifact\\n');p.chmod(0o755)\nelif a[:2]==['version','-m']: print('review deterministic compiler double')\nelse:sys.exit(2)\n")
    (commands/"go").chmod(0o755)
    env=dict(os.environ,PATH=str(commands)+":"+os.environ["PATH"])
    (repo/".gitignore").write_text(".venv/\n")
    (repo/"uv.lock").write_text("version = 1\nrevision = 3\n")
    src=repo/"src/zero_employee";src.mkdir(parents=True)
    (src/"__init__.py").write_text("")
    (src/"check.py").write_text("print('expected-provider-code')\n")
    ve=repo/".venv/bin";ve.mkdir(parents=True)
    launcher=ve/"zeo";launcher.write_text('#!/bin/sh\nexec python3 "'+str(src/"check.py")+'" "$@"\n');launcher.chmod(0o755)
    di=repo/".venv/lib/python3.11/site-packages/zero_employee-0.12.0.dist-info";di.mkdir(parents=True)
    (di/"direct_url.json").write_text(json.dumps({"url":repo.as_uri(),"dir_info":{"editable":True}}))
    (di.parent/"_editable_impl_zero_employee.pth").write_text(str(repo/"src")+"\n")
    for argv in [["git","init","-b","review/pinning",str(repo)],["git","-C",str(repo),"add","."],["git","-C",str(repo),"-c","user.name=Review","-c","user.email=review@example.invalid","commit","-m","Fixture source"]]:
        result=run(argv,env);assert result.returncode==0,result.stderr
    head=run(["git","-C",str(repo),"rev-parse","HEAD"],env).stdout.strip()
    pins=base/"pins"
    args=["bash",str(SCRIPT),"--work-repo",str(repo),"--expect-sha",head,"--pin-root",str(pins),"--apply"]
    first=run(args,env)
    assert first.returncode==0,("positive publication failed",first.stdout,first.stderr)
    pin=pins/head[:8]
    assert json.loads((pin/"manifest.json").read_text())["source_commit"]==head
    control=run([str(pin/"python/zeo-verified"),"--version"],env)
    assert control.returncode==0 and "expected-provider-code" in control.stdout,("unchanged launch failed",control.stdout,control.stderr)
    return repo,pin,args,env,launcher

def scenario(kind):
    repo,pin,args,env,launcher=fixture()
    binary=pin/"go/zeo-bridgewatch";wrapper=pin/"python/zeo-verified"
    if kind=="unchanged_reuse":
        before=binary.read_bytes();result=run(args,env)
        assert result.returncode==0,(result.stdout,result.stderr)
        assert binary.read_bytes()==before
    elif kind=="corrupt_existing_binary":
        binary.write_text("#!/bin/sh\nexit 89\n");result=run(args,env)
        assert result.returncode!=0,"reuse accepted altered actual binary beside unchanged manifest"
    elif kind=="missing_existing_binary":
        binary.unlink();result=run(args,env)
        assert result.returncode!=0,"reuse accepted missing actual binary"
    elif kind=="corrupt_existing_wrapper":
        wrapper.write_text("#!/bin/sh\nexit 90\n");result=run(args,env)
        assert result.returncode!=0,"reuse accepted altered actual Python wrapper"
    elif kind=="launcher_drift_at_invocation":
        launcher.write_text("#!/bin/sh\nprintf wrong-provider-code\n");result=run([str(wrapper),"--version"],env)
        assert result.returncode!=0,("launch accepted altered venv launcher",result.stdout,result.stderr)
    elif kind=="source_drift_at_invocation":
        (repo/"src/zero_employee/check.py").write_text("print('wrong-source')\n")
        result=run([str(wrapper),"--version"],env)
        assert result.returncode!=0,"launch accepted altered source"
    else:raise AssertionError(kind)
    return {"returncode":result.returncode,"stdout":result.stdout[-800:],"stderr":result.stderr[-800:]}

results=[]
for kind in ["unchanged_reuse","corrupt_existing_binary","missing_existing_binary","corrupt_existing_wrapper","launcher_drift_at_invocation","source_drift_at_invocation"]:
    try:results.append({"case":kind,"outcome":"PASS","evidence":scenario(kind)})
    except Exception as exc:
        traceback.print_exc();results.append({"case":kind,"outcome":"FAIL","error":repr(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"pin_contract_review":results}),flush=True)
raise SystemExit(any(r["outcome"]!="PASS" for r in results))
