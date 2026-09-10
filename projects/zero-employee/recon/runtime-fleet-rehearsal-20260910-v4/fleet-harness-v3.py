import pathlib, subprocess, os, json, hashlib
base=pathlib.Path("/tmp/zeo-fleet-proof-inputs-v1")
base.mkdir(mode=0o700)
old = base / "old-source"
subprocess.run(["git","config","--global","--add","safe.directory","/woodpecker/src/.git"],check=True)
subprocess.run(["git","clone","--no-hardlinks","--no-checkout","/woodpecker/src",str(old)],check=True)
subprocess.run(["git","checkout","--detach","35b7d99f29d065c33f9df055dfa4d5051e94f57b"],cwd=old,check=True)
subprocess.run(["go","build","-o",str(base/"zeo-old"),"./cmd/zeo"],cwd=old,check=True)
subprocess.run(["go","build","-o",str(base/"zeo-candidate"),"./cmd/zeo"],cwd="/woodpecker/src",check=True)
home=base/"home"; home.mkdir(mode=0o700)
def ref(path):
 return {"path":str(path),"sha256":hashlib.sha256(path.read_bytes()).hexdigest()}
def artifact(name,text,mode):
 p=home/name;p.write_text(text);p.chmod(mode);return ref(p)
profile={"schema":"zeo.seat-profile/v1","id":"fleet","seat":"master","enabled":True,"account":"fixture-fleet","account_id":101,"home":str(home),"gh_directory":str(home),"gh_files":[artifact("hosts.yml","fixture\n",0o600),artifact("config.yml","fixture\n",0o600)],"gh":artifact("gh","#!/bin/sh\nprintf '{\"login\":\"fixture-fleet\",\"id\":101}\\n'\n",0o700),"git":ref(pathlib.Path("/usr/bin/git").resolve()),"ssh":artifact("ssh","#!/bin/sh\nprintf \"Hi fixture-fleet! You've successfully authenticated, but GitHub does not provide shell access.\\n\"\nexit 1\n",0o700),"ssh_key":artifact("key","fixture\n",0o600),"known_hosts":artifact("known","fixture\n",0o600),"ssh_remote_host":"github-fixture","author_name":"Fixture Fleet","author_email":"fixture-fleet@example.invalid","maximum_age_seconds":60}
profile_path=home/"profile.json";profile_path.write_text(json.dumps(profile));profile_path.chmod(0o600)
socket=str(base/"preserve.sock")
subprocess.run(["/usr/bin/tmux","-S",socket,"new-session","-d","-s","preserved","sleep 3600"],check=True)
pane=subprocess.check_output(["/usr/bin/tmux","-S",socket,"display-message","-p","-t","preserved","#{pane_id}"],text=True).strip()
env=os.environ.copy();env.update({"ZEO_TEST_FLEET_SIZE":"31", "ZEO_RUN_CONSOLE_TEST": "1","ZEO_TEST_OLD_BINARY":str(base/"zeo-old"),"ZEO_TEST_CANDIDATE_BINARY":str(base/"zeo-candidate"),"ZEO_TEST_TMUX":"/usr/bin/tmux","ZEO_TEST_PROFILE":str(profile_path),"ZEO_TEST_PRESERVE_SOCKET":socket,"ZEO_TEST_PRESERVE_PANE":pane})
try:
 result=subprocess.run(["go","test","./internal/service","-run","^TestLiveFleetSurvivesOldToCandidateCoordinatorRestart$","-count=1","-v"],cwd="/woodpecker/src",env=env)
finally:
 subprocess.run(["/usr/bin/tmux","-S",socket,"kill-server"],check=False)
raise SystemExit(result.returncode)
