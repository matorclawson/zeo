import os, pathlib, subprocess, secrets, json
assert os.geteuid() == 0
assert subprocess.run(['/usr/bin/id','zeobuild'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode != 0
users=subprocess.check_output(['/usr/bin/dscl','.','-list','/Users','UniqueID'],text=True)
assert not any(line.split()[-1]=='502' for line in users.splitlines())
password=secrets.token_urlsafe(32)
p=subprocess.run(['/usr/sbin/sysadminctl','-addUser','zeobuild','-fullName','ZEO CI build','-UID','502','-GID','20','-home','/Users/zeobuild','-password',password],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
assert p.returncode == 0, 'guest user creation failed; credential-bearing diagnostic deliberately not emitted'
assert subprocess.check_output(['/usr/bin/id','-u','zeobuild'],text=True).strip()=='502'
home=pathlib.Path('/Users/zeobuild');home.mkdir(exist_ok=True);os.chown(home,502,20);os.chmod(home,0o700)
mask=bytes.fromhex('7d895223d2bcddeaa3b91f');raw=password.encode()+b'\0';raw+=b'\0'*((-len(raw))%len(mask));encoded=bytes(v^mask[i%len(mask)] for i,v in enumerate(raw));fd=os.open('/etc/kcpassword',os.O_WRONLY|os.O_CREAT|os.O_TRUNC,0o600)
with os.fdopen(fd,'wb') as out:out.write(encoded);out.flush();os.fsync(out.fileno())
os.chown('/etc/kcpassword',0,0);os.chmod('/etc/kcpassword',0o600);del password,raw,encoded
subprocess.run(['/usr/bin/defaults','write','/Library/Preferences/com.apple.loginwindow','autoLoginUser','zeobuild'],check=True)
subprocess.run(['/usr/bin/defaults','write','/Library/Preferences/com.apple.loginwindow','autoLoginUserUID','-int','502'],check=True)
groups=subprocess.check_output(['/usr/bin/id','-Gn','zeobuild'],text=True).strip().split();assert 'admin' not in groups and not any('_access_' in x or x.startswith('com.apple.access_') for x in groups),groups
sudo=subprocess.run(['/usr/bin/sudo','-n','-u','zeobuild','/usr/bin/sudo','-n','true'],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
assert sudo.returncode != 0, 'build identity unexpectedly has sudo'
print(json.dumps({'build_user':'zeobuild','uid':502,'groups':groups,'home_mode':oct(home.stat().st_mode&0o777),'sudo_refusal_exit':sudo.returncode,'autologin_user':subprocess.check_output(['/usr/bin/defaults','read','/Library/Preferences/com.apple.loginwindow','autoLoginUser'],text=True).strip(),'guest_password_exported':False,'gui_login_proved':False}))
