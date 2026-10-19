# sow: pomar-SOW-87
# Reviewable finite executor for the EXISTING Runtime logical original.
# Preparation is not admission: allocation.json must be received separately.
import datetime
import hashlib
import importlib.util
import json
import os
import pathlib
import re
import signal
import subprocess
import sys
import threading
import time

ENTERED = time.monotonic()
DEADLINE = ENTERED + 2580
HERE = pathlib.Path(__file__).resolve().parent
# Review successor only. No allocation is bundled; never replay the finished job.
SOURCE = pathlib.Path('/Volumes/ZeoWork02/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/heavy-work-20261017/zeocore153-postboot-20261019/source')
OUT = HERE / 'run-result'
LOCKED_ENV = SOURCE.parent / 'result/work/source-2117932961/venv'
INTERNAL_ROOT = pathlib.Path('/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/track3-core153-internal-20261019')
PANDOC = '/Volumes/ZeoWork02/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/heavy-work-20261017/track3-pandoc311-20261019/pandoc-3.11'
PANDOC_SHA256 = 'a6f7e009fa9f4b9c8302fbf88b4c9be4800b0f038bdd2288431fda669b15566e'
ORIGINAL = None
HEAD = '155d8b9a968b0e5ba9c42a09fd72ec9cba4b0540'
TREE = 'e4e15ec9b81875d0c358cd36851ffe7786156cd2'
RESOURCES = {'cpu': 2, 'memory_bytes': 8589934592, 'scratch_bytes': 8589934592}
HELPER = pathlib.Path('/Users/Shared/zeo-build-admission-20261016/zeo-build-admission-26d1e7eb07c9a6ae')
HELPER_ROOT = str(HELPER.parent)
PYTHON = '/opt/homebrew/Cellar/python@3.14/3.14.6/Frameworks/Python.framework/Versions/3.14/bin/python3.14'
MAKE = '/Users/Shared/zeo-build-tools-20261016/gmake-4.4.1'
UV = '/opt/homebrew/Cellar/uv/0.9.16/bin/uv'
GUARD = HERE / 'core153-custody-v4.py'
ABORT = False
POSSIBLE_LIVE = False
CLAIM_KEYS = ('ZEO_BUILD_CLAIM_ID', 'ZEO_BUILD_CLAIM_TOKEN')
CONTROL_READY = threading.Event()


def digest(path):
    return hashlib.sha256(pathlib.Path(path).read_bytes()).hexdigest()


def utc():
    return datetime.datetime.now(datetime.timezone.utc)


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def supervisor_environment(inherited, candidate):
    """Only the genuine inherited context crosses into helper control calls."""
    if any(not inherited.get(k) for k in CLAIM_KEYS):
        raise RuntimeError('actual inherited claim context absent')
    out = dict(candidate, **{k: inherited[k] for k in CLAIM_KEYS})
    out['PATH'] = '/usr/bin:/bin:/usr/sbin:/sbin'
    if inherited.get('ZEO_BUILD_SOCKET'):
        require(inherited['ZEO_BUILD_SOCKET'] == HELPER_ROOT + '/control.sock',
                'inherited helper socket differs from fixed owner root')
        out['ZEO_BUILD_SOCKET'] = inherited['ZEO_BUILD_SOCKET']
    return out


def command(argv, supervisor=False):
    remaining = DEADLINE - time.monotonic()
    require(remaining > 0 and not ABORT, 'finite execution window exhausted')
    return subprocess.check_output(argv, timeout=min(12, remaining),
                                   env=CONTROL_ENV if supervisor else ENV)


