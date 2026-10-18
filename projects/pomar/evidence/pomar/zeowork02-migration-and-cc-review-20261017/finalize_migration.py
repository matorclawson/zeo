from pathlib import Path
import os,stat,json,hashlib,time,subprocess
w=Path(__file__).resolve().parent;root=w.parents[3];e=Path('/Volumes/ZeoWork02/rodbot/zeo/pomar-migration-evidence-20261017')
events=[json.loads(x) for x in (w/'migration-events.jsonl').read_text().splitlines()];released=[x for x in events if x['event']=='released'];rows=[]
for item in released:
 rel=item['path'];tag=hashlib.sha256(rel.encode()).hexdigest()[:12];proof=e/(tag+('-v2' if rel=='continuation/tmp/integration-20261007T0230Z' else ''))
 v=json.loads((proof/'VERIFIED.json').read_text());r=json.loads((proof/'RELEASED.json').read_text());s=Path(v['source']);d=Path(v['destination'])
 assert s.is_symlink() and os.readlink(s)==str(d) and s.resolve()==d.resolve()
 assert d.is_dir() and d.stat().st_uid==503 and not s.with_name(s.name+'.migration-retained-20261017').exists()
 rows.append({'path':rel,'source':str(s),'destination':str(d),'entries':v['entries'],'regular_files':v['regular_files'],'listed_source_allocated':v['source_allocated'],'source_logical':v['source_logical'],'proof_directory':str(proof),'proof_files':{name:hashlib.sha256((proof/name).read_bytes()).hexdigest() for name in ['VERIFIED.json','RELEASED.json','source-metadata.json','sha256.json']},'symlink_readback':'PASS','source_original_directory_absent':'PASS'})
recovery=[x for x in rows if x['path']!='OWNED-VENUE/pomar-data'];venues=[x for x in rows if x['path']=='OWNED-VENUE/pomar-data'];assert len(recovery)==71 and len(venues)==1
held=[{'path':str(Path('/Users/rodbot/zeo/code/pomar-recovery-20261003')/rel),'reason':'503 owns files with GID0/wheel; unavailable to preserve as current503 group set; source untouched','original_still_real_directory':(Path('/Users/rodbot/zeo/code/pomar-recovery-20261003')/rel).is_dir() and not (Path('/Users/rodbot/zeo/code/pomar-recovery-20261003')/rel).is_symlink()} for rel in ['continuation/tmp/profrod-end-to-end-followthrough-20261010T0243Z','continuation/tmp/architect-request-20261010T174807Z']]
assert all(x['original_still_real_directory'] for x in held)
samples=[]
for p in ['/System/Volumes/Data','/Volumes/ZeoWork02']:
 v=os.statvfs(p);u=v.f_blocks-v.f_bfree;den=u+v.f_bavail;samples.append({'path':p,'source_fill_ceil':(u*100+den-1)//den,'used':u*v.f_frsize,'available':v.f_bavail*v.f_frsize,'device':os.stat(p).st_dev})
df=subprocess.check_output(['/bin/df','-k','/System/Volumes/Data','/Volumes/ZeoWork02'],text=True)
du=subprocess.check_output(['/usr/bin/du','-k','-d','0','/Users/rodbot/zeo/code/pomar-recovery-20261003'],text=True);du_bytes=int(du.split()[0])*1024
v={'sow':'POMAR-SOW-85','observed_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'mount_uuid':'FCD8BE0B-D6E7-4C45-8D5B-33BE16BCCCDF','private_mount_owner':503,'recovery_directories_moved':len(recovery),'owned_venues_moved':len(venues),'recovery_listed_source_allocated_moved':sum(x['listed_source_allocated'] for x in recovery),'venue_listed_source_allocated_moved':sum(x['listed_source_allocated'] for x in venues),'total_entries_verified':sum(x['entries'] for x in rows),'total_regular_file_paths_sha256_verified':sum(x['regular_files'] for x in rows),'internal_recovery_allocated_now':du_bytes,'held':held,'samples':samples,'df':df,'attribution':'Listed sizes are not physical free; APFS extents and other owners concurrent moves prevent exclusive attribution of whole host df delta','source_release_rule':'whole copy/count/SHA256/metadata/source stability/fsync/oldpath symlink readback before removal','git_fsck':'Moved current records, current health source, initial backup primary and full retention vault all exit0 observed; logs retained','manager503':'85286 drained and safely parked before own venue copy, not restarted','permanent410':'service/data unchanged; public API read only','rows':rows}
(w/'FINAL-MIGRATION-RESULT.json').write_text(json.dumps(v,indent=2)+'\n');(e/'FINAL-MIGRATION-RESULT.json').write_text(json.dumps(v,indent=2)+'\n')
print(json.dumps({k:v[k] for k in ['observed_utc','recovery_directories_moved','owned_venues_moved','recovery_listed_source_allocated_moved','venue_listed_source_allocated_moved','internal_recovery_allocated_now','samples']},indent=2))
