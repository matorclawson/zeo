Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Record: rodriveracom/zeoconnect #161 content (the Google client file owner, and no terminal on stdin; C1, app/enrollment). Reviewed at the rebased commit d857be083ad3e5c5ae460f672818d02d66256fd1 on matorclawson:zeoconnect/google-client-owner-20261022-rebased (base main a8d15ce4). Verdict on the content: SOURCE ADEQUATE. Written 2026-10-21T23:47:49Z.
- The PR head is still 0cb7cf76, 264 commits behind. Its diff is byte-identical to d857be08's, by +/- line comparison.
- A verdict/v1 is issued only at the PR's actual head once it points at d857be08: the branch force-updated, or a new PR. That choice is the Architect's. The owner's sandbox refused the force-push, and the owner did not route around it.

What was read: the full diff, 5 files (+243/-6). Static; no python run. The owner reports make verify PASS (3295) and 38 tests in test_google_client_cli.py.
- The `set` path: when run as root, it takes the (uid, gid) of the Broker's own env file and fchowns the O_EXCL 0600 temp file to that owner BEFORE the atomic replace. The symlink refusal and the atomic write are unchanged.
- The `check` path refuses a client file the Broker would refuse (wrong owner).
- --from-stdin is refused with a terminal on stdin, and refused outside `set`, before anything is read. A decode or OS error on read is a fixed refusal; nothing from the download is printed.
- `except UnicodeDecodeError, OSError:` without parentheses is valid only from Python 3.14 (PEP 758). zeoconnect requires-python is >=3.14 and mypy targets 3.14, so this is not a defect here.
- P3: if the Broker env file is root-owned (misconfigured), owner resolves to root and the Broker refuses the client file; the check path reports it.
