# sow: pomar-SOW-87
import pathlib,importlib.util,json,hashlib,subprocess,os,stat,socket,datetime,time,shutil
W=pathlib.Path(__file__).resolve().parent
B=pathlib.Path('tmp/heavy-work-20261017/core153-track3-recipe-v6-20261019').resolve()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
E=load('entry',B/'core153-entry-v6.py');G=load('guard',B/'core153-custody-v4.py')
def run(a):
 c=subprocess.run(a,env=E.ENV,cwd=E.SOURCE,capture_output=True,timeout=30)
 return {'argv':a,'exit':c.returncode,'stdout':c.stdout.decode(errors='replace'),'stderr':c.stderr.decode(errors='replace')}
paths=[]
for target in [E.INTERNAL_ROOT,E.INTERNAL_ROOT/'tmp',E.INTERNAL_ROOT/'home',E.INTERNAL_ROOT/'config',E.INTERNAL_ROOT/'data']:
 for p in [target,*target.parents]:
  if any(x['path']==str(p) for x in paths):continue
  s=p.lstat();paths.append({'path':str(p),'uid':s.st_uid,'gid':s.st_gid,'mode':oct(stat.S_IMODE(s.st_mode)),'symlink':stat.S_ISLNK(s.st_mode),'safe':stat.S_ISDIR(s.st_mode) and s.st_uid in (0,503) and (not(s.st_mode&0o022) or bool(s.st_mode&stat.S_ISVTX))})
venv=B/'work/source-2117932961/venv'
env=dict(E.ENV,UV_PROJECT_ENVIRONMENT=str(venv))
extras='gmail notion supabase google drive calendar pandoc llms github bluesky http ffmpeg jupytext notebook mcp mcp-dev runtime-host revolut dev lint'.split()
args=[E.UV,'sync','--check','--offline','--locked','--python','3.14']
for x in extras:args+=['--extra',x]
args+=['--group','documentation']
c=subprocess.run(args,env=env,cwd=E.SOURCE,capture_output=True,timeout=30)
lock={'argv':args,'exit':c.returncode,'stdout':c.stdout.decode(),'stderr':c.stderr.decode(),'uv_lock_sha256':E.digest(E.SOURCE/'uv.lock'),'environment_alias':str(venv),'environment_actual':str(venv.resolve()),'reuse':'same UID503 previously verified locked environment; no mutation during check, no borrowed credentials'}
pandoc=shutil.which('pandoc',path=E.ENV['PATH']);p=run([pandoc,'--version'])
roots=(B,E.SOURCE,E.LOCKED_ENV,E.INTERNAL_ROOT,pathlib.Path(E.PANDOC).parent);stats={}
size=G.disk_usage(roots,time.monotonic()+10,E.RESOURCES['scratch_bytes'],stats)
source=E.source_binding();ready=(c.returncode==0 and all(x['safe'] and not x['symlink'] for x in paths) and str(pathlib.Path(pandoc).resolve())==E.PANDOC and p['exit']==0 and p['stdout'].startswith('pandoc 3.11\n') and E.digest(pandoc)==E.PANDOC_SHA256 and source['head']==E.HEAD and source['tree']==E.TREE and source['status']=='' and not E.OUT.exists() and not (B/'allocation.json').exists())
r={'sow':'pomar-SOW-87','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'host':socket.gethostname(),'uid':os.getuid(),'job_environment':E.ENV,'entry_sha256':E.digest(B/'core153-entry-v6.py'),'guard_sha256':E.digest(B/'core153-custody-v4.py'),'pandoc':dict(p,path=pandoc,resolved=E.PANDOC,sha256=E.digest(pandoc)),'locked_environment':lock,'scratch_ancestors':paths,'scratch_union':dict(stats,roots=[str(x) for x in roots],sampled_allocated_bytes=size,ceiling=E.RESOURCES['scratch_bytes']),'source':source,'output_absent':not E.OUT.exists(),'allocation_absent':not(B/'allocation.json').exists(),'result':'PASS_PREREQUISITES_REVIEW_AND_ALLOCATION_STILL_REQUIRED' if ready else 'NOT_READY','limitations':'No product gate, allocation, claimed capacity, native isolated signed receipt or consumer ACCEPT from preflight. Source ignored/index flags and sampled custody limitations remain explicit. No actual keychain accessed.'}
(W/'recipe-v6-preflight.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({'result':r['result'],'entry_sha256':r['entry_sha256'],'guard_sha256':r['guard_sha256'],'pandoc':p['stdout'].splitlines()[0],'locked_environment_exit':c.returncode,'scratch':r['scratch_union'],'all_ancestors_safe':all(x['safe'] for x in paths)},indent=2));assert ready
