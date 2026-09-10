"""PROVES: real runtime pre-push runs static/governance gates and refuses direct publication without host tests.
PAID-FAILURE: pre-push invoked pytest against an inherited live registry.
proven-at: 16d86c9365b0668320800f242dc0164c0fa39970; isolated proof pending.
"""
import json, os, pathlib, shutil, subprocess, tempfile
root=pathlib.Path.cwd()
with tempfile.TemporaryDirectory(prefix="root-hook-review-") as td:
    tmp=pathlib.Path(td); calls=tmp/"calls.jsonl"; bin=tmp/"bin"; bin.mkdir()
    uv=shutil.which("uv"); assert uv
    spy="#!/usr/bin/python3\nimport os,sys,json\nwith open("+repr(str(calls))+",'a') as f:f.write(json.dumps(sys.argv[1:])+'\\n')\nif any(x in ('pytest','go') for x in sys.argv[1:]):sys.exit(97)\nos.execv("+repr(uv)+",["+repr(uv)+"]+sys.argv[1:])\n"
    (bin/"uv").write_text(spy);(bin/"uv").chmod(0o700)
    env=os.environ.copy();env["PATH"]=str(bin)+os.pathsep+env["PATH"]
    result=subprocess.run(["bash",".githooks/pre-push"],env=env,text=True,capture_output=True,timeout=120)
    print(result.stdout);print(result.stderr)
    observed=[json.loads(s) for s in calls.read_text().splitlines()]
    assert result.returncode==1 and "PUSH REFUSED: no seat pushes this repository directly." in result.stderr
    assert ["run","python","scripts/check_test_host_safety.py","--root","."] in observed
    assert any("scripts/changed_governance.py" in c for c in observed)
    assert not any("pytest" in c or "go" in c for c in observed)
    print("ROOT HOOK ACTUAL REFUSAL AND STATIC GOVERNANCE PATH PASSED",json.dumps(observed))
