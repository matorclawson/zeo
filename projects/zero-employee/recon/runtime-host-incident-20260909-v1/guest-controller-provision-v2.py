import os, pathlib, subprocess, plistlib, hashlib, json
assert os.geteuid()==0
home=pathlib.Path('/var/lib/zeo-native-controller');tools=pathlib.Path('/opt/zeo-native-tools');jobs=pathlib.Path('/var/lib/zeo-native-jobs')
assert home.is_dir() and home.stat().st_mode&0o777==0o700
assert hashlib.sha256((tools/'bin/woodpecker-cli').read_bytes()).hexdigest()=='d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571'
agent_plist=pathlib.Path('/Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist');disabled=agent_plist.with_name('org.cirruslabs.tart-guest-agent.plist.disabled-zeo-v1');assert agent_plist.is_file() and not disabled.exists();agent_plist.rename(disabled)
label='org.zeroemployee.zeo-native-rpc-v1';plist=pathlib.Path('/Library/LaunchDaemons')/(label+'.plist');assert not plist.exists()
body={'Label':label,'ProgramArguments':[str(tools/'bin/tart-guest-agent'),'--run-rpc'],'RunAtLoad':True,'KeepAlive':True,'WorkingDirectory':str(home),'EnvironmentVariables':{'HOME':str(home),'PATH':'/opt/zeo-native-tools/bin:/usr/bin:/bin:/usr/sbin:/sbin','LC_ALL':'C'},'StandardOutPath':str(home/'rpc.log'),'StandardErrorPath':str(home/'rpc.log')}
with plist.open('wb') as out:plistlib.dump(body,out)
os.chown(plist,0,0);os.chmod(plist,0o644);subprocess.run(['/usr/bin/plutil','-lint',str(plist)],check=True)
proof=subprocess.run(['/usr/bin/sudo','-n','-u','zeobuild',str(tools/'bin/woodpecker-cli'),'--version'],capture_output=True,text=True);assert proof.returncode==0,proof.stderr
write=subprocess.run(['/usr/bin/sudo','-n','-u','zeobuild','/bin/sh','-c','test -w /opt/zeo-native-tools/bin/woodpecker-cli || test -w /var/lib/zeo-native-controller || test -w /var/lib/zeo-native-jobs'],capture_output=True);assert write.returncode!=0
p=subprocess.run(['/usr/bin/pwpolicy','-u','admin','-disableuser'],capture_output=True,text=True);print(json.dumps({'disable_admin_exit':p.returncode,'stdout':p.stdout,'stderr':p.stderr}));assert p.returncode==0
old=pathlib.Path('/etc/sudoers.d/admin-nopasswd');retired=home/'retired-admin-nopasswd-v1';assert old.read_text().strip()=='admin ALL=(ALL) NOPASSWD: ALL' and not retired.exists();old.rename(retired)
q=subprocess.run(['/usr/bin/pwpolicy','-u','admin','-authentication-allowed'],capture_output=True,text=True)
print(json.dumps({'controller_home':str(home),'home_mode':oct(home.stat().st_mode&0o777),'tools_root':str(tools),'jobs_root':str(jobs),'jobs_mode':oct(jobs.stat().st_mode&0o777),'root_rpc_plist':str(plist),'guest_agent_sha256':hashlib.sha256((tools/'bin/tart-guest-agent').read_bytes()).hexdigest(),'worker_as_build_user':proof.stdout.strip(),'protected_paths_write_refusal_exit':write.returncode,'admin_authentication_check_exit':q.returncode,'admin_authentication_stdout':q.stdout,'admin_authentication_stderr':q.stderr,'admin_nopasswd_retired':True,'activation':'next guest boot'}))
