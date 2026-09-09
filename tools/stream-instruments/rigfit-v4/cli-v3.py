"""Bounded reference-conditioned fitting command; never infer motion readiness from one image."""
from pathlib import Path
import argparse,json,time,sys,traceback
from core import *
from search import fit, bounds_for

def main():
    ap=argparse.ArgumentParser();ap.add_argument('package');ap.add_argument('kit');ap.add_argument('target');ap.add_argument('out');ap.add_argument('--mode',choices=['feature','template','combined'],default='combined');ap.add_argument('--evaluations',type=int,default=6000);ap.add_argument('--seconds',type=float,default=300);ap.add_argument('--seed',type=int,default=672);ap.add_argument('--joint-weight',type=float,default=1);ap.add_argument('--visibility-weight',type=float,default=1)
    ap.add_argument('--acceptance-package');ap.add_argument('--resume');args=ap.parse_args();out=Path(args.out)
    if args.evaluations<=0 or not np.isfinite([args.seconds,args.joint_weight,args.visibility_weight]).all() or args.seconds<=0 or min(args.joint_weight,args.visibility_weight)<0:
        print(json.dumps({'image_fit_status':'insufficient_evidence','termination':'invalid_input','error':'Budgets must be finite and positive; weights finite and nonnegative'}));return 2
    out.mkdir();started=time.monotonic()
    budget=Budget(args.evaluations,args.seconds)
    try:
        target=prepare_target(args.target);package=load_package(args.package,args.kit,target)
        if args.resume:
            previous=json.loads(Path(args.resume).read_text())
            if previous.get('cache_key')!=package.cache_key or previous.get('target_hash')!=target.source_hash or previous.get('source_hashes')!={n:a.source_hash for n,a in package.assets.items()}:raise InputError('Resume source, target or package fingerprint mismatch')
            r=previous['hypothesis']
            if set(r['params'])!=set(package.slots) or set(r['variants'])!=set(package.slots) or not legal_order(r['order'],package.slots,package.order_edges):raise InputError('Invalid resumed hypothesis structure')
            for n in package.slots:
                if r['variants'][n] not in package.variants[n]:raise InputError('Unknown resumed variant')
                package.manifest['slots'][n]['prior']=r['params'][n];package.manifest['slots'][n]['default']=r['variants'][n]
            package.order=r['order']
        for n in package.slots:
            spec=package.manifest['slots'][n]
            if 'prior' in spec:
                p=np.asarray(spec['prior']);v=spec.get('default',package.variants[n][0])
                if p.shape!=(5,) or not np.isfinite(p).all() or v not in package.variants[n] or not all(lo-1e-6<=x<=hi+1e-6 for x,(lo,hi) in zip(p,bounds_for(package,target,n,v))):raise InputError('Prior outside declared finite bounds: '+n)

        def checkpoint(h,state):
            record={'config':vars(args),'source_hashes':{n:a.source_hash for n,a in package.assets.items()},'cache_key':package.cache_key,'target_hash':target.source_hash,'hypothesis':{'params':{n:p.tolist() for n,p in h.params.items()},'variants':h.variants,'order':h.order},**state}
            temp=out/'checkpoint.tmp';temp.write_text(json.dumps(record,indent=2,allow_nan=False)+'\n');temp.replace(out/'checkpoint.json')
            pm,_=render(package,h,target);write_rgba(out/'checkpoint.png',unpremultiply(pm));print(json.dumps({'checkpoint':state['stage'],'valid':state['valid_at_checkpoint'],'budget':state['budget']}),flush=True)
        cv2.setNumThreads(1)
        h,search=fit(package,target,args.mode,budget,args.seed,args.joint_weight,args.visibility_weight,checkpoint)
        if h is None:
            result={'image_fit_status':'no_valid_candidate','rig_status':'uncalibrated','termination':search['termination'],'next_action':'alternate_hypothesis','search':search,'budget':budget.receipt()}
        else:
            acceptance_package=load_package(args.acceptance_package,args.kit,target) if args.acceptance_package else package;ev=Evaluator(acceptance_package,target);e=ev(h,True);pm,_=render(package,h,target);write_rgba(out/'composite.png',unpremultiply(pm))
            result={'schema':'rigfit.result/1','renderer':VERSION,'source_hashes':{n:a.source_hash for n,a in package.assets.items()},'target_hash':target.source_hash,'target_size':target.native_size,'cache_key':package.cache_key,'config':vars(args),'image_fit_status':'insufficient_evidence' if e.valid else 'no_valid_candidate','rig_status':'uncalibrated','termination':search['termination'],'next_action':'additional_pose_evidence' if e.valid else 'alternate_hypothesis','acceptance':'No calibrated artistic thresholds supplied; valid geometry does not imply image acceptance','camera':{'pixels_per_canonical_unit':package.camera,'native_size':target.native_size},'hypothesis':{'params':{n:p.tolist() for n,p in h.params.items()},'variants':h.variants,'order':h.order},'metrics':e.metrics,'valid':e.valid,'violations':e.violations,'parts':e.parts,'joints':e.joints,'asset_records':{n:a.record() for n,a in package.assets.items()},'search':search,'budget':budget.receipt(),'uncertainty':package.unresolved+['Single target cannot calibrate hidden construction or motion pivots']}
        result['pose_target']={'schema':'rigfit.target/1','file':str(target.path),'sha256':target.source_hash,'native_size':target.native_size,'mask_provenance':target.provenance,'uncertain_pixels':int((target.uncertainty>0).sum()),'camera_pixels_per_canonical_unit':package.camera}
        result['implementation_hashes']={p.name:digest(p.read_bytes()) for p in Path(__file__).parent.glob('*') if p.suffix in ['.py','.mjs']}
        result['resume_checkpoint_sha256']=digest(Path(args.resume).read_bytes()) if args.resume else None
        (out/'result.json').write_text(json.dumps(result,indent=2,allow_nan=False)+'\n');print(json.dumps({k:result[k] for k in ['image_fit_status','rig_status','termination','budget']}),flush=True)
    except (InputError,MemoryError,ValueError,FloatingPointError) as exc:
        result={'image_fit_status':'insufficient_evidence','rig_status':'uncalibrated','termination':'invalid_input' if isinstance(exc,(InputError,ValueError)) else 'numerical_failure','next_action':'additional_pose_evidence','error':str(exc),'budget':budget.receipt()};(out/'result.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result));return 2
    return 0
if __name__=='__main__':sys.exit(main())
