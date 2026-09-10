"""Process-level recovery verifies the durable input contract."""
import json,sys,subprocess,tempfile,unittest
from pathlib import Path
from test_acceptance import AcceptanceTests

class CLITests(unittest.TestCase):
    def setUp(self):self.tmp=tempfile.TemporaryDirectory();self.root=Path(self.tmp.name);self.package,self.target,self.truth,self.man,self.path=AcceptanceTests.fixture(self)
    def tearDown(self):self.tmp.cleanup()
    def run_cli(self,name,*extra):
        return subprocess.run([sys.executable,str(Path(__file__).with_name('cli-v3.py')),str(self.path),str(self.root),str(self.target.path),str(self.root/name),'--evaluations','1','--seconds','10',*extra],capture_output=True,text=True)
    def test_checkpoint_resumes_without_resetting_geometry(self):
        first=self.run_cli('first');self.assertEqual(first.returncode,0,first.stderr);checkpoint=self.root/'first/checkpoint.json';self.assertTrue(checkpoint.exists())
        second=self.run_cli('second','--resume',str(checkpoint));self.assertEqual(second.returncode,0,second.stderr);a=json.loads((self.root/'first/result.json').read_text());b=json.loads((self.root/'second/result.json').read_text());self.assertEqual(a['hypothesis'],b['hypothesis']);self.assertTrue(b['valid']);self.assertEqual(b['image_fit_status'],'insufficient_evidence');self.assertTrue(b['resume_checkpoint_sha256']);self.assertEqual(b['pose_target']['schema'],'rigfit.target/1')
    def test_incompatible_resume_fails_closed(self):
        self.run_cli('first');checkpoint=self.root/'first/checkpoint.json';data=json.loads(checkpoint.read_text());data['target_hash']='different-target';bad=self.root/'bad-checkpoint.json';bad.write_text(json.dumps(data));p=self.run_cli('second','--resume',str(bad));self.assertEqual(p.returncode,2);r=json.loads((self.root/'second/result.json').read_text());self.assertEqual(r['termination'],'invalid_input');self.assertIn('fingerprint mismatch',r['error'])
    def test_nonfinite_budget_returns_explicit_failure(self):
        p=self.run_cli('invalid','--seconds','nan');self.assertEqual(p.returncode,2);self.assertEqual(json.loads(p.stdout)['termination'],'invalid_input');self.assertFalse((self.root/'invalid').exists())
    def test_out_of_bounds_prior_is_not_silently_accepted(self):
        self.man['slots']['body']['prior'][0]=10;self.path.write_text(json.dumps(self.man));p=self.run_cli('invalid');self.assertEqual(p.returncode,2);r=json.loads((self.root/'invalid/result.json').read_text());self.assertIn('Prior outside declared finite bounds',r['error'])

if __name__=='__main__':unittest.main()
