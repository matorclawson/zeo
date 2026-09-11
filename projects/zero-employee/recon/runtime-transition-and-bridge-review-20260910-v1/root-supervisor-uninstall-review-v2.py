import os
import subprocess
import tempfile
import unittest
from pathlib import Path

class RootUninstall(unittest.TestCase):
    def probe(self, status, dangling=False):
        with tempfile.TemporaryDirectory() as scratch:
            root = Path(scratch)
            source = Path("ops/bridge-watch-supervisor/bridgewatch-uninstall-v3.sh").read_text()
            fake = root / "launchctl-fixture"
            fake.write_text("#!/bin/sh\nprintf '%s\\n' '" + status + "' >&2\nexit 77\n")
            fake.chmod(0o700)
            dest = root / "owned.plist"
            if dangling:
                dest.symlink_to(root / "missing-target")
            old = 'LAUNCHCTL=/bin/launchctl'
            assert source.count(old) == 1
            source = source.replace(old, 'LAUNCHCTL="' + str(fake) + '"')
            old = 'PLIST_DEST="$HOME/Library/LaunchAgents/${PLIST_LABEL}.plist"'
            assert source.count(old) == 1
            source = source.replace(old, 'PLIST_DEST="' + str(dest) + '"')
            # Only external I/O executable and owned destination are substituted.
            # Original branch conditions and absence classification remain byte-identical.
            script = root / "uninstall-under-test.sh"
            script.write_text(source)
            result = subprocess.run(["/bin/bash", str(script), "--label", "org.example.root-proof"], capture_output=True, text=True, timeout=10)
            return result, os.path.lexists(dest)

    def test_unreadable_status_must_not_certify_absence(self):
        result, _ = self.probe("Operation not permitted")
        self.assertNotEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_dangling_destination_must_not_be_reported_gone(self):
        result, remains = self.probe("Could not find service org.example.root-proof", dangling=True)
        self.assertFalse(result.returncode == 0 and remains, result.stdout + result.stderr)

if __name__ == "__main__":
    unittest.main(verbosity=2)
