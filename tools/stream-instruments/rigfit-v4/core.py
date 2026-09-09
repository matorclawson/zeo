"""Immutable source preparation, coordinate contracts and source-over evaluation.
PROVES: alpha, crop provenance and required links survive fitting.
PAID-FAILURE: issue672 baseline erased pale assets and silently skipped links.
proven-at: pending independent tests and native renderer parity.
"""
from __future__ import annotations
from dataclasses import dataclass, field
from pathlib import Path
import hashlib
import json
import math
import time
import cv2
import numpy as np

VERSION = 'rigfit/4.0'
cv2.setNumThreads(1)

class InputError(ValueError):
    pass

def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()

def canonical_json(value) -> str:
    return json.dumps(value, sort_keys=True, separators=(',', ':'), allow_nan=False)

def read_rgba(path: Path) -> np.ndarray:
    im = cv2.imread(str(path), cv2.IMREAD_UNCHANGED)
    if im is None or not im.size:
        raise InputError(f'Image missing or unreadable: {path}')
    if im.ndim == 2:
        im = cv2.cvtColor(im, cv2.COLOR_GRAY2RGBA)
    elif im.shape[2] == 3:
        im = cv2.cvtColor(im, cv2.COLOR_BGR2RGBA)
    elif im.shape[2] == 4:
        im = cv2.cvtColor(im, cv2.COLOR_BGRA2RGBA)
    else:
        raise InputError(f'Unsupported channels: {path}')
    return im.astype(np.float32) / 255

def write_rgba(path: Path, rgba: np.ndarray):
    im = np.uint8(np.clip(rgba, 0, 1) * 255 + .5)
    if not cv2.imwrite(str(path), cv2.cvtColor(im, cv2.COLOR_RGBA2BGRA)):
        raise IOError(str(path))

def bbox(mask):
    y, x = np.where(mask > 1/255)
    if not len(x):
        raise InputError('Empty foreground support')
    return [int(x.min()), int(y.min()), int(x.max()+1), int(y.max()+1)]

def outline(mask):
    m = np.uint8(mask > .5)
    return m - cv2.erode(m, np.ones((3, 3), np.uint8))

def premultiply(im):
    return np.dstack((im[..., :3] * im[..., 3:4], im[..., 3]))

def unpremultiply(im):
    return np.dstack((np.divide(im[..., :3], im[..., 3:4], out=np.zeros_like(im[..., :3]), where=im[..., 3:4] > 1e-8), im[..., 3]))

def over(back, front):
    return front + back * (1-front[..., 3:4])

@dataclass
class Asset:
    name: str
    path: Path
    source_hash: str
    original_size: list[int]
    crop: list[int]
    rgba: np.ndarray
    mask_provenance: str
    border_mask: np.ndarray
    @property
    def h(self): return self.rgba.shape[0]
    @property
    def w(self): return self.rgba.shape[1]
    def record(self):
        x, y, _, _ = self.crop
        return {'name':self.name, 'file':str(self.path), 'sha256':self.source_hash,
                'original_size':self.original_size, 'crop_xyxy':self.crop,
                'source_to_crop':[[1,0,-x],[0,1,-y],[0,0,1]],
                'mask_provenance':self.mask_provenance,
                'mask_sha256':digest(self.rgba[...,3].tobytes())}

def prepare_asset(name, path, border_policy='preserve'):
    path = Path(path)
    if not path.is_file(): raise InputError(f'Missing asset {path}')
    im = read_rgba(path)
    original = im.shape[1::-1]
    x0,y0,x1,y1 = bbox(im[...,3])
    border = np.zeros(im.shape[:2], np.float32)
    provenance = 'supplied RGBA alpha; no topology cleanup'
    if border_policy == 'outer-white-sticker':
        # Opt-in segmentation profile. Only near-white components touching the
        # exterior alpha boundary are proposals; white interiors stay intact.
        white = np.uint8((im[...,:3].min(-1)>.90) & (im[...,3]>.01))
        n, labels = cv2.connectedComponents(white)
        exterior = cv2.dilate(np.uint8(im[...,3]<.01), np.ones((3,3),np.uint8))
        selected = set(np.unique(labels[(white>0)&(exterior>0)])) - {0}
        border = np.isin(labels,list(selected)).astype(np.float32)
        retained = im[...,3]*(1-border)
        if retained.sum()<.65*im[...,3].sum():
            raise InputError(f'Border proposal would erase material: {name}')
        im = im.copy(); im[...,3] = retained
        provenance = 'inferred exterior-connected near-white sticker border; fixed before fit; unapproved semantic mask'
    elif border_policy != 'preserve':
        raise InputError('Unknown border policy')
    return Asset(name,path,digest(path.read_bytes()),list(original),[x0,y0,x1,y1],im[y0:y1,x0:x1].copy(),provenance,border[y0:y1,x0:x1])

