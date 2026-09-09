"""Native rendering, portable matrices, observed residuals and controlled interventions."""
from pathlib import Path
import json,sys,subprocess,math,html,base64
import numpy as np
import cv2
from core import *
from search import discrete_neighbors

def svg_matrix(cv_matrix):
    M=np.vstack([cv_matrix,[0,0,1]])
    # OpenCV indexes centres at integers; SVG image pixels have centres at .5.
    return (np.array([[1,0,.5],[0,1,.5],[0,0,1]])@M@np.array([[1,0,-.5],[0,1,-.5],[0,0,1]]))[:2]

def export_native(package,target,h,out,code):
    textures=out/'textures';textures.mkdir();layers=[];transforms={}
    for n in h.order:
        a=package.assets[h.variants[n]];file=textures/(h.variants[n]+'.png');write_rgba(file,a.rgba)
        M=affine(a,h.params[n],package.camera);crop=np.array(a.record()['source_to_crop']);original=np.vstack([M,[0,0,1]])@crop
        layers.append({'slot':n,'file':str(file),'width':a.w,'height':a.h,'affine':svg_matrix(M).tolist()})
        transforms[n]={'variant':h.variants[n],'original_source':a.record(),'crop_to_output_cv':M.tolist(),'source_to_output_cv':original[:2].tolist(),'crop_to_output_svg':svg_matrix(M).tolist(),'canonical_dimensions':[math.exp(h.params[n][2]),math.exp(h.params[n][3])],'camera_scale':package.camera}
    job={'width':target.w,'height':target.h,'layers':layers,'assembled_outline':({**package.manifest['assembled_outline'],'radius_pixels':max(1,round(package.manifest['assembled_outline']['width']*package.camera))} if package.manifest.get('assembled_outline') else None)};(out/'native-job.json').write_text(json.dumps(job,indent=2)+'\n')
    result=subprocess.run(['/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node',str(Path(__file__).with_name('native.mjs')),code,str(out/'native-job.json'),str(out/'native')],capture_output=True,text=True,check=True)
    return transforms,json.loads(result.stdout)

def metrics_rgba(candidate,target):
    ca=candidate[...,3];ta=target[...,3];c=ca>.5;t=ta>.5;ce=outline(ca)>0;te=outline(ta)>0;d1=cv2.distanceTransform(np.uint8(~ce),cv2.DIST_L2,3);d2=cv2.distanceTransform(np.uint8(~te),cv2.DIST_L2,3);d=np.r_[d1[te],d2[ce]];b=bbox(ta)
    return {'silhouette_iou':float(np.minimum(ca,ta).sum()/max(1.,np.maximum(ca,ta).sum())),'premultiplied_rgba_mae':float(np.abs(premultiply(candidate)-premultiply(target)).mean()),'boundary_mean_character_units':float(d.mean()/(b[3]-b[1])),'boundary_p95_character_units':float(np.quantile(d,.95)/(b[3]-b[1])),'missing_pixels':int((t&~c).sum()),'excess_pixels':int((c&~t).sum())}

def normalize_preview(path,target):
    im=read_rgba(path);bg=np.median(np.array([im[0,0,:3],im[0,-1,:3],im[-1,0,:3],im[-1,-1,:3]]),axis=0)
    if im[...,3].min()>.99:
        delta=np.linalg.norm(im[...,:3]-bg,axis=2);im[...,3]=np.clip((delta-.025)/.065,0,1)
    b=bbox(im[...,3]);t=bbox(target.support);factor=(t[3]-t[1])/(b[3]-b[1]);tx=(t[0]+t[2])/2-factor*(b[0]+b[2])/2;ty=t[3]-factor*b[3]
    M=np.float32([[factor,0,tx],[0,factor,ty]]);out=unpremultiply(cv2.warpAffine(premultiply(im),M,(target.w,target.h)))
    return out,{'source_sha256':digest(Path(path).read_bytes()),'source_bbox':b,'target_bbox':t,'affine':M.tolist(),'mask':'declared corner-background distance; same alpha threshold as target contract; shadow uncertainty retained'}

def diagnostics(package,target,h,out):
    small=target.resized(256);ev=Evaluator(package,small);base=ev(h,True);tests=[]
    for n in package.slots:
        for k,delta,label in [(0,.01,'x'),(1,.01,'y'),(2,math.log(1.05),'width'),(3,math.log(1.05),'height'),(4,4.,'angle')]:
            for sign in [-1,1]:
                q=h.copy();q.params[n][k]+=sign*delta;e=ev(q,True)
                tests.append({'slot':n,'parameter':label,'delta':sign*delta,'loss_change':e.loss-base.loss,'valid':e.valid,'violations':e.violations,'silhouette_change':e.metrics['silhouette_iou']-base.metrics['silhouette_iou']})
    for q in discrete_neighbors(package,h):
        e=ev(q,True);tests.append({'discrete_hypothesis':q.provenance,'loss_change':e.loss-base.loss,'valid':e.valid,'violations':e.violations})
    tests.sort(key=lambda x:x['loss_change']);(out/'interventions.json').write_text(json.dumps({'evaluation_resolution':[small.w,small.h],'baseline_loss':base.loss,'experiments':tests,'interpretation':'Controlled local effects; no unique cause is inferred from residual color; trials are not automatic acceptance.'},indent=2)+'\n')
    return tests

