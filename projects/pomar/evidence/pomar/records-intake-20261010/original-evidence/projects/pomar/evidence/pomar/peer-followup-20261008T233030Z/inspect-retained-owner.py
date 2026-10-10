from pathlib import Path
import json,os,stat,hashlib,fcntl,subprocess
from datetime import datetime,timezone
p=Path(__file__).resolve().parent
root=p.parents[1]/'tmp/r7'
assert root.is_dir()
def h(x):return hashlib.sha256(x.read_bytes()).hexdigest()
def meta(x):
 st=x.lstat();return {'uid':st.st_uid,'gid':st.st_gid,'mode':oct(stat.S_IMODE(st.st_mode)),'inode':st.st_ino,'device':st.st_dev,'links':st.st_nlink,'size':st.st_size,'type':'socket' if stat.S_ISSOCK(st.st_mode) else 'directory' if stat.S_ISDIR(st.st_mode) else 'file' if stat.S_ISREG(st.st_mode) else 'special'}
r={'observed_at':datetime.now(timezone.utc).isoformat(),'root':str(root),'root_stat':meta(root),'environments':[],'no_provider_store_read':True}
assert r['root_stat']['uid']==os.getuid()==503 and r['root_stat']['mode']=='0o700' and not root.is_symlink()
for f in sorted(root.glob('*/environment.json')):
 st=meta(f);assert st['type']=='file' and st['uid']==503 and st['links']==1 and st['mode']=='0o600'
 data=json.loads(f.read_text());spec=data.get('spec',{})
 r['environments'].append({'file':str(f),'sha256':h(f),'phase':data.get('phase'),'environment':spec.get('environment'),'directory':spec.get('directory'),'session':spec.get('session'),'incarnation':spec.get('incarnation'),'stat':st,'last_fence':data.get('last_fence')})
 assert data.get('phase')=='stopped', 'Refuse restoring host with running/unknown retained environment'
lock=root/'host.lock';assert meta(lock)['uid']==503 and not lock.is_symlink()
with lock.open('rb') as f:
 fcntl.flock(f.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
 r['host_lock']='nonblocking exclusive check succeeded, released without changing bytes'
 fcntl.flock(f.fileno(),fcntl.LOCK_UN)
r['host_socket']='absent' if not (root/'host.sock').exists() else meta(root/'host.sock')
assert r['host_socket']=='absent'
ls=subprocess.run(['/usr/sbin/lsof','-nP','+D',str(root)],capture_output=True,text=True)
r['open_handle_check']={'exit':ls.returncode,'stdout':ls.stdout,'stderr':ls.stderr}
assert ls.returncode==1 and not ls.stdout and not ls.stderr
old=p.parents[1]/'tmp/integration-20261007T0230Z/artifacts/rt-recipient-host-config.json'
assert h(old)=='b23d23e43156526e68a088e9e7127d9d8fadf0ca5d501ecab1f87a9306c278ec'
cfg=json.loads(old.read_text());assert cfg['root']==str(root) and cfg['maxLive']==1
(p/'retained-host-config-original.json').write_bytes(old.read_bytes())
# Retain all original immutable environment/profile pins. The qualified owner-host executable is separate from the retained guest/helper source.
(p/'retained-host-config.json').write_text(json.dumps(cfg,indent=2)+'\n')
os.chmod(p/'retained-host-config-original.json',0o600);os.chmod(p/'retained-host-config.json',0o600)
r['original_config_sha256']=h(old);r['selected_config_sha256']=h(p/'retained-host-config.json')
r['config_immutable_pins_unchanged']=True;r['config_root']=cfg['root']
for key in ['helper','guestBinary','shimBinary','sourceBundle','base','kernel','codexArchive']:
 q=Path(cfg[key]);r.setdefault('required_paths',{})[key]={'path':str(q),'present':q.is_file()}
 assert q.is_file(),key+' missing'
(p/'retained-owner-preflight.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
