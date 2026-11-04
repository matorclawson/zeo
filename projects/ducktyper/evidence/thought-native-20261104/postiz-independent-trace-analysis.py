from pathlib import Path
import json,hashlib,collections,sys
source=Path(sys.argv[1]); out=Path(sys.argv[2]);result=[]
for file in sorted(source.glob('*.jsonl')):
 rows=[json.loads(x)for x in file.read_text().splitlines()];roots=[]
 for row in rows:
  name=row.get('file','')
  if row.get('phase')=='writeFile-settled' and name.endswith('/2026-08-18/manifest.json'):
   roots.append(str(Path(name).parent.parent))
 for root in sorted(set(roots)):
  subset=[x for x in rows if root in json.dumps(x)]
  writes=[x for x in subset if x.get('phase')=='writeFile-enter' and x.get('file','').endswith('/manifest.json')]
  baseline=min((x['ms']for x in writes),default=None)
  summary=next((x for x in reversed(rows)if x.get('phase')=='trace-summary'),{})
  phases=collections.Counter(x.get('phase')for x in subset)
  result.append({'file':file.name,'sha256':hashlib.sha256(file.read_bytes()).hexdigest(),'root':root,'reference_first_manifest_write_ms':baseline,'reference_limit':'Reference is first manifest write, not instrumented native wait timer installation; do not invent exact timer timestamp.','counts':dict(phases),'trace_summary':summary,'events':[dict(x,relative_first_manifest_write_ms=x['ms']-baseline if baseline is not None and 'ms'in x else None)for x in subset],'causal_limit':'JS callback delivery is not kernel arrival. Missing registration/callback/boundary remains unknown; stop-settled is not a general async-drain proof.'})
out.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps([{'file':r['file'],'root':r['root'],'counts':r['counts'],'summary':r['trace_summary']}for r in result],indent=2))
