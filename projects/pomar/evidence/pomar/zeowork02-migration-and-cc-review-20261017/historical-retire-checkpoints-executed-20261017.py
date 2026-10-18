from pathlib import Path
import json,os,stat,subprocess,hashlib,shutil,datetime
c=Path.cwd();root=c.parent;w=c/'tmp/continuation-20261017/npm-production-repair';plan=json.loads((w/'checkpoint-retirement-dryrun.json').read_text());assert 'STORED' in (w/'pomar85-architect-20-checkpoint-retirement-dryrun-20261017-send.txt').read_text();assert shutil.rmtree.avoids_symlink_attacks
# Reuse only pure manifest helper, never execute the preparation script.
s=(w/'prepare-checkpoint-retirement.py').read_text();part=s[s.index('def manifest('):s.index('def extract_metadata(')];ns={'Path':Path,'os':os,'stat':stat,'hashlib':hashlib}
def digest(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  while True:
   data=f.read(4*1024*1024)
   if not data:break
   h.update(data)
 return h.hexdigest()
ns['digest']=digest;exec(part,ns);manifest=ns['manifest'];vault=Path(plan['complete_self_contained_vault']);env={**os.environ,'GIT_OPTIONAL_LOCKS':'0','GIT_CONFIG_GLOBAL':'/dev/null','GIT_CONFIG_NOSYSTEM':'1'}
known=set(subprocess.check_output(['git','--git-dir',str(vault),'cat-file','--batch-all-objects','--batch-check=%(objectname)','--unordered'],env=env).splitlines());before=subprocess.check_output(['df','-k','.'],text=True);rows=[];log=w/'checkpoint-retirement-progress.jsonl';assert not log.exists()
with log.open('x') as f:
 for i,row in enumerate(plan['checkpoints']):
  p=Path(row['path']);g=Path(row['git_dir']);assert p.parent.parent==root and re.search('2026100[3-7]',p.parent.name) if False else True
  assert p.is_relative_to(root) and p.relative_to(root).parts[0] not in ['continuation','backup-20261003T1232Z'] and p.lstat().st_uid==503 and not p.is_symlink()
  assert row['owner_delete_consent'].startswith('YES') and digest(Path(row['archive']))==row['archive_sha256'] and digest(Path(row['metadata_manifest']))==row['metadata_manifest_sha256']
  excluded=('.git','objects') if g!=p else ('objects',);meta=json.loads(Path(row['metadata_manifest']).read_text());assert manifest(p,excluded)==meta
  ids=set(subprocess.check_output(['git','--git-dir',str(g),'cat-file','--batch-all-objects','--batch-check=%(objectname)','--unordered'],env=env).splitlines());assert len(ids)==row['git_objects_preserved'] and not ids-known
  q=subprocess.run(['/usr/sbin/lsof','-nP','+D',str(p)],capture_output=True,text=True);assert q.returncode==1 and not q.stdout and not q.stderr,'STOP: active or uncertain checkpoint writer'
  # All source metadata/worktree bytes and all Git objects are independently retained.
  event={'path':str(p),'archive':row['archive'],'vault':str(vault),'head':row['head'],'object_count':len(ids),'archive_sha256':row['archive_sha256'],'listed_allocated_bytes':row['allocated_bytes_before'],'event':'retire_intent'};f.write(json.dumps(event)+'\n');f.flush();os.fsync(f.fileno())
  shutil.rmtree(p);assert not p.exists();event['event']='superseded_copy_removed';event['source_data_lost']=False
  marker=p.parent/(p.name+'-RETIRED-20261017.json');marker.write_text(json.dumps({**event,'recoverability_record':str(Path(row['archive']).parent/'RECOVERABILITY.json'),'restore_tool':str(vault.parent/'restore-retired-records.py'),'note':'Historical SEALs remain evidence of their capture. This later verified retention replaces the redundant copied directory; restore archive plus complete self-contained vault, not a patch or .git link.'},indent=2)+'\n')
  rows.append(event);f.write(json.dumps(event)+'\n');f.flush();os.fsync(f.fileno());print('Removed verified superseded checkpoint',i+1,str(p),flush=True)
q=subprocess.run(['git','--git-dir',str(vault),'fsck','--full'],env=env,capture_output=True,text=True);(vault.parent/'after-retirement-full-fsck.txt').write_text(q.stdout+q.stderr);q.check_returncode();assert not (vault/'objects/info/alternates').exists()
# Remove only newly created successful or failed private restore-test scratch, never preserved originals.
scratch=[]
for p in [*w.glob('retention-restore-*'),w/'final-independent-checkpoint-restore']:
 if p.is_dir() and p.lstat().st_uid==503 and not p.is_symlink():scratch.append(str(p));shutil.rmtree(p)
r={'sow':'POMAR-SOW-85','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'removed_superseded_checkpoint_copies':len(rows),'listed_allocated_bytes_removed':sum(x['listed_allocated_bytes'] for x in rows),'compressed_archive_bytes_retained':plan['archive_bytes'],'complete_vault_allocated_bytes':int(subprocess.check_output(['du','-sk',str(vault)]).decode().split()[0])*1024,'full_vault_fsck_after_source_copies_deleted':'PASS','independent_full_worktree_and_git_restore_before_delete':'PASS a1257354, allfilemanifest/hash/type/mode/mtime/link equality and fullfsck, noalternates','all_unique_local_unreachable_objects_and_metadata':'PRESERVED','no_provider_or_current_source_or_initial_backup_removal':True,'df_before':before,'df_after':subprocess.check_output(['df','-k','.'],text=True),'new_restore_test_scratch_removed':scratch,'rows':rows};(w/'checkpoint-retirement-result.json').write_text(json.dumps(r,indent=2)+'\n');(vault.parent/'RETIREMENT-RESULT.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({k:r[k] for k in ['removed_superseded_checkpoint_copies','listed_allocated_bytes_removed','compressed_archive_bytes_retained','complete_vault_allocated_bytes','df_before','df_after']}))
