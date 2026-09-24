#!/usr/bin/env python3
"""CI-R9-CREDENTIAL-02. Operator-only, one-shot, never invoked by Codex.
Creates a PAUSED agent and streams its fresh token directly to the new guest.
No token is printed, written to this packet, or copied from an existing agent.
"""
import hashlib,json,os,stat,subprocess,urllib.request,urllib.error
from pathlib import Path
P=Path('/Users/rodbot/.local/share/zeo-independent/org-venue-r9-20260920/procedure-v1')
os.chdir(P);assert Path.cwd()==P
os.umask(0o077)
colima='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
assert hashlib.sha256(Path(colima).read_bytes()).hexdigest()=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
subprocess.run(['shasum','-a','256','-c',str(P/'prepared.sha256')],check=True)
env=os.environ.copy();env['COLIMA_HOME']='/Volumes/ZeoOrg20260920/runtime-ci/colima'
name='zeo-org-runtime-20260920'
base='https://mac-mini.tail29b7b0.ts.net:8443'
credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
try:
 s=os.fstat(fd);assert stat.S_ISREG(s.st_mode) and s.st_uid==os.geteuid() and not s.st_mode&0o077 and s.st_size<=16384
 token=os.read(fd,16385).decode().strip()
finally:os.close(fd)
assert token and '\n' not in token and '\r' not in token
class NoRedirect(urllib.request.HTTPRedirectHandler):
 def redirect_request(self,*a,**k):return None
opener=urllib.request.build_opener(NoRedirect)
def api(path,body=None):
 req=urllib.request.Request(base+path,data=None if body is None else json.dumps(body).encode(),headers={'Authorization':'Bearer '+token,'Content-Type':'application/json'},method='GET' if body is None else 'POST')
 try:
  with opener.open(req,timeout=20) as r:raw=r.read(1048577)
 except Exception:raise SystemExit('STOP: provider request failed; no retry; reconcile possible creation by exact name without printing tokens')
 if len(raw)>1048576:raise SystemExit('STOP: response exceeds bound')
 return json.loads(raw)
# Refuse an existing name. Do not delete, rotate, or adopt another agent.
agents=api('/api/agents?per_page=100&page=1')
assert isinstance(agents,list) and len(agents)<100
assert not any(x.get('name')==name for x in agents)
subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c','set -eu; test "$(hostname)" = colima-wp-linux-org; test ! -e /home/rodbot.guest/org-worker-20260920/agent.env; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"'],env=env,check=True,timeout=30)
(P/'agent-create-dispatched-v1').mkdir()
a=api('/api/agents',{'name':name,'no_schedule':True})
assert isinstance(a.get('id'),int) and a['id']>3 and a.get('no_schedule') is True
secret=a.get('token');assert isinstance(secret,str) and secret and all(c.isalnum() or c in '-_' for c in secret)
public={k:a.get(k) for k in ['id','name','no_schedule','version','platform','backend','capacity','custom_labels','last_contact']}
(P/'agent-created-public-v1.json').write_text(json.dumps(public,indent=2)+'\n')
payload=(P/'agent.env.public-template').read_bytes()+('WOODPECKER_AGENT_SECRET='+secret+'\n').encode()
# Direct stdin transfer into an exclusively-created guest file. No shell interpolation of the token.
command='set -eu; umask 077; set -C; cat > /home/rodbot.guest/org-worker-20260920/agent.env; chmod 600 /home/rodbot.guest/org-worker-20260920/agent.env; sha256sum /home/rodbot.guest/org-worker-20260920/agent.env'
r=subprocess.run([colima,'ssh','--profile','wp-linux-org','--','sh','-c',command],input=payload,env=env,capture_output=True,timeout=30)
secret='';payload=b'';a.clear();token=''
if r.returncode:raise SystemExit('STOP: guest credential placement uncertain; preserve paused registration and reconcile; do not retry creation')
digest=r.stdout.decode().split()[0];assert len(digest)==64 and all(c in '0123456789abcdef' for c in digest)
(P/'environment-pin-v1.json').write_text(json.dumps({'sha256':digest,'guest_path':'/home/rodbot.guest/org-worker-20260920/agent.env'})+'\n')
print(json.dumps(public));print('CI-R9-CREDENTIAL-02 COMPLETE: paused, token placed only in new guest. No authentication transport or service started. STOP for F16 disposition and agent readback.')
