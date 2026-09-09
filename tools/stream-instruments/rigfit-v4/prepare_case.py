"""Package the exact issue672 case and separately record the mislabeled torso repair."""
from pathlib import Path
import json, math, shutil, hashlib, sys
import cv2
import numpy as np
from core import prepare_asset, prepare_target, bbox, write_rgba, premultiply, unpremultiply
root=Path(sys.argv[1]);out=root/'case';out.mkdir();(out/'kit').mkdir()
source=root/'input/rigfit';old=json.loads((source/'manifest_profrod_rest.json').read_text())
current=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/articulation-corrections-v3/profrod')
for p in (source/'kit').glob('*.png'):shutil.copy2(p,out/'kit'/p.name)
shutil.copy2(current/'parts/torso.png',out/'kit/torso-sweater-v1.png')
# The supplied torso is the separately generated neck. No pixels are generated here.
manifest={'schema':'rigfit.character/1','character':'profrod','canonical_unit':'one reference foreground height','border_policy':'preserve','slots':{},'links':[],'layer_order':['boot_L','boot_R','belt','hand_L','hand_R','neck','torso','sleeve_L','sleeve_R','head'],'order_constraints':[['neck','torso'],['neck','head'],['boot_L','belt'],['boot_R','belt'],['belt','torso']],'swappable':[['hand_L','sleeve_L'],['hand_R','sleeve_R'],['torso','sleeve_L'],['torso','sleeve_R']]}
files={'boot_L':['boot_L.png'],'boot_R':['boot_R.png'],'torso':['torso-sweater-v1.png'],'head':['head_eyes_open.png','head_eyes_closed.png'],'sleeve_L':['sleeve_straight_L.png','sleeve_bent_L.png'],'sleeve_R':['sleeve_straight_R.png','sleeve_bent_R.png'],'hand_L':['fist_L.png','hand_open_L.png','hand_point_L.png'],'hand_R':['fist_R.png','hand_open_R.png','hand_point_R.png'],'neck':['torso.png'],'belt':['belt.png']}
# Prior intervals are frozen from the earlier manifest and supplied dimensions,
# not semantic target labels. Broad bounds let measured registration contradict hints.
extra={'neck':[.38,.39,.63,.57],'belt':[.35,.69,.69,.83]}
for name,fs in files.items():
 spec=old['parts'].get(name,{});region=spec.get('region',extra.get(name));assets=[prepare_asset(f,out/'kit'/f) for f in fs]
 neutral=assets[0];canonical_h={'head':.43,'torso':.30,'boot_L':.27,'boot_R':.27,'sleeve_L':.28,'sleeve_R':.28,'hand_L':.10,'hand_R':.10,'neck':.06,'belt':.065}[name]
 canonical_w=canonical_h*neutral.w/neutral.h
 variants={}
 for a in assets:
  h=canonical_h;w=h*a.w/a.h
  variants[a.name]={'file':a.name,'sha256':a.source_hash,'frame':[w,h],'frame_provenance':'common visible height proposal, uncalibrated'}
 angle=spec.get('rot_range',[-30,31,6]);cx=(region[0]+region[2])/2;cy=(region[1]+region[3])/2
 target=prepare_target(root/'input/reference.png');camera=target.character_height
 manifest['slots'][name]={'variants':variants,'default':fs[0],'region':region,'width_range':[canonical_w*.65,canonical_w*1.5],'angle_range':[angle[0],angle[1]],'min_visible':.45 if name.startswith('hand') else .05 if name in ['neck','belt'] else .25,'protected':name in ['head','torso'],'max_aspect_log':.12 if name in ['head','torso'] else .35,'prior':[cx*target.w/camera,cy*target.h/camera,math.log(canonical_w),math.log(canonical_h),0.]}
for child,ca,parent,pa in old['links']:
 if child=='head':parent='neck';pa='top'
 if child.startswith('boot'):parent='belt';pa='hip_L' if child.endswith('L') else 'hip_R'
 anchors={'neck':{'top':[.5,.2],'base':[.5,.8]},'belt':{'hip_L':[.25,.65],'hip_R':[.75,.65],'top':[.5,.15]}}
 def anchor(n,k):return old['parts'].get(n,{}).get('anchors',{}).get(k,anchors.get(n,{}).get(k))
 manifest['links'].append({'child':child,'parent':parent,'child_anchor':anchor(child,ca),'parent_anchor':anchor(parent,pa),'width':.08 if child.startswith('hand') else .12,'tolerance':1.,'provenance':'supplied uncertain hints; not calibrated pivots'})
manifest['links'] += [{'child':'neck','parent':'torso','child_anchor':[.5,.8],'parent_anchor':[.5,.05],'width':.1,'tolerance':1.,'provenance':'existing construction hint'}, {'child':'belt','parent':'torso','child_anchor':[.5,.1],'parent_anchor':[.5,.94],'width':.2,'tolerance':1.,'provenance':'existing construction hint'}]
(out/'package.json').write_text(json.dumps(manifest,indent=2)+'\n')
repair={'problem':'Supplied torso.png is the neck artwork, not a sweater','raw_torso_sha256':hashlib.sha256((source/'kit/torso.png').read_bytes()).hexdigest(),'replacement_source':str(current/'parts/torso.png'),'replacement_sha256':hashlib.sha256((out/'kit/torso-sweater-v1.png').read_bytes()).hexdigest(),'action':'Explicit new package; original attachment and baseline remain unchanged; neck and belt represented as separate slots','target_unchanged':True}
(out/'input-repair.json').write_text(json.dumps(repair,indent=2)+'\n')
print(json.dumps(repair));print(out/'package.json')
