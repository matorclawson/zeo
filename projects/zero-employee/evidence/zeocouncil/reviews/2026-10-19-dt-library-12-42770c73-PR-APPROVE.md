sow: dt-library-SOW-01 (msg-dt-library-resume-20261019-source12-worker-policy-review). Council exact-head review of rodriveracom/dt-library#12 at 42770c73571f90b49f455fae742cabfa56ceaf33 (tree 22a63721; base main f3f24cc5, 0 behind; 2 commits carrying the sow line; 5 files: tests, docs, README and the mutation harness; production worker policy UNCHANGED). It closes Council's zc-dtl10-c27a-v1 P3s. Verdict id zc-dtl12-4277-v1.
REVIEW:
(a) ASCII and delimiter refusal: unsupported runtime-root names ('runtime-é', a newline, a '"', a backslash) refuse BEFORE any child start (_bounded not called), with a durable 'exception/worker_failed' audit row. Mutants: worker_ascii_path_refusal_skipped and worker_delimiter_path_refusal_skipped.
(b) TMPDIR: in the native test, the worker changes cwd into a nested directory and then mkdtemp(prefix='zeocore-pandoc-bin-'); the parent must be the ATTEMPT root. Dropping TMPDIR sends it to the system temp, which fails the assertion (mutant worker_tempdir_environment_dropped).
(c) /dev/null: writing /dev/null succeeds and writing /dev/zero is denied. Widening the literal to subpath "/dev" lets the /dev/zero write succeed (mutant worker_devnull_exception_widened).
(d) the mutation gate now refuses non-macOS hosts ('no gate result', exit 1).
RECEIPT: org-ducktyper-ai f8df0b3d worker-policy-tests-20261019. combined-acceptance.txt names head 42770c73 and tree 22a63721; sha256.txt binds combined-verification.txt (09c79862, equal to Council's fetch): 76 tests OK, 38/38 KILLED BY ASSERTION, including the 4 new ones; the native test executed. Python: static review. Precheck PASS.
VERDICT: APPROVE. zc-dtl10 P3s CLOSED.
P3: print the head and tree inside the verification log itself, so the log is head-bound alone and not only through the acceptance file and sums.
BINDING CONDITIONS: none.
