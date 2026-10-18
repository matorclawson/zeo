# sow: POMAR-SOW-86
# Fixed native protocol compile/test proposal; NEVER run without actual reviewed Runtime admission.
import ast,datetime,hashlib,importlib.util,json,os,pathlib,stat,subprocess,sys,time
sys.dont_write_bytecode=True
C = {'ROOT': '/Volumes/ZeoWork02/rodbot/zeo/pomar-guest/native-source93-93b648a-20261017T2140Z', 'HEAD': '93b648ac6582d64b2b5ff08a67a759153e30512b', 'TREE': 'f1cc4a130f5e0966e7ae8e59422e37d97b5dd54a', 'CLAIM': 'pomar-guest93-protocol-20261017-1', 'EXPIRES': '2026-10-17T22:21:30.083324+00:00', 'DEV': '/Library/Developer/CommandLineTools', 'SDK': '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk', 'SWIFT': '/Library/Developer/CommandLineTools/usr/bin/swiftc', 'SWIFT_REAL': '/Library/Developer/CommandLineTools/usr/bin/swift-frontend', 'SWIFT_SHA': 'cf81104bf554eef05e28a8bb5285c763f1323b4511b944d755d8bdd6cb8db717', 'ADMISSION': '/Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae', 'ADMISSION_ROOT': '/Users/Shared/zeo-build-admission-20261016', 'ADMISSION_SHA': '26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b', 'HELPER': '/Users/Shared/zeo-build-tools-20261016/finite-native-steps-v1.py', 'HELPER_SHA': '3fb8a1a645649d37ec8bc4d0b835f37363ba9b9f15234e96a626b7100b874535', 'PYTHON': '/Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9', 'PYTHON_SHA': '6e7ae61f68a3838094fc56590f84c52069a97d7816f6bb79e0e85995b340e464', 'SOURCE_FILES': [{'path': 'host/GuestSmoke.swift', 'sha256': 'a6d5179585e5b6f64d584c618c0f0574034a7ad31713af3856ae5f9cf3cabd97', 'bytes': 11187}, {'path': 'tools/guest-smoke/ProtocolTests.swift', 'sha256': '7007ce7e0d10866928afddd8e21dd18043dca8318dd94763aedb13c586a874ba', 'bytes': 6965}, {'path': 'tools/guest-smoke/README.md', 'sha256': '1e5dd7237bd90c0076727bb4f77dc5b4d39221bdf8ec0cdac8c2ce828e035e77', 'bytes': 3209}], 'ROOT_DEV': 16777252, 'ROOT_INODE': 11902737}
root=pathlib.Path(C['ROOT']);source=root/'source';out=root/'protocol-native-v5'
def sha(path):
 h=hashlib.sha256()
 with open(path,'rb') as f:
  for b in iter(lambda:f.read(1048576),b''):h.update(b)
 return h.hexdigest()
def write(name,data):
 p=out/name
 with p.open('x') as f:
  json.dump(data,f,indent=2);f.write('\n');f.flush();os.fsync(f.fileno())
 os.chmod(p,0o600)
TOOL_PINS = [
 (C['ADMISSION'], C['ADMISSION_SHA']), (C['HELPER'], C['HELPER_SHA']),
 (C['PYTHON'], C['PYTHON_SHA']), (C['SWIFT_REAL'], C['SWIFT_SHA']),
 ('/Users/Shared/zeo-build-tools-20261016/darwin-process-identity-v1.py','6ca85a6242e586f04d15fd42609c08cff3adf8432e6efcc8877c36e5d99cb9e0'),
 ('/Users/Shared/zeo-build-tools-20261016/scoped-native-custody-v1.py','a0f39848ca02b3308c400313ab4fd5b24b6a152137dbad754939afbb84bdc562'),
 ('/Library/Developer/CommandLineTools/usr/bin/git','a73bf622a2e470d5d57a4b1d5aef1e8680e67278018d4858a2f93825b7d595c7')]
def check_tools():
 for path,expected in TOOL_PINS:assert sha(path)==expected,'tool_binding_changed'
 return [{'path':p,'sha256':sha(p)} for p,_ in TOOL_PINS]
