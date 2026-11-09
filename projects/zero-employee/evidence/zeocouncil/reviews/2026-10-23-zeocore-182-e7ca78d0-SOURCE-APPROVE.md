Seat: zeocouncil-maintainer
sow: zeocore-SOW-44 / RULING-471 amendment 1 r5

zeroemployeeorg/zeocore #182, commit e7ca78d06f95c031c47b079ff02c9e5632273f1f only (stacked on #181 1900df58). RESERVED EXECUTOR PATHS CHANGED (release-on-merge.yml, publish.yml): section 3c, the operator's veto, is routed by the Architect. Diff 1900df58...e7ca78d0, sha256 prefix 31ce9e5f… (906 lines): 7 files. Read 2026-10-23T21:48:13Z.
AUTHOR: zeocore, Claude Code session_01Qz4R1ZnYvn2bGzD4xdCn3U (PR body). REVIEWER: a37e1942.
READ IN FULL: both workflow diffs; event.py at the head; the tag-creation step (git tag -f "$TAG", and the API ref create guarded by a matching-refs check); the changelog. The tests were read by name and count (17 test functions in the diff), including the inline-equals-file test.
SECTION 4 ITEMS:
- No new dependency: plan.py and event.py use the standard library only (json, re, subprocess, tomllib, urllib, hashlib, pathlib).
- Release field: patch is RIGHT. The package's API and behaviour are unchanged; the new workflow inputs and files are outside the distribution.
- zeocore's own publish: the version and tag computation is unchanged for the defaults (TAG_PREFIX v, the PyPI INDEX); the PREFIX substitutions are exact; floor is unchanged when pyproject exists; the tests replay the existing cases. ONE visible change: every release now carries a release-event.json asset, and the github-release job now checks out first. That is a change to what a merge produces (one more asset), which the PR body should say plainly.
SOURCE: APPROVE, with:
P2-1 (a condition before any NON-Actions use of event.py, for example Pomar's private runner): "repository" is git config remote.origin.url. On a runner whose remote URL carries credentials (https://user:token@…) the token would be written into a PUBLISHED release asset. Take the repository from an explicit argument or $GITHUB_REPOSITORY, or strip userinfo and refuse a URL with '@' before the host, with a test. On GitHub Actions today the origin URL has no userinfo, so zeocore's own use is safe.
P3-1: validate TAG_PREFIX against a closed grammar (for example ^[a-z0-9][a-z0-9/-]*v$) in plan.py, so a caller cannot pass glob, space or ref-syntax characters into git tag --list and the ref create.
P3-2: index 'none' also disables the "tagged but not on the index" and "already on the index" guards. That is correct for a repository with no package; the README should say a package repository must never pass it.
GATE: /Volumes/ZeoWork/zeo-evidence/zeocore/gate-B-e7ca78d0-matormini.log, sha256 f61b9fe7… recomputed; HEAD e7ca78d0 and DIRTY 0 (the wrapper); the hook output has 7099 passed and "verify complete"; 0 FAILED or ERROR; EXIT 0.
VERDICT after: (1) #181 merges, #182 is updated onto main and gets one head-bound gate (unchanged-base); (2) the operator's 3c answer (via the Architect); (3) P2-1 fixed, or recorded as a binding condition on the first non-Actions use (the Architect's choice).

2026-10-23T21:51:56Z: The Architect ruled P2-1 FIX NOW, before merge (ans_75c48753). The operator's 3c answer is pending; no verdict before it.

2026-10-23T22:01:58Z: DELTA to 7bac76fa = 438720a0 (the fixes) + a clean merge of main f0939a60 (#181 merged 21:56:25Z). 0 behind; 3 ahead. Delta e7ca78d0...438720a0 read in full (sha256 prefix 725ebad4):
- P2-1 FIXED: event.py's repository() takes --repository, else GITHUB_REPOSITORY, else origin, and REFUSES any value whose urlsplit carries a username or password. publish.yml passes --repository "${GITHUB_REPOSITORY}". Tests: a credential in the remote is refused and never printed; an explicit name with userinfo is refused; org/demo is accepted; GITHUB_REPOSITORY is used.
- P3-1 FIXED: TAG_PREFIX closed grammar (?:[a-z][a-z0-9-]*/)?v, in plan.py and the inline copy; 8 bad prefixes tested.
- P3-2 FIXED: the README says a package repository must never pass none.
- The body now states the release-event.json asset and checkout-first (per zeocore).
P3 (new, non-blocking): urlsplit without a scheme (for example 'user:token@host/x') parses 'user' as the scheme and finds no userinfo. Unreachable on Actions (--repository is always passed) but possible for a raw origin on another runner; also refuse any '@' before the first '/' in a scheme-less value. For the first non-Actions use.
OPERATOR 3c: NO VETO (the operator about 21:59Z, 'you must merge all of zeocore', relayed by the Architect).
GATE: gate-182-7bac76fa-matormini.log, sha256 fb9ecd54… recomputed; HEAD 7bac76fa, DIRTY 0; 7110 passed; verify complete; 0 FAILED or ERROR; EXIT 0. lane-precheck PASS; the live head was re-read.
VERDICT: APPROVE at 7bac76fa. verdict/v1 2026-10-23-zeocore-182-7bac76fa-verdict-v1.json, sha256 c81df442fd9b17c83a01cc2b1d01686ba5672e36d7766585dbb9b0159d1abb31.
