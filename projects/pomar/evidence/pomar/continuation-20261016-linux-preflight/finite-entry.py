#!/usr/bin/env python3
"""One owner-local unsigned developer preflight; no permanent service changes."""
from pathlib import Path
import datetime,hashlib,json,os,signal,stat,subprocess,sys,time
C=Path('/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation')
E=C/'tmp/continuation-20261016/preflight-5565'
R=C/'tmp/q6/data'
S=E/'source'
P='/usr/local/libexec/pomar/pomar'
H='/usr/local/libexec/pomar/pomar-host'
SH='/usr/local/libexec/pomar/pomar-shim-linux-arm64'
A='/Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae'
AR='/Users/Shared/zeo-build-admission-20261016'
LAYOUT=C/'tmp/integration-20261007T0230Z/image-preparation/tools-layout-v5'
HEAD='5565ad55d66124964585dc21097812de77ed611e'
TREE='d54d8ce062d3737d01b5755652f4e46eacddb010'
K='fb2cfb79eb1ae19447a85d75682d7fa5cfec97e24beb2609a492b806e8072c8d'
ATTEMPT='pf5565-20261016-1'
PIN={P:'0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7',H:'dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774',SH:'246bd85fcabe81d986e1e90d6d53204b5189839f24104c48e866b4e745a06a5a'}
SAFE={'PATH':'/usr/bin:/bin:/usr/sbin:/sbin','HOME':'/Users/rodbot','USER':'rodbot','LOGNAME':'rodbot','LANG':'C','LC_ALL':'C','TZ':'UTC','TMPDIR':str(C/'tmp')+'/', 'GOMAXPROCS':'2','GIT_TERMINAL_PROMPT':'0','GIT_CONFIG_NOSYSTEM':'1','GIT_CONFIG_GLOBAL':'/dev/null'}
T0=time.monotonic()
MAN=None
MLOG=None
START_INTENT=False
TERMINAL=False
CLEAN=False
CHILD_CUSTODY_UNCERTAIN=False
RESULT={'schema':'pomar.unsigned-preflight/v1','attempt':ATTEMPT,'source':HEAD,'tree':TREE,'unsigned':True,'release_artifact':False,'source_env_scrubbed':True,'stages':{},'cleanup':'NOT_RUN','started_utc':datetime.datetime.now(datetime.timezone.utc).isoformat()}
def write(name,obj):
 p=E/name
 with p.open('w') as f:
  json.dump(obj,f,indent=2);f.write('\n');f.flush();os.fsync(f.fileno())
 p.chmod(0o600)
def note(phase):
 print(datetime.datetime.now(datetime.timezone.utc).isoformat(),phase,flush=True)
 write('current-state.json',{'phase':phase,'elapsed_seconds':round(time.monotonic()-T0,2),'attempt':ATTEMPT})
def left(cleanup=False):
 remain=int((1780 if cleanup else 1650)-(time.monotonic()-T0))
 if remain<1:raise RuntimeError('finite_deadline_cleanup_or_retain')
 return remain
def run(tag,args,limit=120,check=True,cleanup=False):
 global CHILD_CUSTODY_UNCERTAIN
 with (E/(tag+'.stdout')).open('wb') as out,(E/(tag+'.stderr')).open('wb') as err:
  cp=subprocess.Popen([str(x) for x in args],stdout=out,stderr=err,env=SAFE,stdin=subprocess.DEVNULL)
  try:rc=cp.wait(timeout=min(limit,left(cleanup)))
  except subprocess.TimeoutExpired:
   CHILD_CUSTODY_UNCERTAIN=True
   cp.terminate()
   try:cp.wait(timeout=5)
   except subprocess.TimeoutExpired:cp.kill();cp.wait()
   raise RuntimeError(tag+':bounded_command_timeout; preserve original')
 if check and rc:raise RuntimeError(tag+':exit:'+str(rc))
 return rc
def getjson(tag,args,limit=30,cleanup=False):
 run(tag,args,limit=limit,cleanup=cleanup)
 return json.loads((E/(tag+'.stdout')).read_bytes())
def git(*args):
 return subprocess.check_output(['/usr/bin/git','-C',str(S),'-c','core.hooksPath=/dev/null',*args],env=SAFE).decode().strip()
def hold(reason):
 note('CUSTODY_UNRECONCILED')
 RESULT['cleanup']='CUSTODY_UNRECONCILED'
 RESULT['custody_reason']=reason
 # This exact owner entry retains the claim; its token is never written or sent to guests.
 r=subprocess.run([A,'retain','--root',AR,'--reason','custody_unreconciled'],stdin=subprocess.DEVNULL,capture_output=True,text=True,timeout=20)
 (E/'custody-retain.txt').write_text(r.stdout+r.stderr)
 RESULT['claim_retain_exit']=r.returncode
