from pathlib import Path
import os,subprocess,json,hashlib,datetime,sys
D=Path(__file__).parent
S=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio')
g=lambda *a:subprocess.check_output(['git','-C',str(S),*a],text=True).strip()
assert g('rev-parse','HEAD')=='2e42031048c2376c9ec18fac85656092fa4c8f40' and not g('status','--porcelain')
e=os.environ.copy();e.pop('NODE_OPTIONS',None);e.update(PATH='/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',SA_OUTPUT_ROOT='/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output',SA_MEDIA_ROOT='/Users/rodbot/zeo/media-vault',DIAG_SOURCE=str(S),DIAG_DIR=str(D),SA_ACTIVE_BRAND='profrod')
cmd=['node','--import',str(S/'node_modules/tsx/dist/loader.mjs'),str(D/'probe.mjs')]
r={'head':g('rev-parse','HEAD'),'tree':g('rev-parse','HEAD^{tree}'),'dirty_before':False,'command':cmd,'started':datetime.datetime.now(datetime.timezone.utc).isoformat(),'scope':'BOUNDED_DIAG_NOT_FULL_NOT_RENDER_NO_SOURCE_EDIT'}
private=S/'content/protocols/1003-profrod-document-pipelines.md'
assert not private.exists()
b=(D/private.name).read_bytes();assert hashlib.sha256(b).hexdigest()=='6b34a0bb22191ba8b34659d52a3e18bf31262acab44d8f7dc1fd57f5d30a736f'
with private.open('xb') as f:f.write(b)
try:
 with (D/'full-verify.log').open('ab') as f:
  gen=subprocess.run(['npm','run','content:gen'],cwd=S,env=e,stdout=f,stderr=subprocess.STDOUT)
  assert gen.returncode==0
  r['exit']=subprocess.run(cmd,cwd=S,env=e,stdout=f,stderr=subprocess.STDOUT).returncode
finally:
 private.unlink()
 with (D/'cleanup-content.log').open('wb') as f:r['cleanup_exit']=subprocess.run(['npm','run','content:gen'],cwd=S,env=e,stdout=f,stderr=subprocess.STDOUT).returncode
r.update(finished=datetime.datetime.now(datetime.timezone.utc).isoformat(),dirty_after=bool(g('status','--porcelain')),log_sha256=hashlib.sha256((D/'full-verify.log').read_bytes()).hexdigest())
(D/'diagnostic-receipt.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r));sys.exit(r['exit'])
