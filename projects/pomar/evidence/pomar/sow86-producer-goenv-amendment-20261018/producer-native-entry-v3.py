# sow: pomar-SOW-86
# Fixed unsigned producer Go build/test proposal; NEVER run without actual reviewed Runtime admission.
import ast,datetime,hashlib,importlib.util,json,os,pathlib,stat,subprocess,sys,time
sys.dont_write_bytecode=True
C = {'ROOT': '/Volumes/ZeoWork02/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/heavy-work-20261017/producer-diagnostic-9ba0ebb0-20261018', 'HEAD': '9ba0ebb02b172854e3d90255e0f69dea718b0198', 'TREE': '9ce0803056e5119b1ba9e3feff2476a5261fca3b', 'CLAIM': 'pomar-producer9ba-native-20261018-1', 'EXPIRES': '2026-10-18T00:43:09.958037+00:00', 'ADMISSION': '/Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae', 'ADMISSION_ROOT': '/Users/Shared/zeo-build-admission-20261016', 'ADMISSION_SHA': '26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b', 'HELPER': '/Users/Shared/zeo-build-tools-20261016/finite-native-steps-v1.py', 'HELPER_SHA': '3fb8a1a645649d37ec8bc4d0b835f37363ba9b9f15234e96a626b7100b874535', 'PYTHON': '/Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9', 'PYTHON_SHA': '6e7ae61f68a3838094fc56590f84c52069a97d7816f6bb79e0e85995b340e464', 'ROOT_DEV': 16777252, 'ROOT_INODE': 12131395, 'GO': '/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go', 'GO_SHA': '71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702', 'GOROOT': '/opt/homebrew/Cellar/go/1.27.0/libexec', 'SOURCE_MANIFEST_SHA': '0d0cdd566975d82b064fa3c98cc755ad4918cebec2fc2b2b660b37084eea2d29'}
root=pathlib.Path(C['ROOT']);source=root/'source';out=root/'native-go-v1'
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
TOOL_PINS = [('/Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae', '26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b'), ('/Users/Shared/zeo-build-tools-20261016/finite-native-steps-v1.py', '3fb8a1a645649d37ec8bc4d0b835f37363ba9b9f15234e96a626b7100b874535'), ('/Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9', '6e7ae61f68a3838094fc56590f84c52069a97d7816f6bb79e0e85995b340e464'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/bin/go', '71c4991041d8e44975c882e4f72005719c958013d3340dc665a3808b72ddf702'), ('/Users/Shared/zeo-build-tools-20261016/darwin-process-identity-v1.py', '6ca85a6242e586f04d15fd42609c08cff3adf8432e6efcc8877c36e5d99cb9e0'), ('/Users/Shared/zeo-build-tools-20261016/scoped-native-custody-v1.py', 'a0f39848ca02b3308c400313ab4fd5b24b6a152137dbad754939afbb84bdc562'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/asm', '33a92a0f1dfddcacf98521acdac14b7e0f521be97eef42fa8189c637d282799e'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/cgo', '1f5d30bd0de94c86247dcacd8bed62135729c5d93a5e61f5c7bcadf25048bb1f'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/compile', '1c3a015d0e7c62bcc32d9fde6d09be9bd35d8f6abd3c0f3ab8987f2601691df8'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/cover', '85025682799725e724fed3849dad2b846fc098514e27a2fdebffae5ffd1998f4'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/fix', 'b95acbdf04297de0eb2e49593055645c23a84ecb18854bef3247331769563608'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/link', '8779d76ec78994a4b926511d659ac049e20fad9e49774f02f803ab51c845b8a7'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/preprofile', '0aa325933481a69708c94cf09edbe0d26948c6e329562cfeb64e922177b3c54e'), ('/opt/homebrew/Cellar/go/1.27.0/libexec/pkg/tool/darwin_arm64/vet', '3d6de5b761057c4840fcea4390eb7ce9820e5f346a36167326ec4d249676824c')]
def check_tools():
 for path,expected in TOOL_PINS:assert sha(path)==expected,'tool_binding_changed'
 return [{'path':p,'sha256':sha(p)} for p,_ in TOOL_PINS]
def disk_floors():
 rows=[]
 for label,path,reserve in [('Data','/System/Volumes/Data',0),('WORK',str(root),8<<30)]:
  fs=os.statvfs(path);used=(fs.f_blocks-fs.f_bfree)*fs.f_frsize;avail=fs.f_bavail*fs.f_frsize;total=used+avail
  assert total>0 and (100*used+total-1)//total<=85,label+'_current_fill'
  # WORK minimum = max(20GiB,8GiB) + 8GiB declared scratch = 28GiB.
  minimum=(max(20<<30,8<<30)+reserve) if label=='WORK' else 20<<30
  assert avail>=minimum,label+'_free_floor'
  assert (100*(used+reserve)+total-1)//total<=85,label+'_projected_fill'
  rows.append({'label':label,'path':path,'available_bytes':avail,'used_bytes':used,'accounted_total_bytes':total,'additional_declared_scratch_bytes':reserve,'minimum_available_bytes':minimum})
 return rows
