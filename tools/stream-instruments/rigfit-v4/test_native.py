"""Independent analytic and SVG generation paths exercise known transforms."""
import unittest,tempfile,json,subprocess,math
from pathlib import Path
import numpy as np
from core import *
from report import svg_matrix,metrics_rgba
from search import template_candidates,feature_candidates,refine
CODE='/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp4-completion-20260909'
NODE='/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node'
class NativeTests(unittest.TestCase):
    def setUp(self):self.temp=tempfile.TemporaryDirectory();self.root=Path(self.temp.name)
    def tearDown(self):self.temp.cleanup()
    def native(self,layers,width=96,height=96):
        job=self.root/'job.json';job.write_text(json.dumps({'width':width,'height':height,'layers':layers}));subprocess.run([NODE,str(Path(__file__).with_name('native.mjs')),CODE,str(job),str(self.root/'native')],capture_output=True,check=True);return read_rgba(self.root/'native.png')
    def test_half_transparent_native_over(self):
        layers=[]
        for n,color in [('blue',[0,0,1,.5]),('red',[1,0,0,.5])]:
            a=np.zeros((16,16,4),np.float32);a[:]=color;p=self.root/(n+'.png');write_rgba(p,a);layers.append({'slot':n,'file':str(p),'width':16,'height':16,'affine':[[1,0,10],[0,1,10]]})
        native=premultiply(self.native(layers));np.testing.assert_allclose(native[18,18],[.5,0,.25,.75],atol=.005)
    def test_large_rotation_and_crop_parity(self):
        im=np.zeros((33,48,4),np.float32);im[5:25,7:38]=[.2,.8,.4,1];im[9:14,15:20]=[1,1,1,.5];p=self.root/'source.png';write_rgba(p,im);a=prepare_asset('a',p);crop=self.root/'crop.png';write_rgba(crop,a.rgba);M=affine(a,[.48,.52,math.log(.45),math.log(.28),113],96);native=self.native([{'slot':'a','file':str(crop),'width':a.w,'height':a.h,'affine':svg_matrix(M).tolist()}]);fitted=unpremultiply(cv2.warpAffine(premultiply(a.rgba),M,(96,96)));self.assertLess(metrics_rgba(native,fitted)['premultiplied_rgba_mae'],.004)
    def test_independent_translated_target_recovery(self):
        # Analytic slice assignment is independent of the fitting compositor.
        im=np.zeros((20,20,4),np.float32);im[2:18,2:18]=[.25,.65,.9,1];im[6:10,6:14]=[.9,.2,.1,1];p=self.root/'source.png';write_rgba(p,im);a=prepare_asset('a',p)
        target_im=np.zeros((64,64,4),np.float32);target_im[27:43,13:29]=a.rgba;tp=self.root/'target.png';write_rgba(tp,target_im);t=prepare_target(tp);spec={'region':[0,0,1,1],'width_range':[.999,1.001],'angle_range':[-.01,.01],'scale_samples':2,'rotation_samples':2,'variants':{'a':{'frame':[1,1]}},'allow_clipping':False};cs,_=template_candidates(a,t,16,'a',spec,Budget(100,10));centre=np.array(cs[0]['params'][:2])*16;np.testing.assert_allclose(centre,[20.5,34.5],atol=1.1)
    def test_partially_clipped_template_proposal(self):
        im=np.ones((24,24,4),np.float32);im[...,:3]=[.2,.7,.4];p=self.root/'source.png';write_rgba(p,im);a=prepare_asset('a',p);t_im=np.zeros((32,32,4),np.float32);t_im[5:29,:14]=im[:,:14];tp=self.root/'target.png';write_rgba(tp,t_im);t=prepare_target(tp);spec={'region':[-.5,0,1,1],'width_range':[.999,1.001],'angle_range':[-.01,.01],'scale_samples':2,'rotation_samples':2,'variants':{'a':{'frame':[1,1]}},'allow_clipping':True,'min_observed':.3};cs,_=template_candidates(a,t,24,'a',spec,Budget(100,10));self.assertTrue(any(c['observed_fraction']<.9 for c in cs));self.assertLess(cs[0]['params'][0]*24,10)
    def test_attachment_region_rejects_wrong_end(self):
        # Masks touch but anchor frames are farther apart than one local wrist width.
        im=np.zeros((24,8,4),np.float32);im[:]=[.5,.5,.5,1];p=self.root/'a.png';write_rgba(p,im);im2=np.ones((8,8,4),np.float32);write_rgba(self.root/'b.png',im2);tar=np.zeros((64,64,4),np.float32);tar[8:56,8:56]=1;tp=self.root/'target.png';write_rgba(tp,tar);t=prepare_target(tp)
        man={'schema':'rigfit.character/1','slots':{n:{'variants':{n:{'file':n+'.png','frame':[.2,.6 if n=='a' else .2]}},'region':[0,0,1,1],'width_range':[.1,.4],'angle_range':[-180,180]} for n in ['a','b']},'layer_order':['a','b'],'links':[{'child':'b','parent':'a','child_anchor':[.5,.5],'parent_anchor':[.5,.9],'width':.1,'max_anchor_distance':.5}]};mp=self.root/'package.json';mp.write_text(json.dumps(man));pk=load_package(mp,self.root,t);h=Hypothesis({'a':np.array([.6,.6,math.log(.2),math.log(.6),0]),'b':np.array([.6,.35,math.log(.2),math.log(.2),0])},{'a':'a','b':'b'},['a','b']);e=Evaluator(pk,t)(h,True);self.assertGreater(e.joints['b']['overlap_pixels'],0);self.assertIn('b: contact outside declared attachment region',e.violations)
if __name__=='__main__':unittest.main()
