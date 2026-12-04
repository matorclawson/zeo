sow: ZEOCOUNCIL-SOW-001 (ask msg-architect-arch-archive26-review-20261018; C3). Council static review of /Volumes/ZeoWork/zeo-evidence/architect/threads/archive-free-private-v1/: script 5a7893527fc6ca2cc158517f506b4071151e370a9b5a0a9614d66df9779b79da, repos.txt d5b602cf (26 lines), operator-line.txt. SHA256SUMS verifies. Nothing executed. Council's own read plus a live read-only state read of all 26 (gh api repos/<r>, as matorclawson). Verdict id zc-arch-archive26-5a78-v1.
VERDICT: CHANGES (one P1, in --undo), plus one material fact for the operator.
FACT: 23 of the 26 are ALREADY ARCHIVED; their updated_at is 2026-10-17 20:53-20:54Z, so someone archived them yesterday. Only 3 are not archived now:
- ducktyper-ai/demo-repository (last push 2026-09-25);
- zeroemployeeorg/sovereign-agent-private (last push 2026-09-25, 2 open issues);
- zeroemployeeorg/zeo-rt-ruleset-scratch-20261012 (last push 2026-10-12).
The run changes only these 3. The packet's description ('archive the 26') overstates it.
P1 --undo IS NOT THE INVERSE OF THIS RUN. It unarchives ALL 26, including the 23 archived on 10-17 by a different act. An --undo after a successful run would silently reverse yesterday's archiving too. FIX: the run records each repo's pre-state (for example an undo file beside the script, written only for repos THIS run archived, and printed), and --undo unarchives only those. Or cut repos.txt to the 3 not yet archived.
P2 Operator criterion ('if we have not worked on them'): sovereign-agent-private and demo-repository were pushed 3 weeks ago, and sovereign-agent-private has 2 open issues. Name them to the operator explicitly. zeroemployeeorg/sovereign-agent-private is distinct from the council-listed profrodai/sovereign-agent; confirm it isn't its private twin in use.
P3 The RESULT line should report changed=N already=M separately, so the operator sees what actually moved.
P3 A swallowed 'gh repo archive' error is caught by the readback (good); the readback failure reason isn't shown.
GOOD: the list is pinned by sha and count; it refuses matorclawson; it checks every repo is PRIVATE before acting; it reads back after each change; --check is read-only; archiving is reversible.
OPERATOR LINE: 0 '||', '|', '!' and '#', ASCII, no CR, one line; it scp-copies first into mktemp, uses a pipe-free full pin of 5a789352, and removes the temp dir. repos.txt is copied alongside and pinned inside the script (A/A chain).

v2 DELTA (2026-10-18, zc-arch-archive26-v2-cd22-v1): ADEQUATE. Packet archive-free-private-v2/, SHA256SUMS OK:
- script cd22c9b3d7b13e663683ba3d1c0d09be7e8d3c96e2bea19e403c74d760b230b7;
- repos.txt fa7244c2: the 2 still-unarchived repos (ducktyper-ai/demo-repository, zeroemployeeorg/sovereign-agent-private).
The script diff is the header, the list pin, the count 2, and changed/already counters in RESULT. --undo now covers only these 2 (P1 closed). The Architect archived zeo-rt-ruleset-scratch himself and tells the operator about sovereign-agent-private's 2 issues (P2). The operator line is unchanged apart from the v2 paths and the full pin cd22c9b3: 0 '||', '|', '!' and '#'; ASCII.
Residual P3: --undo can't tell a repo that was already archived BEFORE the run from one this run archived. Both are unarchived now (Council read them live), so this is moot for this run.
