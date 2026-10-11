from pathlib import Path
import hashlib,json,os,plistlib,shutil,subprocess,datetime
w=Path(__file__).resolve().parent
assert os.getuid()==503
assert shutil.disk_usage(w).free > 1024**3
head='59a9d186cb562ee45ec97099e1c6504940add568'
assert subprocess.check_output(['git','-C',str(w/'source'),'rev-parse','HEAD'],text=True).strip()==head
assert subprocess.check_output(['git','-C',str(w/'source'),'rev-parse','HEAD^{tree}'],text=True).strip()=='131a19e928e49ff76f41945a6e68a9b2355d8266'
assert not subprocess.check_output(['git','-C',str(w/'source'),'status','--porcelain'],text=True).strip()
incoming=Path('/Users/rodbot/zeo/code/profrod-runner-handoff-20261007/runtime-signed2195-20261011-v1')
pin='093e02c58091461dddc1320ec7f163b9854590b9'
expected={'pomar':('0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7',11736464),'pomar-host':('dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774',79190128),'pomar-host.entitlements':('5d95521eb14d3cce9af386b484a3c01d767df8681e56d277d999a8f2fa1aa85b',243)}
def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
rows=[]
for name,(sha,size) in expected.items():
    p=incoming/name
    assert p.is_file() and not p.is_symlink() and p.stat().st_size==size and digest(p)==sha
    if name.endswith('entitlements'): continue
    req=f'=identifier "ac.zeo.pomar.{name}" and certificate leaf = H"{pin}"'
    verify=subprocess.run(['/usr/bin/codesign','--verify','--strict','-R',req,str(p)],capture_output=True,text=True)
    assert verify.returncode==0,verify.stderr
    meta=subprocess.run(['/usr/bin/codesign','--display','-r-',str(p)],capture_output=True,text=True,check=True)
    ents=subprocess.run(['/usr/bin/codesign','--display','--entitlements',':-',str(p)],capture_output=True,check=True).stdout.strip()
    ent=plistlib.loads(ents) if ents else {}
    assert ent==({'com.apple.security.virtualization':True} if name=='pomar-host' else {})
    public_cert=incoming/('public-certificate-'+name)/'codesign0'
    assert hashlib.sha1(public_cert.read_bytes()).hexdigest()==pin
    assert digest(p)==sha
    rows.append({'name':name,'sha256':sha,'bytes':size,'strict_inline_requirement_exit':0,'requirement':req,'entitlements':ent,'retained_public_leaf_sha1':pin,'stable':True,'designated_requirement':meta.stdout+meta.stderr})
payload=w/'internal-certificate-payload';payload.mkdir(mode=0o700)
for name in expected: shutil.copyfile(incoming/name,payload/name)
manifest=json.loads((w.parent/'repair-payload/upgrade.json').read_text())
manifest['signing_policy']='internal_certificate';manifest['certificate_sha1']=pin
for name in ('pomar','pomar-host'):
    sha,size=expected[name];manifest['target']['binaries'][name]={'sha256':sha,'bytes':size}
raw=(json.dumps(manifest,indent=2)+'\n').encode();(payload/'upgrade.json').write_bytes(raw)
manifest_sha=hashlib.sha256(raw).hexdigest()
handoff=w/'operator-handoff';handoff.mkdir(mode=0o700)
shutil.copyfile(w/'merged-cli-signing/pomar',handoff/'pomar')
assert digest(handoff/'pomar')=='a4967fe6b5490fa5e0018789660b5e5942adbdb65d80ac16f0584e8664f113eb'
(handoff/'upgrade.json').write_bytes(raw)
(handoff/'upgrade.json.sha256').write_text(manifest_sha+'  upgrade.json\n')
(handoff/'pomar.sha256').write_text(digest(handoff/'pomar')+'  pomar\n')
baseline=Path('/private/var/pomar/install-record')
assert digest(baseline)==manifest['install_record']['sha256'] and baseline.stat().st_size==manifest['install_record']['bytes']
record=dict(line.split('=',1) for line in baseline.read_text().splitlines())
assert record['pin']==manifest['baseline']['source_commit']
for name in ('pomar','pomar-host'):
    p=Path('/usr/local/libexec/pomar')/name;assert digest(p)==manifest['baseline']['binaries'][name]['sha256']
assert subprocess.check_output(['/usr/bin/id','-u','riverar'],text=True).strip()=='502'
receipt={'observed_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'host':'ENG-UK-0006','uid':503,'source_merge':head,'approved_source_tree':'131a19e928e49ff76f41945a6e68a9b2355d8266','merge_tree_matches_qualified_head':True,'cli_sha256':digest(handoff/'pomar'),'cli_bytes':(handoff/'pomar').stat().st_size,'requested_cli_identifier':'ac.zeo.pomar.pomar','cli_certificate_signing':'PENDING_ARCHITECT_OPERATOR_SESSION','manifest_sha256':manifest_sha,'service_source':'2195b7f943773049324faf9152e19d529038b6f5','service_verification':rows,'administrator':'riverar','administrator_uid':502,'proposed_root_cli_path':'/private/var/tmp/pomar-upgrade-59a9d186/pomar','current_installed_baseline_pin':record['pin'],'install_record_sha256':digest(baseline),'service_unchanged':True,'root_stage_check_apply_executed':False}
(handoff/'handoff.json').write_text(json.dumps(receipt,indent=2)+'\n')
shutil.copyfile(w/'merged-cli-build.log',handoff/'merged-cli-build.log')
(handoff/'ENG-UK.txt').write_text('Administrator: riverar UID502, using attended sudo on ENG-UK-0006.\nProposed root-owned verified CLI: /private/var/tmp/pomar-upgrade-59a9d186/pomar (directory and CLI root:wheel 0700; not yet installed).\nCurrent installed baseline pin: '+record['pin']+'\nRetained installed helper source: '+manifest['baseline']['host_source_commit']+'\nRequested CLI signing identifier: ac.zeo.pomar.pomar; empty entitlement set.\nCLI built from merged main '+head+', clean Go VCS metadata; no source change from the approved/qualified tree.\nSigned service2195 bytes independently verified on ENG-UK; source/payload unchanged.\nProduct check requires root-owned private staging and bound administrator; UID503 cannot give a positive owner/caller/grant check. No sudo/service operation attempted by recovery seat.\nArchitect prepares matormini signing heredoc and ENG-UK stage/check/apply heredoc from these exact inputs and returned signed CLI SHA256.\nThe read-only product check must precede apply and pass the real signed service certificate-leaf path.\n')
for d in (payload,handoff):
    (d/'SHA256SUMS').write_text(''.join(digest(p)+'  '+p.name+'\n' for p in sorted(d.iterdir()) if p.is_file()))
(w/'signing-handoff-preparation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({k:receipt[k] for k in ['source_merge','cli_sha256','cli_bytes','manifest_sha256','administrator','administrator_uid','proposed_root_cli_path','current_installed_baseline_pin']}))
