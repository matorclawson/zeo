"""Independent provisioner review; execute only in isolated CI.
The Git clone transport is a fixture mapping of the pinned HTTPS repository to
the verified CI checkout. Real git checkout, uv sync, environment and CLI run.
This does not certify network authentication or macOS service installation.
"""
import json, os, pathlib, shutil, subprocess, sys, tempfile, traceback
SOURCE=pathlib.Path.cwd()
SCRIPT=SOURCE/"ops/bridge-watch-supervisor"/sys.argv[1]
REAL_GIT=shutil.which("git")
HEAD=subprocess.check_output([REAL_GIT,"rev-parse","HEAD"],text=True).strip()
PINNED="https://github.com/rodriveracom/zero-employee.git"
def fixture():
    base=pathlib.Path(tempfile.mkdtemp(prefix="provision-review-"))
    reference=base/"reference"; reference.mkdir()
    subprocess.run([REAL_GIT,"init","-q",str(reference)],check=True)
    subprocess.run([REAL_GIT,"-C",str(reference),"remote","add","origin",PINNED],check=True)
    bindir=base/"bin";bindir.mkdir()
    wrapper=bindir/"git"
    wrapper.write_text("#!"+sys.executable+"\n"+"""
import os,sys
args=sys.argv[1:]
if args and args[0]=='clone':
    assert args==['clone','--quiet',os.environ['FIXTURE_PINNED'],args[-1]],args
    args=['clone','--quiet','--no-local',os.environ['FIXTURE_SOURCE'],args[-1]]
os.execv(os.environ['FIXTURE_REAL_GIT'],[os.environ['FIXTURE_REAL_GIT']]+args)
""")
    wrapper.chmod(0o700)
    env=dict(os.environ,PATH=str(bindir)+os.pathsep+os.environ["PATH"],FIXTURE_SOURCE=str(SOURCE),
             FIXTURE_REAL_GIT=REAL_GIT,FIXTURE_PINNED=PINNED,UV_LINK_MODE="copy")
    env.pop("ZEO_RELAY_ROOT",None);env.pop("ZEO_INSTANCE_ID",None)
    dest=base/"dedicated"
    command=["bash",str(SCRIPT),"--reference-repo",str(reference),"--expect-sha",HEAD,"--dest-root",str(dest),"--apply"]
    return base,env,dest,command
def install():
    base,env,dest,command=fixture()
    result=subprocess.run(command,env=env,text=True,capture_output=True,timeout=120)
    assert result.returncode==0,(result.returncode,result.stdout[-3000:],result.stderr[-3000:])
    repos=list(dest.glob("*/repo"))
    assert len(repos)==1,repr(repos)
    return base,env,dest,command,repos[0]
def installed_entrypoint_works():
    base,env,dest,command,repo=install()
    entry=repo/".venv/bin/zeo"
    result=subprocess.run([str(entry),"--help"],env=env,text=True,capture_output=True,timeout=20)
    assert result.returncode==0,(result.returncode,result.stdout[-2000:],result.stderr[-2000:])
    assert "Usage" in result.stdout or "usage" in result.stdout,result.stdout
    return {"entrypoint":str(entry),"exit_code":result.returncode}
def installed_import_resolves_final_source():
    base,env,dest,command,repo=install()
    result=subprocess.run([str(repo/".venv/bin/python"),"-I","-c",
      "import zero_employee; print(zero_employee.__file__)"],env=env,text=True,capture_output=True,timeout=20)
    assert result.returncode==0,(result.returncode,result.stdout,result.stderr)
    actual=pathlib.Path(result.stdout.strip()).resolve()
    assert actual.is_relative_to(repo.resolve()),(str(actual),str(repo))
    return {"source":str(actual)}
def second_run_preserves_working_install():
    base,env,dest,command,repo=install()
    before=(repo/".venv/bin/zeo").read_bytes()
    result=subprocess.run(command,env=env,text=True,capture_output=True,timeout=120)
    # Refuse or idempotent both meet doctrine, but original install must work.
    assert result.returncode in (0,1),(result.returncode,result.stderr[-2000:])
    assert (repo/".venv/bin/zeo").read_bytes()==before
    run=subprocess.run([str(repo/".venv/bin/zeo"),"--help"],env=env,text=True,capture_output=True,timeout=20)
    assert run.returncode==0,(run.returncode,run.stderr[-2000:])
    return {"repeat_exit":result.returncode,"preserved_entrypoint_exit":run.returncode}
results=[]
for case in (installed_entrypoint_works,installed_import_resolves_final_source,second_run_preserves_working_install):
    try:results.append({"case":case.__name__,"outcome":"PASS","evidence":case()})
    except Exception as exc:
        traceback.print_exc();results.append({"case":case.__name__,"outcome":"FAIL","error":repr(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"provisioner_review":results}),flush=True)
raise SystemExit(any(x["outcome"]!="PASS" for x in results))