def retain(deadline, original):
    """A reply is not called durable retention unless its actual state agrees."""
    result = {'state': 'UNKNOWN', 'acknowledged': False}
    try:
        seconds = min(4, deadline - time.monotonic())
        require(seconds > 0, 'no retention acknowledgment window remains')
        call = subprocess.run([str(HELPER), 'retain', '--root', HELPER_ROOT,
                               '--reason', 'custody_unreconciled'], env=CONTROL_ENV,
                              capture_output=True, timeout=seconds)
        result.update(exit=call.returncode, reply_bytes=len(call.stdout),
                      reply_sha256=hashlib.sha256(call.stdout).hexdigest(),
                      stderr_sha256=hashlib.sha256(call.stderr).hexdigest())
        if len(call.stdout) > 65536:
            raise RuntimeError('retention reply exceeds control bound')
        reply = json.loads(call.stdout)
        # Unknown schema is explicitly not an acknowledgment. Never echo a token.
        row = reply.get('claim', reply)
        result['acknowledged'] = (call.returncode == 0 and row.get('id') == original
                                  and row.get('state') == 'UNKNOWN_START'
                                  and row.get('hold_reason') == 'custody_unreconciled')
        result['state'] = 'ACKNOWLEDGED_RETAINED' if result['acknowledged'] else 'UNKNOWN_ACK'
    except Exception as exc:
        result['error_type'] = type(exc).__name__  # no inherited context/argv echo
    return result


def interrupted(signum, frame):
    global ABORT
    ABORT = True


ENV = {'PATH': str(SOURCE.parent / 'tools') + ':/usr/bin:/bin:/usr/sbin:/sbin', 'LANG': 'C', 'LC_ALL': 'C', 'TZ': 'UTC',
       'HOME': str(OUT / 'home'), 'TMPDIR': str(OUT / 'tmp') + '/',
       'XDG_CONFIG_HOME': str(OUT / 'config'), 'XDG_CACHE_HOME': str(OUT / 'cache'),
       'XDG_DATA_HOME': str(OUT / 'data'), 'CFFIXED_USER_HOME': str(OUT / 'home'),
       'SWIFTPM_MODULECACHE_OVERRIDE': str(OUT / 'cache/swift'),
       'CLANG_MODULE_CACHE_PATH': str(OUT / 'cache/clang'),
       'GIT_CONFIG_NOSYSTEM': '1', 'GIT_CONFIG_GLOBAL': '/dev/null',
       'GIT_ATTR_NOSYSTEM': '1', 'GIT_TERMINAL_PROMPT': '0', 'SDKROOT': '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk',
       'DEVELOPER_DIR': '/Library/Developer/CommandLineTools',
       'ZEO_WORK_DIR': str(OUT / 'work'), 'UV_CACHE_DIR': str(OUT / 'cache/uv'),
       'UV_PYTHON': PYTHON, 'UV_PYTHON_DOWNLOADS': 'never', 'UV_NO_CONFIG': '1',
       'MAKE': MAKE, 'TERM': 'dumb', 'NO_COLOR': '1', 'PYTHONNOUSERSITE': '1'}


# Exact comparison recipe: small security-sensitive scratch stays under safe
# internal ancestors; reproducible environments/cache and logs remain external.
ENV.update(PATH=str(HERE / 'tools') + ':/usr/bin:/bin:/usr/sbin:/sbin',
           HOME=str(INTERNAL_ROOT / 'home'), TMPDIR=str(INTERNAL_ROOT / 'tmp') + '/',
           XDG_CONFIG_HOME=str(INTERNAL_ROOT / 'config'),
           XDG_DATA_HOME=str(INTERNAL_ROOT / 'data'),
           CFFIXED_USER_HOME=str(INTERNAL_ROOT / 'home'),
           ZEO_WORK_DIR=str(HERE / 'work'), UV_CACHE_DIR=str(HERE / 'dependency-cache/uv'))


