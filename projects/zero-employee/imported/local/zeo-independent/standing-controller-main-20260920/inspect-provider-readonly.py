#!/usr/bin/env python3
"""Operator-run, read-only provider observation. Never prints credentials."""
import json, os, stat, sys, urllib.request, urllib.error
from pathlib import Path
from datetime import datetime, timezone
base='https://mac-mini.tail29b7b0.ts.net:8443'
credential=Path('/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token')
print('[1/4] Checking runtime token-file custody; contents will not be printed.',flush=True)
fd=os.open(credential,os.O_RDONLY|os.O_NOFOLLOW)
try:
 s=os.fstat(fd)
 if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or s.st_mode&0o077 or s.st_size>16384: raise SystemExit('REFUSED: token-file custody/size mismatch')
 token=os.read(fd,16385).decode().strip()
finally: os.close(fd)
if not token or '\n' in token or '\r' in token: raise SystemExit('REFUSED: token encoding')
class NoRedirect(urllib.request.HTTPRedirectHandler):
 def redirect_request(self,*a,**k): return None
opener=urllib.request.build_opener(NoRedirect)
def get(path):
 req=urllib.request.Request(base+path,headers={'Authorization':'Bearer '+token},method='GET')
 try:
  with opener.open(req,timeout=15) as res:
   data=res.read(1048577)
 except urllib.error.HTTPError as e: raise SystemExit('REFUSED: provider HTTP '+str(e.code))
 except Exception: raise SystemExit('REFUSED: provider request failed; no retry')
 if len(data)>1048576: raise SystemExit('REFUSED: response exceeds bound')
 return json.loads(data)
print('[2/4] GET repository 2; verifying exact repository identity.',flush=True)
r=get('/api/repos/2')
if r.get('full_name')!='rodriveracom/zero-employee': raise SystemExit('REFUSED: repository 2 identity differs; no inferred replacement')
repo={k:r.get(k) for k in ('id','full_name','active','config_file','default_branch')}
print(json.dumps({'repository':repo}),flush=True)
print('[3/4] GET agent 1; observing identity and scheduling state.',flush=True)
a=get('/api/agents/1')
agent={k:a.get(k) for k in ('id','name','platform','backend','capacity','version','no_schedule','custom_labels','last_contact')}
print(json.dumps({'agent':agent}),flush=True)
print('[4/4] COMPLETE_READ_ONLY — no installation, dispatch or credential output.',flush=True)
print(json.dumps({'observed_at':datetime.now(timezone.utc).isoformat(),'repository':repo,'agent':agent,'scope':'metadata only; no claim of effective token scope or installed worker binary hash'}))

a=get("/api/agents/2")
print(json.dumps({"ducktyper_agent":{k:a.get(k) for k in ("id","name","platform","backend","capacity","version","no_schedule","custom_labels","last_contact")}}))
