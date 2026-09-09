"""Independent native baseline reconstruction and attachment-region measurements."""
import importlib.util,json,sys,subprocess
from pathlib import Path
import numpy as np
from core import *
from report import svg_matrix,metrics_rgba


def original_baseline(root,name,manifest,kit,code):
    path=root/'input/rigfit/fit_rig.py';spec=importlib.util.spec_from_file_location('supplied_baseline',path);mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
    target=prepare_target(root/'input/reference.png');saved=json.loads((root/name/'rig.json').read_text());rig=mod.Rig(json.loads(manifest.read_text()),str(kit),mod.Target(str(target.path)));out=root/(name+'-native-v1');out.mkdir();textures=out/'textures';textures.mkdir();layers=[]
    for n in saved['layer_order']:
        p=rig.parts[n];im=np.dstack((p.rgb[...,::-1]/255,p.mask));file=textures/(n+'.png');write_rgba(file,im);layers.append({'slot':n,'file':str(file),'width':p.size[0],'height':p.size[1],'affine':svg_matrix(np.array(saved['parts'][n]['affine'])).tolist()})
    job=out/'native-job.json';job.write_text(json.dumps({'width':target.w,'height':target.h,'layers':layers},indent=2)+'\n');subprocess.run(['/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node',str(Path(__file__).with_name('native.mjs')),code,str(job),str(out/'native')],check=True,capture_output=True)
    metrics=metrics_rgba(read_rgba(out/'native.png'),target.rgba);receipt={'source_fitter_sha256':digest(path.read_bytes()),'metrics':metrics,'scope':'Original fitted transforms and original cleaned/cropped artwork re-rendered with correct premultiplied source-over in Sharp. This measures the original solution independently; it does not rerun its optimization under corrected alpha.'};(out/'metrics.json').write_text(json.dumps(receipt,indent=2)+'\n');return receipt


def joint_evidence(package,target,h,native,out):
    _,layers=render(package,h,target);records={};camera=package.camera
    for link in package.links:
        c,p=link['child'],link['parent'];cm,ci=layers[c];pm,pi=layers[p];ac=package.assets[h.variants[c]];ap=package.assets[h.variants[p]];ca=link.get('child_anchor_by_variant',{}).get(h.variants[c],link.get('child_anchor'));pa=link.get('parent_anchor_by_variant',{}).get(h.variants[p],link.get('parent_anchor'))
        if ca is None or pa is None:records[c]={'status':'unresolved_attachment_metadata'};continue
        cp=cm@np.r_[np.array(ca)*[ac.w-1,ac.h-1],1];pp=pm@np.r_[np.array(pa)*[ap.w-1,ap.h-1],1];center=(cp+pp)/2;w=max(1.,link['width']*camera);direction=np.array(h.params[c][:2])*camera-center
        if np.linalg.norm(direction)<1:direction=np.array([0.,1.])
        direction/=np.linalg.norm(direction);cross=np.array([-direction[1],direction[0]]);sample=np.arange(-2*w,2*w+.5,.5)
        widths=[]
        for im,anchor in [(ci,cp),(pi,pp)]:
            measures=[]
            for offset in [-.25,0,.25]:
                points=anchor+sample[:,None]*cross+offset*w*direction;vals=cv2.remap(im[...,3],points[:,0].astype(np.float32)[None],points[:,1].astype(np.float32)[None],cv2.INTER_LINEAR,borderMode=cv2.BORDER_CONSTANT)[0];ids=np.where(vals>.5)[0];measures.append(float((ids[-1]-ids[0]+1)*.5) if len(ids) else None)
            usable=[x for x in measures if x is not None];widths.append(float(np.median(usable)) if usable else None)
        rad=max(20,int(w*1.5));x0,y0=np.maximum(0,np.floor(center-rad).astype(int));x1,y1=np.minimum([target.w,target.h],np.ceil(center+rad).astype(int))
        if x1<=x0 or y1<=y0:records[c]={'status':'attachment_outside_canvas'};continue
        a=ci[y0:y1,x0:x1,3]>.5;b=pi[y0:y1,x0:x1,3]>.5;overlap=int((a&b).sum());distance=None
        if a.any() and b.any():distance=float(cv2.distanceTransform(np.uint8(~b),cv2.DIST_L2,3)[a].min()/w)
        reference=target.rgba[y0:y1,x0:x1];candidate=native[y0:y1,x0:x1];te=outline(reference[...,3]);ce=outline(candidate[...,3]);contour=None
        if te.any() and ce.any():contour=float(np.mean(np.r_[cv2.distanceTransform(1-ce,cv2.DIST_L2,3)[te>0],cv2.distanceTransform(1-te,cv2.DIST_L2,3)[ce>0]])/w)
        file='attachment-'+c+'.png';write_rgba(out/file,np.concatenate([reference,candidate],axis=1));records[c]={'parent':p,'status':'measured_uncalibrated_attachment_region','crop':file,'output_rect':[int(x0),int(y0),int(x1),int(y1)],'anchor_points':[cp.tolist(),pp.tolist()],'local_overlap_pixels':overlap,'local_gap_joint_widths':distance,'cross_section_widths_pixels':widths,'width_mismatch_joint_widths':abs(widths[0]-widths[1])/w if all(x is not None for x in widths) else None,'local_boundary_error_joint_widths':contour,'uncertainty':'Prior attachment frames; median of three cross sections is descriptive and can span disconnected material. Hidden contour and true hinge location are not observed.'}
    (out/'attachment-evidence.json').write_text(json.dumps(records,indent=2)+'\n');return records


