Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19

rodriveracom/zeoconnect #240 (release/2 actuator half; the root installer), head dce20e4966049ec1ef97c8c9209c0c324171d80d (live at 15:28:43Z), read 2026-10-24T15:29:48Z. Reviewed at the Architect's request (ans on #241 signing). METHOD: a Council-delegated agent did a static read of the full diff, actuator.py lines 1-547, and the relevant main code (release.py, build.py, ssh_gate.py, host.py, engine.py); nothing was run. NOT READ: the gate log (455a13ab per the body), real pip and uv behaviour, the host's sshd and pam environment.
BASE: the merge-base is 9a1c3d0a, but main is now a73fb72b (#241 merged). An update and a fresh gate are needed before any verdict.
DISPOSITION: CHANGES (no P1).
HOLDS:
- argv lists, no shell, timeouts;
- every listed file is hashed against SHA256SUMS before install, each extra's pin must equal its SHA256SUMS digest (:307), and pip --require-hashes re-hashes the ./ wheels;
- receive uses O_EXCL, and FILE_NAME has no '/';
- a refused install holds with an alert, 'current' is untouched until os.replace;
- (c) cwd=dist is now only on the pip -r step (test :556-565);
- the duplicate ./ line (:275) and the ./x.tar.gz, ../, ~, -e, file: and '@' forms are refused (:263-282).
P2-1 (required, the same bar as #241's P2-1). Guards with no test that fails when removed:
- :275 duplicate ./ line;
- :301 more than 4 extras;
- :299 own wheel exactly once and release.json present (no 'incomplete' test);
- :307 right hash plus a second hash (a membership mutant survives; the same as #241's N1);
- the LOCAL_REFERENCE alternatives (\., ~, --editable, leading \s*), and no ./x.tar.gz case;
- the pip argv: nothing asserts --require-hashes or --no-deps (:329-330). Removing --require-hashes survives, and it is the only binding for the PyPI dependencies.
P3-1: unparsed lines still pass. A bare https:// line, -r, -c, -f/--find-links, -i/--index-url, --extra-index-url, --trusted-host and --no-binary pass :264, while the body claims URL refusal. Refuse every non-comment line that is neither ./<wheel> nor name==… (bounded today by the verifier and --require-hashes).
P3-2 (pre-existing): no --only-binary :all: (an sdist fallback would build as root; the build-isolation hashing claim is the agent's recollection, NOT checked against pip's source); no --isolated, PIP_CONFIG_FILE=/dev/null or explicit env=.
P3-3: the venv is made with a PATH-resolved python3 (:324), not the checked 3.14 interpreter; no -I on venv or the import check; no explicit umask.
P3-4 (pre-existing): requirements.txt need not be listed in SHA256SUMS (:303).
PARITY (actuator vs the #241 verifier; all fail closed except one):
- the same hash twice is accepted (set);
- uppercase and other wheel tags are accepted (FILE_NAME);
- a zeoconnect-<other> extra is accepted;
- leading whitespace is REFUSED where the verifier accepts it (the release would be lost at install; the builder writes column 0, not checked against real uv output).
DESIGN NOTE for the Architect (outside the delta): the import check '.venv/bin/python -c "import app.main"' (:341) runs release and dependency code as ROOT, and more code with extras. The precheck already runs it as zeoconnect-web (:378); consider dropping the root import check or running it as the service user.
ROLLOUT (binding, UNSATISFIED): #240's actuator installed (attended, root, generation bump) BEFORE the swap PR #242 vendors a wheel; the consumer's installed copy is upgraded in lockstep (it pins the actuator's sha256, host.py:139-147). A release/2 reaching the old actuator is refused, held, then terminal 'not switched', never retried.
AUTHOR zeoconnect-ops. REVIEWER a37e1942.

2026-10-24T15:47:39Z DELTA to 5b98c222b418e29349ffbf90fb595d51353ded4b (rebased; merge-base a73fb72b = live main). METHOD: a Council-delegated static read of the full diff and actuator.py in full, with pip 25.2's req_file.py and configuration.py read from source (a local copy; the host's pip version was not checked).
- P2-1 CLOSED: each named guard's test fails by assertion when the guard is removed (duplicate ./, >4 extras plus exactly-4, own wheel and release.json, right-hash-plus-another, the .whl and OWN_WHEEL rules, options on pinned lines, --require-hashes, --no-deps, --isolated, cwd).
- P3-1 PARTLY (see N1). P3-2 PARTLY (--isolated added; --only-binary not taken, as stated). P3-3 PARTLY (sys.executable -I for the venv, -I on the import check; umask not taken, as stated). P3-4 NOT CLOSED (requirements.txt need not be in SHA256SUMS; bounded by the verifier's exact file set).
- Parity: now equal on the join, comments, ./ rules, hash case, duplicate hash and leading space. The actuator still accepts uppercase, other-tag and zeoconnect-named extras (the verifier refuses them, so this fails closed), and is stricter on options (a verified release using them would be refused at install, terminal; the author reports all 67 live requirements files parse).
- NEW N1 (P3; form (b) is a regression from dce20e49's replace()): two forms hide a line from BOTH the actuator and the verifier while pip still reads it. (a) a comment ending in a backslash (pip does not continue comments; our regex joins the next line into it); (b) a backslash followed by a blank line ('\\\n\s*' crosses the empty line, pip stops). The hidden line can be ./unlisted.whl --hash=…, --extra-index-url or -i. Bounded by --require-hashes and the verifier's exact file set. FIX before the attended install (each later actuator change costs a generation bump): join only '\\\n[ \t]*', refuse a continuation from a comment, and fix release.py:219 in lockstep.
- P3: --isolated still loads /etc/pip.conf and PIP_CONFIG_FILE; pass a minimal env= or PIP_CONFIG_FILE=os.devnull. Test gaps: steps[0][0] == sys.executable is not asserted, and dropping PIN.search survives.
- Gate: the body gives HEAD 5b98c222, DIRTY 0, EXIT 0, log 6d67ad1f. /Volumes/ZeoWork/zeoconnect-ops/verify-240c.log hashes to that value (3725 passed, 705 skipped, EXIT 0). The log has no HEAD or DIRTY line, so the binding rests on the body.
DISPOSITION: APPROVE (no P1 or P2); verdict/v1 2026-10-24-zeoconnect-240-5b98c222-verdict-v1.json. STRONGLY RECOMMENDED before the attended install: N1 and the pip env (otherwise a second root install later).
BINDING ROLLOUT (unsatisfied): #240's actuator installed (attended, root, generation bump) with the consumer copy in lockstep (host.py:139-147 pins its sha256) BEFORE swap PR #242 vendors a wheel. The root import check stays the Architect's design call.

2026-10-24T15:57:40Z DELTA 5b98c222..04aed33f8a76546d0f59b6a4c46d9b351440c4cf (2 files, +69/-8), read by me IN FULL:
- N1 CLOSED on the actuator side: a comment line ending in a backslash is refused; the join is now '\\\n[ \t]*', so a blank line ends a continuation as in pip. Tests: the comment continuation, and a backslash then a blank line then '-i'.
- PIP_CONFIG_FILE=os.devnull is now on both pip steps (the test asserts 2 devnull, 2 none).
- requirements.txt must be in SHA256SUMS (P3-4 CLOSED, tested).
- steps[0][0] == sys.executable is asserted.
- The PIN.search mutant is killed (author's report).
- I checked the actuator's comment rule against pip's join_lines (COMMENT_RE matched at line start). An inline comment ending in a backslash is joined by both pip and the actuator into a comment, so nothing is hidden from pip that the actuator reads.
- The body gate: HEAD 04aed33f8a76546d0f59b6a4c46d9b351440c4cf, DIRTY 0, EXIT 0, log 9d5435cb. Base a73fb72b = live main. Lane precheck PASS.
APPROVE at 04aed33f8a76546d0f59b6a4c46d9b351440c4cf; verdict 2026-10-24-zeoconnect-240-04aed33f-verdict-v1.json. The 5b98c222 verdict is superseded.
BINDING ROLLOUT: install #240 (attended root, generation bump) with the consumer copy in lockstep, AND merge #246 (the verifier fix) before the root install, as both seats agree; then #242 may vendor a wheel.
