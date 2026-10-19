# sow: pomar-SOW-87
import os,pathlib,hashlib,json,subprocess,datetime,stat,socket,shutil
W=pathlib.Path(__file__).resolve().parent
J=pathlib.Path('/Volumes/ZeoWork02/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/heavy-work-20261017/zeocore153-postboot-20261019')
S=J/'source'; V=J/'result/work/source-2117932961/venv'
def sha(p):return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
def probe(argv,env=None):
 try:
  p=subprocess.run(argv,cwd=S,env=env,capture_output=True,timeout=30)
  return {'argv':argv,'exit':p.returncode,'stdout':p.stdout.decode(errors='replace'),'stderr':p.stderr.decode(errors='replace')}
 except Exception as e:return {'argv':argv,'error':type(e).__name__}
def ancestors(p):
 out=[]
 for x in [p,*p.parents]:
  try:
   s=x.lstat();out.append({'path':str(x),'uid':s.st_uid,'gid':s.st_gid,'mode':oct(stat.S_IMODE(s.st_mode)),'symlink':stat.S_ISLNK(s.st_mode),'safe':not (s.st_mode&0o022) or bool(s.st_mode&stat.S_ISVTX)})
  except FileNotFoundError:out.append({'path':str(x),'absent':True})
 return out
E={'PATH':str(J/'tools')+':/usr/bin:/bin:/usr/sbin:/sbin','HOME':str(J/'result/home'),'LC_ALL':'C','UV_PYTHON_DOWNLOADS':'never','UV_NO_CONFIG':'1','UV_PROJECT_ENVIRONMENT':str(V),'UV_CACHE_DIR':str(J/'result/cache/uv'),'GIT_CONFIG_NOSYSTEM':'1','GIT_CONFIG_GLOBAL':'/dev/null','PYTHONDONTWRITEBYTECODE':'1'}
pandoc=shutil.which('pandoc',path=E['PATH'])
extras='gmail notion supabase google drive calendar pandoc llms github bluesky http ffmpeg jupytext notebook mcp mcp-dev runtime-host revolut dev lint'.split()
args=['/opt/homebrew/Cellar/uv/0.9.16/bin/uv','sync','--check','--offline','--locked','--python','3.14']
for x in extras:args+=['--extra',x]
args+=['--group','documentation']
r={'sow':'pomar-SOW-87','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'host':socket.gethostname(),'uid':os.getuid(),'source_head':probe(['/usr/bin/git','--no-optional-locks','-c','core.fsmonitor=false','-C',str(S),'rev-parse','HEAD'],E),'job_PATH':E['PATH'],'pandoc':{'path':pandoc,'resolved':str(pathlib.Path(pandoc).resolve()),'sha256':sha(pandoc),'version':probe([pandoc,'--version'],E)},'locked_environment':{'path':str(V),'uv_lock_sha256':sha(S/'uv.lock'),'check':probe(args,E)},'scratch_original_ancestors':ancestors(J/'result/tmp'),'scratch_candidate_ancestors':ancestors(pathlib.Path('/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp')),'result':'NOT_READY','note':'Read-only current recipe check. No install, sync mutation, chmod, keychain access or job admission. Candidate safe root does not yet bind a new job TMPDIR or multi-root accounting.'}
(W/'preflight-receipt.json').write_text(json.dumps(r,indent=2)+'\n')
print(json.dumps(r,indent=2))