def source_metadata():
    """Read only public repository control metadata; never return config contents."""
    gitdir = SOURCE / '.git'
    require(gitdir.is_dir() and not gitdir.is_symlink(), 'standalone .git directory required')
    out = {}
    count = 0
    for item in (gitdir / 'config', gitdir / 'info', gitdir / 'hooks'):
        paths = [item]
        if item.is_dir() and not item.is_symlink():
            for parent, dirs, files in os.walk(item, followlinks=False,
                                               onerror=lambda exc: (_ for _ in ()).throw(exc)):
                paths.extend(pathlib.Path(parent) / n for n in dirs + files)
        for path in paths:
            count += 1
            require(count <= 10000, 'repository metadata inventory too large')
            try:
                st = path.lstat()
            except FileNotFoundError:
                require(path == item, 'metadata vanished during inventory')
                out[str(path.relative_to(gitdir))] = {'absent': True}
                continue
            require(not path.is_symlink(), 'repository metadata symlink refused')
            key = str(path.relative_to(gitdir))
            if path.is_dir():
                out[key] = {'kind': 'directory', 'mode': st.st_mode & 0o7777}
            else:
                require(__import__('stat').S_ISREG(st.st_mode) and st.st_size <= 1048576,
                        'repository metadata must be bounded regular files')
                out[key] = {'kind': 'file', 'mode': st.st_mode & 0o7777,
                            'bytes': st.st_size, 'sha256': digest(path)}
    return out


def safe_git(args):
    # Local config is data for this probe, never authority to launch helpers.
    # No system/global config, includes, fsmonitor, hooks, external diff or filters.
    argv = ['/usr/bin/git', '--no-optional-locks', '-c', 'core.fsmonitor=false',
            '-c', 'core.hooksPath=/dev/null', '-c', 'diff.external=',
            '-c', 'core.untrackedCache=false', '-C', str(SOURCE)]
    if args[0] != 'config':
        names = command(argv + ['config', '--local', '--no-includes', '--name-only', '--list']).decode().splitlines()
        require(not any(n.lower().startswith(('filter.', 'include.', 'includeif.')) for n in names),
                'filter/include config not admitted for read-only source receipt')
    return command(argv + args)


def source_binding():
    metadata = source_metadata()
    binding = {name: safe_git(args).decode().strip()
               for name, args in [('head', ['rev-parse', 'HEAD']),
                                  ('tree', ['rev-parse', 'HEAD^{tree}']),
                                  ('status', ['status', '--porcelain', '--untracked-files=all'])]}
    require(source_metadata() == metadata, 'metadata changed during source receipt')
    binding['git_metadata'] = metadata
    return binding


def verify_source_after(result, before):
    # Required post-execution receipt: any observation failure/mismatch is HELD,
    # even after positively quiet make exit 0. Never release as ordinary exit 2.
    already_held = result['retention_required']
    result['retention_required'] = True
    try:
        result['source_after'] = source_binding()
        require(result['source_after'] == before, 'source changed')
    except Exception as exc:
        result['source_after_error_type'] = type(exc).__name__
        result['full_make_verify'] = 'HELD'
        raise
    result['retention_required'] = already_held