def check_source():
 assert os.getuid()==503 and os.geteuid()==503
 check_tools()
 assert root.stat().st_dev==C['ROOT_DEV'] and root.stat().st_ino==C['ROOT_INODE']
 assert source.is_dir() and not source.is_symlink()
 manifest=root/'source-manifest.json'
 assert sha(manifest)==C['SOURCE_MANIFEST_SHA'],'source_manifest_changed'
 rows=json.loads(manifest.read_text());expected={r['path'] for r in rows};actual=set()
 for path in source.rglob('*'):
  assert not path.is_symlink(),'unexpected_source_symlink'
  if path.is_file():actual.add(str(path.relative_to(source)))
 assert actual==expected,'source_file_set_changed'
 for r in rows:
  path=source/r['path'];assert sha(path)==r['sha256'],'source_file_changed'
 print('source_binding_clean_exact9ba=PASS')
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
 lease=subprocess.run([C['ADMISSION'],'verify-held','--root',C['ADMISSION_ROOT'],'--cpu','2','--memory','6442450944','--scratch','8589934592'],capture_output=True,timeout=12)
 assert lease.returncode==0,'inherited actual lease refused'
 held=json.loads(lease.stdout);assert held.get('id')==C['CLAIM'] and held.get('uid')==503
 assert held.get('state')=='RUNNING' and held.get('seat')=='pomar' and held.get('sow')=='pomar-SOW-86'
 assert held.get('resources')=={'cpu':2,'memory_bytes':6442450944,'scratch_bytes':8589934592}
 assert held.get('process_group')==os.getpgrp()==os.getpid(),'actual_group_binding_refused'
 # Exact installed server verifies token/peer PID/UID and descendantOf(peerPID, claim.Group, uid).
 assert not held.get('hold_reason'),'held_claim_not_clean'
 # Do not serialize the claim token or raw verify-held reply.
 public_lease={k:held.get(k) for k in ['id','uid','state','seat','sow','resources','process_group']}
 s=root.lstat();assert stat.S_ISDIR(s.st_mode) and not root.is_symlink() and s.st_uid==503 and stat.S_IMODE(s.st_mode)==0o700
 assert root.stat().st_dev==source.stat().st_dev==C['ROOT_DEV'] and root.stat().st_ino==C['ROOT_INODE'] and not source.is_symlink()
 floor_observation=disk_floors()
 assert sha(root/'source-manifest.json')==C['SOURCE_MANIFEST_SHA']
 assert not out.exists(),'original result must be reconciled, never overwrite/replay'
 os.umask(0o077);out.mkdir(mode=0o700)
 for name in ['tmp','go-cache','go-modcache']:(out/name).mkdir(mode=0o700)
 # Reuse the existing Runtime finite-step custody implementation unchanged, including its pinned nested imports.
 spec=importlib.util.spec_from_file_location('existing_native_steps',C['HELPER']);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 custody=module.Custody()
 env={'PATH': '/usr/bin:/bin:/usr/sbin:/sbin', 'HOME': '/Users/rodbot', 'USER': 'rodbot', 'LOGNAME': 'rodbot', 'LANG': 'C', 'LC_ALL': 'C', 'TZ': 'UTC', 'GOTOOLCHAIN': 'local', 'GOFLAGS': '-mod=readonly', 'GOPROXY': 'off', 'GOSUMDB': 'off', 'GOVCS': '*:off', 'GOMAXPROCS': '2', 'CGO_ENABLED': '0', 'GOOS': 'darwin', 'GOARCH': 'arm64', 'GOROOT': '/opt/homebrew/Cellar/go/1.27.0/libexec', 'GOENV': 'off'}
 env.update(TMPDIR=str(out/'tmp')+'/',GOCACHE=str(out/'go-cache'),GOMODCACHE=str(out/'go-modcache'))
 assert not any(k.startswith('ZEO_BUILD_') for k in env)
 os.chdir(source)
 binary=out/'pomar-diagnostic'
 steps=[('source-identity',[C['PYTHON'],'-I','-B',str(pathlib.Path(__file__).resolve()),'--check-source']),('go-build',[C['GO'],'build','-p','2','-trimpath','-buildvcs=false','-o',str(binary),'./cmd/pomar']),('npmproxy-tests',[C['GO'],'test','-p','2','-parallel','2','-count=1','-timeout=180s','./internal/npmproxy']),('binary-build-info',[C['GO'],'version','-m',str(binary)]),('post-source-tools',[C['PYTHON'],'-I','-B',str(pathlib.Path(__file__).resolve()),'--check-source'])]
 # Existing helper owns the common 600-second monotonic step budget, scoped descendants and terminal/reap checks.
 # Existing helper's conservative retention policy is not relaxed on timeout/interruption.
 CUSTODY_RUN_STARTED=True
 result=custody.run(steps,out,env,budget=600)
 CUSTODY_RUN_FINISHED=True
 post_tools=check_tools()
 result['pre_tool_bindings']=pre_tools;result['post_tool_bindings']=post_tools;result['pre_disk_floor_observation']=floor_observation
 result['schema']='pomar.producer-native-go/v1';result['source']=C['HEAD'];result['tree']=C['TREE'];result['claim']=public_lease;result['full_make_verify']='NOT_RUN';result['guest_or_vm']='NOT_STARTED';result['unsigned']=True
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
  print('producer_native_refused:'+type(e).__name__,file=sys.stderr);sys.exit(2)
