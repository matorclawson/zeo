import importlib.util
import sys
import unittest
from pathlib import Path

spec = importlib.util.spec_from_file_location("owner_v7_harness", Path("scripts/phased-daemon-transition-v7-harness-test.py"))
owner = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = owner
spec.loader.exec_module(owner)

class RootVerificationFailures(unittest.TestCase):
    def setUp(self):
        self.fixture = owner.TestVerifySignedBinary()
        self.fixture.setUp()
        self.addCleanup(self.fixture.doCleanups)

    def run_check(self, altered=None):
        base, calls = self.fixture._fake_runner()
        def runner(cmd, **kwargs):
            result = base(cmd, **kwargs)
            if altered == "openssl_nonzero" and cmd[0] == "/usr/bin/openssl":
                result.returncode = 1
            if altered == "display_nonzero" and cmd[:2] == ["/usr/bin/codesign", "-dvvv"]:
                result.returncode = 1
            if cmd[:4] == ["/usr/bin/codesign", "-d", "-r", "-"]:
                if altered == "dr_nonzero_empty":
                    result.returncode = 1
                    result.stdout = ""
                    result.stderr = "cannot read requirement"
                elif altered == "dr_empty_success":
                    result.stdout = ""
                else:
                    result.stdout = 'designated => identifier "com.zeroemployeeorg.zero-employee.zeo" and anchor apple generic and certificate leaf[subject.OU] = "4CY8NU24K8"'
            return result
        return owner.mod.verify_signed_binary(self.fixture.binary, self.fixture.IDENTIFIER, self.fixture.TEAM, self.fixture.FINGERPRINT, runner)

    def test_unchanged_positive_control(self):
        self.assertEqual(self.run_check(), owner.mod.sha256(self.fixture.binary))

    def test_failed_or_empty_evidence_must_abort(self):
        for mutation in ["openssl_nonzero", "display_nonzero", "dr_nonzero_empty", "dr_empty_success"]:
            with self.subTest(mutation=mutation):
                with self.assertRaises(owner.mod.TransitionAbort):
                    self.run_check(mutation)

if __name__ == "__main__":
    unittest.main(verbosity=2)
