from pathlib import Path
import subprocess,json,hashlib,re,datetime,zipfile,stat,os,collections,sys
E=Path('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/absorb-package-20261103')
ST=Path('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/composition-publish-clean-20261101')
ORG=Path('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/org-composition-checkpoint-20261101')
VI=Path('/tmp/ducktyper-visuals16-upstream-d85d-20261103')
SNAP='e3d0749aa9540383a070309476e9545731c0c048'
ROOT=Path('/Users/rodbot/zeo/seat-gates/ducktyper/council-package-20261103')
NOW=datetime.datetime.now(datetime.timezone.utc).isoformat()
def git(repo,*args):return subprocess.check_output(['git','-C',str(repo),*args])
def jwrite(p,x):p.parent.mkdir(parents=True,exist_ok=True);p.write_text(json.dumps(x,indent=2)+'\n')
def tree(repo,rev):
 rows={}
 for row in git(repo,'ls-tree','-rz',rev).split(b'\0'):
  if not row:continue
  meta,p=row.split(b'\t',1);mode,kind,blob=meta.decode().split();rows[p.decode()]=(mode,kind,blob)
 return rows
def blobs(repo,rows,dest,prefix=''):
 proc=subprocess.Popen(['git','-C',str(repo),'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
 out=[]
 for p,(mode,kind,blob) in rows.items():
  if kind!='blob':raise RuntimeError('Nonblob entry '+p)
  if p.startswith('/') or '..' in Path(p).parts:raise RuntimeError('Unsafe path')
  proc.stdin.write((blob+'\n').encode());proc.stdin.flush();header=proc.stdout.readline().decode().split();n=int(header[-1]);b=proc.stdout.read(n);assert proc.stdout.read(1)==b'\n'
  path=dest/(prefix+p);path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(b)
  out.append({'path':prefix+p,'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),'gitBlob':blob,'gitMode':mode})
 proc.stdin.close();proc.wait();assert proc.returncode==0
 return out
areas=json.loads((E/'studio-initial-return-comparison.json').read_text());area={r['path']:r['area'] for r in areas['items']}
heads=json.loads((E/'packaging-heads.json').read_text())
orghead=heads['org'];orgr=tree(ORG,orghead)
related=set(x.split(':',1)[1] for x in (E/'org-studio-related-paths.txt').read_text().splitlines())
related|={p for p in orgr if p.startswith(('projects/dt-animationstudio/sow/','projects/ducktyper/sow/')) and p.endswith('.md')}
# Source references are immutable Git bytes, not the mutable records worktree.
recordrows={p:orgr[p] for p in sorted(related) if p in orgr}
for name,repo,key in [('dt-animationstudio',ST,'studio'),('dt-animationstudio-visuals',VI,'visuals')]:
 head=heads[key];dest=ROOT/(name+'-'+head[:12]);dest.mkdir(parents=True,exist_ok=True)
 source=tree(repo,head);returned=tree(ST,SNAP+':'+name)
 manifest=blobs(repo,source,dest,name+'/')
 manifest+=blobs(ORG,recordrows,dest,'org-records/')
 checkpoint=ORG/'projects/dt-animationstudio/sow/dt-animationstudio/progress/2026-11-03-absorb-package-21z-progress.md'
 (dest/'CURRENT-EXECUTION-CHECKPOINT.md').write_text('Supplemental own-branch execution record; not claimed integrated org main. Source packages remain exact merged main.\n\n'+checkpoint.read_text())
 (dest/'HELD-SOURCE-CANDIDATE.md').write_text('# Unmerged source candidate, excluded from source main\n\nsow: dt-animationstudio-SOW-01. Exact c637066c49005c2f5511f3a834cd0dad1c0f5bc8/treee005ca38fee926674051560ffbb288e2b0554314, base2cef,189paths. Local source bundle and full manifest preserved under /Volumes/ZeoWorkCS/zeo-evidence/ducktyper/absorb-package-20261103/adoption-v3-source.bundle and adoption-v3-manifest.json. No PR opened. Full gate terminalFAIL at isolated WordMixerMachine.tsx TypeScript project-service recognition. Open MEDIUM: RETURNED-SCENE-TYPE-SPEC-01; RETURNED-SCENE-LEGACY-SPEAKER-PREFLIGHT-02; STUDIO-RIG-PROVIDER-START-DURABILITY-01. Required fixes and regressions are in ABSORPTION. Package-only priority holds repair; these sources are deliberately not substituted for main. Prior focused passes do not waive the full failure or peer findings.\n')
 prs=json.loads((E/(key+'-closed-prs.json')).read_text());by_path={}
 for pr in sorted((p for p in prs if p['merged_at']),key=lambda p:p['merged_at']):
  merge=pr['merge_commit_sha']
  try:
   if subprocess.run(['git','-C',str(repo),'merge-base','--is-ancestor',merge,head],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode:continue
   changed=git(repo,'diff','--name-only',merge+'^1',merge).decode().splitlines()
   for p in changed:by_path[p]={'pr':pr['html_url'],'merge':merge,'mergedAt':pr['merged_at']}
  except subprocess.CalledProcessError:pass
 rows=[]
 for p,(mode,kind,blob) in sorted(returned.items()):
  current=source.get(p);provenance=by_path.get(p,{})
  if current and current[2]==blob:
   status='IDENTICAL_ON_MAIN';reason='Returned bytes present in actual main; byte identity does not prove installation or visual acceptance.';proposal='Retain current source; exercise required consumer workflow separately.'
  elif current:
   status='MAINTAINED_VERSION_DIFFERS';reason='Returned blob '+blob+' differs from main '+current[2]+'. The returned version is not copied over the maintained implementation.';proposal='Compare this exact file delta before any further adoption; preserve current reviewed guards and adapt intended missing behavior in an isolated qualified PR.'
  else:
   status='NOT_LANDED';reason='Returned path is absent from actual merged main at '+head+'. No passing merged integration is claimed for this file.'
   if p.endswith(('.test.ts','.test.tsx')):proposal='Integrate with its owning implementation and run the original assertions; do not count archived tests as qualification.'
   elif p.startswith(('review/','reports/','docs/')) or p.endswith(('.md','.html')):proposal='Preserve as return provenance; reconcile claims against current source before promoting it to maintained documentation.'
   elif p.startswith(('scripts/history/','packages/cli/archive/')):proposal='Preserve historical tool; qualify a current supported invocation and migration before adding an operator command.'
   elif p.startswith(('services/','packages/voice/')):proposal='Reconcile native runtime/toolchain and real-host inference/token/listening requirements before landing; source bytes alone do not prove the backend.'
   elif p.startswith(('content/','brands/')):proposal='Review exact candidate/property provenance and owning input contract; retain approval and source-authentication guards before registering or shipping.'
   else:proposal='Adopt this exact '+area.get(p,'source')+' path with its import/consumer closure, existing strict checks and independent exact-head review; no blind research-tree replacement.'
  held={x['path'] for x in json.loads((E/'adoption-v3-manifest.json').read_text())['files']}
  if key=='studio' and p in held and status!='IDENTICAL_ON_MAIN':
   status='HELD_CANDIDATE_NOT_LANDED'
   reason='Part of clean unmerged candidate c637066c49005c2f5511f3a834cd0dad1c0f5bc8, not main. Its normal full gate failed at isolated project-service recognition of WordMixerMachine.tsx; independent source review has three unresolved MEDIUM findings: missing typeSpec in the shared surface, legacy-only normal speaker preflight, and provider-start state not crash-durable.'
   proposal='After the package-only order: resolve those exact findings, rename the case-variant Word Mixer component and update pins, add normal planner/speech/paper-world plus mocked storage-order/failure regressions, then full qualification and independent review. Split unrelated pure leaves only with their own passing exact closure.'
  elif key=='studio' and p in {'packages/comic-primitives/src/scene/teachingApparatus.ts','packages/episode-ir/src/teaching-apparatus.ts'} and status=='MAINTAINED_VERSION_DIFFERS':
   reason='The maintained version retains independently reviewed finite, positive-size and derived-geometry controls absent or older in the return. Copying the returned file would regress those controls.'
   proposal='Retain current guarded implementation; reconcile any remaining feature delta without restoring numeric failures.'
  elif key=='visuals' and status=='MAINTAINED_VERSION_DIFFERS':
   reason='Maintained main includes approved PR16 font-envelope and complete responsive-label census repairs at25f66377, merged asd85d895e. The returned older source version is superseded by that reviewed correction.'
   proposal='Retain the repaired current implementation and original returned blob provenance; do not restore the pre-repair version.'
  rows.append({'path':p,'area':area.get(p,'visuals' if key=='visuals' else 'supporting'),'returnedBlob':blob,'mainBlob':current[2] if current else None,'stage':status,'reason':reason,'proposal':proposal,'pr':provenance.get('pr'),'merge':provenance.get('merge'),'installed':'NOT_PERFORMED_THIS_ORDER','liveVerified':'NO_CURRENT_RECEIPT_CLAIMED'})
 jwrite(dest/'ABSORPTION.json',{'cutoff':NOW,'snapshot':SNAP,'main':head,'org':orghead,'items':rows})
 counts=collections.Counter(r['stage'] for r in rows)
 text=['# Absorption and remaining work','',f'Built from actual merged `{name}` main `{head}` at {NOW}.',f'Cumulative returned source `{SNAP}`. Org records cutoff `{orghead}`.','',f'Per-path counts: {dict(counts)}. The JSON companion retains full source/main Git blob IDs.','', 'Source on main, reviewed source, installation and live verification are separate states. This order permits source integration and packaging; no installation or production changes were performed. No current production-brand, art, physical contact, provider-token or listening acceptance is inferred from tests.','', 'Every differing or absent returned file is explicitly listed below with its reason and proposed next action. A matching baseline file is not claimed as newly adopted by an arbitrary PR. Blank PR/merge means no verified integration PR attribution for this item; the actual main blob is still recorded.','', '| Returned item | Source state | Integration PR | Merge commit | Installed | Live verified | Reason / next action |','|---|---|---|---|---|---|---|']
 for r in rows:text.append('| '+r['path']+' | '+r['stage']+' | '+(r['pr'] or 'No attributed PR; inspect exact main blob')+' | '+(r['merge'] or '—')+' | No change | Not claimed | '+r['reason']+' Proposal: '+r['proposal']+' |')
 text+=['','## Capability limits and legacy loss accounting','','The historical return/retirement ledgers and all Studio SOWs are included under org-records. They retain the removed-file → replacement mapping from returns001–008. Superseded blobs remain in the immutable return commits; their presence in a research snapshot is not main adoption.','','New candidate drawing sources do not promote cast masters. Catalogue production profiles still need the real property contract; synthetic test contexts are not approval. Genuine target-host provider token accounting, native inference/listening, complete 300-card/168-panel curriculum, and broad physical contact qualification have no new acceptance receipt from this packaging cycle.','','Use docs/RETURNED-SCENE-INTEGRATION.md, when present in merged source, for this cycle’s deliberately bounded shared-scene, frontmatter, catalogue and rig workflow integration. Any unmerged candidate is named in the execution checkpoint, not substituted into this archive.']
 (dest/'ABSORPTION.md').write_text('\n'.join(text)+'\n')
 # Include exact governing instructions and owner words, not credentials or entire research trees.
 thread=Path('/Volumes/ZeoWorkCS/zeo-evidence/architect/threads/DIRECTION-operator-no-alerts-in-app-adopt-external-council-2026-11-03.md')
 (dest/'OPERATOR-DIRECTIONS.md').write_bytes(thread.read_bytes())
 (dest/'START-HERE.md').write_text(f'# {name}: merged-main council package\n\nSource main: {head}\nOrg records main: {orghead}\nBuilt: {NOW}\n\nRead ABSORPTION.md and ABSORPTION.json first. The source folder contains tracked bytes from that exact merged Git tree, not a research tree or a dirty checkout. org-records contains all Markdown SOWs under projects/dt-animationstudio/sow and projects/ducktyper/sow, plus all Markdown org records containing dt-animationstudio, DuckTyper or ducktyper at the stated cutoff. FILE-MANIFEST.json binds every included file by SHA256 and byte size. Source symlinks retain link-target bytes and are never dereferenced. No node_modules, .git database, private .env, vault payload or local generated run outputs are copied. Tracked fixtures/caches remain tracked source. Secret scan precedes creation of the final zip. No install/production change or live acceptance is claimed.\n')
 (dest/'ORG-RECORDS-INDEX.md').write_text('# Included organisational records\n\nExact org commit: '+orghead+'\n\n'+'\n'.join('- '+p for p in sorted(recordrows))+'\n')
 (dest/'RETURN-PROVENANCE.json').write_bytes(git(ST,'show',SNAP+':.external-council-return.json'))
 # Conservatively redact credential-shaped spans from exported organisational prose.
 # Original corpus files and source Git blobs are never changed.
 redactions=[]
 credential_patterns=[rb"\b(?:gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,})\b",rb"\b(?:AKIA|ASIA)[A-Z0-9]{16}\b",rb"\bAIza[A-Za-z0-9_-]{30,}\b",rb"\bsk-(?:proj-|svcacct-)[A-Za-z0-9_-]{35,}\b",rb"-----BEGIN (?:[A-Z0-9 ]+ )?PRIVATE KEY-----.*?-----END (?:[A-Z0-9 ]+ )?PRIVATE KEY-----"]
 for r in manifest:
  if not r['path'].startswith('org-records/'):continue
  p=dest/r['path'];before=p.read_bytes();after=before
  for pattern in credential_patterns:
   after,n=re.subn(pattern,b'[REDACTED CREDENTIAL-SHAPED TEXT FOR COUNCIL EXPORT]',after,flags=re.S)
   if n:redactions.append({'path':r['path'],'matches':n,'originalSha256':r['sha256'],'reason':'Conservative export redaction; not a determination that the string is a live credential.'})
  if before!=after:
   p.write_bytes(after);r['originalBytes']=r['bytes'];r['originalSha256']=r['sha256'];r['bytes']=len(after);r['sha256']=hashlib.sha256(after).hexdigest();r['exportRedacted']=True
 jwrite(dest/'EXPORT-REDACTIONS.json',{'redactions':redactions,'sourceTreeChanged':False,'originalCorpusChanged':False})
 if redactions:
  for page in ['START-HERE.md','ORG-RECORDS-INDEX.md']:
   with (dest/page).open('a') as f:f.write('\nCredential-shaped spans in exported organisational prose were conservatively replaced. See EXPORT-REDACTIONS.json and originalSha256 in FILE-MANIFEST.json. No source Git file or original corpus record was modified.\n')
 # Supplementary files are measured after all content is finalized. Scan before zip.
 extra=[p for p in dest.iterdir() if p.is_file() and p.name not in {'FILE-MANIFEST.json','SECRET-SCAN.json'}]
 for p in extra:
  b=p.read_bytes();manifest.append({'path':p.name,'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),'gitMode':'100644'})
 findings=[]
 rules={'private-key':rb'-----BEGIN (?:[A-Z0-9 ]+ )?PRIVATE KEY-----','github-token':rb'\b(?:gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,})\b','aws-access-id':rb'\b(?:AKIA|ASIA)[A-Z0-9]{16}\b','google-api-key':rb'\bAIza[A-Za-z0-9_-]{30,}\b','openai-live-key':rb'\bsk-(?:proj-|svcacct-)[A-Za-z0-9_-]{35,}\b'}
 for r in manifest:
  p=dest/r['path'];b=p.read_bytes()
  if Path(r['path']).name in {'.env','.env.local','.env.production','id_rsa','id_ed25519'} or r['path'].endswith(('.p12','.pfx','.key')):findings.append({'path':r['path'],'rule':'private-credential-filename','sha256':r['sha256']})
  for rule,pattern in rules.items():
   for match in re.finditer(pattern,b):findings.append({'path':r['path'],'rule':rule,'line':b[:match.start()].count(b'\n')+1,'sha256':r['sha256']})
 scan={'at':NOW,'beforeFinalZip':True,'filesScanned':len(manifest),'bytesScanned':sum(r['bytes'] for r in manifest),'rules':list(rules)+['private-credential-filename'],'findings':findings,'result':'PASS' if not findings else 'REQUIRES_DISPOSITION','scope':'Tracked source and every included organisational/supplemental file, all bytes. Symlink targets scanned as text without dereferencing. Pattern scan is not proof of absence of arbitrary secrets.'}
 jwrite(dest/'SECRET-SCAN.json',scan)
 b=(dest/'SECRET-SCAN.json').read_bytes();manifest.append({'path':'SECRET-SCAN.json','bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),'gitMode':'100644'})
 jwrite(dest/'FILE-MANIFEST.json',{'main':head,'org':orghead,'files':manifest})
 print(json.dumps({'repo':name,'main':head,'staging':str(dest),'counts':counts,'files':len(manifest),'scan':scan['result'],'findings':findings}))
 if '--write-zip' in sys.argv:
  if findings:raise RuntimeError('Scan unresolved; zip not written')
  target=Path.home()/'Downloads'/(name+'-complete-20261103.zip')
  if target.exists():raise RuntimeError('Refusing to overwrite existing final archive')
  tmp=target.with_suffix('.zip.partial')
  with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED,compresslevel=6) as z:
   for r in manifest+[{'path':'FILE-MANIFEST.json','gitMode':'100644'}]:
    p=dest/r['path'];info=zipfile.ZipInfo(r['path'],(2026,11,3,0,0,0));info.create_system=3;info.external_attr=(int(r['gitMode'],8)<<16);info.compress_type=zipfile.ZIP_DEFLATED;z.writestr(info,p.read_bytes())
  with zipfile.ZipFile(tmp) as z:
   assert z.testzip() is None
   for r in manifest:
    b=z.read(r['path']);assert len(b)==r['bytes'] and hashlib.sha256(b).hexdigest()==r['sha256']
  tmp.rename(target);receipt={'repo':name,'main':head,'org':orghead,'path':str(target),'bytes':target.stat().st_size,'sha256':hashlib.file_digest(target.open('rb'),'sha256').hexdigest(),'zipManifestVerified':True,'secretScan':scan['result'],'files':len(manifest)+1}
  jwrite(E/(key+'-package-receipt.json'),receipt);print(json.dumps(receipt))