def main():
    root=Path(sys.argv[1]);code=sys.argv[2];result=json.loads((root/'result.json').read_text());cfg=result['config'];target=prepare_target(cfg['target']);package=load_package(cfg.get('acceptance_package') or cfg['package'],cfg['kit'],target);r=result['hypothesis'];h=Hypothesis({n:np.array(v) for n,v in r['params'].items()},r['variants'],r['order'])
    transforms,renderer=export_native(package,target,h,root,code);native=read_rgba(root/'native.png');fitting=read_rgba(root/'composite.png');parity=metrics_rgba(native,fitting)
    comparison=metrics_rgba(native,target.rgba);previous,normalization=normalize_preview(Path(cfg['target']).parent/'preview.png',target);write_rgba(root/'preview-normalized.png',previous);baseline=metrics_rgba(previous,target.rgba)
    diff=np.abs(premultiply(native)-premultiply(target.rgba)).mean(-1);missing=(target.support>.5)&(native[...,3]<.5);excess=(target.support<.5)&(native[...,3]>.5);heat=np.zeros_like(native);heat[...,3]=1;heat[...,0]=np.minimum(diff*3,1);heat[missing]=[1,0,1,1];heat[excess]=[0,1,1,1];heat[target.uncertainty>.5]=[.5,.5,.5,1];write_rgba(root/'residual.png',heat)
    overlay=unpremultiply(.5*premultiply(native)+.5*premultiply(target.rgba));write_rgba(root/'overlay.png',overlay)
    ce=outline(native[...,3]);te=outline(target.support);contour=np.zeros_like(native);contour[...,3]=1;contour[te>0]=[1,0,1,1];contour[ce>0]=[0,1,1,1];contour[(te>0)&(ce>0)]=[1,1,1,1];write_rgba(root/'contours.png',contour)
    pm,layers=render(package,h,target);joint_crops=[]
    for link in package.links:
        c,p=link['child'],link['parent'];a=layers[c][1][...,3];b=layers[p][1][...,3];region=(a>.5)&(b>.5)
        if not region.any():region=outline(a)>0
        y,x=np.where(region);cx,cy=int(np.median(x)),int(np.median(y));rad=max(20,round(link['width']*package.camera*1.5));x0,y0=max(0,cx-rad),max(0,cy-rad);x1,y1=min(target.w,cx+rad),min(target.h,cy+rad)
        crop=np.concatenate([target.rgba[y0:y1,x0:x1],native[y0:y1,x0:x1]],axis=1);file='joint-'+c+'.png';write_rgba(root/file,crop);joint_crops.append({'child':c,'parent':p,'file':file,'output_rect':[x0,y0,x1,y1]})
    tests=diagnostics(package,target,h,root)
    acceptance={'image_fit_status':result['image_fit_status'],'rig_status':'uncalibrated','termination':result['termination'],'native_renderer':renderer,'native_vs_fitting':parity,'native_vs_reference':comparison,'normalized_preview_vs_reference':baseline,'preview_normalization':normalization,'quality_thresholds':'Uncalibrated: no accepted/rejected corpus; image acceptance withheld','joints':result['joints'],'joint_crops':joint_crops,'valid':result['valid'],'violations':result['violations'],'next_action':'alternate_hypothesis' if tests and tests[0]['valid'] and tests[0]['loss_change']<-.02 else 'additional_pose_evidence' if result['valid'] else 'alternate_hypothesis','scope':'Single supplied reference; sampled image geometry only; no fitted motion-pivot claim'}
    if parity['premultiplied_rgba_mae']>.02:acceptance['image_fit_status']='no_valid_candidate';acceptance['violations'].append('Native renderer parity outside stage-zero tolerance')
    (root/'native-evaluation.json').write_text(json.dumps(acceptance,indent=2)+'\n');(root/'rig.json').write_text(json.dumps({'schema':'rigfit.calibration/1','status':'uncalibrated','source_hashes':result['source_hashes'],'target_hash':target.source_hash,'construction':transforms,'pose':result['hypothesis'],'connections':result['joints'],'camera':result['camera'],'pixel_contract':'sRGB encoded premultiplied alpha, OpenCV bilinear with zero border; SVG half-pixel conversion exported; native parity measured','uncertainty':result['uncertainty']},indent=2)+'\n')
    print(json.dumps(acceptance))
if __name__=='__main__':main()
