"""Acceptance probes use independently painted targets and adversarial budgets."""
import json, math, subprocess, tempfile, unittest
from pathlib import Path
import numpy as np
from core import *
from search import fit, construction_prior
from report import export_native, metrics_rgba

CODE='/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp4-completion-20260909'

class AcceptanceTests(unittest.TestCase):
    def setUp(self):self.tmp=tempfile.TemporaryDirectory();self.root=Path(self.tmp.name)
    def tearDown(self):self.tmp.cleanup()
    def fixture(self):
        # A pale body and dark appendage, independently composed by array slices.
        body=np.ones((24,18,4),np.float32);body[8:12,6:10,:3]=[.1,.2,.8]
        hand=np.ones((8,14,4),np.float32);hand[...,:3]=[.12,.07,.03]
        write_rgba(self.root/'body.png',body);write_rgba(self.root/'hand.png',hand)
        target=np.zeros((64,64,4),np.float32);target[14:38,21:39]=body;target[30:38,34:48]=hand
        write_rgba(self.root/'target.png',target);t=prepare_target(self.root/'target.png');camera=24
        truth={'body':[29.5/camera,25.5/camera,math.log(18/camera),0.,0.], 'hand':[40.5/camera,33.5/camera,math.log(14/camera),math.log(8/camera),0.]}
        slots={n:{'variants':{n:{'file':n+'.png','frame':[math.exp(p[2]),math.exp(p[3])]}},'region':[0,0,1,1],'width_range':[math.exp(p[2])*.999,math.exp(p[2])*1.001],'angle_range':[-.01,.01],'scale_samples':2,'rotation_samples':2,'min_visible':.1,'prior':p,'default':n} for n,p in truth.items()}
        man={'schema':'rigfit.character/1','slots':slots,'layer_order':['body','hand'],'order_constraints':[['body','hand']]};path=self.root/'package.json';path.write_text(json.dumps(man));return load_package(path,self.root,t),t,truth,man,path
    def test_zero_remaining_budget_preserves_valid_prior_and_checkpoint(self):
        p,t,truth,_,_=self.fixture();b=Budget(1,10);b.evaluations=1;records=[]
        h,receipt=fit(p,t,'combined',b,checkpoint=lambda h,state:records.append(state))
        self.assertIsNotNone(h);self.assertTrue(Evaluator(p,t)(h,True).valid);self.assertEqual(receipt['termination'],'budget_exhausted');self.assertTrue(records[0]['valid_at_checkpoint'])
        self.assertEqual(b.evaluations,1)
    def test_two_part_occluded_recovery_without_prior(self):
        p,t,truth,man,path=self.fixture()
        for s in man['slots'].values():del s['prior']
        path.write_text(json.dumps(man));p=load_package(path,self.root,t)
        h,receipt=fit(p,t,'template',Budget(2200,30))
        self.assertIsNotNone(h);e=Evaluator(p,t)(h,True);self.assertTrue(e.valid,e.violations);self.assertGreater(e.metrics['silhouette_iou'],.94)
        for n,v in truth.items():np.testing.assert_allclose(h.params[n][:2],v[:2],atol=1.2/p.camera)
        self.assertLess(e.parts['body']['visible_fraction'],.99)
    def test_outline_native_union_and_holes_policy(self):
        p,t,truth,man,path=self.fixture();man['assembled_outline']={'width':.04,'color':[1.,1.,1.],'holes':'border_into_holes'};path.write_text(json.dumps(man));p=load_package(path,self.root,t);h=construction_prior(p);out=self.root/'native-result';out.mkdir();export_native(p,t,h,out,CODE);native=read_rgba(out/'native.png');pm,_=render(p,h,t)
        self.assertLess(metrics_rgba(native,unpremultiply(pm))['premultiplied_rgba_mae'],.004)
        self.assertGreater(native[13,22,3],.99);np.testing.assert_allclose(native[32,36,:3],[.12,.07,.03],atol=.01)
    def test_border_proposal_protects_letters_and_rejects_white_body(self):
        im=np.zeros((40,40,4),np.float32);im[3:37,3:37]=1;im[5:35,5:35]=[.5,.1,.1,1];im[15:20,16:23]=1
        file=self.root/'sticker.png';write_rgba(file,im);original=file.read_bytes();a=prepare_asset('a',file,'outer-white-sticker');self.assertEqual(file.read_bytes(),original);self.assertEqual(a.rgba[14,15,3],1);self.assertEqual(a.rgba[0,0,3],0)
        im[3:37,3:37]=1;write_rgba(self.root/'white.png',im)
        with self.assertRaises(InputError):prepare_asset('white',self.root/'white.png','outer-white-sticker')
    def test_equal_canvas_template_with_censored_translation(self):
        from search import template_candidates
        im=np.ones((32,32,4),np.float32);im[...,:3]=[.15,.65,.3];im[5:10,8:15,:3]=[.8,.2,.1];write_rgba(self.root/'asset.png',im);a=prepare_asset('a',self.root/'asset.png');target=np.zeros_like(im);target[:28,4:]=im[4:,:28];write_rgba(self.root/'target.png',target);t=prepare_target(self.root/'target.png');s={'region':[-.5,-.5,1.5,1.5],'width_range':[.999,1.001],'angle_range':[-.01,.01],'scale_samples':2,'rotation_samples':2,'variants':{'a':{'frame':[1,1]}},'allow_clipping':True,'min_observed':.5};cs,_=template_candidates(a,t,32,'a',s,Budget(20,5));np.testing.assert_allclose(np.array(cs[0]['params'][:2])*32,[19.5,11.5],atol=1.1)

if __name__=='__main__':unittest.main()
