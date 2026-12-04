"""sow: dt-library-SOW-01 rev24. PROPOSED ONE-item diagnostic; no execution authority yet.
Inert until reviewer adoption marker binds this exact script SHA. One item-2
native diagnostic, no admission/store/network fetch. No text in result/log.
"""
import datetime,hashlib,json,os,sys,subprocess,uuid,re,html,unicodedata,stat,signal
from collections import Counter
from pathlib import Path
sys.dont_write_bytecode=True
PRIVATE=Path('/Volumes/ZeoWork02/rodbot/dt-library/private-evidence/rasa-six-20261026')
SOURCE=Path('/Volumes/ZeoWork02/rodbot/dt-library/longest-probe-20261026')
ROOT=Path('/Volumes/ZeoWork02/rodbot/dt-library/runtime/rasa-item2-parser-diagnostic-v3-20261026')
PRIOR=Path('/Volumes/ZeoWork02/rodbot/dt-library/runtime/rasa-six-code-guard-production-20261026')
def digest(b):return hashlib.sha256(b).hexdigest()
def pinned(path,sha):
 b=Path(path).read_bytes();assert digest(b)==sha;return json.loads(b)
def save(path,value):
 b=(json.dumps(value,sort_keys=True,indent=2)+'\n').encode();fd=os.open(path,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600)
 with os.fdopen(fd,'wb') as out:out.write(b);out.flush();os.fsync(out.fileno())
assert os.geteuid()==501 and os.getpriority(os.PRIO_PROCESS,0)==10
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=SOURCE,text=True).strip()=='d37985d39ea36fcc9d74eee6cab98449b88335ef'
assert not subprocess.check_output(['git','status','--porcelain'],cwd=SOURCE,text=True).strip()
approval=json.loads((PRIVATE/'item2-parser-diagnostic-v3-reviewer-adoption.json').read_text())
assert approval['reviewer']=='zeoreviewer' and approval['state']=='APPROVED_NO_TEXT_OUTPUT' and approval['script_sha256']==digest(Path(__file__).read_bytes())
council=json.loads(Path('/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/item2-parser-diagnostic-v3-council-adoption.json').read_text())
assert council['reviewer']=='zeocouncil' and council['state']=='PASS' and council['script_sha256']==digest(Path(__file__).read_bytes())
config=json.loads((PRIVATE/'received-normalization-source-inputs.json').read_text())
trusted=pinned(config['trusted_config'],'eaae4d60fddbc265a0c797a3447d09a836dc9e131ee4a5af198bebfa9e0d7bbe')
manifest=pinned(trusted['manifest_path'],'7af8299bdb911f10ead93e077854b50482e83137035a16b4ff093b9e9f36f60a')
bootstrap=pinned(config['bootstrap'],'9ce1b3dddac7a572786ba8bd336525db7fa5bc2f9b11329d236b8ef9e9df1a40')
selected=pinned('/Volumes/ZeoWork/dt-library/delivery/Rasa-six-518f440-read-only-projection-hash-pairs-20261026.json','1fcc0ffaf0f2a9464968870e783c9f0bd011a344e5fa4f38fb4563c3ad74dcc5')
seal=pinned(PRIOR/'SEALED-NOTHING.json','d52089346e3d704ef5ceab3421191c016f9a7270320df74922c33b38dfa5f199');assert seal['replay_forbidden'] and seal['currently_readable_revision_rows']==0
grant=json.loads((PRIVATE/'item2-parser-diagnostic-v3-authority.json').read_text())
assert grant['state']=='AUTHORIZED' and grant['issuer']=='architect' and grant['script_sha256']==digest(Path(__file__).read_bytes()) and grant['outer_seconds']==300
assert not ROOT.exists();os.umask(0o077);ROOT.mkdir(mode=0o700)
save(ROOT/'DIAGNOSTIC-ONCE-INTENT.json',{'sow':'dt-library-SOW-01 rev24','authority':grant['reference'],'review_reference':approval['reference'],'council_reference':council['reference'],'script_sha256':digest(Path(__file__).read_bytes()),'ordinals':[2],'new_gets':0,'admission_actions':0,'canonical_store_actions':0,'started':datetime.datetime.now(datetime.timezone.utc).isoformat(),'nonce':uuid.uuid4().hex})
sys.path[:0]=[str(SOURCE),bootstrap['source_worktree']]
from zeofetch.public_pages import PublicPageAuthority,PublicPageQuery
from dt_library.source_bridge import ZeofetchSourceBridge
from dt_library.admission_evidence import Subject,InventoryCustodyPin,ReviewedInventoryReader,ReviewedManifestReader
from dt_library.admission_runner import NativeConversionAdapter
from dt_library.conversion_runner import ConverterPin
import dt_library.readiness as privacy_rules
import dt_library.code_ranges as parser_proof
from dt_library.conversion_audit import ConversionAudit
from dt_library.public_page_receiving import receive_public_page

