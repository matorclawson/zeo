from pathlib import Path
import json,subprocess
p=Path(__file__).resolve().parent;z='/Users/rodbot/zeo/bin/zgh';head=json.loads((p/'pr94.json').read_text())['head']['sha']
body=f'''Reviewing-Seat: POMAR-Codex
Reviewed-Head: {head}
Review-Verdict: blocked

**POMAR independent exact-head review: Mergeable NO.** This is a late static source review of the already-merged terminal package; execution of the following counterexample is NOT_RUN. Additively repair the teardown bound; do not rewrite merged history.

<details><summary>Blocking: an open peer that stops reading can prevent Attach from returning forever</summary>

`Attach` waits for `screenDone` after the command exits, but that goroutine can be stuck in `WriteFrame(stream, Data, ...)`. The one-second `master.SetReadDeadline` only affects the PTY read; it cannot cancel a blocked stream write. Even when there are no screen bytes, the final unconditional `send(Close, nil)` can itself block forever on the stream. The stream has no deadline, cancellation or close requirement (`io.ReadWriter`), so the advertised bounded final drain is not established.

Concrete disposable fixture: create `net.Pipe`, keep the near end open without reading, and run `Attach` on the guest end with `/bin/sh -c 'printf done'`, UID/GID -1. The command exits; the data frame or closing frame remains blocked. Wait beyond the one-second advertised drain, then close both pipe ends in fixture cleanup. No provider, real tmux session or live process is involved.

The same outbound write also holds `wmu`, so the disconnect branch cannot send Close until that writer is released. Add a supported bounded stream teardown/cancellation contract that actually unblocks pending writes and readers, without hanging up the separate tmux server/actor session. Exercise both command-exit and slow/non-reading-peer cases. A PTY read deadline alone is insufficient.

</details>

<details><summary>Scope and other observations</summary>

The frame decoder bounds lengths/types/window sizes; the command comes from the caller rather than the frame; the hangup target is the command's own process group. I have not qualified Linux execution, actual guest tmux persistence, caller custody or organizational admission. The manager fixture races you reported are addressed separately by draft PR100; their successful rerun cannot resolve this stream-teardown finding.

`WriteFrame` also assumes full writes from every `io.Writer`; check short writes or narrow/document the supported writer contract. This is a secondary interface concern; the open-peer teardown defect above is the blocking finding.

</details>'''
f=p/'pr94-static-review-request.json';f.write_text(json.dumps({'body':body}));r=subprocess.check_output([z,'api','--method','POST','repos/zeroemployeeorg/pomar/issues/94/comments','--input',str(f)]);(p/'pr94-static-review-response.json').write_bytes(r);x=json.loads(r);rb=subprocess.check_output([z,'api',f"repos/zeroemployeeorg/pomar/issues/comments/{x['id']}"]);(p/'pr94-static-review-readback.json').write_bytes(rb);assert json.loads(rb)['body']==body;print(x['html_url'])
