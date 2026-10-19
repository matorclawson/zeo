# sow: pomar-SOW-87
# Owned inert controls only. Does NOT compile/run GuestSmoke or admit a claim.
import datetime
import importlib.util
import json
import os
import pathlib
import subprocess
import sys
import tempfile
import time
import unittest
from unittest import mock

HERE = pathlib.Path(__file__).resolve().parent


def load(name, filename):
    spec = importlib.util.spec_from_file_location(name, HERE / filename)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


E = load('e667_entry', 'core153-entry-v6.py')
G = load('e667_guard', 'core153-custody-v4.py')


class ControlsCase(unittest.TestCase):
    def setUp(self):
        reset = mock.patch.object(E, 'POSSIBLE_LIVE', False)
        reset.start()
        self.addCleanup(reset.stop)


class HelperContext(ControlsCase):
    def test_real_fixture_process_receives_only_inherited_supervisor_context(self):
        # Public test strings, not credentials, and never a real native claim.
        inherited = {'ZEO_BUILD_CLAIM_ID': 'PUBLIC_FIXTURE_ID',
                     'ZEO_BUILD_CLAIM_TOKEN': 'PUBLIC_FIXTURE_TOKEN', 'UNRELATED_SECRET': 'OMIT'}
        with tempfile.TemporaryDirectory(dir=HERE) as path:
            home = pathlib.Path(path)
            helper = home / 'fixture-helper.py'
            helper.write_text('import os,sys\n'
                              'ok=(os.environ.get("ZEO_BUILD_CLAIM_ID")=="PUBLIC_FIXTURE_ID" and '
                              'os.environ.get("ZEO_BUILD_CLAIM_TOKEN")=="PUBLIC_FIXTURE_TOKEN")\n'
                              'print("fixture-context-ok" if ok else "fixture-context-refused")\n'
                              'sys.exit(0 if ok else 23)\n')
            candidate = {'PATH': '/usr/bin:/bin', 'HOME': str(home), 'TMPDIR': str(home)}
            control = E.supervisor_environment(inherited, candidate)
            self.assertNotIn('UNRELATED_SECRET', control)
            self.assertFalse(any(k in candidate for k in E.CLAIM_KEYS))
            with mock.patch.object(E, 'ENV', candidate), mock.patch.object(E, 'CONTROL_ENV', control, create=True):
                argv = [sys.executable, '-I', '-B', str(helper)]
                self.assertEqual(E.command(argv, supervisor=True).strip(), b'fixture-context-ok')
                with self.assertRaises(subprocess.CalledProcessError):
                    E.command(argv)
            foreign = dict(inherited, ZEO_BUILD_CLAIM_ID='FOREIGN_PUBLIC_FIXTURE')
            with mock.patch.object(E, 'ENV', candidate), mock.patch.object(E, 'CONTROL_ENV', E.supervisor_environment(foreign, candidate), create=True):
                with self.assertRaises(subprocess.CalledProcessError):
                    E.command(argv, supervisor=True)
        with self.assertRaisesRegex(RuntimeError, 'absent'):
            E.supervisor_environment({}, {})

    def test_retention_uses_existing_reason_and_does_not_infer_lost_ack(self):
        env = {'ZEO_BUILD_CLAIM_ID': 'PUBLIC_FIXTURE_ID', 'ZEO_BUILD_CLAIM_TOKEN': 'PUBLIC_FIXTURE_TOKEN'}
        reply = {'id': E.ORIGINAL, 'state': 'UNKNOWN_START', 'hold_reason': 'custody_unreconciled'}
        with mock.patch.object(E, 'CONTROL_ENV', env, create=True):
            with mock.patch.object(E.subprocess, 'run', return_value=subprocess.CompletedProcess([], 0, json.dumps(reply).encode(), b'')) as call:
                result = E.retain(time.monotonic() + 2, E.ORIGINAL)
                self.assertTrue(result['acknowledged'])
                self.assertEqual(call.call_args.args[0][-1], 'custody_unreconciled')
                self.assertIs(call.call_args.kwargs['env'], env)
            with mock.patch.object(E.subprocess, 'run', side_effect=subprocess.TimeoutExpired('fixture', .01)):
                result = E.retain(time.monotonic() + .1, E.ORIGINAL)
                self.assertFalse(result['acknowledged'])
                self.assertEqual(result['state'], 'UNKNOWN')
            with mock.patch.object(E.subprocess, 'run', return_value=subprocess.CompletedProcess([], 0, b'{}', b'')):
                self.assertFalse(E.retain(time.monotonic() + 1, E.ORIGINAL)['acknowledged'])