def detection_views(text):
 mapping=list(range(len(text)));views=[('raw',text,mapping)]
 out=[];mapped=[];cursor=0
 for m in re.finditer(r'&(?:#[xX][0-9a-fA-F]+;?|#\d+;?|[A-Za-z][A-Za-z0-9]+;?)',text):
  out.append(text[cursor:m.start()]);mapped.extend(range(cursor,m.start()));v=html.unescape(m.group());out.append(v);mapped.extend([m.start()]*len(v));cursor=m.end()
 out.append(text[cursor:]);mapped.extend(range(cursor,len(text)));entity=''.join(out)
 if entity!=html.unescape(text):mapped=None;entity=html.unescape(text)
 views.append(('entity',entity,mapped));out=[];backmap=[];cursor=0
 for m in privacy_rules._BACKSLASH.finditer(entity):
  out.append(entity[cursor:m.start()]);backmap.extend(mapped[cursor:m.start()] if mapped is not None else []);out.append(m[1]);backmap.extend([mapped[m.end()-1]] if mapped is not None else []);cursor=m.end()
 out.append(entity[cursor:]);backmap.extend(mapped[cursor:] if mapped is not None else []);escaped=''.join(out);backmap=backmap if mapped is not None else None
 assert escaped==privacy_rules._BACKSLASH.sub(r'\1',entity)
 views.append(('escaped',escaped,backmap));nf=[];nm=[]
 for i,c in enumerate(escaped):
  v=unicodedata.normalize('NFKC',c).casefold();nf.append(v);nm.extend([backmap[i]]*len(v) if backmap is not None else [])
 normalized=unicodedata.normalize('NFKC',escaped).casefold();views.append(('normalized',normalized,nm if ''.join(nf)==normalized and backmap is not None else None))
 return views

def complex_trigger(value,start):
 i=start+1
 while i<len(value) and value[i]!=']':
  if unicodedata.normalize('NFKC',value[i])!=value[i]:return 'nfkc',i
  if value[i] in '\n\r()\\[' or i-start>4096:
   return ({'\n':'newline','\r':'newline','(':'paren',')':'paren','\\':'backslash','[':'nested_bracket'}.get(value[i],'unclosed'),i)
  i+=1
 if i==len(value):return 'unclosed',start
 i+=1
 if start>0 and value[start-1]==']' and i<len(value) and value[i] in '([':return 'adjacent_chain',i
 if i<len(value) and value[i]=='(':
  i+=1;dest=i-1
  while i<len(value) and value[i]!=')':
   c=value[i]
   if c in '\n\r(\\[]"\'<' or c.isspace() or not c.isascii() or i-dest>4096:
    reason=({'\n':'newline','\r':'newline','(':'paren','\\':'backslash','[':'nested_bracket',']':'nested_bracket','"':'dest_quote',"'":'dest_quote','<':'dest_angle'}.get(c))
    if reason is None:reason='dest_space' if c.isspace() else ('dest_nonascii' if not c.isascii() else 'unclosed')
    return reason,i
   i+=1
  if i==len(value):return 'unclosed',start
 return None