def run_owned_step(guard, kernel, supervisors, result, name, argv, cleanup_end):
    """Possible-live latch precedes spawn; cleanup never depends on evidence IO."""
    global POSSIBLE_LIVE
    require(time.monotonic() < DEADLINE and not ABORT, 'finite execution window exhausted')
    row = {'name': name, 'argv': argv, 'started': utc().isoformat(),
           'quiescent': False, 'cleanup_signals': [], 'survivors': [], 'errors': []}
    result['steps'].append(row)
    logpath = OUT / 'logs' / (name + '.log')
    log = None
    child = None
    scope = None
    clean = False
    live = []
    timed_out = False
    evidence_ok = False
    def fault(stage, exc):
        if POSSIBLE_LIVE:
            result['retention_required'] = True
        row['errors'].append({'stage': stage, 'type': type(exc).__name__})
    try:
        # Everything before Popen is pre-start. Once attempted, uncertainty stays
        # held until independently proved quiet, including spawn/stdio failures.
        log = logpath.open('x')
        log.write('head: ' + HEAD + '\n')
        log.flush()
        driver = 'import os,sys; assert sys.stdin.buffer.read(1)==b"x"; os.execve(sys.argv[1],sys.argv[1:],os.environ)'
        POSSIBLE_LIVE = True
        result['retention_required'] = True
        child = subprocess.Popen([PYTHON, '-I', '-B', '-c', driver, *argv], cwd=SOURCE,
                                 env=ENV, stdin=subprocess.PIPE, stdout=log, stderr=log,
                                 start_new_session=True)
        try:
            scope = guard.Scope(kernel, child.pid)
            child.stdin.write(b'x')
            child.stdin.close()
            while child.poll() is None and time.monotonic() < DEADLINE and not ABORT:
                live = scope.scan(DEADLINE)
                try:
                    row['last_budget'] = guard.budget(
                        kernel, live, supervisors, (HERE, SOURCE, LOCKED_ENV, INTERNAL_ROOT, pathlib.Path(PANDOC).parent), DEADLINE,
                        RESOURCES['memory_bytes'], RESOURCES['scratch_bytes'])
                except Exception as exc:
                    scope.gap = 'RESOURCE_OBSERVATION_OR_LIMIT: ' + type(exc).__name__
                    raise
                if logpath.stat().st_size > 16 << 20:
                    raise RuntimeError('complete log exceeds16MiB task bound')
                time.sleep(.5)
            timed_out = child.poll() is None
        except Exception as exc:
            fault('live_step', exc)
        finally:
            # No log formatting, hashing, stat or fallible pipe close precedes
            # this cleanup. A bootstrap still waiting for input is owned too.
            if scope is not None:
                try:
                    clean, row['cleanup_signals'] = scope.cleanup(cleanup_end)
                    child.wait(timeout=guard.remaining(cleanup_end, 5))
                    live = scope.scan(cleanup_end)
                    clean = clean and not live and not scope.gap
                except Exception as exc:
                    clean = False
                    fault('cleanup', exc)
                row['unresolved'] = scope.gap
                row['owned_births'] = list(scope.known.values())
            else:
                fault('custody', RuntimeError('root identity not proved; no PID signal'))
            row['quiescent'] = bool(clean)
            row['survivors'] = live
            result['retention_required'] = not clean or bool(row['errors'])
            # Closing can raise. It cannot skip cleanup, which is already done.
            try:
                if child.stdin and not child.stdin.closed:
                    child.stdin.close()
            except Exception as exc:
                fault('stdin_close_after_cleanup', exc)
            row['exit'] = child.poll()
            row['deadline_or_interrupt'] = timed_out or ABORT
        # Footer is evidence of the final actual exit AFTER native family closure.
        if row['quiescent']:
            log.write('exit: ' + str(row['exit']) + '\n')
            log.flush()
            log.close()
            log = None
            row['log_sha256'] = digest(logpath)
            row['log_bytes'] = logpath.stat().st_size
            evidence_ok = True
    except Exception as exc:
        fault('evidence_or_spawn', exc)
    finally:
        # This close is after cleanup if any child was started. No unbounded
        # observation is performed on a foreign PID, even on a failed spawn.
        if log is not None:
            try:
                log.close()
            except Exception as exc:
                fault('log_close_after_cleanup', exc)
        row['ended'] = utc().isoformat()
        row['evidence_complete'] = evidence_ok
    require(row['quiescent'] and not timed_out and not ABORT
            and row.get('exit') == 0 and evidence_ok and not row['errors'], name + ' failed/held')


