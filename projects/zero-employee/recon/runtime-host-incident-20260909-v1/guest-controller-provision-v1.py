import os, pathlib, subprocess, shutil, plistlib, hashlib, secrets, json
assert os.geteuid()==0
home=pathlib.Path('/var/lib/zeo-native-controller');tools=pathlib.Path('/opt/zeo-native-tools');jobs=pathlib.Path('/var/lib/zeo-native-jobs')
for path in [home,tools,jobs]:assert not path.exists(),str(path)
home.mkdir(mode=0o700,parents=True);tools.mkdir(mode=0o755);jobs.mkdir(mode=0o711)
(tools/'bin').mkdir(mode=0o755)
shutil.copytree('/Users/admin/.local/go',tools/'go')
shutil.copy2('/Users/admin/.local/bin/woodpecker-cli',tools/'bin/woodpecker-cli')
agent=pathlib.Path('/opt/homebrew/bin/tart-guest-agent').resolve();shutil.copy2(agent,tools/'bin/tart-guest-agent')
for path in tools.rglob('*'):
 if path.is_symlink():continue
 os.chown(path,0,0);os.chmod(path,0o755 if path.is_dir() or path.stat().st_mode&0o111 else 0o644)
(tools/'bin/go').symlink_to('../go/bin/go');(tools/'bin/gofmt').symlink_to('../go/bin/gofmt');(home/'.local').mkdir(mode=0o700);(home/'.local/bin').symlink_to(tools/'bin')
assert hashlib.sha256((tools/'bin/woodpecker-cli').read_bytes()).hexdigest()=='d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571'
password=secrets.token_urlsafe(48)
p=subprocess.run(['/usr/bin/dscl','.','-passwd','/Users/admin',password],stdout=subprocess.PIPE,stderr=subprocess.PIPE);del password
assert p.returncode==0,'guest admin password rotation failed; private diagnostic not emitted'
agent_plist=pathlib.Path('/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist');disabled=agent_plist.with_name('org.cirruslabs.tart-guest-agent.plist.disabled-zeo-v1');assert agent_plist.is_file() and not disabled.exists();agent_plist.rename(disabled)
label='org.zeroemployee.zeo-native-rpc-v1';plist=pathlib.Path('/Library/LaunchDaemons')/(label+'.plist');assert not plist.exists()
body={'Label':label,'ProgramArguments':[str(tools/'bin/tart-guest-agent'),'--run-rpc'],'RunAtLoad':True,'KeepAlive':True,'WorkingDirectory':str(home),'EnvironmentVariables':{'HOME':str(home),'PATH':'/opt/zeo-native-tools/bin:/usr/bin:/bin:/usr/sbin:/sbin','LC_ALL':'C'},'StandardOutPath':str(home/'rpc.log'),'StandardErrorPath':str(home/'rpc.log')}
with plist.open('wb') as out:plistlib.dump(body,out)
os.chown(plist,0,0);os.chmod(plist,0o644);subprocess.run(['/usr/bin/plutil','-lint',str(plist)],check=True)
proof=subprocess.run(['/usr/bin/sudo','-n','-u','zeobuild','/opt/zeo-native-tools/bin/woodpecker-cli','--version'],capture_output=True,text=True);assert proof.returncode==0,proof.stderr
write=subprocess.run(['/usr/bin/sudo','-n','-u','zeobuild','/bin/sh','-c','test -w /opt/zeo-native-tools/bin/woodpecker-cli || test -w /var/lib/zeo-native-controller || test -w /var/lib/zeo-native-jobs'],capture_output=True);assert write.returncode!=0
print(json.dumps({'controller_home':str(home),'home_mode':oct(home.stat().st_mode&0o777),'tools_root':str(tools),'jobs_root':str(jobs),'jobs_mode':oct(jobs.stat().st_mode&0o777),'root_rpc_plist':str(plist),'guest_agent_sha256':hashlib.sha256((tools/'bin/tart-guest-agent').read_bytes()).hexdigest(),'worker_as_build_user':proof.stdout.strip(),'protected_paths_write_refusal_exit':write.returncode,'admin_password_rotated_without_export':True,'old_agent_disabled_file':str(disabled),'activation':'next guest boot'}))