@dataclass
class Target:
    path: Path
    rgba: np.ndarray
    source_hash: str
    provenance: str
    uncertainty: np.ndarray
    native_size: list[int]
    scale: float = 1.
    @property
    def h(self): return self.rgba.shape[0]
    @property
    def w(self): return self.rgba.shape[1]
    @property
    def support(self): return self.rgba[...,3]
    @property
    def character_height(self):
        b=bbox(self.support); return b[3]-b[1]
    def resized(self, max_side):
        f=min(1.,max_side/max(self.w,self.h))
        w,h=max(1,round(self.w*f)),max(1,round(self.h*f))
        rgba=unpremultiply(cv2.resize(premultiply(self.rgba),(w,h),interpolation=cv2.INTER_AREA))
        return Target(self.path,rgba,self.source_hash,self.provenance,cv2.resize(self.uncertainty,(w,h)),self.native_size,f)

def prepare_target(path, background=None):
    path=Path(path); rgba=read_rgba(path); unknown=np.zeros(rgba.shape[:2],np.float32)
    provenance='supplied alpha'
    if rgba[...,3].min()>.999:
        if background is None: raise InputError('Opaque target requires declared background RGB or external mask')
        delta=np.linalg.norm(rgba[...,:3]-np.array(background),axis=2)
        unknown=np.float32((delta>.015)&(delta<.09))
        rgba[...,3]=np.clip((delta-.025)/.065,0,1)
        provenance='inferred distance from declared background; uncertain near-background pixels censored'
    bbox(rgba[...,3])
    return Target(path,rgba,digest(path.read_bytes()),provenance,unknown,list(rgba.shape[1::-1]))

@dataclass
class Package:
    manifest: dict
    assets: dict[str,Asset]
    slots: list[str]
    variants: dict[str,list[str]]
    links: list[dict]
    order: list[str]
    order_edges: list[list[str]]
    camera: float
    unresolved: list[str]
    cache_key: str

def legal_order(order, slots, edges):
    if len(order)!=len(slots) or set(order)!=set(slots): return False
    index={n:i for i,n in enumerate(order)}
    return all(a in index and b in index and index[a]<index[b] for a,b in edges)

def load_package(manifest_path, kit_dir, target):
    man=json.loads(Path(manifest_path).read_text())
    if man.get('schema')!='rigfit.character/1': raise InputError('Unsupported character package schema')
    style=man.get('assembled_outline')
    if style and (style.get('holes')!='border_into_holes' or not np.isfinite(style.get('width',float('nan'))) or not 0<style['width']<.05 or len(style.get('color',[]))!=3 or not all(np.isfinite(x) and 0<=x<=1 for x in style['color'])):
        raise InputError('Outline requires bounded canonical width, RGB and explicit border_into_holes policy')
    parts=man.get('slots',{})
    if not parts: raise InputError('No slots')
    slots=list(parts); assets={}; variants={}; unresolved=[]
    for n,s in parts.items():
        files=s.get('variants',{})
        if not files: raise InputError(f'No variants: {n}')
        variants[n]=list(files)
        for v,rec in files.items():
            if v in assets: raise InputError(f'Duplicate variant identity {v}')
            a=prepare_asset(v,Path(kit_dir)/rec['file'],rec.get('border_policy',man.get('border_policy','preserve')))
            if rec.get('sha256') and a.source_hash!=rec['sha256']: raise InputError(f'Asset hash mismatch {v}')
            assets[v]=a
            if 'frame' not in rec or len(rec['frame'])!=2 or not np.all(np.isfinite(rec['frame'])) or min(rec['frame'])<=0:
                raise InputError(f'Variant canonical frame missing or invalid: {v}')
        for key,size in [('region',4),('width_range',2),('angle_range',2)]:
            b=s.get(key)
            if b is None or len(b)!=size or not np.all(np.isfinite(b)): raise InputError(f'Invalid {key}: {n}')
        if s['width_range'][0]<=0 or s['width_range'][0]>=s['width_range'][1] or s['angle_range'][0]>=s['angle_range'][1]:raise InputError(f'Invalid bounds: {n}')
        r=s['region']
        if r[0]>=r[2] or r[1]>=r[3]:raise InputError(f'Invalid region: {n}')
    links=man.get('links',[]); parents={}; seen=set()
    for link in links:
        c,p=link['child'],link['parent']
        if c not in parts or p not in parts or c==p or (c,p) in seen: raise InputError('Invalid or duplicate link endpoints')
        if c in parents: raise InputError('Multiple parents unsupported')
        parents[c]=p;seen.add((c,p))
        for key in ['child_anchor','parent_anchor']:
            if key not in link:unresolved.append(f'{c}: missing {key}; link remains required')
            elif len(link[key])!=2 or not np.all(np.isfinite(link[key])):raise InputError('Invalid anchor')
        if link.get('width',0)<=0:raise InputError('Link width must be positive in canonical units')
        if link.get('tolerance',0)<0:raise InputError('Negative joint tolerance')
    for n in slots:
        walked=set();q=n
        while q in parents:
            if q in walked:raise InputError('Topology cycle')
            walked.add(q);q=parents[q]
    order=man.get('layer_order',[]);edges=man.get('order_constraints',[])
    if not legal_order(order,slots,edges):raise InputError('Illegal layer order or cyclic partial order')
    for pair in man.get('swappable',[]):
        if len(pair)!=2 or any(n not in slots for n in pair):raise InputError('Invalid swappable slots')
    cache=digest(canonical_json({'version':VERSION,'manifest':man,'sources':{n:a.source_hash for n,a in assets.items()},'target':target.source_hash}).encode())
    return Package(man,assets,slots,variants,links,order,edges,float(target.character_height),unresolved,cache)

