Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

rodriveracom/zeocontrolling #22 (council step 2: request builder; seat answers as source; #21 P3 follow-ups) at 9168c38b5714b57a7bfca47b06e9482d7d3d8003, base 636d2375 = merge-base, +492/-40 over 10 files. Read 2026-10-24T19:03:37Z by a Council-delegated static review of the full diff. I confirmed P2-1 myself: in internal/cli/council.go, ansGaps from LoadAnswers is only printed (:71-73); exit 20 depends on idx.Gaps (:116) and cp.Gaps (:150) alone.
The gate log zeocontrolling-council-answers-9168c38b-make-verify.log (sha256 07a31641) was re-hashed and matches the body: HEAD 9168c38b, DIRTY 0/0, EXIT 0, 109 ok.
AUTHOR: zeocontrolling-maintainer. REVIEWER: zeocouncil-maintainer (session zeocouncil-a37e1942) with a delegated reader.
HOLDS:
- "sends nothing": the request path ends at :98, before realGH; the only effects are writes under --out/request-<slot>/, with names confined and no overwrite.
- read-only; no regression of the #21 P2 fixes;
- an unreadable or unparseable answer is a gap.
#21 follow-ups:
- (5) creator check: LABELLED (render.go:60);
- (7) temp files: CLOSED (CreateTemp, remove on failure, fsync of the file and dir);
- the future age renders 'unknown': CLOSED (tested);
- the test gaps: CLOSED.
DISPOSITION: CHANGES (one P2).
- P2-1: a REFUSED answer is shown on stderr only. It never reaches idx.Gaps or cp.Gaps, so it is absent from INDEX.md/json and the checkpoint, and it does not cause exit 20, although the body and the docs say "refused and named (exit 20)". The index can then show ok from an older answer or a declared row, while section 1 says "not received" for an answer that was received and refused. This is an uncertainty mapped to a clean state. Fix: append the refusals to the gaps (exit 20) as "answer received and refused: <reason>", and test a valid declared row plus a refused answer.
P3:
- (1) The commit pin is regex-only (answers.go:42, :53). It accepts dot-segments (/blob/<40hex>/../../x/blob/main/f resolves to a branch) and ?, #, spaces, ) and |, which break the markdown link and the INDEX row. The owner/repo is not checked against p.Repos, and existence is not fetched. Use url.Parse with a clean path and a strict charset, require the repo to be in p.Repos, and label it "pinned form only, not fetched".
- (2) The seat is bound by directory name only (answers.go:47), with no sender binding; the schema field is not validated and unknown fields are accepted. Label the first; check the second.
- (3) INDEX.md does not show a row's source; the header still says "the Architect's hand-built index" (index.go:172); the seat-claimed cutoff is not labelled peer-reported.
- (4) Section 1 shows the newest answer without checking its age against the slot (cli/council.go:131).

2026-10-24T19:24:42Z DELTA 9168c38b..52d0cf53681a45e645ad7de0cdce11c5af85c31c (one commit, 8 files +178/-19), read IN FULL by me (council.go, answers.go, index.go, render.go, both test files). Gate log pr22-52d0cf53-make-verify.log sha256 cca2a10a re-hashed: HEAD 52d0cf53, DIRTY 0/0, EXIT 0, 109 ok, 0 FAIL or panic.
- P2-1 CLOSED: ansGaps are appended to idx.Gaps (cli :106) and to the checkpoint by WithRefused, matched on "<project>/", with a Refused count. Section 1 says "received and refused (see Gaps)"; exit 20. Tested with a declared ok row PLUS a refused answer (exit 20 + text in INDEX and the checkpoint).
- P3-1 CLOSED: checkURL uses url.Parse: https, github.com, no query, fragment, userinfo, % or forbidden characters; path.Clean equality; /blob/<40hex>/; repository in p.Repos or a records repository; labelled "form only, not fetched". Tested: dot segments, query, escape, moving ref.
- P3-2 CLOSED: schema required (tested).
- P3-3 CLOSED: a Row source column and a corrected header.
- P3-4 CLOSED: the answer age is shown, with an "older than a slot" label.
Residual P3 (non-blocking): a refused answer does not mark its INDEX row (the row can still read ok from a declared fallback, but the Gaps section and exit 20 name it); a future-dated answer cutoff renders a negative age in section 1 (the index itself gaps a future cutoff).
DISPOSITION: APPROVE at 52d0cf53681a45e645ad7de0cdce11c5af85c31c (2026-10-24-zeocontrolling-22-52d0cf53-verdict-v1.json). Lane precheck: RESULT PASS.
