"""Diverse registration proposals, bounded assembly beam and measured refinement."""
from __future__ import annotations
import math
import time
import cv2
import numpy as np
from scipy.optimize import minimize
from core import Asset, BudgetExhausted, Evaluator, Hypothesis, affine, legal_order, outline, premultiply


def diverse(candidates, limit=4):
    kept=[]
    for c in sorted(candidates,key=lambda x:x['score']):
        p=np.array(c['params'])
        if not np.all(np.isfinite(p)) or not np.isfinite(c['score']):continue
        if any(c['variant']==k['variant'] and np.linalg.norm(p[:2]-np.array(k['params'])[:2])<.025 and abs(p[4]-k['params'][4])<12 and np.linalg.norm(p[2:4]-np.array(k['params'])[2:4])<.12 for k in kept):continue
        kept.append(c)
        if len(kept)>=limit:break
    return kept


def feature_candidates(asset, target, camera, variant, spec, seed):
    cv2.setRNGSeed(seed)
    sift=cv2.SIFT_create(nfeatures=600)
    src=np.uint8(asset.rgba[...,:3]*255);dst=np.uint8(target.rgba[...,:3]*255)
    kp,des=sift.detectAndCompute(cv2.cvtColor(src,cv2.COLOR_RGB2GRAY),np.uint8(asset.rgba[...,3]>.6)*255)
    kt,det=sift.detectAndCompute(cv2.cvtColor(dst,cv2.COLOR_RGB2GRAY),np.uint8(target.support>.6)*255)
    info={'source_keypoints':len(kp),'target_keypoints':len(kt),'status':'insufficient_features'}
    if des is None or det is None or len(des)<4 or len(det)<4:return [],info
    matches=cv2.BFMatcher().knnMatch(des,det,k=2)
    good=[m for pair in matches if len(pair)==2 for m,n in [pair] if m.distance<.72*n.distance]
    info['ratio_matches']=len(good)
    if len(good)<4:return [],info
    x=np.float32([kp[m.queryIdx].pt for m in good]);y=np.float32([kt[m.trainIdx].pt for m in good])
    A,inliers=cv2.estimateAffinePartial2D(x,y,method=cv2.RANSAC,ransacReprojThreshold=3,maxIters=1500,confidence=.99)
    if A is None:return [],info
    ok=inliers.ravel()>0;spread=np.ptp(x[ok],axis=0)/[asset.w,asset.h];error=float(np.linalg.norm(x[ok]@A[:,:2].T+A[:,2]-y[ok],axis=1).mean())
    info.update(inliers=int(ok.sum()),spread=spread.tolist(),reprojection_error=error)
    if ok.sum()<4 or min(spread)<.15:info['status']='weak_spatial_support';return [],info
    scale=float(np.linalg.norm(A[:,0]));angle=math.degrees(math.atan2(A[1,0],A[0,0]));centre=A@np.r_[(asset.w-1)/2,(asset.h-1)/2,1]
    p=[centre[0]/camera,centre[1]/camera,math.log(asset.w*scale/camera),math.log(asset.h*scale/camera),angle]
    region=spec['region'];relative=centre/[target.w,target.h]
    if not(region[0]<=relative[0]<=region[2] and region[1]<=relative[1]<=region[3] and spec['width_range'][0]<=math.exp(p[2])<=spec['width_range'][1] and spec['angle_range'][0]<=angle<=spec['angle_range'][1]):
        info['status']='outside_declared_bounds';return [],info
    info['status']='proposal';return [{'params':p,'variant':variant,'score':error/10,'method':'sift-ransac','evidence':info}],info