@dataclass
class Hypothesis:
    params: dict[str,np.ndarray]
    variants: dict[str,str]
    order: list[str]
    provenance: str = 'proposal'
    score: float = math.inf
    def copy(self):
        return Hypothesis({n:p.copy() for n,p in self.params.items()},dict(self.variants),list(self.order),self.provenance,self.score)

def affine(asset, p, camera):
    # p = centre x/y, independent log canonical width/height, rotation degrees.
    x,y,lw,lh,angle=p
    c,s=math.cos(math.radians(angle)),math.sin(math.radians(angle))
    A=np.array([[c,-s],[s,c]])@np.diag([math.exp(lw)*camera/asset.w,math.exp(lh)*camera/asset.h])
    centre=np.array([(asset.w-1)/2,(asset.h-1)/2])
    return np.column_stack((A,np.array([x,y])*camera-A@centre))

def render(package, hypothesis, target, keep_layers=True):
    H,W=target.h,target.w;out=np.zeros((H,W,4),np.float32);layers={};camera=package.camera*target.scale
    for n in hypothesis.order:
        if n not in hypothesis.params:continue
        asset=package.assets[hypothesis.variants[n]];M=affine(asset,hypothesis.params[n],camera)
        im=cv2.warpAffine(premultiply(asset.rgba),M,(W,H),flags=cv2.INTER_LINEAR,borderMode=cv2.BORDER_CONSTANT)
        out=over(out,im)
        if keep_layers:layers[n]=(M,im)
    style=package.manifest.get('assembled_outline')
    if style:
        radius=max(1,round(style['width']*camera))
        support=cv2.dilate(out[...,3],np.ones((2*radius+1,2*radius+1),np.uint8))
        border=np.dstack([support*channel for channel in style['color']]+[support])
        out=over(border,out)
    return out,layers

@dataclass
class Evaluation:
    loss: float
    metrics: dict
    valid: bool
    violations: list[str]
    parts: dict
    joints: dict

