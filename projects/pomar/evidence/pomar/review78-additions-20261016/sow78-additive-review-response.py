from pathlib import Path
import datetime,subprocess,json,re,hashlib
w=Path(__file__).resolve().parent;d=w/'review78-additions';d.mkdir(mode=0o700,exist_ok=True);e=w/'preflight-5565';v=e/'continuation-4'
before=datetime.datetime.now(datetime.timezone.utc).isoformat()
r=subprocess.run(['/bin/ps','-p','66458','-o','uid=,pid=,ppid=,lstart=,comm='],capture_output=True)
after=datetime.datetime.now(datetime.timezone.utc).isoformat()
(d/'permanent-process-current.txt').write_bytes(('fresh observation interval '+before+' through '+after+'\n').encode()+r.stdout+('ps_exit='+str(r.returncode)+'\n').encode())
b=(v/'guest-full.log').read_bytes();assert len(b)==63673 and hashlib.sha256(b).hexdigest()=='15085eb928a4e44941e5519482c67096040b1a964fee2d5805fa67abfb7675f5'
text=b.decode()
stages={}
for name in ['install','focused','units']:
 start='PREFLIGHT_STAGE='+name+' START';end='PREFLIGHT_STAGE='+name+' EXIT='
 assert text.count(start)==1 and text.count(end)==1
 body=text.split(start,1)[1].split(end,1)[0]
 code=int(text.split(end,1)[1].splitlines()[0])
 row={'exit':code}
 if name!='install':
  fs=re.search(r'^\s*Test Files\s+(\d+) passed \((\d+)\)\s*$',body,re.M)
  ts=re.search(r'^\s*Tests\s+(\d+) passed \| (\d+) skipped \((\d+)\)\s*$',body,re.M)
  assert fs and ts,'unexpected suite summary shape'
  row.update(files_passed=int(fs[1]),files_total=int(fs[2]),tests_passed=int(ts[1]),tests_skipped=int(ts[2]),tests_total=int(ts[3]))
  assert row['files_passed']==row['files_total'] and row['tests_passed']+row['tests_skipped']==row['tests_total']
  assert not re.search(r'^\s*(?:FAIL|❯.*failed)',body,re.M),'failure marker'
 stages[name]=row
receipt={'schema':'pomar.log-summary/v2','original_log_bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),'parser':'actual hash-bound log stage sections and anchored Vitest summary lines, not literal test counts','stages':stages,'original_wrapper_exit':'OWNER_ASSERTED from exec session completion and actual native DONE/normal_release/result exit:0; oldverify-terminal fixedvalue was not independently computed','permanent_unchanged_historical':'OWNER_ASSERTED from this seat actions and earlier tool observations; oldverify-terminal fixedvalue is not independent process verification','fresh_process_observation':'permanent-process-current.txt is a NEW observation only, not reconstructed before/after data','skipped_test_names':'Frozen source macOS skipIf labels; actual log independently supplies skipped3, not individual verbose names','old_terminal_independent_check':'byte/hash/exit/source/clean checks executed; original counts/names were hand-entered and matched log, now counts derived here'}
(d/'derived-log-and-claim-labels.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt))