def witness(pid, ppid=0, sid=None, birth='1.000001'):
    return {'pid': pid, 'ppid': ppid, 'group': pid, 'session': sid or pid,
            'uid': os.getuid(), 'ruid': os.getuid(), 'birth': birth}


class CustodyControls(ControlsCase):
    def test_identity_unknown_stops_observation_and_cannot_signal(self):
        root = witness(12345)
        kernel = mock.Mock()
        kernel.identity.return_value = root
        kernel.world.side_effect = OSError('fixture observation unavailable')
        scope = G.Scope(kernel, 12345)
        with mock.patch.object(G.os, 'kill') as kill:
            with self.assertRaises(G.Unknown):
                scope.scan(time.monotonic() + 1)
            kernel.identity.return_value = None
            quiet, _ = scope.cleanup(time.monotonic() + .05)
            self.assertFalse(quiet)
            kill.assert_not_called()
        self.assertIsNotNone(scope.gap)

    def test_inventory_gap_attempts_only_known_matching_birth_and_stays_unknown(self):
        kernel = mock.Mock()
        kernel.identity.return_value = witness(12345)
        scope = G.Scope(kernel, 12345)
        kernel.world.side_effect = OSError('fixture inventory missing')
        def killed(pid, sig):
            self.assertEqual(pid, 12345)
            kernel.identity.return_value = None
        with mock.patch.object(G.os, 'kill', side_effect=killed) as kill:
            clean, signals = scope.cleanup(time.monotonic() + .2)
        self.assertFalse(clean)
        self.assertEqual(kill.call_count, 1)
        self.assertEqual(signals[0]['pid'],12345)
        self.assertIsNotNone(scope.gap)

    def test_resource_observation_gap_stays_unknown_after_quiescence(self):
        kernel = mock.Mock()
        kernel.identity.return_value = witness(12345)
        scope = G.Scope(kernel, 12345)
        scope.gap = 'RESOURCE_OBSERVATION_OR_LIMIT: fixture RSS unavailable'
        kernel.world.return_value = {}
        kernel.identity.return_value = None
        clean, signals = scope.cleanup(time.monotonic() + 1)
        self.assertFalse(clean)
        self.assertEqual(signals, [])
        self.assertIsNotNone(scope.gap)

    def test_reused_birth_is_unknown_before_signal(self):
        kernel = mock.Mock()
        kernel.identity.return_value = witness(12345)
        scope = G.Scope(kernel, 12345)
        kernel.world.return_value = {12345: witness(12345, birth='2.000002')}
        with mock.patch.object(G.os, 'kill') as kill:
            with self.assertRaisesRegex(G.Unknown, 'reused'):
                scope.scan(time.monotonic() + 1)
            kill.assert_not_called()

    def test_whole_rss_includes_supervisor_and_deduplicates_identity(self):
        kernel = mock.Mock()
        kernel.rss.side_effect = lambda p: {1: 400, 2: 500}[p['pid']]
        with tempfile.TemporaryDirectory(dir=HERE) as root:
            with self.assertRaisesRegex(RuntimeError, 'RSS'):
                G.budget(kernel, [witness(2)], [witness(1), witness(2)], root,
                         time.monotonic() + 1, 899, 1 << 20)
            result = G.budget(kernel, [witness(2)], [witness(1), witness(2)], root,
                              time.monotonic() + 1, 900, 1 << 20)
            self.assertEqual(result['rss_bytes'], 900)

    def test_scratch_counts_allocated_bytes_and_ignores_symlink_targets(self):
        # The link's target alone exceeds the limit; own files and link fit.
        # A follow-links mutant MUST fail this positive bounded-budget check.
        with tempfile.TemporaryDirectory(dir=HERE) as outer:
            base = pathlib.Path(outer)
            root = base / 'owned'
            root.mkdir()
            target = base / 'outside'
            target.mkdir()
            (target / 'large').write_bytes(b'x' * (2 << 20))
            (root / 'small').write_bytes(b'x' * 4096)
            (root / 'outside-link').symlink_to(target, target_is_directory=True)
            actual = G.disk_usage(root, time.monotonic() + 1, 256 << 10)
            self.assertLess(actual, 256 << 10)
            self.assertGreaterEqual(G.disk_usage(target, time.monotonic() + 1, 4 << 20), 2 << 20)
            with self.assertRaisesRegex(RuntimeError, 'scratch'):
                G.disk_usage(target, time.monotonic() + 1, 256 << 10)
            with self.assertRaises(G.Unknown):
                G.disk_usage(root, time.monotonic() - 1, 4 << 20)

    def test_multi_root_scratch_union_counts_internal_and_external_once(self):
        with tempfile.TemporaryDirectory(dir=HERE) as tmp:
            base = pathlib.Path(tmp)
            one = base/'external'; one.mkdir()
            two = base/'internal'; two.mkdir()
            (one/'bytes').write_bytes(b'x' * 65536)
            (two/'bytes').write_bytes(b'x' * 65536)
            one_size = G.disk_usage(one, time.monotonic()+1, 1<<20)
            stats = {}
            actual = G.disk_usage((one, two), time.monotonic()+1, 1<<20, stats)
            self.assertGreater(actual, one_size)
            self.assertEqual(stats['scratch_roots'], 2)
            self.assertEqual(G.disk_usage((one, one),time.monotonic()+1,1<<20),one_size)
            with self.assertRaisesRegex(RuntimeError, 'scratch'):
                G.disk_usage((one,two),time.monotonic()+1,one_size)
            with self.assertRaises(G.Unknown):
                G.disk_usage((one,base/'missing'),time.monotonic()+1,1<<20)

    def test_vanished_scratch_entry_does_not_latch_unknown(self):
        with tempfile.TemporaryDirectory(dir=HERE) as root:
            path=pathlib.Path(root)
            (path/'vanishing').write_bytes(b'fixture')
            original=G.os.lstat
            def disappearing(name):
                if str(name).endswith('/vanishing'): raise FileNotFoundError(name)
                return original(name)
            stats={}
            with mock.patch.object(G.os,'lstat',side_effect=disappearing):
                self.assertGreaterEqual(G.disk_usage(root,time.monotonic()+1,1<<20,stats),0)
            self.assertEqual(stats['scratch_entries_vanished'],1)
            self.assertLessEqual(stats['scratch_file_visits'],stats['scratch_visit_cap'])

    def test_scratch_walk_permission_error_cannot_fail_open(self):
        def walk(root, **kwargs):
            kwargs['onerror'](PermissionError('fixture unreadable directory'))
            return []
        with mock.patch.object(G.os,'walk',side_effect=walk):
            with self.assertRaises(G.Unknown):
                G.disk_usage(HERE,time.monotonic()+1,1<<20)

    def test_retention_ack_other_original_is_not_accepted(self):
        reply={'id':'OTHER_PUBLIC_FIXTURE','state':'UNKNOWN_START','hold_reason':'custody_unreconciled'}
        with mock.patch.object(E,'CONTROL_ENV',{},create=True), mock.patch.object(E.subprocess,'run',return_value=subprocess.CompletedProcess([],0,json.dumps(reply).encode(),b'')):
            self.assertFalse(E.retain(time.monotonic()+1,'ACTUAL_PUBLIC_FIXTURE')['acknowledged'])

    def test_actual_kernel_parent_and_detached_session_quiescence(self):
        kernel = G.Kernel()
        script = ('import subprocess,sys; '
                  'p=subprocess.Popen([sys.executable,"-I","-B","-c","import time;time.sleep(.4)"],start_new_session=True); '
                  'p.wait()')
        driver = 'import os,sys; assert sys.stdin.buffer.read(1)==b"x"; os.execve(sys.argv[1],sys.argv[1:],os.environ)'
        with tempfile.TemporaryDirectory(dir=HERE) as home:
            env = {'HOME': home, 'TMPDIR': home, 'PATH': '/usr/bin:/bin', 'LC_ALL': 'C'}
            child = subprocess.Popen([sys.executable, '-I', '-B', '-c', driver,
                                      sys.executable, '-I', '-B', '-c', script],
                                     env=env, stdin=subprocess.PIPE, start_new_session=True)
            scope = G.Scope(kernel, child.pid)
            child.stdin.write(b'x')
            child.stdin.close()
            end = time.monotonic() + 5
            try:
                while child.poll() is None and time.monotonic() < end:
                    scope.scan(end)
                    time.sleep(.01)
                child.wait(timeout=1)
                clean, signals = scope.cleanup(end)
                self.assertTrue(clean)
                self.assertEqual(signals, [])
                self.assertGreaterEqual(len(scope.known), 2)
                self.assertGreaterEqual(len(scope.sessions), 2)
                self.assertGreater(kernel.rss(kernel.identity(os.getpid())), 0)
            finally:
                if child.poll() is None:
                    scope.cleanup(time.monotonic() + 1)
                    child.wait(timeout=1)


