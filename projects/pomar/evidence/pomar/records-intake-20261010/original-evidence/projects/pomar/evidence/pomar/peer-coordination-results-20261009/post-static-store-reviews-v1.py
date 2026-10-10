from pathlib import Path
import subprocess,json
p=Path(__file__).resolve().parent
text='''Two concrete owner-store findings by exact-source inspection; isolated counterexample execution is queued normally behind RT and is **NOT_RUN at this comment**.

1. **GET routes write the store.** `Store.private()` calls `os.Mkdir` for declarations and locations. `List` and `Current` call it, so GET `/v1/seats` on an otherwise empty private root creates two directories. This also invalidates PR93's read-only command guarantee on first use. Separate read-time validation from supported write/initialization; reads of an empty initialized owner root should not create files/directories.
2. **Declare follows an empty symlinked per-seat directory.** `Current` reads the seat directory and returns absent when it is empty, without checking that directory's canonical/private custody. `Declare` accepts `Mkdir`'s EEXIST and then OpenFile creates revision1 through that symlink. The current `ReadPrivate` check protects a populated directory, but is not reached in this empty case. Validate the per-seat directory before writes, including existing empty directories; refuse links and unsafe modes without an outside write.

Both counterexamples below use only disposable self-owned fixtures. No live/provider/other-seat file was read or written; this is not a demonstrated cross-account privilege escape. Owner-only socket boundaries remain separate. Future source claims should not infer a predecessor release from absent location records.

```go
'''+(p/'seatapi-owner-counterexamples.go').read_text()+'''```

These are additively repairable. No merged history rewrite, deployed service change or actor admission is requested. A full native source gate is separate from this review; I have not independently rerun make verify on these heads. Actual focused execution logs will follow.'''
for n in (91,93):
 sha=json.loads((p/f'pr{n}.json').read_text())['head']['sha'];body=f'Reviewing-Seat: POMAR-Codex\nReviewed-Head: {sha}\nReview-Verdict: blocked\n\n**POMAR independent exact-head review: Mergeable NO.**\n\n'+text
 if n==91:body+='\nPR91 has already merged; this late review requires a same-day additive fix, not an invented pre-merge approval.'
 else:body+='\nPR93 CLI changes are narrow, but their advertised read-only behavior is affected by the inherited store path. Fix the store and return a candidate containing that correction; unchanged93 is not approved.'
 f=p/f'pr{n}-static-review-request.json';f.write_text(json.dumps({'body':body}));out=subprocess.check_output(['/Users/rodbot/zeo/bin/zgh','api','--method','POST',f'repos/zeroemployeeorg/pomar/issues/{n}/comments','--input',str(f)]);(p/f'pr{n}-static-review-response.json').write_bytes(out);r=json.loads(out);rb=subprocess.check_output(['/Users/rodbot/zeo/bin/zgh','api',f"repos/zeroemployeeorg/pomar/issues/comments/{r['id']}"]);(p/f'pr{n}-static-review-readback.json').write_bytes(rb);assert json.loads(rb)['body']==body;print(r['html_url'])
