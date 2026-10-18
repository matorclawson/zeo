import json, os, pathlib, shutil, subprocess, tempfile, unittest

CLIENT = pathlib.Path(__file__).with_name('zmsg-remote-candidate.sh')
BASELINE = pathlib.Path('/Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote')
ROW = '2026-10-11 04:13  p2  msg-fixture-dated  from fixture  Subject includes ans_decoy'

class WakeFormat(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(prefix='rt-client-regression-', dir='/Volumes/ZeoWork/tmp')
        self.root = pathlib.Path(self.tmp.name)
        self.bin = self.root / 'bin'; self.bin.mkdir()
        (self.bin / 'curl').write_text('#!/bin/bash\n/bin/cat "$RT_TEST_RESPONSE"\n')
        (self.bin / 'curl').chmod(0o755)
        self.env = {'PATH': str(self.bin) + ':' + str(pathlib.Path(shutil.which('jq')).parent) + ':/usr/bin:/bin',
                    'ZMAIL_INSTANCE': 'rt-fixture', 'ZMAIL_URL': 'http://fixture.invalid',
                    'ZMAIL_STATE': str(self.root / 'state'), 'RT_TEST_RESPONSE': str(self.root / 'response')}
    def tearDown(self): self.tmp.cleanup()
    def call(self, output, args, client=CLIENT):
        (self.root / 'response').write_text(json.dumps({'exit': 0, 'output': output}))
        return subprocess.run(['/bin/bash', str(client), *args], env=self.env, capture_output=True, text=True, timeout=5)
    def told(self):
        p = self.root / 'state' / 'told-rt-fixture'
        return p.read_text().splitlines() if p.exists() else []
    def wake(self, output, client=CLIENT): return self.call(output, ['wake', '--timeout', '0', '--interval', '1'], client)
    def test_deployed_control_reproduces_silent_skip(self):
        r = self.wake('1 unread\n' + ROW, BASELINE)
        self.assertEqual(r.returncode, 0); self.assertEqual(self.told(), [])
    def test_dated_row_wakes_and_records_real_id(self):
        r = self.wake('1 unread\n' + ROW)
        self.assertEqual(r.returncode, 2, r.stderr)
        self.assertIn(ROW, r.stderr); self.assertEqual(self.told(), ['msg-fixture-dated'])
        r = self.wake('1 unread\n' + ROW)
        self.assertEqual(r.returncode, 0); self.assertEqual(self.told(), ['msg-fixture-dated'])
    def test_legacy_row_and_empty_told(self):
        r = self.wake('1 unread\nans_fixture from fixture subject')
        self.assertEqual(r.returncode, 2); self.assertEqual(self.told(), ['ans_fixture'])
    def test_mixed_shapes_priority_marker_and_duplicate(self):
        row = ROW.replace('p2', 'p0!')
        r = self.wake('3 unread\n' + row + '\n' + row + '\nans_second from fixture')
        self.assertEqual(r.returncode, 2); self.assertEqual(self.told(), ['msg-fixture-dated', 'ans_second'])
        self.assertEqual(r.stderr.count(row), 1)
    def test_headers_and_subject_ids_are_not_rows(self):
        r = self.wake('0 unread\nSubject: msg-decoy\n2026-10-11 04:13 p9 msg-bad from fixture\n2026-10-11 04:13 p1 msg-bad not-from fixture\n')
        self.assertEqual(r.returncode, 0); self.assertEqual(self.told(), [])
    def test_notify_marks_dated_id_then_wake_deduplicates(self):
        r = self.call('[Zeo Messenger]\n' + ROW, ['notify'])
        self.assertEqual(r.returncode, 0, r.stderr); self.assertEqual(self.told(), ['msg-fixture-dated'])
        self.assertEqual(self.wake('1 unread\n' + ROW).returncode, 0)
    def test_hook_context_marks_real_id(self):
        output = json.dumps({'hookSpecificOutput': {'additionalContext': '[Zeo Messenger]\n' + ROW}})
        r = self.call(output, ['notify', '--hook', 'UserPromptSubmit'])
        self.assertEqual(r.returncode, 0, r.stderr); self.assertEqual(self.told(), ['msg-fixture-dated'])
        self.assertEqual(json.loads(r.stdout), json.loads(output))
    def test_empty_notify_succeeds_without_mail(self):
        r = self.call('', ['notify'])
        self.assertEqual(r.returncode, 0, r.stderr); self.assertEqual(self.told(), [])

if __name__ == '__main__': unittest.main(verbosity=2)
