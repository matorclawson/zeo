# sow: pomar-SOW-87
# Task-local e667 qualification controls. No VM/service/production authority.
import ctypes
import errno
import hashlib
import importlib.util
import os
import pathlib
import signal
import time

KERNEL = '/Users/Shared/zeo-build-tools-20261016/darwin-process-identity-v1.py'
KERNEL_SHA = '6ca85a6242e586f04d15fd42609c08cff3adf8432e6efcc8877c36e5d99cb9e0'


class Unknown(RuntimeError):
    pass


def remaining(deadline, maximum):
    value = min(maximum, deadline - time.monotonic())
    if value <= 0:
        raise Unknown('absolute control deadline exhausted')
    return value


class TaskInfo(ctypes.Structure):
    # ENG SDK sys/proc_info.h struct proc_taskinfo, 96 bytes.
    _fields_ = [('v' + str(i), ctypes.c_uint64) for i in range(6)] + [
        ('i' + str(i), ctypes.c_int32) for i in range(12)]


class Kernel:
    def __init__(self):
        if hashlib.sha256(pathlib.Path(KERNEL).read_bytes()).hexdigest() != KERNEL_SHA:
            raise Unknown('public identity source changed')
        spec = importlib.util.spec_from_file_location('e667_kernel', KERNEL)
        self.reader = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(self.reader)
        self.lib = self.reader.lib
        self.lib.proc_listpids.argtypes = [ctypes.c_uint32, ctypes.c_uint32, ctypes.c_void_p, ctypes.c_int]
        self.lib.proc_listpids.restype = ctypes.c_int
        if ctypes.sizeof(TaskInfo) != 96:
            raise Unknown('unexpected taskinfo ABI')

    def identity(self, pid):
        item = self.reader.identity(pid)
        if item is None:
            return None
        try:
            sid = os.getsid(pid)
        except ProcessLookupError:
            return None
        return dict(item, session=sid)

    def world(self, deadline):
        remaining(deadline, 1)
        need = self.lib.proc_listpids(4, os.getuid(), None, 0)  # PROC_UID_ONLY=4
        if need <= 0 or need > 65536:
            raise Unknown('own-UID PID inventory unavailable or oversized')
        values = (ctypes.c_int * (need // 4 + 128))()
        size = ctypes.sizeof(values)
        count = self.lib.proc_listpids(4, os.getuid(), values, size)
        if count <= 0 or count >= size or count % 4:
            raise Unknown('own-UID PID inventory truncated')
        out = {}
        for pid in values[:count // 4]:
            remaining(deadline, 1)
            if pid <= 0:
                continue
            item = self.identity(pid)
            if item is not None:
                if item['uid'] != item['ruid'] or item['uid'] != os.getuid():
                    continue
                out[pid] = item
        return out

    def rss(self, witness):
        before = self.identity(witness['pid'])
        if before is None:
            return 0
        if not same(before, witness):
            raise Unknown('RSS PID birth changed')
        info = TaskInfo()
        n = self.lib.proc_pidinfo(witness['pid'], 4, 0, ctypes.byref(info), ctypes.sizeof(info))
        after = self.identity(witness['pid'])
        if after is None:
            return 0
        if n != ctypes.sizeof(info) or not same(before, after):
            raise Unknown('RSS observation unavailable or identity raced')
        return info.v1  # pti_resident_size


def same(a, b):
    return all(a.get(k) == b.get(k) for k in ('pid', 'uid', 'ruid', 'birth'))


class Scope:
    def __init__(self, kernel, root_pid):
        self.kernel = kernel
        self.root = kernel.identity(root_pid)
        if not self.root or self.root['uid'] != os.getuid() or self.root['session'] != root_pid:
            raise Unknown('private owned child session not established')
        self.known = {root_pid: self.root}
        self.sessions = {root_pid: self.root}
        self.gap = None

    def scan(self, deadline):
        try:
            world = self.kernel.world(deadline)
            for pid, old in self.known.items():
                if pid in world and not same(old, world[pid]):
                    raise Unknown('known PID reused')
                if pid not in world and self.kernel.identity(pid) is not None:
                    raise Unknown('known PID absent from current inventory but not departed')
            for sid, anchor in self.sessions.items():
                if anchor['pid'] in world and not same(anchor, world[anchor['pid']]):
                    raise Unknown('session leader birth reused')
            owned = {pid for pid, old in self.known.items() if pid in world and same(old, world[pid])}
            changed = True
            while changed:
                remaining(deadline, 1)
                changed = False
                for pid, item in world.items():
                    if pid not in owned and (item['ppid'] in owned or item['session'] in self.sessions):
                        owned.add(pid)
                        changed = True
                    if pid in owned:
                        self.known[pid] = item
                        if item['session'] not in self.sessions:
                            leader = world.get(item['session'])
                            if leader is None:
                                raise Unknown('new private session lacks observed leader')
                            self.sessions[item['session']] = leader
            return [world[pid] for pid in sorted(owned)]
        except Exception as exc:
            self.gap = str(exc)
            raise Unknown(str(exc)) from exc

    def cleanup(self, deadline):
        signals = []
        for sig in (signal.SIGTERM, signal.SIGKILL):
            phase_end = min(deadline, time.monotonic() + 2)
            while time.monotonic() < phase_end:
                try:
                    live = self.scan(deadline)
                except Exception:
                    # Inventory gaps remain sticky UNKNOWN. Still attempt bounded
                    # cleanup ONLY of previously witnessed same-birth own targets.
                    live = []
                    for witness in list(self.known.values()):
                        remaining(deadline, 1)
                        try:
                            now = self.kernel.identity(witness['pid'])
                        except Exception:
                            continue
                        if now is not None and same(now, witness):
                            live.append(witness)
                if not live:
                    return not self.gap, signals
                for witness in live:
                    remaining(deadline, 1)
                    try:
                        now = self.kernel.identity(witness['pid'])
                    except Exception:
                        self.gap = self.gap or 'cleanup identity unavailable'
                        continue
                    if now is not None and same(now, witness):
                        try:
                            os.kill(witness['pid'], sig)
                            if len(signals) < 4096:
                                signals.append({'pid': witness['pid'], 'birth': witness['birth'],
                                                'signal': signal.Signals(sig).name})
                        except ProcessLookupError:
                            pass
                delay = phase_end - time.monotonic()
                if delay > 0:
                    time.sleep(min(.02, delay))
        try:
            return not self.scan(deadline) and not self.gap, signals
        except Exception:
            return False, signals


def disk_usage(root, deadline, maximum, stats=None):
    """Sampled allocated visible bytes; vanished files are not uncertainty."""
    total = 0
    visited = 0
    missing = 0
    def walk_error(exc):
        if isinstance(exc, FileNotFoundError):
            return
        raise Unknown('scratch directory observation unavailable') from exc
    roots = list(root) if isinstance(root, (tuple, list)) else [root]
    if not roots or len(roots) > 8:
        raise Unknown('scratch root count invalid')
    seen = set()
    for root in roots:
        if pathlib.Path(root).is_symlink() or not pathlib.Path(root).is_dir():
            raise Unknown('scratch root absent or symlink')
        for parent, directories, files in os.walk(root, followlinks=False, onerror=walk_error):
            remaining(deadline, 1)
            directories[:] = [n for n in directories if not os.path.islink(os.path.join(parent, n))]
            for name in ['.'] + files:
                remaining(deadline, 1)
                visited += 1
                if visited > 100000:
                    raise Unknown('scratch inventory exceeds bounded visit count')
                try:
                    item = os.lstat(os.path.join(parent, name))
                    blocks = item.st_blocks
                except FileNotFoundError:
                    missing += 1
                    continue
                except OSError as exc:
                    raise Unknown('scratch entry observation unavailable') from exc
                identity = (item.st_dev, item.st_ino)
                if identity in seen:
                    continue
                seen.add(identity)
                total += blocks * 512
                if total > maximum:
                    raise RuntimeError('whole-job scratch ceiling exceeded')
    if stats is not None:
        stats.update(scratch_file_visits=visited, scratch_visit_cap=100000,
                     scratch_entries_vanished=missing, scratch_roots=len(roots))
    return total


def budget(kernel, live, supervisors, root, deadline, memory_max, scratch_max):
    all_owned = {p['pid']: p for p in supervisors + live}
    rss = sum(kernel.rss(p) for p in all_owned.values())
    if rss > memory_max:
        raise RuntimeError('whole-job RSS ceiling exceeded')
    stats = {}
    scratch = disk_usage(root, deadline, scratch_max, stats)
    return dict(stats, rss_bytes=rss, scratch_allocated_bytes=scratch)