class ReadonlyAndExpiry(ControlsCase):
    def test_source_precheck_uses_readonly_tree_query(self):
        metadata = {'config': {'sha256': 'PUBLIC_FIXTURE'}}
        with mock.patch.object(E, 'source_metadata', return_value=metadata), mock.patch.object(E, 'safe_git', side_effect=[E.HEAD.encode(), E.TREE.encode(), b'']) as call:
            self.assertEqual(E.source_binding()['tree'], E.TREE)
            self.assertIn('HEAD^{tree}', call.call_args_list[1].args[0])
            self.assertNotIn('write-tree', repr(call.call_args_list))

    def test_source_after_failure_and_mismatch_hold_even_after_make_zero(self):
        before = {'head': E.HEAD, 'tree': E.TREE, 'status': ''}
        for outcome in (OSError('fixture git failure'), dict(before, head='DIFFERENT'),
                        dict(before, git_metadata={'config': 'changed'})):
            result = {'retention_required': False, 'full_make_verify': 'PASS',
                      'steps': [{'exit': 0, 'quiescent': True}]}
            kwargs = {'side_effect': outcome} if isinstance(outcome, Exception) else {'return_value': outcome}
            with mock.patch.object(E, 'source_binding', **kwargs):
                with self.assertRaises(Exception):
                    E.verify_source_after(result, before)
            self.assertTrue(result['retention_required'])
            self.assertEqual(result['full_make_verify'], 'HELD')
            self.assertIn('source_after_error_type', result)
        result = {'retention_required': False}
        with mock.patch.object(E, 'source_binding', return_value=before):
            E.verify_source_after(result, before)
        self.assertFalse(result['retention_required'])
        result = {'retention_required': True}
        with mock.patch.object(E, 'source_binding', return_value=before):
            E.verify_source_after(result, before)
        self.assertTrue(result['retention_required'])

    def test_safe_git_refuses_filter_include_and_uses_fixed_readonly_options(self):
        for config in (b'filter.bad.clean', b'include.path', b'includeIf.gitdir.foo.path'):
            with mock.patch.object(E, 'command', return_value=config) as call:
                with self.assertRaisesRegex(RuntimeError, 'filter/include'):
                    E.safe_git(['status', '--porcelain'])
                self.assertEqual(call.call_count, 1)
        with mock.patch.object(E, 'command', side_effect=[b'core.repositoryformatversion', b'']) as call:
            E.safe_git(['status', '--porcelain'])
            args = call.call_args.args[0]
            self.assertIn('--no-optional-locks', args)
            self.assertIn('core.fsmonitor=false', args)
            self.assertIn('core.hooksPath=/dev/null', args)

    def test_metadata_hashes_config_info_hooks_and_rejects_symlinks(self):
        with tempfile.TemporaryDirectory(dir=HERE) as root:
            source = pathlib.Path(root)
            git = source / '.git'; git.mkdir()
            (git/'config').write_text('[core]\nrepositoryformatversion = 0\n')
            (git/'info').mkdir(); (git/'info/exclude').write_text('one')
            (git/'hooks').mkdir(); (git/'hooks/sample').write_text('public fixture')
            with mock.patch.object(E, 'SOURCE', source):
                first = E.source_metadata()
                (git/'info/exclude').write_text('two')
                self.assertNotEqual(E.source_metadata(), first)
                (git/'hooks/link').symlink_to(git/'config')
                with self.assertRaisesRegex(RuntimeError, 'symlink'):
                    E.source_metadata()

    def test_expired_original_cannot_reach_helper_or_candidate(self):
        with tempfile.TemporaryDirectory(dir=HERE) as root:
            intake = {'kind': 'SCHEDULER_ALLOCATED_CORE153', 'original': 'PUBLIC_FIXTURE_ORIGINAL',
                      'resources': E.RESOURCES, 'entry_sha256': E.digest(E.__file__),
                      'hard_end': '2026-10-19T00:00:00Z'}
            (pathlib.Path(root) / 'allocation.json').write_text(json.dumps(intake))
            with mock.patch.object(E, 'HERE', pathlib.Path(root)), mock.patch.object(E.os, 'getpgrp', return_value=os.getpid()), mock.patch.dict(E.os.environ, {'ZEO_BUILD_CLAIM_ID': 'PUBLIC_FIXTURE_ID', 'ZEO_BUILD_CLAIM_TOKEN': 'PUBLIC_FIXTURE_TOKEN'}), mock.patch.object(E, 'command') as call:
                with self.assertRaisesRegex(RuntimeError, 'does not fit'):
                    E.main()
                call.assert_not_called()

    def test_postlive_receipt_failure_main_retains_and_returns_three(self):
        public = {'ZEO_BUILD_CLAIM_ID':'PUBLIC_FIXTURE_ID', 'ZEO_BUILD_CLAIM_TOKEN':'PUBLIC_FIXTURE_TOKEN'}
        with mock.patch.object(E.os,'getpgrp',return_value=os.getpid()), mock.patch.dict(E.os.environ,public), mock.patch.object(E,'POSSIBLE_LIVE',True), mock.patch.object(E,'ORIGINAL','PUBLIC_FIXTURE_ID'), mock.patch.object(E,'CONTROL_READY') as ready, mock.patch.object(E,'execute',side_effect=OSError('fixture result write')), mock.patch.object(E,'retain',return_value={'state':'PUBLIC_FIXTURE_ACK'}) as retain:
            ready.is_set.return_value = True
            self.assertEqual(E.main(),3)
            retain.assert_called_once()
            self.assertEqual(retain.call_args.args[1],'PUBLIC_FIXTURE_ID')

    def test_actual_preflight_hang_returns_reserved_exit_three_within_outer_bound(self):
        # No real claim/helper; exercise only the subprocess's local exit fence.
        driver = ('import importlib.util,time,sys; '
                  's=importlib.util.spec_from_file_location("fixture",sys.argv[1]); '
                  'm=importlib.util.module_from_spec(s);s.loader.exec_module(m); '
                  'm.ENTERED=time.monotonic()-2693.8; '
                  'm.execute=lambda:time.sleep(10);m.main()')
        kernel = G.Kernel()
        env = {'PATH': '/usr/bin:/bin', 'HOME': str(HERE),
               'ZEO_BUILD_CLAIM_ID': 'PUBLIC_FIXTURE_ID',
               'ZEO_BUILD_CLAIM_TOKEN': 'PUBLIC_FIXTURE_TOKEN'}
        started = time.monotonic()
        child = subprocess.Popen([sys.executable, '-I', '-B', '-c', driver,
                                  str(HERE / 'core153-entry-v6.py')],
                                 env=env, start_new_session=True)
        scope = G.Scope(kernel, child.pid)
        try:
            child.wait(timeout=2)
            self.assertEqual(child.returncode, 3)
            self.assertLess(time.monotonic() - started, 2)
            clean, signals = scope.cleanup(time.monotonic() + 1)
            self.assertTrue(clean)
            self.assertEqual(signals, [])
        finally:
            if child.poll() is None:
                scope.cleanup(time.monotonic() + 1)
                child.wait(timeout=1)



