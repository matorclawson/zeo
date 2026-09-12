**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — first isolated test failure corrected; new qualification pending

# Appendix qualification correction

This revision supersedes only the qualification-source portion of `REVIEW-v1.md`. The input/output authority, finite source scope, actual-data disclosure prerequisite and Principal-owned remote custody contract remain unchanged. The previous source, command packet and failed full log are retained.

Actual isolated request `89281394e9a64d55846d78f8b564d4eb8efa4cfa01e3df27b703580444f89a93` failed on source `5646591e`, exit 1. The complete log is 40,285 bytes, SHA-256 `30506dd4a68758d7b1f3561da14e499fbfc5f779c2bc57548bb3e478938594e5`. Its 50 lines contain three failed tests caused by one incorrect explicit fixture expectation: the synthetic string `inert historical source` followed by LF occupies 24 bytes, while the expected member record said 23. Two positive cases correctly refused that inconsistent inventory; the negative case incremented 23 to 24 and accidentally described the valid bytes.

Commit `6a3af43799683de91c7cf46b47c6c65dc8ed16fb` changes exactly that expected value from 23 to 24. The negative test now changes 24 to 25. No production validation or assertion was relaxed. Presence of the correction does not constitute a passing rerun.

`qualification-commands-v2.json` embeds only the ten Go source/test files and `go.mod` from this exact commit; it excludes prior documentation, specification and command packets. The source archive is 26,587 bytes, SHA-256 `a5949fe641d2b9057fd805395cca3fea4050f35462ccca37cb04ec1c3a76db76`. It uses fresh private worker allocation `/tmp/zeo-archive-appendix-qualification-v2` and artifact `build/archive-appendix-v2/archive-appendix`. It remains eleven commands, each no longer than 7,067 bytes. Principal can use the equivalent already admitted isolated controller plan with these exact source bytes; this packet is not a new host execution allowance.

The unadmitted actual-data specification remains unchanged at SHA-256 `8d13f8aaa5d366c55cd66df76b10006e5d43df17cc78843182a9a183082e4698`. Its empty disclosure pin must still be replaced in a new immutable specification only after independent actual-source review and Principal admission. Synthetic qualification does not authorize export of the historical binaries or original org evidence.
