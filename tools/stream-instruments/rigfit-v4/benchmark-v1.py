"""Equal-limit stage-one comparisons; acceptance contract is never ablated."""
import concurrent.futures,json,subprocess,sys,time
from pathlib import Path

root=Path(sys.argv[1]).resolve();code=sys.argv[2];here=Path(__file__).resolve().parent
out=root/'benchmark-v1';out.mkdir()
common=root/'case-v2/package.json';kit=root/'case-v2/kit';target=root/'input/reference.png'
runs=[('combined','combined',common,kit,[]),('feature','feature',common,kit,[]),('template','template',common,kit,[]),('no-joints','combined',root/'ablation-inputs-v1/no-joints.json',kit,['--acceptance-package',str(common)]),('no-visibility','combined',root/'ablation-inputs-v1/no-visibility.json',kit,['--acceptance-package',str(common)]),('assembled-outline','combined',root/'case-style-v1/package.json',root/'case-style-v1/kit',[])]
def run(spec):
    name,mode,package,assets,extra=spec;dest=out/name;start=time.monotonic()
    cmd=[sys.executable,'-u',str(here/'cli-v2.py'),str(package),str(assets),str(target),str(dest),'--mode',mode,'--evaluations','6000','--seconds','300','--seed','672',*extra]
    with (out/(name+'.log')).open('w') as log:
        p=subprocess.run(['/usr/bin/time','-l',*cmd],stdout=log,stderr=subprocess.STDOUT)
    receipt={'name':name,'fit_exit':p.returncode,'wall_seconds':time.monotonic()-start,'command':cmd,'budget_definition':'6000 search/objective evaluations or 300 seconds; independent reporting outside optimizer budget'}
    if p.returncode==0 and (dest/'result.json').exists():
        result=json.loads((dest/'result.json').read_text())
        receipt.update({k:result.get(k) for k in ['valid','metrics','violations','termination','budget']})
        if 'hypothesis' in result:
            with (out/(name+'-native.log')).open('w') as log:
                q=subprocess.run([sys.executable,str(here/'report-v2.py'),str(dest),code],stdout=log,stderr=subprocess.STDOUT)
            receipt['native_exit']=q.returncode
    (out/(name+'-receipt.json')).write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt),flush=True);return receipt
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:receipts=list(pool.map(run,runs))
(out/'receipts.json').write_text(json.dumps(receipts,indent=2)+'\n')
if any(r['fit_exit'] or r.get('native_exit',1) for r in receipts):sys.exit(1)