def template_candidates(asset,target,camera,variant,spec,budget,max_templates=60):
    H,W=target.h,target.w
    # Padding permits equal-size templates and censored partial placements.
    pad=max(H,W);shape=(H+2*pad,W+2*pad)
    expected=shape[0]*shape[1]*4*12
    if expected>budget.max_bytes:raise MemoryError('Template workspace exceeds declared memory budget')
    trgb=np.pad(premultiply(target.rgba)[...,:3],((pad,pad),(pad,pad),(0,0)))
    ta=np.pad(target.support,((pad,pad),(pad,pad)))
    obs=np.pad(1-target.uncertainty,((pad,pad),(pad,pad)))
    edge=outline(target.support);dt=cv2.distanceTransform(1-edge,cv2.DIST_L2,3)
    td=np.pad(dt,((pad,pad),(pad,pad)),constant_values=0)
    candidates=[];lo,hi=spec['width_range'];angles=np.linspace(*spec['angle_range'],spec.get('rotation_samples',7));widths=np.geomspace(lo,hi,spec.get('scale_samples',7));frame=spec['variants'][variant]['frame'];ratio=frame[1]/frame[0];calls=0
    for width in widths:
        for angle in angles:
            budget.check()
            if calls>=max_templates:break
            height=width*ratio;rad=math.radians(angle);w=max(2,int(math.ceil(camera*(abs(math.cos(rad))*width+abs(math.sin(rad))*height)))+4);h=max(2,int(math.ceil(camera*(abs(math.sin(rad))*width+abs(math.cos(rad))*height)))+4)
            if w>shape[1] or h>shape[0]:continue
            p=[(w-1)/2/camera,(h-1)/2/camera,math.log(width),math.log(height),angle];M=affine(asset,p,camera)
            rgba=cv2.warpAffine(premultiply(asset.rgba),M,(w,h));a=rgba[...,3];ed=outline(a).astype(np.float32)
            if a.sum()<2 or ed.sum()<2:continue
            n=cv2.matchTemplate(obs,a,cv2.TM_CCORR);visible=cv2.matchTemplate(ta,a,cv2.TM_CCORR)
            # Color is premultiplied; coverage loss supplies missing foreground evidence.
            t1=cv2.matchTemplate(obs,(rgba[...,:3]**2).sum(-1),cv2.TM_CCORR)
            t2=sum(cv2.matchTemplate(trgb[...,c],rgba[...,c],cv2.TM_CCORR) for c in range(3))
            t3=cv2.matchTemplate((trgb**2).sum(-1),a*a,cv2.TM_CCORR)
            color=np.sqrt(np.maximum(t1-2*t2+t3,0)/(3*np.maximum(n,1)))
            den=cv2.matchTemplate(obs,ed,cv2.TM_CCORR);cham=cv2.matchTemplate(td,ed,cv2.TM_CCORR)/np.maximum(den,1)
            score=2*color+.06*cham+.5*(1-visible/np.maximum(n,1))
            ys,xs=np.ogrid[:score.shape[0],:score.shape[1]];cx=xs-pad+(w-1)/2;cy=ys-pad+(h-1)/2;r=spec['region']
            allowed=(cx>=r[0]*W)&(cx<=r[2]*W)&(cy>=r[1]*H)&(cy<=r[3]*H)
            observed=n/max(float(a.sum()),1)
            allowed&=observed>spec.get('min_observed',.2 if spec.get('allow_clipping') else .97)
            score=np.where(allowed,score,np.inf)
            for _ in range(3):
                i=int(np.argmin(score));y,x=divmod(i,score.shape[1]);val=float(score[y,x])
                if not np.isfinite(val):break
                candidates.append({'params':[(x-pad+(w-1)/2)/camera,(y-pad+(h-1)/2)/camera,math.log(width),math.log(height),float(angle)],'variant':variant,'score':val,'method':'contour-color-template','observed_fraction':float(observed[y,x])})
                d=max(3,round(min(w,h)*.2));score[max(0,y-d):y+d+1,max(0,x-d):x+d+1]=np.inf
            calls+=1;budget.evaluations+=1
    return diverse(candidates,5),{'templates':calls,'correlations_per_template':9,'padding_pixels':pad,'estimated_workspace_bytes':expected}


def generate(package,target,mode,budget,seed=672):
    proposals={};reports={};camera=package.camera*target.scale
    for slot in package.slots:
        spec=package.manifest['slots'][slot];candidates=[];reports[slot]={}
        for variant in package.variants[slot]:
            asset=package.assets[variant];record={}
            if mode in ['feature','combined']:
                budget.check();p,record['feature']=feature_candidates(asset,target,camera,variant,spec,seed);budget.evaluations+=1;candidates+=p
            if mode in ['template','combined']:
                p,record['template']=template_candidates(asset,target,camera,variant,spec,budget);candidates+=p
            reports[slot][variant]=record
        # A declared construction prior remains an explicit fallback, never a
        # successful registration when features or templates lack evidence.
        if 'prior' in spec:
            candidates.append({'params':spec['prior'],'variant':spec.get('default',package.variants[slot][0]),'score':10.,'method':'declared-construction-prior'})
        proposals[slot]=diverse(candidates,6)
        if not proposals[slot]:reports[slot]['unresolved']='No bounded placement candidate'
    return proposals,reports


def build_beam(package,target,proposals,budget,width=3,joint_weight=1.,visibility_weight=1.):
    ev=Evaluator(package,target,joint_weight,visibility_weight);beam=[Hypothesis({}, {}, package.order)]
    # Build large identifying regions first; partial hypotheses retain independent visibility.
    sequence=sorted(package.slots,key=lambda n:-math.exp(proposals[n][0]['params'][2]+proposals[n][0]['params'][3]) if proposals[n] else 0)
    for n in sequence:
        if not proposals[n]:return []
        expanded=[]
        for old in beam:
            for c in proposals[n][:5]:
                h=old.copy();h.params[n]=np.array(c['params']);h.variants[n]=c['variant'];h.provenance+=f'/{n}:{c["method"]}'
                h.score=budget.evaluate(ev,h);expanded.append(h)
        beam=sorted(expanded,key=lambda h:h.score)[:width]
    return beam


