from pathlib import Path
import json,os,stat,ctypes,hashlib,tempfile,subprocess,datetime
w=Path(__file__).resolve().parent;root=Path.cwd().parent;plan=json.loads((w/'archived-git-pack-dedup-dryrun.json').read_text());assert plan['target_count']==86
assert 'STORED' in (w/'pomar85-architect-archived-pack-cow-dryrun-20261017-send.txt').read_text()
libc=ctypes.CDLL('/usr/lib/libSystem.B.dylib',use_errno=True);clone=libc.clonefile;clone.argtypes=[ctypes.c_char_p,ctypes.c_char_p,ctypes.c_int];clone.restype=ctypes.c_int
stage=Path(tempfile.mkdtemp(prefix='pack-cow-stage-',dir=w));os.chmod(stage,0o700)
def clone_file(a,b):
 if clone(os.fsencode(a),os.fsencode(b),0)!=0:
  err=ctypes.get_errno();raise OSError(err,os.strerror(err))
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  while True:
   data=f.read(4*1024*1024)
   if not data:break
   h.update(data)
 return h.hexdigest()
# Native same-host behavioral check: independent files/inodes and COW writes.
f=stage/'fixture-original';g=stage/'fixture-clone';f.write_bytes(b'fixture-original\n');clone_file(f,g)
assert f.stat().st_ino!=g.stat().st_ino and f.stat().st_nlink==g.stat().st_nlink==1 and g.read_bytes()==f.read_bytes()
g.write_bytes(b'fixture-mutated\n');assert f.read_bytes()==b'fixture-original\n';(w/'native-cow-fixture.json').write_text(json.dumps({'clonefile_return':0,'different_inodes':True,'nlink1':True,'clone_mutation_left_original_unchanged':True,'scope':'synthetic own503 task scratch; no backup mutation'},indent=2)+'\n')
before=subprocess.check_output(['df','-k','.'],text=True);results=[];progress=w/'pack-cow-dedup-progress.jsonl';assert not progress.exists()
with progress.open('x') as log:
 for group in plan['groups']:
  src=Path(group['source']);ss=src.lstat();assert stat.S_ISREG(ss.st_mode) and ss.st_uid==503 and ss.st_nlink==1 and digest(src)==group['sha256']
  for row in group['targets']:
   dst=Path(row['path']);parts=dst.relative_to(root).parts;assert parts[0] not in ['continuation','backup-20261003T1232Z'] and dst.name==src.name
   a=dst.lstat();assert (a.st_dev,a.st_ino,a.st_size,a.st_mtime_ns,a.st_ctime_ns)==(row['device'],row['inode'],row['bytes'],row['mtime_ns'],row['ctime_ns']);assert stat.S_ISREG(a.st_mode) and a.st_uid==503 and a.st_nlink==1 and not a.st_flags
   assert not subprocess.check_output(['/usr/bin/xattr',str(dst)]) and len(subprocess.check_output(['/bin/ls','-le',str(dst)],text=True).splitlines())==1
   # Hash the original target again before replacement, then stage immutable source bytes.
   assert digest(dst)==row['sha256'];temp=stage/('pack-%03d'%len(results));clone_file(src,temp)
   assert temp.stat().st_ino not in [a.st_ino,ss.st_ino] and temp.stat().st_nlink==1 and digest(temp)==row['sha256']
   os.chown(temp,row['uid'],row['gid']);os.chmod(temp,row['mode']);os.utime(temp,ns=(row['atime_ns'],row['mtime_ns']))
   fd=os.open(temp,os.O_RDONLY|os.O_NOFOLLOW)
   try:os.fsync(fd)
   finally:os.close(fd)
   b=dst.lstat();assert (b.st_dev,b.st_ino,b.st_size,b.st_mtime_ns,b.st_ctime_ns)==(a.st_dev,a.st_ino,a.st_size,a.st_mtime_ns,a.st_ctime_ns)
   intent={'event':'replace_intent','path':str(dst),'source':str(src),'sha256':row['sha256'],'old_inode':a.st_ino,'stage_inode':temp.stat().st_ino};log.write(json.dumps(intent)+'\n');log.flush();os.fsync(log.fileno())
   os.replace(temp,dst);fd=os.open(dst.parent,os.O_RDONLY|os.O_DIRECTORY|os.O_NOFOLLOW)
   try:os.fsync(fd)
   finally:os.close(fd)
   n=dst.lstat();assert digest(dst)==row['sha256'] and n.st_nlink==1 and n.st_ino!=ss.st_ino and (n.st_uid,n.st_gid,stat.S_IMODE(n.st_mode),n.st_mtime_ns,n.st_size)==(row['uid'],row['gid'],row['mode'],row['mtime_ns'],row['bytes'])
   result={**intent,'event':'replaced_same_bytes','new_inode':n.st_ino,'mode_uid_gid_mtime_preserved':True,'independent_inode_no_hardlink':True};results.append(result);log.write(json.dumps(result)+'\n');log.flush();os.fsync(log.fileno())
  print('Same-byte COW consolidated',len(results),'archived packs',flush=True)
report={'sow':'POMAR-SOW-85','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'method':'native APFS clonefile + SHA256 verified independent files + atomic same-path replacement + file/directory fsync','completed':len(results),'content_git_objects_paths_mode_uid_gid_mtime':'UNCHANGED','ctime_inode':'changed as recorded','canonical_sources_initial_backup_and_source_worktrees':'UNCHANGED','no_hardlinks_or_borrowed_objects':True,'logical_target_bytes':plan['logical_duplicate_bytes'],'df_before':before,'df_after':subprocess.check_output(['df','-k','.'],text=True),'results':results};(w/'archived-pack-cow-dedup-result.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:report[k] for k in ['completed','logical_target_bytes','df_before','df_after']}))
