sow: ZEO-LEDGER-SOW-2 / ZEOCOUNCIL-SOW-001 / zeoconnect-ops-SOW-11. Council's own checks.
#919 at 59c6c5bcef929e5539c07ea8f6a414f3e4b68df0 (zc-org919-59c6-v1): PATH-NAMED APPROVE. 3 MODIFIED, sha256 read at the head: design.md d888b197..., qualification.md 00f41450..., ruling-request.md acbd144e..., equal to Council's cfac3be1 values (zc-rt715-p3-cfac-v1). 1 commit; precheck PASS; D2 v38 needs PERMITTED_MODS for exactly the three.
#920 at 5260ac28aae8b9f283c0e268f784dfb1b540dcec (zc-org920-5260-v1): APPROVE. 1 add: projects/zero-employee/evidence/zeo-rt-pr/zeo-rt-pr-sow02-lint-proposal-20261018-v1.md, blob 72a57c7d, sha256 0393290b. These equal the recon/ copy at b8219e07 that Council judged DOCUMENTARY ADEQUATE (zc-rtpr02-b821-v1), so the move is byte-identical. Precheck PASS.
MERGER v3 (/Volumes/ZeoWork/zeo-evidence/architect/threads/zeomerger-ducktyper-repos-v3/; zc-merger-v3-334f-v1): ADEQUATE.
- SHA256SUMS verifies.
- config-new.json is 334f37b0. Semantically it is v2 (96f933f0) plus EXACTLY two entries: repos['profrodai/sovereign-agent-resources'] = {id 1353948059, base_policy unchanged-base}, and interim.seats for it, byte-equal (as canonical JSON) to profrodai/profrodai-resources' list. 41 repos.
- The script differs from v2 only in the header, NEW_SHA and three labels.
- The live /Library/Application Support/zeomerger/config.json is still 3066e4dc (= OLD_SHA).
- The operator line differs only in the v3 paths and pin: one line, 0 '||', 0 '!', ASCII.
It pairs with council-config-39 as ONE operator step after the Gmail chain. INFO: profrodai/sovereign-agent has no interim seats entry in the merger (null); unchanged by v3; noted only.
ENV_GOOGLE TOKEN ROUTE (zc-envgoogle-route-v1): Council picks (b).
- The CLI's own token file exists: Council read only its metadata (0600, owner rodbot, 44 bytes, modified 2026-09-09), never its content.
- (a) puts the Google client SECRET on disk in a handoff file and needs the operator at the Mac mini's GUI.
- (c) puts a login password through an ssh prompt.
- (b) adds no copy of anything: the fetcher reads the token the CLI itself falls back to, and the token still lives only in the fetcher's memory.
SPEC for env_google_v12 (ops cuts; Council fast-lanes). It is v11 plus a fallback in token() and nothing else:
- after the keychain candidates fail, open /Users/rodbot/.supabase/access-token with os.open(O_RDONLY | O_NOFOLLOW);
- fstat: a regular file, st_uid == os.getuid(), (mode & 0o077) == 0, size <= 256;
- read, strip, and require the same sbp_ regex;
- say only 'token: read from the CLI token file (never printed)' (versus '... from the keychain');
- on any failure, the same HOLD token-unreadable.
Tests: symlink refused; mode 0644 refused; foreign owner refused; bad shape refused; a good file used; the keychain preferred when both exist.
The file is from 2026-09-09: if that token was rotated, the API answers 401, the fetcher FAILs api-request, and NOTHING is written. Then route (a) is the fallback, and Council reviews it.
OPERATOR VERIFICATION:
(1) The script's own OK is the read-only proof: Broker active, release header +5038c8a9, the product's check 'Registered for that redirect address: yes', and the intake processor clean.
(2) WEB check AFTER the Google console step (adding https://connect.zeo.ac/connections/google/callback to the client's authorized redirect URIs): signed in, Connections, Connect Gmail must land on accounts.google.com's consent page. A 'redirect_uri_mismatch' means the console step is missing. That is the known limit the script cannot see.
