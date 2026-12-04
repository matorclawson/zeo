#!/usr/bin/env python3
# Reviewer layout delete proposal, copied from Do 621 template; zero admitted JUNK targets.
# Preflight ALL targets first (exact inode, file list with sizes, no symlink at the top, no process cwd inside); if any differs, delete nothing.
import os, sys, hashlib, shutil, subprocess

C = '/Volumes/AIPEMedia1/code'
PINS = []

if not PINS:
    print('STOP: no JUNK targets admitted; GOLD-FIRST receiving and idle reseat pending; nothing deleted')
    sys.exit(1)

def manifest(p):
    rows = []
    for root, dirs, files in os.walk(p):
        dirs.sort()
        for f in sorted(files):
            fp = os.path.join(root, f)
            rows.append('%s %d' % (os.path.relpath(fp, p), os.lstat(fp).st_size))
    return len(rows), hashlib.sha256('\n'.join(rows).encode()).hexdigest()

def cwd_users(paths):
    try:
        out = subprocess.run(['lsof', '-d', 'cwd', '-Fn'], capture_output=True, text=True, timeout=60).stdout
    except Exception:
        return None
    hits = []
    for line in out.splitlines():
        if line.startswith('n'):
            for p in paths:
                if line[1:] == p or line[1:].startswith(p + '/'):
                    hits.append(p)
    return hits

paths = [os.path.join(C, t) for t, _, _, _ in PINS]
bad = []
for (t, ino, n, m), p in zip(PINS, paths):
    try:
        st = os.lstat(p)
    except FileNotFoundError:
        bad.append(t + ': missing')
        continue
    import stat
    if stat.S_ISLNK(st.st_mode) or not stat.S_ISDIR(st.st_mode):
        bad.append(t + ': not a plain directory')
        continue
    if st.st_ino != ino:
        bad.append(t + ': inode changed')
        continue
    gn, gm = manifest(p)
    if gn != n or gm != m:
        bad.append(t + ': contents changed (%d files)' % gn)
users = cwd_users(paths)
if users is None:
    bad.append('could not check running processes')
elif users:
    bad.append('a process works inside: ' + ', '.join(sorted(set(users))))
if bad:
    print('Do 621: STOPPED, nothing deleted: ' + '; '.join(bad))
    sys.exit(1)

done = []
for (t, _, _, _), p in zip(PINS, paths):
    shutil.rmtree(p)
    done.append(t)
left = [t for (t, _, _, _), p in zip(PINS, paths) if os.path.lexists(p)]
if left:
    print('Do 621: PARTIAL: still present: ' + ', '.join(left))
    sys.exit(2)
print('Reviewer: RESULT deleted %d junk folders: %s' % (len(done), ', '.join(done)))