def main():
    root=Path(sys.argv[1]);code=sys.argv[2];out=root/'evidence-v1';out.mkdir();target=prepare_target(root/'input/reference.png')
    baseline={}
    for name,manifest,kit in [('original-baseline',root/'input/rigfit/manifest_profrod_rest.json',root/'input/rigfit/kit'),('repaired-original-baseline',root/'repaired-original-input/manifest-v2.json',root/'repaired-original-input/kit')]:baseline[name]=original_baseline(root,name,manifest,kit,code)
    baseline['transparent_construction_prior']={'metrics':metrics_rgba(read_rgba(root/'case-v2/prior.png'),target.rgba),'normalization':json.loads((root/'case-v2/package.json').read_text())['prior_normalization'],'scope':'Same existing rest assembly rendered transparently. Foreground-height and horizontal-center alignment; excludes the opaque preview floor-shadow ambiguity.'}
    (out/'baselines.json').write_text(json.dumps(baseline,indent=2)+'\n')
    comparisons={}
    for run in sorted((root/'benchmark-v1').iterdir()):
        if not run.is_dir() or not (run/'native.png').exists():continue
        result=json.loads((run/'result.json').read_text());cfg=result['config'];package=load_package(cfg.get('acceptance_package') or cfg['package'],cfg['kit'],target);r=result['hypothesis'];h=Hypothesis({n:np.array(v) for n,v in r['params'].items()},r['variants'],r['order']);native=read_rgba(run/'native.png');joints=joint_evidence(package,target,h,native,run)
        regions={'head':[256,28,758,475],'sweater':[260,450,758,755],'left_wrist':[256,690,400,855],'right_wrist':[635,690,765,855],'trousers_and_shoes':[330,740,735,1000]};measurements={}
        for n,(x0,y0,x1,y1) in regions.items():
            c=native[y0:y1,x0:x1];t=target.rgba[y0:y1,x0:x1];measurements[n]={'rect':[x0,y0,x1,y1],'premultiplied_rgba_mae':float(np.abs(premultiply(c)-premultiply(t)).mean()),'silhouette_iou':float(np.minimum(c[...,3],t[...,3]).sum()/max(1.,np.maximum(c[...,3],t[...,3]).sum()))}
        (run/'regions.json').write_text(json.dumps({'provenance':'Fixed observed-reference review windows; overlapping descriptive regions, not independently annotated part ownership','regions':measurements},indent=2)+'\n');comparisons[run.name]={'valid':result['valid'],'violations':result['violations'],'native':json.loads((run/'native-evaluation.json').read_text()),'regions':measurements,'attachments':joints}
    (out/'comparisons.json').write_text(json.dumps(comparisons,indent=2)+'\n');print(json.dumps({'baselines':baseline,'runs':list(comparisons)}))
if __name__=='__main__':main()
