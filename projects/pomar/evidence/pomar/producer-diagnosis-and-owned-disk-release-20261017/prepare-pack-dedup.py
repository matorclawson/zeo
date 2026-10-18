from pathlib import Path
import json,hashlib,os,stat,subprocess,datetime
w=Path(__file__).resolve().parent;root=Path.cwd().parent;groups=json.loads((w/'git-pack-duplicate-candidates.json').read_text())['groups'];items=[]
def attrs(p):
 s=p.lstat();assert stat.S_ISREG(s.st_mode) and s.st_uid==503 and s.st_nlink==1 and not s.st_flags and not subprocess.check_output(['/usr/bin/xattr',str(p)])
 acl=subprocess.check_output(['/bin/ls','-le',str(p)],text=True);assert len(acl.splitlines())==1
 return s

def sha(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  while True:
   data=f.read(4*1024*1024)
   if not data:break
   h.update(data)
 return h.hexdigest()
for rows in groups:
 eligible=[x for x in rows if Path(x['path']).relative_to(root).parts[0]!='continuation']
 if len(eligible)<2:continue
 eligible.sort(key=lambda x:(0 if '/backup-20261003T1232Z/' in x['path'] else 1,x['path']))
 src=Path(eligible[0]['path'])
 try:s=attrs(src)
 except AssertionError:continue
 pin=sha(src);targets=[]
 for row in eligible[1:]:
  p=Path(row['path'])
  if '/backup-20261003T1232Z/' in str(p):continue
  try:a=attrs(p)
  except AssertionError:continue
  if (a.st_dev,a.st_ino)==(s.st_dev,s.st_ino) or a.st_dev!=s.st_dev:continue
  actual=sha(p);b=p.lstat();assert (a.st_ino,a.st_size,a.st_mtime_ns,a.st_ctime_ns)==(b.st_ino,b.st_size,b.st_mtime_ns,b.st_ctime_ns)
  assert actual==pin,'STOP: equal Git pack name/size but different SHA256'
  targets.append({'path':str(p),'bytes':a.st_size,'allocated_bytes':a.st_blocks*512,'uid':a.st_uid,'gid':a.st_gid,'mode':stat.S_IMODE(a.st_mode),'mtime_ns':a.st_mtime_ns,'atime_ns':a.st_atime_ns,'inode':a.st_ino,'device':a.st_dev,'ctime_ns':a.st_ctime_ns,'sha256':pin})
 if targets:items.append({'source':str(src),'bytes':s.st_size,'sha256':pin,'targets':targets});print('Byte verified',len(targets),'archived duplicates of',src.name,flush=True)
r={'sow':'POMAR-SOW-85','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'method':'APFS clonefile storage-only consolidation of SHA256-identical archived Git packfiles, staged private then verified and atomic replacement at exact old path; independent files/inodes, no hardlinks/alternates or object deletion','groups':items,'target_count':sum(len(x['targets']) for x in items),'logical_duplicate_bytes':sum(t['bytes'] for x in items for t in x['targets']),'dry_run_only':True,'keep':'All files, bytes, refs, indexes, reflogs, source worktrees, Git objects, full backup recoverability, initial recovery backup unchanged; no unique/provider/credential/image data touched','physical_reclaim':'UNKNOWN; files may already share APFS extents or be snapshot-retained. Measure df, do not claim logical bytes as free'}
(w/'archived-git-pack-dedup-dryrun.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({k:r[k] for k in ['target_count','logical_duplicate_bytes','physical_reclaim']}))