class PostSpawnFailures(ControlsCase):
    def one_fault(self, stage):
        import types
        events = []
        state = {'live': False, 'quiet': False, 'writes': 0}
        class Pipe:
            closed = False
            def write(self, value):
                if stage == 'stdin_write': raise OSError('fixture')
            def close(self):
                if stage == 'stdin_close': raise OSError('fixture')
                self.closed = True
        class Log:
            def write(self, value):
                state['writes'] += 1
                if state['writes'] > 1:
                    self_check.assertTrue(state['quiet'])
                    events.append('footer_after_quiet')
                    if stage == 'log_write': raise OSError('fixture')
            def flush(self):
                if state['writes'] > 1 and stage == 'log_flush': raise OSError('fixture')
            def close(self):
                if stage == 'log_close' and state['quiet']: raise OSError('fixture')
        class LogPath:
            def open(self, mode): return Log()
            def stat(self):
                if stage == 'stat_live' and state['live']: raise OSError('fixture')
                if stage == 'stat_quiet' and state['quiet']: raise OSError('fixture')
                return types.SimpleNamespace(st_size=20)
        class Out:
            def __truediv__(self, unused): return self
            def open(self,*a,**k): return Log()
            def stat(self): return path.stat()
        class Child:
            pid = 12345
            stdin = Pipe()
            def poll(self): return None if state['live'] else 0
            def wait(self, timeout):
                self_check.assertTrue(state['quiet'])
                return 0
        class Scope:
            gap = None
            known = {12345: witness(12345)}
            def __init__(self, *args): pass
            def scan(self, deadline):
                if stage not in ['stdin_write','stdin_close','stat_live']:
                    state['live'] = False
                return []
            def cleanup(self, deadline):
                events.append('cleanup')
                state.update(live=False, quiet=True)
                return True, []
        self_check = self
        path = LogPath()
        out = Out()
        out.__class__.__truediv__ = lambda self, x: path if str(x).endswith('.log') else self
        child = Child()
        def spawn(*args, **kwargs):
            state['live'] = True
            events.append('spawn')
            self.assertTrue(result['retention_required'])
            return child
        def fake_digest(*args):
            self.assertTrue(state['quiet'])
            if stage == 'digest': raise OSError('fixture')
            return 'f'*64
        def budget(*args):
            if stage == 'budget_raises': raise G.Unknown('fixture RSS observation unavailable')
            return {}
        guard = types.SimpleNamespace(Scope=Scope, budget=budget, remaining=lambda *args: 1)
        result = {'steps': [], 'retention_required': False}
        with mock.patch.object(E, 'OUT', out), mock.patch.object(E.subprocess, 'Popen', side_effect=spawn), mock.patch.object(E, 'digest', side_effect=fake_digest):
            if stage == 'none':
                E.run_owned_step(guard, None, [], result, 'make-verify', ['/fixture'], time.monotonic()+2)
            else:
                with self.assertRaises(RuntimeError):
                    E.run_owned_step(guard, None, [], result, 'make-verify', ['/fixture'], time.monotonic()+2)
        self.assertIn('cleanup', events)
        self.assertEqual(result['steps'][0]['quiescent'], stage != 'budget_raises')
        self.assertEqual(result['retention_required'], stage != 'none')
        if stage != 'none': self.assertTrue(result['steps'][0]['errors'])
        if 'footer_after_quiet' in events: self.assertLess(events.index('cleanup'), events.index('footer_after_quiet'))
    def test_stdio_and_evidence_faults_never_skip_cleanup(self):
        for stage in ['stdin_write','stdin_close','stat_live','log_write','log_flush','log_close','digest','stat_quiet','budget_raises','none']:
            with self.subTest(stage=stage): self.one_fault(stage)