def cleanup():
 global CLEAN
 if CHILD_CUSTODY_UNCERTAIN:raise RuntimeError('native_command_timed_out_descendant_custody_unknown')
 if MAN is None:
  CLEAN=True;RESULT['cleanup']='NO_MANAGER_OR_GUEST_STARTED';return
 if MAN.poll() is not None:
  if START_INTENT:
   raise RuntimeError('manager_exited_with_started_or_unknown_original')
  CLEAN=True;RESULT['cleanup']='MANAGER_EXITED_BEFORE_START';return
 # Never stop a guest unless it is this fresh root's sole original.
 rows=getjson('cleanup-list',[P,'attempt','list','-root',R],cleanup=True)
 if not isinstance(rows,list) or any(x.get('attempt')!=ATTEMPT for x in rows):raise RuntimeError('unexpected_attempt_table')
 live=[x for x in rows if x.get('state') not in ('exited','failed','stopped','timed-out','lost')]
 if live:
  run('cleanup-stop',[P,'attempt','stop','-root',R,'-id',ATTEMPT],limit=25,cleanup=True)
  for n in range(20):
   a=getjson('cleanup-original',[P,'attempt','get','-root',R,'-id',ATTEMPT],limit=3,cleanup=True)
   if a.get('state') in ('exited','failed','stopped','timed-out','lost'):break
   time.sleep(1)
  else:raise RuntimeError('guest_not_terminal')
 run('cleanup-drain',[P,'attempt','drain','-root',R],limit=10,cleanup=True)
 for n in range(15):
  orphans=getjson('cleanup-orphans',[P,'attempt','vm-orphans','-root',R],limit=3,cleanup=True)
  if isinstance(orphans,list) and all(x.get('gone') is True for x in orphans):break
  time.sleep(1)
 else:raise RuntimeError('vm_custody_not_reconciled')
 # Unreaped Popen child cannot be PID-reused; additionally bind UID and exact own root.
 ident=subprocess.check_output(['/bin/ps','-p',str(MAN.pid),'-o','uid=,command='],env=SAFE).decode()
 if not ident.strip().startswith('503 ') or str(R) not in ident or P not in ident:raise RuntimeError('own_manager_identity_changed')
 MAN.terminate()
 MAN.wait(timeout=min(10,left(True)))
 CLEAN=True;RESULT['cleanup']='PASS_TERMINAL_VM_RECONCILED_OWN_MANAGER_REAPED'
