# Controlled CLI I/O reproduction (not executed by App)

sow: zeoapp-SOW-34 rev15. Finding APP-RELEASE-CLI-FILE-READ-BOUNDARY-01.
Target verify_release_cli_r2.py SHA2567591059920f8d7c1e6560d4d047d8cde688d81d5b943ce2e7ea7d4b104fae32d.

Add this method to existing test_verify_release_cli_r2.py class C. It uses only
disposable fixtures and a synthetic injected read error, with no real private path.
Current main has no read exception handler, so PermissionError escapes. The
required behavior is one fixed refusal and no traceback/path. Run only through
Ops' approved test venue; App did not execute this test or import the helper.

```python
def test_input_read_error_is_a_fixed_refusal(self):
    import io, contextlib
    from unittest.mock import patch
    import verify_release_cli_r2 as cli
    mp, tp = self.files(*T.build())
    stdout = io.StringIO()
    stderr = io.StringIO()
    with patch("builtins.open", side_effect=PermissionError("SYNTHETIC_PRIVATE_PATH")):
        with contextlib.redirect_stdout(stdout), contextlib.redirect_stderr(stderr):
            rc = cli.main(["cli", mp, tp, "--node", "24.22.1", "--target", "linux/x64/gnu"])
    self.assertEqual(rc, 1)
    self.assertIn(stdout.getvalue().strip(), ("REFUSED input-file", "REFUSED io-error"))
    self.assertEqual(stderr.getvalue(), "")
    self.assertNotIn("SYNTHETIC_PRIVATE_PATH", stdout.getvalue())
```

Also exercise growth after the initial stat, a link/FIFO swap, and an unreadable
input with controlled fixtures. Assert finite bytes read and no hangs or raw
exceptions. A post-read size refusal alone does not enforce the memory bound.