class ActualPostSpawnFailures(ControlsCase):
    def test_actual_owned_children_stdio_and_evidence_faults(self):
        for stage in ['stdin_close', 'stat_live', 'digest_quiet']:
            with self.subTest(stage=stage), tempfile.TemporaryDirectory(dir=HERE) as temp:
                root = pathlib.Path(temp)
                (root/'logs').mkdir()
                state = {'child':None, 'faulted':False}
                result = {'steps':[], 'retention_required':False}
                actual_popen = subprocess.Popen
                actual_stat = pathlib.Path.stat
                actual_digest = E.digest
                class FailClose:
                    def __init__(self, original): self.original=original
                    @property
                    def closed(self): return self.original.closed
                    def write(self,b): return self.original.write(b)
                    def close(self):
                        if not state['faulted']:
                            state['faulted']=True
                            raise OSError('fixture stdin close while actual bootstrap live')
                        return self.original.close()
                def spawn(*args,**kwargs):
                    self.assertTrue(result['retention_required'])
                    child=actual_popen(*args,**kwargs)
                    state['child']=child
                    if stage=='stdin_close': child.stdin=FailClose(child.stdin)
                    return child
                def stat(path,*args,**kwargs):
                    child=state['child']
                    if stage=='stat_live' and path.name=='make-verify.log' and child and child.poll() is None:
                        state['faulted']=True
                        raise OSError('fixture stat while actual child live')
                    return actual_stat(path,*args,**kwargs)
                def digest(path):
                    if stage=='digest_quiet':
                        self.assertIsNotNone(state['child'].poll())
                        state['faulted']=True
                        raise OSError('fixture evidence after positively quiet')
                    return actual_digest(path)
                env={'PATH':'/usr/bin:/bin','HOME':temp,'TMPDIR':temp,'LC_ALL':'C'}
                kernel=G.Kernel()
                owner=kernel.identity(os.getpid())
                with mock.patch.object(E,'OUT',root), mock.patch.object(E,'ENV',env), mock.patch.object(E,'digest',side_effect=digest), mock.patch.object(E.subprocess,'Popen',side_effect=spawn), mock.patch.object(pathlib.Path,'stat',stat):
                    with self.assertRaises(RuntimeError):
                        E.run_owned_step(G,kernel,[owner],result,'make-verify',
                                         [sys.executable,'-I','-B','-c', 'import time;time.sleep(3)' if stage=='stat_live' else 'import time;time.sleep(.2)'],
                                         time.monotonic()+5)
                self.assertTrue(state['faulted'])
                self.assertIsNotNone(state['child'].poll())
                self.assertTrue(result['steps'][0]['quiescent'])
                self.assertTrue(result['retention_required'])
                self.assertTrue(result['steps'][0]['errors'])


if __name__ == '__main__':
    unittest.main(verbosity=2)
