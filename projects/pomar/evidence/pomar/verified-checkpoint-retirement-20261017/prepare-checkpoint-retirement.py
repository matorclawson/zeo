from pathlib import Path
import os,stat,re,subprocess,hashlib,json,tarfile,shutil,tempfile,datetime
c=Path.cwd();root=c.parent;w=Path(__file__).resolve().parent;ret=root/'checkpoint-retention-20261017';ret.mkdir(mode=0o700,exist_ok=True);vault=ret/'records-vault.git';base=root/'npm-diagnosis-preservation-20261016T184703Z/records84/records.git';env={**os.environ,'GIT_OPTIONAL_LOCKS':'0','GIT_CONFIG_GLOBAL':'/dev/null','GIT_CONFIG_NOSYSTEM':'1'}
if not vault.exists():subprocess.run(['/bin/cp','-cR',str(base),str(vault)],check=True)
assert not (vault/'objects/info/alternates').exists();subprocess.run(['git','--git-dir',str(vault),'config','gc.auto','0'],env=env,check=True)
def objects(g):return set(subprocess.check_output(['git','--git-dir',str(g),'cat-file','--batch-all-objects','--batch-check=%(objectname)','--unordered'],env=env).splitlines())
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  while True:
   b=f.read(4*1024*1024)
   if not b:break
   h.update(b)
 return h.hexdigest()
known=objects(vault);candidates=[]
for parent in sorted(root.iterdir()):
 if not parent.is_dir() or not re.search('2026100[3-7]',parent.name) or parent.name=='backup-20261003T1232Z':continue
 for snap,g,excluded in [(parent/'org-pomar',parent/'org-pomar/.git',('.git','objects')),(parent/'records.git',parent/'records.git',('objects',))]:
  if snap.is_dir() and g.is_dir() and (g/'HEAD').is_file() and (g/'objects').is_dir() and not (g/'commondir').exists() and not (g/'worktrees').exists():candidates.append((snap,g,excluded))

def manifest(snap,excluded):
 out={}
 for here,dirs,files in os.walk(snap,followlinks=False):
  p=Path(here);rel=p.relative_to(snap)
  if rel.parts[:len(excluded)]==excluded:dirs[:]=[];continue
  for n in list(dirs)+files:
   q=p/n;r=q.relative_to(snap)
   if r.parts[:len(excluded)]==excluded:
    if n in dirs:dirs.remove(n)
    continue
   s=q.lstat();assert s.st_uid==503
   row={'mode':stat.S_IMODE(s.st_mode),'uid':s.st_uid,'gid':s.st_gid,'mtime_ns':s.st_mtime_ns}
   if stat.S_ISLNK(s.st_mode):
    row.update(kind='symlink',target=os.readlink(q))
    if n in dirs:dirs.remove(n)
   elif stat.S_ISDIR(s.st_mode):row['kind']='directory'
   elif stat.S_ISREG(s.st_mode):
    assert s.st_nlink==1 and not n.endswith('.lock');row.update(kind='file',bytes=s.st_size,sha256=digest(q))
   else:raise RuntimeError('special file, KEEP '+str(q))
   out[str(r)]=row
 return out

def extract_metadata(archive,dest,meta):
 dest.mkdir(mode=0o700,exist_ok=True)
 with tarfile.open(archive,'r:gz') as tf:
  members=tf.getmembers()
  for m in members:
   p=Path(m.name);assert not p.is_absolute() and '..' not in p.parts and p.parts[0]=='snapshot';assert m.isdir() or m.isfile() or m.issym()
  for m in members:
   p=dest/m.name
   if m.isdir():p.mkdir(parents=True,exist_ok=True)
   elif m.isfile():
    p.parent.mkdir(parents=True,exist_ok=True)
    with p.open('xb') as out:shutil.copyfileobj(tf.extractfile(m),out)
  for m in members:
   if m.issym():os.symlink(m.linkname,dest/m.name)
 for rel,row in sorted(meta.items(),key=lambda x:len(Path(x[0]).parts),reverse=True):
  p=dest/'snapshot'/rel
  if row['kind']=='symlink':os.lchmod(p,row['mode'])
  else:os.chmod(p,row['mode'])
  os.utime(p,ns=(row['mtime_ns'],row['mtime_ns']),follow_symlinks=False)
 return dest/'snapshot'