# All ASTs and text stay in memory; only fixed enums, booleans, counts and
# whole-document/receipt hashes leave this function. Positions are never emitted.
def classify(native,output,item):
 text=output.decode('utf-8');proposals=parser_proof._candidates(output)
 assert len(proposals)<=64
 asts=[parser_proof._parse(output,r) for r in parser_proof.READERS]
 candidate_states=[]
 states=Counter();proven=parser_proof.code_ranges(output)
 for proposal in proposals:
  probe=parser_proof._probe_body(output,proposal)
  if probe is None:
   states['probe_unavailable']+=1;candidate_states.append((proposal,'probe_unavailable'));continue
  altered,token=probe
  agreement=[parser_proof._only_code_change(a,parser_proof._parse(altered,r),token) for a,r in zip(asts,parser_proof.READERS)]
  status='both' if all(agreement) else 'declared_only' if agreement[0] else 'commonmark_only' if agreement[1] else 'neither'
  states[status]+=1;candidate_states.append((proposal,status))
 masked=parser_proof.mask_code(output,proven).decode('utf-8')
 def node_counts(value):
  out=Counter()
  def walk(v):
   if isinstance(v,dict):
    if v.get('t') in {'Code','CodeBlock','RawInline','RawBlock'}:out[v['t']]+=1
    for x in v.values():walk(x)
   elif isinstance(v,list):
    for x in v:walk(x)
  walk(value);return {k:out[k] for k in ['Code','CodeBlock','RawInline','RawBlock']}
 fields=[('body',text,masked)]+[('title',item.title,item.title)]+[('author',v,v) for v in item.authors]+[('citation_url',item.citation_url or '',item.citation_url or '')]
 counts=Counter()
 for field,value,shape in fields:
  ent=html.unescape(shape);esc=privacy_rules._BACKSLASH.sub(r'\1',ent);norm=unicodedata.normalize('NFKC',esc).casefold()
  def position_class(viewpos,mapping):
   if field!='body':return 'metadata'
   if mapping is None or viewpos>=len(mapping):return 'unknown_mapping'
   bytepos=len(shape[:mapping[viewpos]].encode('utf-8'))
   state=next((state for proposal,state in candidate_states if proposal.start<=bytepos<proposal.end),None)
   return 'candidate_'+state if state is not None else 'outside_candidate'
  for view,v,mapping in detection_views(shape):
   found=privacy_rules._complex_links(v)
   if found:
    selected_trigger=None
    for m in re.finditer(r'\[',v):
     result=complex_trigger(v,m.start())
     if result is not None:selected_trigger=(m.start(),result);break
    if selected_trigger is None:counts[(field,view,'shape_rule','unmapped','unknown_mapping','unknown_mapping')]+=1
    else:
     start,(reason,pos)=selected_trigger
     counts[(field,view,'shape_rule',reason,position_class(start,mapping),position_class(pos,mapping))]+=1
  val_norm=unicodedata.normalize('NFKC',privacy_rules._BACKSLASH.sub(r'\1',html.unescape(value))).casefold()
  try:
   if field=='body' and proven:
    privacy_rules._rendered(norm,compact=False);privacy_rules._rendered(norm)
   else:privacy_rules._rendered(privacy_rules._hard_breaks(val_norm),compact=False)
  except privacy_rules._ComplexLink:counts[(field,'normalized','rendered_prose_refusal','unmapped','unknown_mapping','unknown_mapping')]+=1
 return {'candidate_count':len(proposals),'proven_count':len(proven),'candidate_agreement_counts':dict(sorted(states.items())),'declared_ast_node_counts':node_counts(asts[0]),'commonmark_ast_node_counts':node_counts(asts[1]),'finding_attribution':[{'field_id':f,'scanner_view':v,'branch':branch,'complex_link_rule':reason,'bracket_position_class':start,'trigger_position_class':pos,'count':n} for (f,v,branch,reason,start,pos),n in sorted(counts.items())]}

pins=[]
for v in trusted['inventory_pins']:
 p=dict(v);p['subject']=Subject(**p['subject']);p['path']=Path(p['path']);pins.append(InventoryCustodyPin(**p))