def disk_floors():
 rows=[]
 for label,path,reserve in [('Data','/System/Volumes/Data',0),('WORK',str(root),15<<30)]:
  fs=os.statvfs(path);used=(fs.f_blocks-fs.f_bfree)*fs.f_frsize;avail=fs.f_bavail*fs.f_frsize;total=used+avail
  assert total>0 and (100*used+total-1)//total<=85,label+'_current_fill'
  # WORK minimum = max(20GiB,8GiB) + 15GiB declared scratch = 35GiB.
  minimum=(max(20<<30,8<<30)+reserve) if label=='WORK' else 20<<30
  assert avail>=minimum,label+'_free_floor'
  assert (100*(used+reserve)+total-1)//total<=85,label+'_projected_fill'
  rows.append({'label':label,'path':path,'available_bytes':avail,'used_bytes':used,'accounted_total_bytes':total,'additional_declared_scratch_bytes':reserve,'minimum_available_bytes':minimum})
 return rows
def check_source():
 # Fixed read-only child branch, no claim token/compiler/helper import; guarded by parent custody.
 assert os.getuid()==503 and os.geteuid()==503
 check_tools()
 assert root.stat().st_dev==C['ROOT_DEV'] and root.stat().st_ino==C['ROOT_INODE']
 assert source.is_dir() and not source.is_symlink()
 def git(*args):
  r=subprocess.run(['/Library/Developer/CommandLineTools/usr/bin/git','-C',str(source),'-c','core.fsmonitor=false',*args],capture_output=True,text=True,timeout=10)
  assert r.returncode==0,'source_git_refused'
  return r.stdout.strip()
 assert git('rev-parse','HEAD')==C['HEAD']
 assert git('rev-parse','HEAD^{tree}')==C['TREE']
 assert git('status','--porcelain','--untracked-files=all')=='','source_not_clean'
 for row in C['SOURCE_FILES']:assert sha(source/row['path'])==row['sha256']
 print('source_binding_clean_exact93=PASS')
 return 0