results=[];skipped=[];sample_done=False
for num,(snap,g,excluded) in enumerate(candidates):
 tag='%02d-%s-%s'%(num,snap.parent.name,snap.name);store=ret/tag;store.mkdir(mode=0o700,exist_ok=True)
 try:meta=manifest(snap,excluded)
 except Exception as e:skipped.append({'path':str(snap),'reason':str(e)});continue
 before_head=subprocess.check_output(['git','--git-dir',str(g),'rev-parse','HEAD'],env=env,text=True).strip();ids=objects(g);missing=ids-known
 if missing:
  p=subprocess.run(['git','--git-dir',str(g),'pack-objects',str(vault/'objects/pack/pack')],input=b'\n'.join(sorted(missing))+b'\n',env=env,capture_output=True,check=True);(store/'supplement-pack.txt').write_bytes(p.stdout)
  known=objects(vault);assert not ids-known
 subprocess.run(['git','--git-dir',str(vault),'update-ref','refs/retained/checkpoint-%02d'%num,before_head],env=env,check=True)
 archive=store/'metadata-and-worktree.tar.gz'
 def filt(info):
  rel=Path(info.name).parts[1:]
  if tuple(rel[:len(excluded)])==excluded:return None
  return info
 with tarfile.open(archive,'w:gz',compresslevel=1,dereference=False) as tf:tf.add(snap,arcname='snapshot',filter=filt)
 os.chmod(archive,0o600);(store/'files.json').write_text(json.dumps(meta,sort_keys=True,indent=2)+'\n')
 restore=Path(tempfile.mkdtemp(prefix='retention-restore-',dir=w));restored=extract_metadata(archive,restore,meta);assert manifest(restored,excluded)==meta
 sample=False
 if not sample_done:
  restored_git=restored/'.git' if g!=snap else restored
  subprocess.run(['/bin/cp','-cR',str(vault/'objects'),str(restored_git/'objects')],check=True)
  q=subprocess.run(['git','--git-dir',str(restored_git),'fsck','--full'],env=env,capture_output=True,text=True);(store/'full-independent-restore-fsck.txt').write_text(q.stdout+q.stderr);q.check_returncode();assert not (restored_git/'objects/info/alternates').exists();sample_done=True;sample=True
 shutil.rmtree(restore)
 assert manifest(snap,excluded)==meta and subprocess.check_output(['git','--git-dir',str(g),'rev-parse','HEAD'],env=env,text=True).strip()==before_head
 row={'path':str(snap),'git_dir':str(g),'kind':'older own records checkpoint; original Oct3/current work/under-review later packets excluded','head':before_head,'allocated_bytes_before':int(subprocess.check_output(['du','-sk',str(snap)]).decode().split()[0])*1024,'archive':str(archive),'archive_bytes':archive.stat().st_size,'archive_sha256':digest(archive),'metadata_manifest':str(store/'files.json'),'metadata_manifest_sha256':digest(store/'files.json'),'working_and_git_metadata_files':len(meta),'git_objects_preserved':len(ids),'missing_original_objects_imported':len(missing),'complete_objects_in_vault':True,'vault':str(vault),'full_metadata_and_worktree_roundtrip':'PASS byte/type/mode/mtime equality including symlinks','representative_full_independent_git_restore_fsck':sample,'initial_backup_unique_provider_state':'UNCHANGED','owner_delete_consent':'YES exact superseded snapshot directory AFTER this recovery archive/vault proof and stored dry-run; keep outer original evidence'}
 (store/'RECOVERABILITY.json').write_text(json.dumps(row,indent=2)+'\n');results.append(row);print('Verified recoverable checkpoint',len(results),str(snap),'archive',archive.stat().st_size,'missing objects retained',len(missing),flush=True)
q=subprocess.run(['git','--git-dir',str(vault),'fsck','--full'],env=env,capture_output=True,text=True);(ret/'vault-full-fsck.txt').write_text(q.stdout+q.stderr);q.check_returncode()
r={'sow':'POMAR-SOW-85','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'dry_run_only':True,'retention_root':str(ret),'complete_self_contained_vault':str(vault),'vault_full_fsck':'PASS','checkpoints':results,'skipped':skipped,'total_listed_allocated_bytes':sum(x['allocated_bytes_before'] for x in results),'archive_bytes':sum(x['archive_bytes'] for x in results),'note':'Objects include unreachable local Git objects, metadata includes refs/reflogs/index/config and exact existing worktree; old partial working trees need not be clean. Complete vault plus per-snapshot archive/manifest required; not a patch or .git link. Physical recovery may be lower because prior APFS COW consolidated common packs.','deleted_yet':False}
(ret/'RETIREMENT-DRYRUN.json').write_text(json.dumps(r,indent=2)+'\n');(w/'checkpoint-retirement-dryrun.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({'snapshots':len(results),'allocated_before':r['total_listed_allocated_bytes'],'archive_bytes':r['archive_bytes'],'skipped':len(skipped)}))