authority=PublicPageAuthority(Path(bootstrap['root']),policy_pins=bootstrap['policy_pins'],producer_revision=bootstrap['producer_revision'])
reader=ReviewedManifestReader(Path(trusted['manifest_path']),trusted['manifest_sha256'],frozenset(trusted['reviewers']),ZeofetchSourceBridge(PublicPageQuery(authority)),ReviewedInventoryReader(tuple(pins)))
pin=ConverterPin(python=Path('/Volumes/ZeoWork/dt-library/runtime/pandoc-released-0252-20261019/bin/python'),pandoc=Path('/opt/homebrew/Cellar/pandoc/3.11/bin/pandoc'),pandoc_sha256='23908d6bc347072befa2bfe312f2c1c44a7c9c2e9e60bb5d41069245454b3236',core_version='0.25.2',pandoc_size=277804848,python_version='3.14.6',bootstrap_executables=(Path('/opt/homebrew/Cellar/python@3.14/3.14.6/Frameworks/Python.framework/Versions/3.14/Resources/Python.app/Contents/MacOS/Python'),))
audit=ConversionAudit(ROOT/'diagnostic-conversion.sqlite3',expected_pandoc_sha256=pin.pandoc_sha256);attempts=ROOT/'attempts';attempts.mkdir(mode=0o700);converter=NativeConversionAdapter(pin,audit,attempts)
rows=[];failure=None
def bounded_timeout(signum,frame):raise TimeoutError()
signal.signal(signal.SIGALRM,bounded_timeout);signal.alarm(300)
try:
 for record in config['subjects']:
  ordinal=record['ordinal']
  if ordinal!=2:continue
  subject=Subject(**record['subject']);item=reader.current(subject,now=datetime.datetime.now(datetime.timezone.utc),admission_id='diagnostic_'+uuid.uuid4().hex);assert item is not None
  page=receive_public_page(authority,subject.source_handle,subject.raw_sha256,record['source_revision']);assert dict(page.projection_receipt())==selected['rows'][ordinal]['projection_receipt']
  observed=[]
  def capture(candidate):
   output=candidate.markdown;receipt=candidate.normalization;assert receipt is not None
   # Read ONLY the existing maintained native worker artifact while its callback
   # is active. No process function or product code is wrapped or replaced.
   files=list(attempts.glob('*/markdown.txt'));assert len(files)==1
   fd=os.open(files[0],os.O_RDONLY|os.O_NOFOLLOW)
   with os.fdopen(fd,'rb') as source:
    info=os.fstat(source.fileno());assert stat.S_ISREG(info.st_mode) and info.st_uid==501 and stat.S_IMODE(info.st_mode)==0o600
    raw=source.read(8_000_001)
   assert len(raw)<=8_000_000 and digest(raw)==receipt.input_sha256 and digest(output)==receipt.output_sha256
   assert receipt.record()==json.loads((PRIOR/f'normalization-receipt-{ordinal}.json').read_text())
   codes=list(privacy_rules.check_public_values(item.candidate(output),item.inventory).findings)
   # The patched rule may clear the prior finding; report actual codes unchanged.
   # No persistent candidate copy is needed: classification occurs in memory.
   observation=classify(raw,output,item)
   row={'ordinal':ordinal,'finding_codes':codes,'native_sha256':digest(raw),'normalized_sha256':digest(output),'normalization_receipt':receipt.record(),**observation}
   save(ROOT/f'fixed-protection-{ordinal}.json',row);observed.append(row)
  assessment=converter(page,capture);assert assessment.state=='pending_privacy' and len(observed)==1;rows.extend(observed)
except BaseException as error:failure=type(error).__name__
finally:
 signal.alarm(0)
 audit.close()
 # The maintained native temporary directory is deleted before converter return.
 # Assert actual directory emptiness; no private copy was created by observer.
 scratch_empty=not any(attempts.iterdir());assert scratch_empty
 save(ROOT/'CANDIDATE-DELETION-RECEIPT.json',{'observed_at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'observer_persistent_candidate_copies':0,'maintained_attempts_directory_empty':scratch_empty,'candidate_text_exported':False})
result={'sow':'dt-library-SOW-01 rev24','authority':grant['reference'],'script_sha256':digest(Path(__file__).read_bytes()),'finished':datetime.datetime.now(datetime.timezone.utc).isoformat(),'diagnostic_only':True,'new_gets':0,'admission_actions':0,'canonical_store_actions':0,'real_item_fixed_codes_empty':len(rows)==1 and rows[0]['finding_codes']==[],'rows':rows,'failure_class':failure,'automatic_retry':False}
save(ROOT/'diagnostic-result.json',result)
print(json.dumps({'diagnostic_only':True,'items':len(rows),'failure_class':failure,'result_sha256':digest((ROOT/'diagnostic-result.json').read_bytes())}),flush=True)
raise SystemExit(0 if failure is None and len(rows)==1 else 2)