CUSTODY_RUN_STARTED=False
CUSTODY_RUN_FINISHED=False
def main():
 global CUSTODY_RUN_STARTED,CUSTODY_RUN_FINISHED
 # No native step, helper import or output-directory creation before inherited admission is verified.
 assert os.getuid()==503 and os.geteuid()==503
 assert os.getpid()==os.getpgrp(), 'requires coordinator-created distinct child group'
 assert os.environ.get('ZEO_BUILD_CLAIM_ID')==C['CLAIM']
 assert os.environ.get('ZEO_BUILD_CLAIM_TOKEN') and os.environ.get('ZEO_BUILD_SOCKET')==C['ADMISSION_ROOT']+'/control.sock'
 assert datetime.datetime.now(datetime.timezone.utc)<datetime.datetime.fromisoformat(C['EXPIRES'])
 pre_tools=check_tools()
 lease=subprocess.run([C['ADMISSION'],'verify-held','--root',C['ADMISSION_ROOT'],'--cpu','2','--memory','6442450944','--scratch','16106127360'],capture_output=True,timeout=12)
 assert lease.returncode==0,'inherited actual lease refused'
 held=json.loads(lease.stdout);assert held.get('id')==C['CLAIM'] and held.get('uid')==503
 assert held.get('state')=='RUNNING' and held.get('seat')=='pomar' and held.get('sow')=='POMAR-SOW-86'
 assert held.get('resources')=={'cpu':2,'memory_bytes':6442450944,'scratch_bytes':16106127360}
 assert held.get('process_group')==os.getpgrp()==os.getpid(),'actual_group_binding_refused'
 # Exact installed server verifies token/peer PID/UID and descendantOf(peerPID, claim.Group, uid).
 assert not held.get('hold_reason'),'held_claim_not_clean'
 # Do not serialize the claim token or raw verify-held reply.
 public_lease={k:held.get(k) for k in ['id','uid','state','seat','sow','resources','process_group']}
 s=root.lstat();assert stat.S_ISDIR(s.st_mode) and not root.is_symlink() and s.st_uid==503 and stat.S_IMODE(s.st_mode)==0o700
 assert root.stat().st_dev==source.stat().st_dev==C['ROOT_DEV'] and root.stat().st_ino==C['ROOT_INODE'] and not source.is_symlink()
 floor_observation=disk_floors()
 for row in C['SOURCE_FILES']:assert sha(source/row['path'])==row['sha256']
 assert not out.exists(),'original result must be reconciled, never overwrite/replay'
 os.umask(0o077);out.mkdir(mode=0o700)
 for name in ['tmp','swift-module-cache','clang-module-cache']:(out/name).mkdir(mode=0o700)
 # Reuse the existing Runtime finite-step custody implementation unchanged, including its pinned nested imports.
 spec=importlib.util.spec_from_file_location('existing_native_steps',C['HELPER']);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 custody=module.Custody()
 env={'PATH':'/usr/bin:/bin:/usr/sbin:/sbin','HOME':'/Users/rodbot','USER':'rodbot','LOGNAME':'rodbot','LANG':'C','LC_ALL':'C','TZ':'UTC','DEVELOPER_DIR':C['DEV'],'TMPDIR':str(out/'tmp')+'/', 'SWIFT_MODULECACHE_PATH':str(out/'swift-module-cache'),'CLANG_MODULE_CACHE_PATH':str(out/'clang-module-cache'),'GIT_CONFIG_GLOBAL':'/dev/null','GIT_CONFIG_NOSYSTEM':'1','GIT_TERMINAL_PROMPT':'0'}
 assert not any(k.startswith('ZEO_BUILD_') for k in env)
 os.chdir(source)
 binary=out/'protocol-tests'
 steps=[('source-identity',[C['PYTHON'],'-I','-B',str(pathlib.Path(__file__).resolve()),'--check-source']),('compile',[C['SWIFT'],'-j','2','-sdk',C['SDK'],'-module-cache-path',str(out/'swift-module-cache'),str(source/'host/GuestSmoke.swift'),str(source/'tools/guest-smoke/ProtocolTests.swift'),'-o',str(binary)]),('protocol-tests',[str(binary)]),('post-source-tools',[C['PYTHON'],'-I','-B',str(pathlib.Path(__file__).resolve()),'--check-source'])]
 # Existing helper owns the common 600-second monotonic step budget, scoped descendants and terminal/reap checks.
 # Existing helper's conservative retention policy is not relaxed on timeout/interruption.
 CUSTODY_RUN_STARTED=True
 result=custody.run(steps,out,env,budget=600)
 CUSTODY_RUN_FINISHED=True
 post_tools=check_tools()
 result['pre_tool_bindings']=pre_tools;result['post_tool_bindings']=post_tools;result['pre_disk_floor_observation']=floor_observation
 result['schema']='pomar.protocol-native-proposal/v1';result['source']=C['HEAD'];result['tree']=C['TREE'];result['claim']=public_lease;result['full_make_verify']='NOT_RUN';result['guest_or_vm']='NOT_STARTED';result['unsigned']=True
 unknown=result.get('retention_required',True) or not result.get('native_children_quiescent',False)
 if unknown:
  r=subprocess.run([C['ADMISSION'],'retain','--root',C['ADMISSION_ROOT'],'--reason','custody_unreconciled'],capture_output=True,timeout=12)
  result['retain_exit']=r.returncode;result['claim_release']='HELD_PENDING_NATIVE_RECONCILIATION'
 else:result['claim_release']='OUTER_COORDINATOR_MUST_CONFIRM_ACTUAL_GROUP_END_AND_RELEASE'
 if binary.exists():result['binary_sha256']=sha(binary)
 write('result.json',result)
 return 2 if unknown else int(result['exit'])
if __name__=='__main__':
 try:
  if sys.argv[1:]==['--check-source']:sys.exit(check_source())
  if sys.argv[1:]:raise AssertionError('unknown_fixed_entry_mode')
  sys.exit(main())
 except Exception as e:
  # A started/inherited job never self-asserts release after an exception.
  if CUSTODY_RUN_STARTED and not CUSTODY_RUN_FINISHED and os.environ.get('ZEO_BUILD_CLAIM_ID')==C['CLAIM'] and os.environ.get('ZEO_BUILD_CLAIM_TOKEN'):
   try:subprocess.run([C['ADMISSION'],'retain','--root',C['ADMISSION_ROOT'],'--reason','custody_unreconciled'],capture_output=True,timeout=12)
   except Exception:pass
  print('protocol_native_refused:'+type(e).__name__,file=sys.stderr);sys.exit(2)
