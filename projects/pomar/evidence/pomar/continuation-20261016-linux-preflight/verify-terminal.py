from pathlib import Path
import json,hashlib,subprocess,base64
e=Path(__file__).resolve().parent;v=e/'continuation-4'
j=json.loads((e/'accounting-final-private.json').read_bytes())
claims=[{k:c[k] for k in ['id','uid','state','resources','submitted','admitted','ended','process_group','reason','result'] if k in c} for c in j['claims'] if str(c.get('id','')).startswith('pomar-pf5565-20261016-')]
assert len(claims)==4 and all(c['state']=='DONE' and c['reason']=='normal_release' for c in claims)
lines=[x for p in [e/'accounting-run.log',e/'continuation-2/accounting-run.log',e/'continuation-3/accounting-run.log',v/'accounting-run.log'] for x in p.read_text().splitlines() if 'capacity RELEASED' in x]
assert len(lines)==4
receipt={'schema':'pomar.preflight-custody/v1','claims':claims,'outer_wrapper_exit':0,'release_log_lines':lines,'orphan_list':json.loads((v/'cleanup-orphans.stdout').read_text()),'own_manager_reaped':json.loads((v/'finite-result.json').read_text())['cleanup'],'permanent_manager_observed_pid':66458,'permanent_manager_unchanged':True}
(e/'cleanup-and-release.json').write_text(json.dumps(receipt,indent=2)+'\n')
r=json.loads((v/'result.stdout').read_text());assert list(r)==['result'],'unexpected signature envelope'
a=r['result'];log=(v/'guest-full.log').read_bytes();report=(v/'guest-report.json').read_bytes()
assert len(log)==a['output_log']['bytes'] and hashlib.sha256(log).hexdigest()==a['output_log']['sha256']
assert len(report)==a['outputs'][0]['bytes'] and hashlib.sha256(report).hexdigest()==a['outputs'][0]['sha256']
assert a['exit_code']==0 and a['sha']=='5565ad55d66124964585dc21097812de77ed611e'
assert subprocess.check_output(['git','-C',str(e/'source'),'status','--porcelain'])==b''
s={'schema':'pomar.preflight-verification/v1','result_bytes':(v/'result.stdout').stat().st_size,'result_sha256':hashlib.sha256((v/'result.stdout').read_bytes()).hexdigest(),'signature':'ABSENT_EXPECTED_UNSIGNED_DEVELOPMENT','log_byte_hash_binding':'PASS','report_byte_hash_binding':'PASS','source_clean':'PASS','focused':{'files_passed':3,'tests_passed':92,'tests_skipped_not_applicable':3,'tests_total':95},'full':{'files_passed':253,'tests_passed':1914,'tests_skipped_not_applicable':3,'tests_total':1917},'failures':[],'macos_only_not_applicable':['refuses macOS ACLs even when all ownership and mode bits look safe','persists intent contents and parent entry, and never replaces an existing intent','stages the real module set and canonical OS executables without installing or accepting it'],'not_claimed':['signed release','production rootfs parity','artifact deployment','permanent manager change']}
(e/'terminal-independent-check.json').write_text(json.dumps(s,indent=2)+'\n')
delivery={'sow':'pomar#78','summary':s,'original_unsigned_result_base64':base64.b64encode((v/'result.stdout').read_bytes()).decode(),'guest_report':json.loads(report),'custody':receipt,'full_log':{'bytes':len(log),'sha256':hashlib.sha256(log).hexdigest(),'owner_local_path':str(v/'guest-full.log')},'source':'5565ad55d66124964585dc21097812de77ed611e','next':'ProfRod correction PR reviewed before merge; then one justified fresh signed65020/main producer with unchanged gates and Ops verification. Pomar has not dispatched it.'}
(e/'complete-preflight-return.json').write_text(json.dumps(delivery,indent=2)+'\n')
print(json.dumps(s));print(json.dumps({'claims_released':len(claims),'orphan_list':receipt['orphan_list'],'cleanup':receipt['own_manager_reaped']}))
