import os,sys,stat,json,time,hashlib,subprocess,shutil,concurrent.futures
from pathlib import Path
from native_metadata import metadata,copy_metadata
ROOT=Path('/Users/rodbot/zeo/code/pomar-recovery-20261003');WORK=ROOT/'continuation/tmp/continuation-20261017/volume-migration'
DEST=Path('/Volumes/ZeoWork02/rodbot/zeo/code/pomar-recovery-20261003');E=Path('/Volumes/ZeoWork02/rodbot/zeo/pomar-migration-evidence-20261017')
os.umask(0o077);E.mkdir(parents=True,exist_ok=True);DEST.mkdir(parents=True,exist_ok=True)
assert os.getuid()==503 and Path('/Volumes/ZeoWork02/rodbot').stat().st_uid==503 and stat.S_IMODE(Path('/Volumes/ZeoWork02/rodbot').stat().st_mode)==0o700
volume=os.stat('/Volumes/ZeoWork02').st_dev;assert volume!=ROOT.stat().st_dev

def emit(event,**kw):
 v={'time_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'event':event,**kw}
 with (WORK/'migration-events.jsonl').open('a') as f:f.write(json.dumps(v)+'\n');f.flush();os.fsync(f.fileno())
 print(json.dumps(v),flush=True)
def persist(p,v):
 with p.open('w') as f:json.dump(v,f,separators=(',',':'));f.write('\n');f.flush();os.fsync(f.fileno())
def snapshot(p):
 rows={}
 def add(q):
  st=q.lstat();assert st.st_uid==503,(q,'foreign owner');assert stat.S_ISREG(st.st_mode) or stat.S_ISDIR(st.st_mode) or stat.S_ISLNK(st.st_mode) or stat.S_ISFIFO(st.st_mode),(q,'special')
  rows[str(q.relative_to(p))]={'mode':st.st_mode,'uid':st.st_uid,'gid':st.st_gid,'mtime_ns':st.st_mtime_ns,'size':st.st_size if stat.S_ISREG(st.st_mode) else None,'flags':st.st_flags,'inode':st.st_ino,'device':st.st_dev,'ctime_ns':st.st_ctime_ns,'nlink':st.st_nlink,'blocks':st.st_blocks,'link':os.readlink(q) if stat.S_ISLNK(st.st_mode) else None,**metadata(q)}
 add(p)
 for d,ds,fs in os.walk(p,followlinks=False):
  for x in ds+fs:add(Path(d)/x)
 return rows

def open_paths(p):
 r=subprocess.run(['/usr/sbin/lsof','-nP','-u','rodbot','-Fn'],capture_output=True,text=True)
 assert r.returncode in (0,1),r.stderr
 prefix=str(p)+'/'
 return [s[1:] for s in r.stdout.splitlines() if s.startswith('n') and (s[1:]==str(p) or s[1:].startswith(prefix))]
def digest(p):
 h=hashlib.sha256()
 with p.open('rb',buffering=0) as f:
  while True:
   b=f.read(8*1024*1024)
   if not b:break
   h.update(b)
  os.fsync(f.fileno())
 return h.hexdigest()
def metadata_compare(a,b,stable=False):
 assert a.keys()==b.keys(),('entry set changed',len(a),len(b))
 keys=['mode','uid','gid','mtime_ns','size','flags','link','xattrs','acl_sha256']
 if stable:keys+=['inode','device','ctime_ns','nlink']
 for k,v in a.items():
  for name in keys:assert v[name]==b[k][name],(k,name,v[name],b[k][name])

def migrate(row):
 rel=row['relative'];s=Path(row.get('source',str(ROOT/rel)));d=Path(row.get('destination',str(DEST/rel)));tag=hashlib.sha256(rel.encode()).hexdigest()[:12]
 assert s==ROOT/rel or (s==Path('/Users/rodbot/zeo/pomar-data') and d==Path('/Volumes/ZeoWork02/rodbot/zeo/pomar-data'))
 resuming=rel=='continuation/tmp/integration-20261007T0230Z' and '--resume-integration' in sys.argv
 proof=E/(tag+('-v2' if resuming else ''));proof.mkdir()
 assert s.is_dir() and not s.is_symlink() and not d.is_symlink()
 assert (not d.exists()) or (resuming and d.is_dir() and d.stat().st_uid==503 and not open_paths(d))
 if resuming:
  prior=json.loads((E/tag/'source-metadata.json').read_text());metadata_compare(prior,snapshot(s),stable=True);emit('explicit_resume_after_copy_tool_fix',path=rel,prior_proof=str(E/tag))
 assert os.stat('/Volumes/ZeoWork02').st_dev==volume and os.stat('/Volumes/ZeoWork02/rodbot').st_uid==503
 opened=open_paths(s);assert not opened,('live handles',opened[:10]);emit('snapshot_start',path=rel)
 before=snapshot(s);persist(proof/'source-metadata.json',before);source_inode=s.lstat().st_ino
 foreign=sorted({v['gid'] for v in before.values()}-set(os.getgroups()+[os.getgid()]))
 if foreign:
  emit('HELD_group_preservation_requires_owner_admin',path=rel,gids=foreign,source_untouched=True);return
 d.parent.mkdir(parents=True,exist_ok=True)
 emit('copy_start',path=rel,allocated_before=row['allocated'],logical=row['logical'],entries=len(before))
 with (proof/'rsync.log').open('w') as f:
  r=subprocess.run(['/usr/bin/rsync','-aHS','--numeric-ids','--stats',str(s)+'/',str(d)+'/'],stdout=f,stderr=subprocess.STDOUT)
 assert r.returncode==0,('rsync failed',r.returncode)
 emit('metadata_overlay',path=rel)
 for key in sorted(before,key=lambda k:k.count('/'),reverse=True):copy_metadata(s/key,d/key)
 aftercopy=snapshot(s);metadata_compare(before,aftercopy,stable=True)
 destination=snapshot(d);metadata_compare(before,destination)
 # Preserve each source hardlink equivalence class within this whole directory.
 groups={}
 for key,v in before.items():
  if stat.S_ISREG(v['mode']):groups.setdefault((v['device'],v['inode']),[]).append(key)
 for ks in groups.values():
  if len(ks)>1:assert len({destination[k]['inode'] for k in ks})==1,('hardlink topology',ks)
 hashes={};emit('hash_start',path=rel,files=len(groups),logical=row['logical'])
 with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
  for keys in groups.values():
   k=keys[0];a=pool.submit(digest,s/k);b=pool.submit(digest,d/k);ha,hb=a.result(),b.result();assert ha==hb,('hash mismatch',k)
   for key in keys:hashes[key]=ha
 persist(proof/'sha256.json',hashes)
 for folder,ds,fs in os.walk(d,topdown=False,followlinks=False):
  fd=os.open(folder,os.O_RDONLY|os.O_DIRECTORY)
  try:os.fsync(fd)
  finally:os.close(fd)
 finalsource=snapshot(s);metadata_compare(before,finalsource,stable=True)
 metadata_compare(before,snapshot(d));opened=open_paths(s);assert not opened,('new live handle',opened[:10])
 # Persist evidence before path switch. Neither file content nor live inode custody is borrowed.
 persist(proof/'VERIFIED.json',{'sow':'POMAR-SOW-85','source':str(s),'destination':str(d),'entries':len(before),'regular_files':len(hashes),'source_allocated':row['allocated'],'source_logical':row['logical'],'all_sha256':'PASS','metadata_acl_xattr_links_flags_nsmtime':'PASS','stable_source':'PASS','lsof':'NO_OPEN_DESCENDANT','source_inode':source_inode})
 parked=s.with_name(s.name+'.migration-retained-20261017');assert not parked.exists();assert s.lstat().st_ino==source_inode
 link=s.with_name(s.name+'.migration-link-20261017');assert not link.exists() and not link.is_symlink();os.symlink(str(d),link)
 os.rename(s,parked)
 try:os.replace(link,s)
 except BaseException:os.rename(parked,s);raise
 assert s.is_symlink() and os.readlink(s)==str(d) and s.resolve()==d.resolve()
 assert not open_paths(parked),('handle appeared on retained source',str(parked))
 assert parked.lstat().st_ino==source_inode and not parked.is_symlink()
 emit('verified_cutover',path=rel,destination=str(d),entries=len(before),sha256_files=len(hashes))
 parked_snapshot=snapshot(parked);parked_snapshot['.']['ctime_ns']=before['.']['ctime_ns'];metadata_compare(before,parked_snapshot,stable=True)
 shutil.rmtree(parked)
 fd=os.open(s.parent,os.O_RDONLY|os.O_DIRECTORY)
 try:os.fsync(fd)
 finally:os.close(fd)
 persist(proof/'RELEASED.json',{'source_old_path':str(s),'destination':str(d),'old_path_symlink_readback':'PASS','original_directory_removed_after_verification':True,'time_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime())})
 emit('released',path=rel,source_allocated=row['allocated'],df=subprocess.check_output(['/bin/df','-k','/System/Volumes/Data','/Volumes/ZeoWork02'],text=True))

rows=json.loads((WORK/'inventory.json').read_text())['candidates']
# Move the largest non-live snapshot first. Mixed live directories were excluded by inventory.
selected=[r for r in rows if r['allocated']>=100*1024**2 and set(r['owners'])=={'503'}]
if '--rest' in sys.argv:
 selected=[r for r in selected if not (ROOT/r['relative']).is_symlink() and r['relative']!='continuation/tmp/profrod-end-to-end-followthrough-20261010T0243Z']
elif len(sys.argv)>1:selected=[r for r in selected if r['relative'] in sys.argv[1:]]
persist(WORK/'selected-migration-plan.json',{'sow':'POMAR-SOW-85','volume_uuid':'FCD8BE0B-D6E7-4C45-8D5B-33BE16BCCCDF','destination_root':str(DEST),'candidates':selected,'allocated_total':sum(r['allocated'] for r in selected)})
if '--own-legacy-venue' in sys.argv:
 source=Path('/Users/rodbot/zeo/pomar-data');allocated=logical=entries=0;owners={}
 for folder,ds,fs in os.walk(source,followlinks=False):
  for q in [Path(folder)]+[Path(folder)/n for n in fs]+[Path(folder)/n for n in ds if (Path(folder)/n).is_symlink()]:
   st=q.lstat();entries+=1;allocated+=st.st_blocks*512;logical+=st.st_size if stat.S_ISREG(st.st_mode) else 0;owners[str(st.st_uid)]=owners.get(str(st.st_uid),0)+1
 selected=[{'relative':'OWNED-VENUE/pomar-data','source':str(source),'destination':'/Volumes/ZeoWork02/rodbot/zeo/pomar-data','allocated':allocated,'logical':logical,'entries':entries,'owners':owners}]
 persist(WORK/'own-legacy-venue-migration-plan.json',{'sow':'POMAR-SOW-85','candidates':selected,'park_result':json.loads((WORK/'own-legacy-manager-park-result.json').read_text())})
for row in selected:
 try:migrate(row)
 except BaseException as ex:
  emit('STOP_preserve_source_and_copy',path=row['relative'],error=repr(ex));raise
emit('selected_batch_complete',count=len(selected))
