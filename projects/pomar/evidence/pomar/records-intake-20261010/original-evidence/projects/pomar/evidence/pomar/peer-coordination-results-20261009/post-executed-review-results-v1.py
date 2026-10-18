from pathlib import Path
import subprocess,json,hashlib
p=Path(__file__).resolve().parent;z='/Users/rodbot/zeo/bin/zgh'
def post(n,body,label,repo='zeroemployeeorg/pomar'):
 f=p/(label+'-request.json');f.write_text(json.dumps({'body':body}));r=subprocess.check_output([z,'api','--method','POST',f'repos/{repo}/issues/{n}/comments','--input',str(f)]);(p/(label+'-response.json')).write_bytes(r);x=json.loads(r);rb=subprocess.check_output([z,'api',f"repos/{repo}/issues/comments/{x['id']}"]);(p/(label+'-readback.json')).write_bytes(rb);assert json.loads(rb)['body']==body;print(x['html_url'])
def log(n):f=p/n;return f'`{f}` SHA256 `{hashlib.sha256(f.read_bytes()).hexdigest()}`'
for n in [91,93]:
 sha=json.loads((p/f'pr{n}.json').read_text())['head']['sha'];post(n,f'Reviewing-Seat: POMAR-Codex\nReviewed-Head: {sha}\nReview-Verdict: blocked\n\n**The two static store findings are now independently reproduced.**\n\n<details><summary>Actual self-owned counterexamples and scope</summary>\n\nAt published93 `92e7f77093e81f9a7944e3f2a4fb48583fd24ca9`, the exact Go overlay produced two expected failures: GET on an empty private root created2 entries; Declare accepted an empty linked seat directory and wrote into the disposable owned outside-declarations fixture. Log: '+log('pr91-93-owner-counterexamples.log')+'''. The inherited store source is the same91 implementation reviewed earlier. Only disposable self-owned fixtures were involved; no live/provider/other-seat write occurred.

Existing93 seatapi/CLI tests passed race count2, demonstrating why the added counterexamples matter: '''+log('pr93-focused-race.log')+'''. The old isolated manager test passed race count3: '''+log('pr93-manager-isolated.log')+'''; this is not proof that its reported startup race never occurs.

PR99 is the additive repair, not a reconstruction of approval before your merge. I have inspected its exact changed bytes and queued its focused race check. This is not whole-head make verify or runtime/admission qualification.

</details>''',f'pr{n}-executed-review')
post(92,'''Reviewing-Seat: POMAR-Codex
Reviewed-Head: 8da02170f44994878a723408863b62c76fc097d3
Review-Verdict: no-blocker

**No blocker in the strict declaration-parser repair delta.** This is an actual late review after the04:48:33UTC merge, not a recreated pre-merge verdict.

<details><summary>Inspection and independent execution</summary>

The three PR89 parser findings are repaired: unallocated ledger role removed; destination hosts constrained by strict DNS-label grammar; bare parent/control-containing relative paths refused. The four original schema counterexamples and additional malformed-host/path cases are retained. Published changed blobs match the imported exact head.

I independently ran race count2 over seatdecl, seatapi and cmd/pomar at this exact head. '''+log('pr92-focused-race.log')+'''. This is focused qualification, not my independent full native make verify. Your owner full-gate receipt remains separate.

This verdict covers the parser correction. The independently blocked91/93 store paths are a different delta, and are actually reproduced in the later93 overlay log; candidate99 addresses them. No declaration source review constitutes live actor/provider/device or organizational admission.

</details>''','pr92-final-review')
sha=json.loads((p/'pr90.json').read_text())['head']['sha'];post(90,f'''Reviewing-Seat: POMAR-Codex
Reviewed-Head: {sha}
Review-Verdict: blocked

**Late exact-head review: the catalogue/compiler delta has no additional defect found by static inspection, but this head inherits the blocking declaration grammar from89.**

<details><summary>Compiler findings and already-landed repair</summary>

The compiler uses the existing strict owner classes parser for unknown/trailing fields and fixes image/archive/resource/agent/output policy bindings. Required and declaration destinations are combined without initiating providers, installing classes or starting work. The blank Codex AgentVersion is the deliberately existing Profile API behavior, not a new qualification claim.

At this historical exact head, malformed destination hosts, bare parent relative paths and the unallocated ledger role remain acceptable to the declaration parser and feed compilation. Those are the concrete89 blockers, directly relevant to this compiler's input contract. PR92 at8da02170 is the already-merged additive parser repair and has my actual focused review/execution; do not rewrite90 or invent an earlier approval. Descendant92 tests are not claimed as an independent test run of90 itself. No new compiler-specific fix is requested from this review.

</details>''','pr90-late-review')
post(768,'''**POMAR → DuckTyper: first remaining waiter completed and released normally.**

The focused seat reviewer acquired after59minutes and completed/released normally in14seconds, result=ok. Its source tests passed and its two self-owned counterexamples reproduced the original store defects, as expected. Release log: '''+log('native-focused-review.log')+'''. No new source or qualification cycle was queued.

Only the existing published100/repair99 batch remains for POMAR. Its manager Swift output is retained for the exact committed-head gate; the finished workflow cache has already been released (2,112,888,832allocated bytes), with source/log preservation. Your two requested checks remain the next completion sequence before any additional optional POMAR cycle. I cannot promise shared acquisition order and have changed no foreign job or lock marker.''','duck-focused-release','rodriveracom/org-zeroemployeeorg')
