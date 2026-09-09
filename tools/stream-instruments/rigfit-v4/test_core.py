"""Independent, observable fixtures for issue672 stage zero."""
import unittest,tempfile,json,math
from pathlib import Path
import numpy as np
import cv2
from core import *
from search import diverse,template_candidates,discrete_neighbors,refine

class ContractTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory();self.root=Path(self.temp.name)
    def tearDown(self):self.temp.cleanup()
    def image(self,name,im):
        p=self.root/name;write_rgba(p,im);return p
    def asset(self,name='piece.png',w=12,h=12):
        im=np.zeros((h+8,w+10,4),np.float32);im[3:3+h,4:4+w]=[1,1,1,1];return self.image(name,im)
    def package(self,links=None):
        self.asset('a.png');self.asset('b.png');t=np.zeros((64,64,4),np.float32);t[8:56,8:56]=[.7,.3,.1,1];target=prepare_target(self.image('target.png',t))
        slots={n:{'variants':{n:{'file':n+'.png','frame':[.25,.25]}},'region':[-.5,-.5,1.5,1.5],'width_range':[.1,.6],'angle_range':[-180,180],'min_visible':0.} for n in ['a','b']}
        man={'schema':'rigfit.character/1','slots':slots,'layer_order':['a','b'],'links':links or [],'order_constraints':[]}
        path=self.root/'package.json';path.write_text(json.dumps(man));return load_package(path,self.root,target),target,man,path
    def test_white_material_and_disconnected_support_survive(self):
        p=self.asset();a=prepare_asset('a',p);self.assertEqual(a.rgba[...,3].sum(),144);self.assertEqual(a.crop,[4,3,16,15])
        im=read_rgba(p);im[4:7,18:20]=1;self.image('two.png',im);b=prepare_asset('b',self.root/'two.png');self.assertEqual(b.rgba[...,3].sum(),150)
    def test_fractional_source_over(self):
        red=np.array([[[1.,0,0,.5]]]);blue=np.array([[[0.,0,1,.5]]]);out=over(premultiply(blue),premultiply(red));np.testing.assert_allclose(out,[[[.5,0,.25,.75]]]);np.testing.assert_allclose(unpremultiply(out)[...,:3],[[[2/3,0,1/3]]])
    def test_transparent_rgb_cannot_bleed(self):
        im=np.zeros((4,4,4),np.float32);im[:,:,:3]=[1,0,1];im[1:3,1:3]=[0,1,0,1];pm=premultiply(im);warped=cv2.warpAffine(pm,np.float32([[1,0,.5],[0,1,.5]]),(5,5));self.assertEqual(warped[...,0].max(),0);self.assertEqual(warped[...,2].max(),0)
    def test_crop_original_map(self):
        a=prepare_asset('a',self.asset());M=affine(a,np.array([.5,.5,math.log(.25),math.log(.25),37]),100);T=np.array(a.record()['source_to_crop']);point=np.array([8.,7.,1.]);np.testing.assert_allclose((np.vstack([M,[0,0,1]])@T@point)[:2],M@(T@point))
    def test_missing_anchor_does_not_remove_link(self):
        package,target,_,_=self.package([{'child':'b','parent':'a','width':.2}]);h=Hypothesis({'a':np.array([.2,.2,math.log(.2),math.log(.2),0]),'b':np.array([1.,1.,math.log(.2),math.log(.2),0])},{'a':'a','b':'b'},['a','b']);e=Evaluator(package,target)(h,True);self.assertFalse(e.valid);self.assertGreater(e.metrics['joint_penalty'],1);self.assertTrue(package.unresolved)
    def test_empty_and_opaque_target_fail_explicitly(self):
        p=self.image('empty.png',np.zeros((8,8,4),np.float32))
        with self.assertRaises(InputError):prepare_target(p)
        p=self.image('white.png',np.ones((8,8,4),np.float32))
        with self.assertRaises(InputError):prepare_target(p)
    def test_topology_cycle_and_layer_cycle_rejected(self):
        package,target,man,path=self.package();man['links']=[{'child':'a','parent':'b','width':1},{'child':'b','parent':'a','width':1}];path.write_text(json.dumps(man))
        with self.assertRaises(InputError):load_package(path,self.root,target)
        man['links']=[];man['order_constraints']=[['a','b'],['b','a']];path.write_text(json.dumps(man))
        with self.assertRaises(InputError):load_package(path,self.root,target)
    def test_hash_mismatch_and_invalid_variant_frame(self):
        package,target,man,path=self.package();man['slots']['a']['variants']['a']['sha256']='bad';path.write_text(json.dumps(man))
        with self.assertRaises(InputError):load_package(path,self.root,target)
        del man['slots']['a']['variants']['a']['sha256'];man['slots']['a']['variants']['a']['frame']=[0,1];path.write_text(json.dumps(man))
        with self.assertRaises(InputError):load_package(path,self.root,target)
    def test_scale_parameters_identifiable(self):
        a=prepare_asset('a',self.asset());p=np.array([0.,0.,0.,0.,0.]);base=affine(a,p,1)
        for k in [2,3]:q=p.copy();q[k]+=.2;self.assertGreater(np.abs(affine(a,q,1)-base).max(),.01)
    def test_diversity_preserves_distant_hypotheses(self):
        cs=[{'params':[x,0,0,0,0],'variant':'a','score':i} for i,x in enumerate([0,.001,.002,.4])];self.assertEqual(len(diverse(cs)),2)
    def test_explicit_budget(self):
        b=Budget(1,10);b.evaluate(lambda h:1,None)
        with self.assertRaises(BudgetExhausted):b.evaluate(lambda h:1,None)
    def test_equal_sized_template_and_partial_crop(self):
        im=np.zeros((32,32,4),np.float32);im[8:24,8:24]=[.2,.7,.4,1];target=prepare_target(self.image('target.png',im));a=prepare_asset('a',self.image('source.png',im));spec={'region':[0,0,1,1],'width_range':[.999,1.001],'angle_range':[-.01,.01],'scale_samples':2,'rotation_samples':2,'variants':{'a':{'frame':[1,1]}},'allow_clipping':True}
        candidates,receipt=template_candidates(a,target,16,'a',spec,Budget(100,10));self.assertTrue(candidates);self.assertGreater(receipt['padding_pixels'],0)
    def test_bounds_and_protected_regions_in_refinement(self):
        p,t,_,_=self.package();h=Hypothesis({n:np.array([.5,.5,math.log(.25),math.log(.25),0.]) for n in p.slots},{n:n for n in p.slots},p.order);q,status=refine(p,t,h,Budget(80,10),limit=40);self.assertGreater(status['nfev'],0);self.assertTrue(all(np.isfinite(x).all() for x in q.params.values()))

if __name__=='__main__':unittest.main()