def interrupted(signum,frame):raise KeyboardInterrupt('finite-entry signal '+str(signum))
signal.signal(signal.SIGTERM,interrupted);signal.signal(signal.SIGHUP,interrupted)
rc=1
try:
 assert os.getuid()==503 and Path(os.environ['HOME'])==Path('/Users/rodbot')
 assert os.environ.get('ZEO_BUILD_CLAIM_ID')=='pomar-pf5565-20261016-1'
 assert os.environ.get('ZEO_BUILD_CLAIM_TOKEN') and os.environ.get('ZEO_BUILD_SOCKET')==AR+'/control.sock'
 assert R.is_dir() and not R.is_symlink() and R.stat().st_uid==503 and not list(R.iterdir())
 assert len(str(R/'manager/manager.sock').encode())<=103
 for name,digest in PIN.items():assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest
 assert hashlib.sha256(Path(A).read_bytes()).hexdigest()=='26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b'
 lease_check=subprocess.run([A,'verify-held','--root',AR,'--cpu','2','--memory','8904507392','--scratch','8589934592'],capture_output=True,timeout=10)
 assert lease_check.returncode==0,'current_inherited_capacity_lease_refused'
 lease=json.loads(lease_check.stdout)
 assert lease.get('id')=='pomar-pf5565-20261016-1' and lease.get('uid')==503
 RESULT['resource_lease']={k:lease.get(k) for k in ['id','uid','state','resources']}
 note('RECEIVING_AND_VERIFYING_EXACT_SOURCE')
 bundle=Path('/Users/rodbot/zeo/code/profrod-runner-handoff-20261007/source5565-self-contained-v30/source5565-self-contained-v30.bundle')
 assert not S.exists() and bundle.is_file() and not bundle.is_symlink() and bundle.stat().st_uid==503
 assert bundle.stat().st_size==378741750
 assert hashlib.sha256(bundle.read_bytes()).hexdigest()=='60d4d98255f7e7593c026d25c17353ea709ddae1977534cc5629a52de633cd0b'
 run('receiver-init',['/usr/bin/git','-c','core.hooksPath=/dev/null','init',S],limit=20)
 run('receiver-bundle-verify',['/usr/bin/git','-C',S,'-c','core.hooksPath=/dev/null','bundle','verify',bundle],limit=40)
 run('receiver-import',['/usr/bin/git','-C',S,'-c','core.hooksPath=/dev/null','-c','pack.threads=2','fetch','--no-tags',bundle,'refs/heads/profrod/complete-partial-clone-control-20261016:refs/heads/preflight5565'],limit=120)
 run('receiver-checkout',['/usr/bin/git','-C',S,'-c','core.hooksPath=/dev/null','checkout','preflight5565'],limit=90)
 run('receiver-fsck',['/usr/bin/git','-C',S,'fsck','--full','--strict'],limit=120)
 run('receiver-prerequisite',['/usr/bin/git','-C',S,'merge-base','--is-ancestor','b241d068f4c62addbf71674e46c73e66f5a17a20',HEAD],limit=10)
 assert git('rev-parse','HEAD')==HEAD and git('rev-parse','HEAD^{tree}')==TREE and not git('status','--porcelain')
 assert hashlib.sha256((S/'package-lock.json').read_bytes()).hexdigest()=='c474db466bdc8da5148b60e6e907c77c6b2aebc159f194923b73d5818f87f75c'
 write('source-receiving.json',{'head':HEAD,'tree':TREE,'bundle_sha256':'60d4d98255f7e7593c026d25c17353ea709ddae1977534cc5629a52de633cd0b','empty_receiver_bundle_verify':'PASS','full_strict_fsck':'PASS','b241_ancestor':'PASS','clean':'PASS'})
 note('PREPARING_PINNED_OWN_VENUE')
 run('venue-init',[P,'venue','init','-root',R])
 run('image-load',[P,'image','load','-root',R,'-host-bin',H,'-layout',LAYOUT,'-catalogue','node24-python314-chromium'],limit=240)
 run('base-build',[P,'base','build','-root',R,'-host-bin',H,'-image','node24-python314-chromium'],limit=240)
 run('kernel-fetch',[P,'smoke','fetch-kernel','-root',R,'-host-bin',H],limit=120)
 kernel=R/'kernels/vmlinux-6.18.35-197-debug'
 assert hashlib.sha256(kernel.read_bytes()).hexdigest()==K
 run('mirror-sync',[P,'mirror','sync','-root',R,'-name','preflight','-url',S.as_uri()],limit=90)
 rootfs=R/'bases/ab317bddf37bbc3bc03e5f51b40636512b9e2ef1266983791e8e439e24a4d7ae/rootfs.sha256'
 RESULT['actual_base_hash_record']=rootfs.read_text().strip()
 note('STARTING_OWN_UNSIGNED_MANAGER')
 MLOG=(E/'own-manager.log').open('wb')
 args=[P,'manager','-root',str(R),'-host-bin',H,'-shim-bin',SH,'-kernel-sha256',K,'-class-name','portability-preflight','-class-image','node24-python314-chromium','-class-vcpu','2','-class-memory-mib','8192','-class-disk-peak-gib','8','-class-concurrency','1','-class-time-limit','22m','-class-job-user','-class-npm','-class-allow','portability-preflight=rodbot','-budget-vcpu','2','-budget-memory-gib','9']
 MAN=subprocess.Popen(args,stdout=MLOG,stderr=subprocess.STDOUT,stdin=subprocess.DEVNULL,env=SAFE)
 write('own-manager-identity.json',{'pid':MAN.pid,'uid':503,'argv':args,'root':str(R),'source':'installed signed2195','claim_context_forwarded':False})
 for n in range(40):
  if MAN.poll() is not None:raise RuntimeError('own_manager_failed_before_start')
  if (R/'manager/manager.sock').is_socket():break
  time.sleep(.5)
 else:raise RuntimeError('own_manager_socket_not_ready')
 guest=r'''set -eu
umask 077
node -e 'if(Object.keys(process.env).some(k=>k.startsWith("ZEO_BUILD_")))process.exit(97); console.log("CLAIM_CONTEXT_SCRUBBED=true")'
node --version
npm --version
/usr/bin/git --version
python3 --version
uv --version
/usr/bin/chromium --version
uname -s
report() {
 code=$?
 trap - EXIT
 node -e 'const fs=require("node:fs"); const names=["install","focused","units"]; const stages={}; for(const n of names){try{stages[n]=Number(fs.readFileSync("/tmp/pf-"+n+".exit","utf8"))}catch{stages[n]="NOT_RUN"}} fs.writeFileSync("/pomar/outputs/preflight.json",JSON.stringify({schema:"pomar.development-unit-preflight/v1",source:"5565ad55d66124964585dc21097812de77ed611e",unsigned:true,stages},null,2)+"\n")'
 exit "$code"
}
trap report EXIT
stage() {
 name=$1
 shift
 echo "PREFLIGHT_STAGE=$name START"
 set +e
 "$@"
 code=$?
 set -e
 printf '%s\n' "$code" > "/tmp/pf-$name.exit"
 echo "PREFLIGHT_STAGE=$name EXIT=$code"
 [ "$code" -eq 0 ] || exit "$code"
}
stage install make --no-print-directory install-clean
stage focused npm test -- --maxWorkers=1 --no-file-parallelism scripts/content-tools/git-read-set-v1.test.mjs scripts/content-tools/installed-math-controller.test.mjs scripts/content-tools/render-one-note.test.mjs
stage units npm test -- --maxWorkers=1 --no-file-parallelism
'''
 (E/'guest-command.sh').write_text(guest)
 note('DISPATCHING_ORIGINAL_UNSIGNED_PREFLIGHT')
 START_INTENT=True
 start_rc=run('start',[P,'attempt','start','-root',R,'-id',ATTEMPT,'-class','portability-preflight','-mirror','preflight','-sha',HEAD,'-base-sha',HEAD,'-git','-output','preflight.json','--','/bin/sh','-c',guest],limit=45,check=False)
 RESULT['start_cli_exit']=start_rc
 # A failed/uncertain start never dispatches a second attempt.
 last_phase=''
 for n in range(800):
  if time.monotonic()-T0>1650:raise RuntimeError('overall_deadline_cleanup_reserve')
  a=getjson('original-get',[P,'attempt','get','-root',R,'-id',ATTEMPT],limit=15)
  state=a.get('state')
  if state in ('exited','failed','stopped','timed-out','lost'):
   TERMINAL=True;RESULT['terminal']=a;break
  out=R/'attempts'/ATTEMPT/'output.log'
  if out.is_file() and not out.is_symlink():
   with out.open('rb') as f:f.seek(max(0,out.stat().st_size-16384));tail=f.read(16384).decode('utf8','replace')
   phase=next((x for x in reversed(tail.splitlines()) if x.startswith('PREFLIGHT_STAGE=')),state)
  else:phase=state
  if phase!=last_phase:note(str(phase));last_phase=phase
  time.sleep(3)
 else:raise RuntimeError('poll_bound')
 run('result',[P,'attempt','result','-root',R,'-id',ATTEMPT],limit=20,check=False)
 run('log',[P,'attempt','log','-root',R,'-id',ATTEMPT,'-o',E/'guest-full.log'],limit=30)
 output_rc=run('output',[P,'attempt','output','-root',R,'-id',ATTEMPT,'-name','preflight.json','-o',E/'guest-report.json'],limit=20,check=False)
 RESULT['output_cli_exit']=output_rc
 if output_rc==0:RESULT['stages']=json.loads((E/'guest-report.json').read_bytes()).get('stages',{})
 rc=0 if RESULT['terminal'].get('exit_code')==0 and RESULT['stages']=={'install':0,'focused':0,'units':0} else 1
 RESULT['verdict']='PASS_UNSIGNED_DEVELOPMENT_ONLY' if rc==0 else 'FAIL_PRESERVE_ORIGINAL'
except BaseException as exc:
 RESULT['error']=type(exc).__name__+':'+str(exc)
 note('ERROR_PRESERVE_ORIGINAL '+type(exc).__name__)
finally:
 try:cleanup()
 except BaseException as exc:
  try:hold(type(exc).__name__+':'+str(exc))
  except BaseException as hold_exc:RESULT['retain_error']=type(hold_exc).__name__+':'+str(hold_exc)
  rc=3
 if MLOG:MLOG.close()
 RESULT['elapsed_seconds']=round(time.monotonic()-T0,2)
 RESULT['ended_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat()
 for name in ['guest-full.log','guest-report.json','result.stdout']:
  f=E/name
  if f.exists():RESULT[name]={'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()}
 write('finite-result.json',RESULT)
 note('FINITE_ENTRY_DONE exit='+str(rc)+' cleanup='+RESULT['cleanup'])
sys.exit(rc)
