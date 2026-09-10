"""Import uncertain prior geometry and variant-specific attachment frames by exact asset hash."""
from pathlib import Path
import json,math,sys,shutil
import numpy as np
from core import *
root=Path(sys.argv[1]);old=root/'case';out=root/'case-v2';out.mkdir();shutil.copytree(old/'kit',out/'kit');man=json.loads((old/'package.json').read_text());prior=json.loads((root/'input/construction-prior.json').read_text());current=Path(prior['source']);target=prepare_target(root/'input/reference.png');tb=bbox(target.support);pb=prior['rendered_bounds'];gain=(tb[3]-tb[1])/(pb[3]-pb[1]);shift=np.array([(tb[0]+tb[2])/2-gain*(pb[0]+pb[2])/2,tb[3]-gain*pb[3]]);camera=target.character_height
mapping={'leg-r':'boot_L','leg-l':'boot_R','torso':'torso','head':'head','sleeve-r':'sleeve_L','sleeve-l':'sleeve_R','hand-r':'hand_L','hand-l':'hand_R','neck':'neck','pelvis':'belt'}
by_hash={digest(p.read_bytes()):p.name for p in (out/'kit').glob('*.png')};node_map={n['id']:n for n in prior['nodes']};variants_by_id={};frames={};orders={}
for node in prior['nodes']:
 n=mapping[node['id']];spec=man['slots'][n];d=node['drawingInfo'];variantids=list(dict.fromkeys([node['drawing'],*node['part']['variants'].values()]));spec['variants']={};frames[n]={};variants_by_id[n]={}
 for did in variantids:
  art=prior['drawings'][did];filename=by_hash.get(art['sha256'])
  if filename is None:
   filename='prior-'+did+'.png';shutil.copy2(current/art['file'],out/'kit'/filename);by_hash[art['sha256']]=filename
  a=prepare_asset(filename,out/'kit'/filename);variants_by_id[n][did]=filename
  dims=np.array([a.w,a.h])*art['scale']*gain/camera
  spec['variants'][filename]={'file':filename,'sha256':a.source_hash,'frame':dims.tolist(),'frame_provenance':'Existing assembly dimensions; prior only; original/crop coordinates preserved'}
  def norm(point):return ((np.array(point)*[art['width'],art['height']]-np.array(a.crop[:2]))/np.array([a.w-1,a.h-1])).tolist()
  frames[n][filename]={'pivot':norm(art['pivot']),'axis':norm(art['axis']),'sockets':{s:norm(v) for s,v in node['part']['sockets'].items()}}
 selected=variants_by_id[n][node['drawing']];a=prepare_asset(selected,out/'kit'/selected);angle=node['angle']+d['imageAngle'];rad=math.radians(angle);R=np.array([[math.cos(rad),-math.sin(rad)],[math.sin(rad),math.cos(rad)]])
 sourcecentre=np.array(a.crop[:2])+np.array([(a.w-1)/2,(a.h-1)/2]);centre=np.array(node['position'])+R@((sourcecentre-np.array(d['pivotPixels']))*d['scale']);centre=(centre*gain+shift)/camera;dimensions=spec['variants'][selected]['frame'];spec['default']=selected;spec['prior']=[*centre,math.log(dimensions[0]),math.log(dimensions[1]),angle];spec['width_range']=[dimensions[0]*.65,dimensions[0]*1.5]
 spec['angle_range']=[-20.,20.] if n in ['head','torso','neck','belt'] else [-180.,180.];orders[n]=node['part']['order']
 # Ensure priors are admissible under manifest-proposed broad search regions.
 cx,cy=centre*camera/[target.w,target.h];r=spec['region'];spec['region']=[min(r[0],cx-.05),min(r[1],cy-.05),max(r[2],cx+.05),max(r[3],cy+.05)]
for link in man['links']:
 c,p=link['child'],link['parent'];cn=next(node for node in prior['nodes'] if mapping[node['id']]==c);socket=cn['part']['socket'];pn=node_map[cn['part']['parent']]
 link['child_anchor_by_variant']={v:f['pivot'] for v,f in frames[c].items()}
 link['parent_anchor_by_variant']={v:(f['axis'] if socket in ['wrist','elbow','knee'] and pn['part']['id'].split('-')[0] in ['sleeve','upper','fore','thigh'] else f['sockets'][socket]) for v,f in frames[p].items()}
 link['child_anchor']=link['child_anchor_by_variant'][man['slots'][c]['default']];link['parent_anchor']=link['parent_anchor_by_variant'][man['slots'][p]['default']];link['tolerance']=.15;link['max_anchor_distance']=.65;link['provenance']='Existing attachment frame, allowed soft movement within declared local joint region; uncalibrated across poses'
man['layer_order']=sorted(man['slots'],key=lambda n:orders[n]);man['prior_source']=str(root/'input/construction-prior.json');man['prior_normalization']={'scale':gain,'translation':shift.tolist(),'source_bounds':pb,'target_bounds':tb};(out/'package.json').write_text(json.dumps(man,indent=2)+'\n');shutil.copy2(old/'input-repair.json',out/'input-repair.json')
package=load_package(out/'package.json',out/'kit',target);h=Hypothesis({n:np.array(s['prior']) for n,s in man['slots'].items()},{n:s['default'] for n,s in man['slots'].items()},man['layer_order']);e=Evaluator(package,target)(h,True);pm,_=render(package,h,target);write_rgba(out/'prior.png',unpremultiply(pm));(out/'prior-evaluation.json').write_text(json.dumps({'valid':e.valid,'metrics':e.metrics,'violations':e.violations,'joints':e.joints},indent=2)+'\n');print(e.valid,e.metrics,e.violations)