def bounds_for(package,target,n,variant):
    s=package.manifest['slots'][n];r=s['region'];camera=package.camera*target.scale;wr=s['width_range'];f=s['variants'][variant]['frame'];ar=f[1]/f[0];e=s.get('max_aspect_log',.3)
    return [(r[0]*target.w/camera,r[2]*target.w/camera),(r[1]*target.h/camera,r[3]*target.h/camera),(math.log(wr[0]),math.log(wr[1])),(math.log(wr[0]*ar)-e,math.log(wr[1]*ar)+e),tuple(s['angle_range'])]


def refine(package,target,h,budget,limit=500,joint_weight=1.,visibility_weight=1.):
    ev=Evaluator(package,target,joint_weight,visibility_weight);names=package.slots;v=np.concatenate([h.params[n] for n in names]);bounds=sum([bounds_for(package,target,n,h.variants[n]) for n in names],[])
    v=np.clip(v,np.array(bounds)[:,0],np.array(bounds)[:,1]);best=h.copy();best.score=math.inf;best_valid=None;trace=[]
    def f(x):
        nonlocal best,best_valid
        q=h.copy();q.params={n:x[5*i:5*i+5].copy() for i,n in enumerate(names)}
        budget.check();budget.evaluations+=1;d=ev(q,True);value=d.loss;q.score=value
        if value<best.score:best=q.copy()
        if d.valid and (best_valid is None or value<best_valid.score):best_valid=q.copy()
        return value
    start=budget.evaluations
    # Bounded blocks visit every slot; a truncated 50-dimensional Powell call
    # previously spent its budget before reaching wrists at the end of the vector.
    try:
        f(v)
        for sweep in range(2):
            for index,n in enumerate(names):
                if budget.evaluations-start>=limit:break
                indices=np.arange(index*5,index*5+5)
                anchor=np.concatenate([best.params[x] for x in names])
                def local(x):
                    q=anchor.copy();q[indices]=x;return f(q)
                result=minimize(local,anchor[indices],method='Powell',bounds=[bounds[i] for i in indices],options={'maxfev':min(60,limit-(budget.evaluations-start)),'xtol':.001,'ftol':1e-5})
        status={'success':bool(result.success),'message':str(result.message),'nfev':budget.evaluations-start,'status':int(result.status),'method':'bounded per-slot Powell blocks','termination':'converged' if result.success else 'local_budget_exhausted'}
    except BudgetExhausted:
        status={'success':False,'message':'Shared evaluation or wall-time budget exhausted','status':'budget_exhausted','nfev':budget.evaluations-start}
    chosen=best_valid or best
    return chosen,status


def discrete_neighbors(package,h):
    out=[]
    for a,b in package.manifest.get('swappable',[]):
        q=h.copy();i,j=q.order.index(a),q.order.index(b);q.order[i],q.order[j]=q.order[j],q.order[i]
        if legal_order(q.order,package.slots,package.order_edges):q.provenance+=' / order '+a+' '+b;out.append(q)
    for n in package.slots:
        old=package.manifest['slots'][n]['variants'][h.variants[n]]['frame']
        for v in package.variants[n]:
            if v==h.variants[n]:continue
            q=h.copy();new=package.manifest['slots'][n]['variants'][v]['frame'];q.variants[n]=v
            # Variant geometry enters its declared canonical frame, independent of source resolution.
            q.params[n][2]+=math.log(new[0]/old[0]);q.params[n][3]+=math.log(new[1]/old[1]);q.provenance+=' / variant '+v;out.append(q)
    return out


def construction_prior(package):
    if not all('prior' in package.manifest['slots'][n] for n in package.slots):return None
    return Hypothesis({n:np.array(package.manifest['slots'][n]['prior'],dtype=float) for n in package.slots},{n:package.manifest['slots'][n].get('default',package.variants[n][0]) for n in package.slots},list(package.order),provenance='complete declared construction prior')


