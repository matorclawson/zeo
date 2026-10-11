from pathlib import Path
import subprocess,os,urllib.parse,json
p=Path(__file__).resolve().parent;original=p.parents[1]/'org-pomar';d=p/'org-target.git';assert not d.exists()
u=subprocess.check_output(['git','-C',str(original),'config','--get','remote.origin.url'],text=True).strip();a=urllib.parse.urlsplit(u)
assert a.scheme=='https' and a.hostname=='github.com' and a.username is None and a.password is None and not a.query and not a.fragment
assert a.path.rstrip('/').removesuffix('.git')=='/rodriveracom/org-zeroemployeeorg'
subprocess.run(['git','init','--bare',str(d)],check=True,capture_output=True);d.chmod(0o700);subprocess.run(['git','--git-dir='+str(d),'remote','add','origin',u],check=True)
env=dict(os.environ,GIT_TERMINAL_PROMPT='0');r=subprocess.run(['git','--git-dir='+str(d),'-c','gc.auto=0','fetch','--no-tags','origin','refs/heads/main:refs/remotes/origin/main','refs/heads/records/pomar:refs/remotes/origin/records/pomar'],capture_output=True,text=True,env=env)
(p/'records-target-fetch.json').write_text(json.dumps({'exit':r.returncode,'stdout':r.stdout,'stderr':r.stderr,'route':'configured normal HTTPS Git transport; no auth store read or alternate publisher'},indent=2)+'\n');print('fetch exit',r.returncode);print(r.stderr[:1200]);r.check_returncode()