def execute():
    global CONTROL_ENV, ORIGINAL
    os.umask(0o077)
    require(os.getuid() == os.geteuid() == 503 and os.getpid() == os.getpgrp(), 'owner503 private session required')
    intake = json.loads((HERE / 'allocation.json').read_text())
    require(intake['kind'] == 'SCHEDULER_ALLOCATED_CORE153', 'not Scheduler actual allocation')
    ORIGINAL = intake['original']
    require(isinstance(ORIGINAL, str) and len(ORIGINAL) <= 180, 'missing actual original')
    require(intake['resources'] == RESOURCES, 'wrong allocated resources')
    require(intake['entry_sha256'] == digest(__file__), 'entry changed')
    end = datetime.datetime.fromisoformat(intake['hard_end'].replace('Z', '+00:00'))
    require((end - utc()).total_seconds() >= 2700, 'whole finite job does not fit allocation')
    CONTROL_ENV = supervisor_environment(os.environ, ENV)
    require(digest(HELPER) == '26d1e7eb07c9a6aefd482793945816da7f1e2f062b8ed49c493d4be4f5f4420b', 'helper changed')
    CONTROL_READY.set()
    require(digest(PYTHON) == '4f00ea2ad53d62437a6a3946b73c73614a97e8accdc5b96dc095ea1a0d9c6a56', 'Python changed')
    require(digest(MAKE) == '12a51e784b90bd1aa2e9c207e3dfd6fc6390771c331ff03c073bd16950d5fdfd', 'make changed')
    require(digest(PANDOC) == PANDOC_SHA256, 'qualified Pandoc changed')
    require(command([PANDOC, '--version']).startswith(b'pandoc 3.11\n'), 'not qualified Pandoc3.11')
    require(digest(UV) == '2df048afc190d0523724ed1a8a7593c912d138345e18407bb23ade83e1752bc8', 'uv changed')
    require(digest(GUARD) == intake['guard_sha256'], 'guard changed')
    held = json.loads(command([str(HELPER), 'verify-held', '--root', HELPER_ROOT,
                             '--cpu', '2', '--memory', '8589934592', '--scratch', '8589934592'], supervisor=True))
    expected_argv = [PYTHON, '-I', '-B', str(pathlib.Path(__file__).resolve())]
    expected_command = hashlib.sha256(json.dumps(expected_argv, separators=(',', ':')).encode()).hexdigest()
    require(held['id'] == ORIGINAL and held['seat'] == 'pomar' and held['uid'] == 503 and held['sow'] == 'pomar-SOW-87'
            and held['state'] == 'RUNNING' and held['process_group'] == os.getpid()
            and held['resources'] == RESOURCES and held['command_sha256'] == expected_command
            and not held.get('hold_reason'), 'not actual original owner-held claim')
    before = source_binding()
    require({k: before[k] for k in ('head', 'tree', 'status')} ==
            {'head': HEAD, 'tree': TREE, 'status': ''}, 'source not exact clean Core153')
    require(os.statvfs(OUT.parent).f_bavail * os.statvfs(OUT.parent).f_frsize > 4 << 30, 'disk floor')
    OUT.mkdir(mode=0o700)  # Original is once-only, including failed prior entries.
    for name in ['cache', 'logs']:
        (OUT / name).mkdir(mode=0o700)
    spec = importlib.util.spec_from_file_location('p87_guard', GUARD)
    guard = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(guard)
    kernel = guard.Kernel()
    supervisor = kernel.identity(os.getpid())
    require(supervisor is not None, 'supervisor kernel identity missing')
    supervisors = [supervisor]
    cursor = supervisor
    for _ in range(16):
        if cursor['pid'] == held['pid']:
            break
        cursor = kernel.identity(cursor['ppid'])
        require(cursor is not None and cursor['uid'] == cursor['ruid'] == 503,
                'actual claim-client ancestor identity not proved')
        supervisors.append(cursor)
    require(cursor['pid'] == held['pid'], 'claim client not in bounded supervisor ancestry')
    cleanup_end = ENTERED + 2670
    margin_end = ENTERED + 2700
    for sig in (signal.SIGINT, signal.SIGHUP, signal.SIGTERM):
        signal.signal(sig, interrupted)
    result = {'sow': 'pomar-SOW-87', 'original': ORIGINAL, 'started': utc().isoformat(),
              'entry_sha256': digest(__file__), 'source_before': before, 'steps': [], 'exit': 2,
              'full_make_verify': 'NOT_RUN', 'vm_service_model': 'NOT_STARTED',
              'production_EINTR_branch': 'NOT_COVERED', 'cross_stage_deadline': 'INCONCLUSIVE',
              'mutation': 'NOT_APPLIED', 'retention_required': False,
              'limitations': ['Native custody is observed at >=0.5s polling; fork/setsid/exit escape is not excluded',
                              'Same-UID candidate may inspect supervisor procargs/claim context; not hostile-code isolation',
                              'RSS and visible allocated scratch are sampled, not OS-enforced quotas',
                              'Pin ancestor modes/control-call rehash not fully qualified; no privileged service adoption',
                              'Tracked source binding does not by itself prove ignored-file or index-flag closure',
                              'Candidate tools/ PATH contains unhashed lookup targets; not a closed toolchain or trusted producer',
                              'Pinned Python is the bootstrap launcher only; execve replaces it with the actual make command, so interpreter pin is not command custody proof']} 

    try:
        top = command(['/usr/bin/top', '-l', '2', '-n', '0', '-s', '1']).decode()
        idle_matches = re.findall(r'CPU usage:.*?([0-9.]+)% idle', top)
        require(bool(idle_matches), 'actual CPU idle observation unavailable')
        logical = int(command(['/usr/sbin/sysctl', '-n', 'hw.logicalcpu']))
        pressure = int(command(['/usr/sbin/sysctl', '-n', 'kern.memorystatus_level']))
        idle_cores = logical * float(idle_matches[-1]) / 100
        result['actual_start'] = {'at': utc().isoformat(), 'top_raw': top,
                                  'logical_cpu': logical, 'idle_cores': idle_cores,
                                  'kern_memorystatus_level': pressure,
                                  'policy': 'idle_cpu_sufficient_and_kernel_level_above10'}
        require(idle_cores >= 2 and pressure > 10, 'actual operator-policy resource check refused')
        run_owned_step(guard, kernel, supervisors, result, 'make-verify',
                       [MAKE, '--no-print-directory', '-j1', 'verify'], cleanup_end)
        result['full_make_verify'] = 'PASS'
        verify_source_after(result, before)
        result['exit'] = 0
    except Exception as exc:
        result['error'] = str(exc)
        if result['steps'] and result['steps'][-1].get('exit') is not None:
            result['full_make_verify'] = 'HELD' if result['retention_required'] else 'FAILED'
        if result['steps'] and isinstance(result['steps'][-1].get('exit'), int):
            result['exit'] = result['steps'][-1]['exit'] or 2
    finally:
        if result['steps'] and 'source_after' not in result and 'source_after_error_type' not in result:
            try:
                verify_source_after(result, before)
            except Exception as exc:
                result['source_after_error_type'] = type(exc).__name__
                result['full_make_verify'] = 'HELD'
        if result['retention_required']:
            # Returning nonzero alone must not release an uncertain native claim.
            try:
                result['retention'] = retain(margin_end - 1, ORIGINAL)
            except Exception as exc:
                result['claim_retain_error'] = str(exc)
        result['ended'] = utc().isoformat()
        result['elapsed_s'] = time.monotonic() - ENTERED
        with (OUT / 'result.json').open('x') as out:
            json.dump(result, out, indent=2)
            out.write('\n')
    return 3 if result['retention_required'] else result['exit']


def main():
    """Absolute outer bound begins BEFORE intake/hash/source/tool preflight."""
    global CONTROL_ENV
    require(os.getuid() == os.geteuid() == 503 and os.getpid() == os.getpgrp(),
            'owner503 private session required')
    CONTROL_ENV = supervisor_environment(os.environ, ENV)
    closed = threading.Event()
    margin_end = ENTERED + 2700

    def outer_watchdog():
        if not closed.wait(max(0, margin_end - 6 - time.monotonic())):
            if CONTROL_READY.is_set():
                retain(margin_end - 1, ORIGINAL)
            # Before helper hash validation, do not call unverified code.
            # Actual installed broker exit3 stickiness is independently mapped.
            os._exit(3)

    threading.Thread(target=outer_watchdog, daemon=True).start()
    try:
        return execute()
    except Exception:
        if POSSIBLE_LIVE:
            if CONTROL_READY.is_set() and ORIGINAL is not None:
                retain(margin_end - 1, ORIGINAL)
            return 3
        raise
    finally:
        closed.set()


if __name__ == '__main__':
    sys.exit(main())
