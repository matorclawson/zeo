import subprocess,os,re,signal,time,json,pathlib
w=pathlib.Path(__file__).resolve().parent;targets=[30298,97272,97471]
def view(pid):
 return subprocess.run(['ps','-p',str(pid),'-o','pid=,pgid=,uid=,lstart=,command='],capture_output=True,text=True).stdout.strip()
rows=[]
for pid in targets:
 text=view(pid);m=re.fullmatch(r'(\d+)\s+(\d+)\s+(\d+)\s+(.{24})\s+(/bin/sh /Users/rodbot/zeo/tmp/pomar/TestRetainedDispatchingCompletionIsNotSuccess\d+/002/claude)',text)
 assert m and int(m[1])==pid and int(m[2])==pid and int(m[3])==os.getuid(),text
 members=[]
 for line in subprocess.check_output(['ps','-axo','pid=,pgid=,uid=,comm=']).decode().splitlines():
  a=line.strip().split(None,3)
  if len(a)==4 and int(a[1])==pid:
   assert int(a[2])==os.getuid() and pathlib.Path(a[3]).name.strip('()') in ['sh','bash','sleep'],line
   members.append(line.strip())
 rows.append({'pid':pid,'identity':text,'group_members':members})
(w/'owned-fixtures-before.json').write_text(json.dumps(rows,indent=2)+'\n')
for row in rows:
 assert view(row['pid'])==row['identity'],'identity changed before TERM'
 os.killpg(row['pid'],signal.SIGTERM)
deadline=time.monotonic()+2
while time.monotonic()<deadline and any(view(p) for p in targets):time.sleep(.05)
for row in rows:
 now=view(row['pid'])
 if now:
  assert now==row['identity'],'identity changed after TERM'
  os.killpg(row['pid'],signal.SIGKILL)
for _ in range(20):
 if not any(view(p) for p in targets):break
 time.sleep(.05)
result={'authority':'Architect msg-architect-20261015T013512Z-a0c454; operator continue','targets':rows,'after':{str(p):view(p) for p in targets},'other_actors_signalled':False}
(w/'owned-fixtures-cleanup.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'after':result['after'],'matched_fixture_groups':targets,'other_actors_signalled':False}));assert not any(result['after'].values())
