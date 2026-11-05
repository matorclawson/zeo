from pathlib import Path
import os,subprocess,json,hashlib,sys,datetime
D=Path(__file__).parent;S=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio')
g=lambda *a:subprocess.check_output(['git','-C',str(S),*a],text=True).strip()
assert g('rev-parse','HEAD')=='2739c03e3b7f3a7d937968a17a6d12c6d7eebfc1' and not g('status','--porcelain')
env=os.environ.copy();env.pop('NODE_OPTIONS',None);env.update(PATH='/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',SA_OUTPUT_ROOT='/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output',SA_MEDIA_ROOT='/Users/rodbot/zeo/media-vault')
paths={n:S/'packages/image/src/renderer'/n for n in ['comicMediaPlan.ts','comicMediaPlan.test.ts']};before={n:p.read_bytes() for n,p in paths.items()};r={'head':g('rev-parse','HEAD'),'tree':g('rev-parse','HEAD^{tree}'),'started':datetime.datetime.now(datetime.timezone.utc).isoformat(),'dirty_before':False,'scope':'one bounded regression control, no producer/full gate','candidate_sha':{n:hashlib.sha256((D/(n+'.postimage')).read_bytes()).hexdigest() for n in paths}}
cmd=['npm','run','test','--workspace=@sa/image','--','src/renderer/comicMediaPlan.test.ts']
try:
 paths['comicMediaPlan.test.ts'].write_bytes((D/'comicMediaPlan.test.ts.postimage').read_bytes())
 with (D/'baseline-red.log').open('wb') as f:r['baseline_exit']=subprocess.run(cmd,cwd=S,env=env,stdout=f,stderr=subprocess.STDOUT).returncode
 paths['comicMediaPlan.ts'].write_bytes((D/'comicMediaPlan.ts.postimage').read_bytes())
 with (D/'candidate-green.log').open('wb') as f:r['candidate_exit']=subprocess.run(cmd,cwd=S,env=env,stdout=f,stderr=subprocess.STDOUT).returncode
finally:
 for n,p in paths.items():p.write_bytes(before[n])
 r.update(dirty_after=bool(g('status','--porcelain')),finished=datetime.datetime.now(datetime.timezone.utc).isoformat(),logs={n:hashlib.sha256((D/n).read_bytes()).hexdigest() for n in ['baseline-red.log','candidate-green.log'] if (D/n).exists()})
 (D/'RESULT.json').write_text(json.dumps(r,indent=2)+'\n')
 with (D/'full-verify.log').open('ab') as f:f.write(json.dumps(r).encode()+b'\n')
 print(json.dumps(r),flush=True)
raise SystemExit(0 if r.get('baseline_exit',0)!=0 and r.get('candidate_exit')==0 and not r['dirty_after'] else 1)