class Evaluator:
    def __init__(self,package,target,joint_weight=1.,visibility_weight=1.):
        self.package=package;self.target=target;self.joint_weight=joint_weight;self.visibility_weight=visibility_weight
        self.tm=target.support;self.te=outline(self.tm)>0
        self.dt=cv2.distanceTransform(np.uint8(~self.te),cv2.DIST_L2,3)
        self.target_pm=premultiply(target.rgba);self.blur=cv2.GaussianBlur(self.target_pm,(0,0),1)
        self.observable=1-target.uncertainty
    def __call__(self,h,details=False):
        out,layers=render(self.package,h,self.target);cov=out[...,3];tm=self.tm;obs=self.observable
        inter=np.minimum(cov,tm)*obs;union=np.maximum(cov,tm)*obs
        sil=1-float(inter.sum()/(union.sum()+1e-8))
        ce=outline(cov)>0;dt=cv2.distanceTransform(np.uint8(~ce),cv2.DIST_L2,3)
        boundary=np.r_[self.dt[ce],dt[self.te]]/max(1,self.target.character_height)
        cham=float(boundary.mean()) if len(boundary) else 1.
        # Robust premultiplied appearance on observed union penalizes missing material.
        residual=np.minimum(np.abs(cv2.GaussianBlur(out,(0,0),1)-self.blur),.35).mean(-1)
        appearance=float((residual*union).sum()/(union.sum()+1e-8))
        front=np.ones_like(tm);parts={};violations=[];vpen=0.;part_errors=[]
        for n in reversed(h.order):
            if n not in layers:continue
            M,im=layers[n];a=im[...,3];visible=a*front;front*=1-a
            fraction=float(visible.sum()/(a.sum()+1e-8))
            required=self.package.manifest['slots'][n].get('min_visible',0.)
            vpen+=max(0.,required-fraction)
            if fraction+1e-6<required:violations.append(f'{n}: required visible contribution absent')
            err=float((residual*visible*obs).sum()/max(1.,(visible*obs).sum()));part_errors.append(err)
            asset=self.package.assets[h.variants[n]];expected=asset.rgba[...,3].sum()*abs(np.linalg.det(M[:,:2]))
            observed=float(a.sum()/max(1.,expected))
            if observed<.97 and not self.package.manifest['slots'][n].get('allow_clipping',False):violations.append(f'{n}: undeclared clipping')
            parts[n]={'visible_fraction':fraction,'observed_fraction':min(1.,observed),'appearance_error':err,'support_pixels':float(a.sum()),'visible_pixels':float(visible.sum())}
        joints={};jpen=0.;camera=self.package.camera*self.target.scale
        for link in self.package.links:
            c,p=link['child'],link['parent']
            if c not in layers or p not in layers:continue
            cm,ci=layers[c];pm,pi=layers[p];ca=ci[...,3]>.5;pa=pi[...,3]>.5
            overlap=int((ca&pa).sum());width=max(1.,link['width']*camera)
            gap=0.
            if not overlap:
                pd=cv2.distanceTransform(np.uint8(~pa),cv2.DIST_L2,3)
                gap=float(pd[ca].min()) if ca.any() and pa.any() else float(max(self.target.w,self.target.h))
                violations.append(f'{c}: no painted contact with {p}')
                jpen+=1+gap/width
            anchor_error=None
            if 'child_anchor' in link and 'parent_anchor' in link:
                ac=self.package.assets[h.variants[c]];ap=self.package.assets[h.variants[p]]
                cp=cm@np.r_[np.array(link.get('child_anchor_by_variant',{}).get(h.variants[c],link['child_anchor']))*[ac.w-1,ac.h-1],1]
                pp=pm@np.r_[np.array(link.get('parent_anchor_by_variant',{}).get(h.variants[p],link['parent_anchor']))*[ap.w-1,ap.h-1],1]
                anchor_error=float(np.linalg.norm(cp-pp)/width)
                jpen+=.4*max(0.,anchor_error-link.get('tolerance',1.))
                if anchor_error>link.get('max_anchor_distance',float('inf')):
                    violations.append(f'{c}: contact outside declared attachment region')
                    jpen+=anchor_error-link['max_anchor_distance']
            else:
                violations.append(f'{c}: unresolved attachment metadata')
                jpen+=1.
            joints[c]={'parent':p,'overlap_pixels':overlap,'gap_in_joint_widths':gap/width,'anchor_error_in_joint_widths':anchor_error,'anchor_status':'uncalibrated_prior','pivot':None}
        shape=0.
        for n,p in h.params.items():
            spec=self.package.manifest['slots'][n];frame=spec['variants'][h.variants[n]]['frame']
            aspect=(p[2]-p[3])-math.log(frame[0]/frame[1]);shape+=aspect*aspect*(8 if spec.get('protected') else 1)
            if abs(aspect)>spec.get('max_aspect_log',.3)+1e-6:
                violations.append(f'{n}: protected shape bound exceeded')
                shape+=20*(abs(aspect)-spec.get('max_aspect_log',.3))
        metrics={'silhouette_iou':1-sil,'boundary_mean_character_units':cham,'boundary_p95_character_units':float(np.quantile(boundary,.95)) if len(boundary) else 1.,'appearance':appearance,'small_part_mean':float(np.mean(part_errors)) if part_errors else 0.,'worst_part':max(part_errors,default=0.),'joint_penalty':jpen,'visibility_penalty':vpen,'shape_prior':shape,'missing_pixels':int(((tm>.5)&(cov<.5)).sum()),'excess_pixels':int(((cov>.5)&(tm<.5)).sum())}
        loss=4*sil+8*appearance+8*cham+3*metrics['small_part_mean']+.2*shape+3*self.joint_weight*jpen+3*self.visibility_weight*vpen
        if not np.isfinite(loss):raise FloatingPointError('Nonfinite objective')
        return Evaluation(float(loss),metrics,not violations,violations,parts,joints) if details else float(loss)

@dataclass
class Budget:
    max_evaluations: int
    max_seconds: float
    max_bytes: int = 512*1024*1024
    evaluations: int = 0
    started: float = field(default_factory=time.monotonic)
    def check(self):
        if self.evaluations>=self.max_evaluations or time.monotonic()-self.started>=self.max_seconds:raise BudgetExhausted()
    def evaluate(self,evaluator,h):
        self.check();self.evaluations+=1;return evaluator(h)
    def receipt(self):
        return {'max_evaluations':self.max_evaluations,'evaluations':self.evaluations,'max_seconds':self.max_seconds,'elapsed_seconds':time.monotonic()-self.started,'max_working_bytes':self.max_bytes}

class BudgetExhausted(RuntimeError):
    pass