def coordinate_refine(package,target,h,budget,limit=600,joint_weight=1.,visibility_weight=1.):
    """Feasible local and connected-subtree trials preserve painted attachments."""
    ev=Evaluator(package,target,joint_weight,visibility_weight);best=h.copy();e=ev(best,True);best.score=e.loss;valid=e.valid;start=budget.evaluations;improved=False
    descendants={n:[n] for n in package.slots}
    for n in package.slots:
        for _ in package.slots:
            for link in package.links:
                if link['parent'] in descendants[n] and link['child'] not in descendants[n]:descendants[n].append(link['child'])
    try:
        for step in [.02,.01,.004]:
            for n in package.slots:
                for k,delta in [(0,step),(1,step),(2,step*3),(3,step*3),(4,step*150)]:
                    groups=[[n]]+([descendants[n]] if k<2 and len(descendants[n])>1 else [])
                    for group in groups:
                        for sign in [-1,1]:
                            if budget.evaluations-start>=limit:return best,{'method':'feasible coordinate and subtree search','nfev':budget.evaluations-start,'termination':'local_budget_exhausted','success':False}
                            q=best.copy()
                            for part in group:q.params[part][k]+=sign*delta
                            if any(not all(lo-1e-9<=x<=hi+1e-9 for x,(lo,hi) in zip(q.params[part],bounds_for(package,target,part,q.variants[part]))) for part in group):continue
                            budget.check();budget.evaluations+=1;d=ev(q,True);q.score=d.loss
                            if (d.valid or not valid) and d.loss<best.score:best=q;valid=d.valid;improved=True
    except BudgetExhausted:
        return best,{'method':'feasible coordinate and subtree search','nfev':budget.evaluations-start,'termination':'budget_exhausted','success':False}
    return best,{'method':'feasible coordinate and subtree search','nfev':budget.evaluations-start,'termination':'scheduled_sweeps_complete','success':not improved}


def fit(package,target,mode,budget,seed=672,joint_weight=1.,visibility_weight=1.,checkpoint=None):
    coarse=target.resized(192);reports={};trace=[];beam=[];retained=[];prior=construction_prior(package)
    def keep(h,label):
        if h is None or len(h.params)!=len(package.slots):return
        # All retained candidates are compared in one frame; validity outranks loss.
        e=Evaluator(package,target.resized(384),joint_weight,visibility_weight)(h,True)
        q=h.copy();q.score=e.loss;retained.append((q,e.valid))
        retained.sort(key=lambda pair:(not pair[1],pair[0].score));del retained[6:]
        if checkpoint:checkpoint(retained[0][0],{'stage':label,'valid_at_checkpoint':retained[0][1],'trace':trace,'budget':budget.receipt()})
    keep(prior,'validated_input_prior')
    try:
        if prior is not None:
            q,status=coordinate_refine(package,target.resized(256),prior,budget,600,joint_weight,visibility_weight)
            trace.append({'resolution':256,'optimizer':status,'score':q.score});keep(q,'prior_geometry_refined');prior=q
        proposals,reports=generate(package,coarse,mode,budget,seed)
        beam=build_beam(package,coarse,proposals,budget,joint_weight=joint_weight,visibility_weight=visibility_weight)
        for h in beam:keep(h,'candidate_assembly')
        if prior is not None:beam=[prior]+sorted(beam,key=lambda h:h.score)[:2]
        for resolution,limit in [(256,500),(384,400)]:
            stage_target=target.resized(resolution);refined=[]
            for h in beam:
                budget.check();q,status=refine(package,stage_target,h,budget,limit,joint_weight,visibility_weight);refined.append(q);trace.append({'resolution':resolution,'optimizer':status,'score':q.score});keep(q,'continuous_refinement')
            ev=Evaluator(package,stage_target,joint_weight,visibility_weight)
            beam=sorted(refined,key=lambda h:(not ev(h,True).valid,h.score))[:3]
            if not beam:break
            for q in discrete_neighbors(package,beam[0]):
                if budget.max_evaluations-budget.evaluations<100:break
                q.score=budget.evaluate(ev,q)
                if q.score<beam[-1].score*1.10:
                    q,status=refine(package,stage_target,q,budget,80,joint_weight,visibility_weight);trace.append({'resolution':resolution,'discrete':q.provenance,'optimizer':status,'score':q.score});keep(q,'discrete_refitted')
                    beam=sorted(beam+[q],key=lambda h:(not ev(h,True).valid,h.score))[:3]
        if retained:
            q,status=coordinate_refine(package,target,retained[0][0],budget,120,joint_weight,visibility_weight)
            trace.append({'resolution':max(target.w,target.h),'optimizer':status,'score':q.score});keep(q,'native_resolution_refinement')
        termination='search_schedule_complete'
        budget.check()
    except BudgetExhausted:
        termination='budget_exhausted'
    if not retained:return None,{'proposals':reports,'termination':termination,'trace':trace}
    ev=Evaluator(package,target,joint_weight,visibility_weight)
    evaluations=[(h,ev(h,True)) for h,_ in retained]
    evaluations.sort(key=lambda hd:(not hd[1].valid,hd[1].loss))
    return evaluations[0][0],{'proposals':reports,'termination':termination,'trace':trace,'alternatives':[{'score':e.loss,'valid':e.valid,'violations':e.violations,'variants':h.variants,'order':h.order,'params':{n:p.tolist() for n,p in h.params.items()}} for h,e in evaluations]}
