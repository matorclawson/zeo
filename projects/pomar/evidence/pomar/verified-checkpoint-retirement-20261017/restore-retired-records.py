from pathlib import Path
import os,stat,subprocess,hashlib,json,tarfile,shutil,sys

def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  while True:
   b=f.read(4*1024*1024)
   if not b:break
   h.update(b)
 return h.hexdigest()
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


def main():
 assert os.getuid()==503 and len(sys.argv)==3, 'Run as rodbot503 with RECOVERABILITY.json and a NEW private destination'
 record=Path(sys.argv[1]).resolve();row=json.loads(record.read_text());dest=Path(sys.argv[2]).resolve();assert not dest.exists()
 archive=record.parent/'metadata-and-worktree.tar.gz';meta=json.loads((record.parent/'files.json').read_text());vault=record.parent.parent/'records-vault.git'
 assert digest(archive)==row['archive_sha256'] and digest(record.parent/'files.json')==row['metadata_manifest_sha256']
 assert vault.is_dir() and not (vault/'objects/info/alternates').exists()
 dest.mkdir(mode=0o700);restored=extract_metadata(archive,dest,meta);rel=Path(row['git_dir']).relative_to(Path(row['path']));g=restored/rel
 excluded=('.git','objects') if str(rel)=='.git' else ('objects',)
 assert manifest(restored,excluded)==meta
 subprocess.run(['/bin/cp','-cR',str(vault/'objects'),str(g/'objects')],check=True)
 env={**os.environ,'GIT_OPTIONAL_LOCKS':'0','GIT_CONFIG_GLOBAL':'/dev/null','GIT_CONFIG_NOSYSTEM':'1'}
 assert subprocess.check_output(['git','--git-dir',str(g),'rev-parse','HEAD'],env=env,text=True).strip()==row['head']
 q=subprocess.run(['git','--git-dir',str(g),'fsck','--full'],env=env,capture_output=True,text=True);(dest/'RESTORE-FSCK.txt').write_text(q.stdout+q.stderr);q.check_returncode()
 assert not (g/'objects/info/alternates').exists();print(json.dumps({'restored':str(restored),'head':row['head'],'full_git_fsck':'PASS','metadata_worktree_bytes_modes_mtimes_links':'PASS','self_contained_objects_no_alternates':True}))
if __name__=='__main__':main()
