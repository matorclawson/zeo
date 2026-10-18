from pathlib import Path
import os,subprocess,json,shutil,hashlib
w=Path(__file__).resolve().parent;c=w.parents[1];s=c/'org-pomar/projects/pomar/tools/remote-guard-20261015';home=w/'fixture-home';(home/'zeo/bin').mkdir(parents=True,mode=0o700,exist_ok=True);(home/'zeo/setup').mkdir(parents=True,mode=0o700,exist_ok=True);(home/'zeo/tmp/pomar').mkdir(parents=True,mode=0o700,exist_ok=True)
for name in ['pomar-remote-check','pomar-gh-hook.sh']:
 shutil.copy2(s/name,home/'zeo/bin'/name);(home/'zeo/bin'/name).chmod(0o700)
shutil.copy2(w/'pomar-remote-guard',home/'zeo/bin/pomar-remote-guard');shutil.copy2(w/'before/pomar-repo-allowlist.txt',home/'zeo/setup/pomar-repo-allowlist.txt')
env=dict(os.environ,HOME=str(home))
def git(repo,*args):subprocess.run(['/usr/bin/git','-C',str(repo),*args],check=True,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
fork=home/'fork space';gold=home/'unrelated';fork.mkdir(exist_ok=True);gold.mkdir(exist_ok=True)
for repo in [fork,gold]:git(repo,'init','--quiet')
for repo,url in [(fork,'https://github.com/matorclawson/pomar.git'),(gold,'https://github.com/unapproved/unrelated.git')]:git(repo,'config','remote.origin.url',url)
git(gold,'config','remote.origin.pushurl','no_push');git(fork,'config','remote.unused.url','https://github.com/unapproved/unused.git')
cases=[('selected fork ignores unrelated gold',fork,'git push origin main',0),('selected disabled push',gold,'git push origin main',0),('selected outside fetch still refused',gold,'git fetch origin',2),('unused outside remote ignored',fork,'git fetch origin',0),('selected unused outside refused',fork,'git push unused main',2),('fetch all checks all own targets',fork,'git fetch --all',2),('quoted git C',gold,"git -C '"+str(fork)+"' push origin main",0),('literal cd chain',gold,"cd '"+str(fork)+"' && git push origin main",0),('outside literal clone',fork,'git clone https://github.com/unapproved/private.git destination',2),('allowed literal clone',fork,'git clone https://github.com/matorclawson/pomar.git destination',0),('direct gh prohibition retained',fork,'gh pr list -R zeroemployeeorg/pomar',2),('zgh remains permitted',fork,'~/zeo/bin/zgh pr view 132 -R zeroemployeeorg/pomar',0),('Pomar not a mirror source',fork,'pomar mirror sync -name p -url https://github.com/zeroemployeeorg/pomar.git',2),('named test mirror preserved',fork,'pomar mirror sync -name z -url https://github.com/rodriveracom/zero-employee.git',0),('dynamic cwd refused',fork,'git -C "$TARGET" push origin',2),('no command evaluation',fork,'touch sentinel; git push origin main',2)]
rows=[]
for name,cwd,cmd,want in cases:
 request=json.dumps({'cwd':str(cwd),'tool_input':{'command':cmd}});r=subprocess.run([str(home/'zeo/bin/pomar-gh-hook.sh')],input=request,text=True,env=env,cwd=w,capture_output=True);rows.append({'case':name,'expected':want,'actual':r.returncode,'pass':r.returncode==want,'diagnostic':r.stderr.strip()})
assert not (fork/'sentinel').exists() and not (w/'sentinel').exists()
receipt={'cases':rows,'passed':sum(r['pass'] for r in rows),'failed':sum(not r['pass'] for r in rows),'network_operations':'NONE; hook request input only, Git metadata/local fixture init/config','no_command_evaluation':'PASS','allowlist_sha256':hashlib.sha256((home/'zeo/setup/pomar-repo-allowlist.txt').read_bytes()).hexdigest()};(w/'integration-result.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2));assert receipt['failed']==0
