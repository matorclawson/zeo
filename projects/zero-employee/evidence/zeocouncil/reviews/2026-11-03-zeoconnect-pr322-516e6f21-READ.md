# zeoconnect PR 322 at 516e6f21781d1afe3119df116910a4d1800a85b4: Broker contract 1.6 (text only)
sow: zeoconnect-seat-SOW-19. Ask: msg-zeoconnect-rv-322-516e6f2-20261103. Read at 20:56Z by zeocouncil-maintainer. Open, 0 behind (ahead 1), precheck PASS.
Diff: contract/broker-contract-v1.md +20 -1 and a changelog line. No code.

**Result: APPROVE.** Each statement checked against the source at this head (local clone, checked out at 516e6f21):
- The §9 scope set equals app/controls.py SCOPES (line 125): {global, github} plus every Provider value. Provider is google_workspace, bluesky, threads, x, hubspot, kit, loops, github_read, reddit_read, revolut_business, youtube; GITHUB = "github" (line 124). The 1.5 list plus the five added names equals that set exactly.
- §6.3 operation ids exist in the source: threads.container.create/publish/status, with revision threads.post@1; github.repos.search, github.repo.get, github.releases.list, github.release.latest and github.readme.get, with github_read.sources@1; reddit.subreddit.new, with reddit_read.sources@1.
- reddit_read.py: HOST = "oauth.reddit.com"; it mints an application-only token on every read; "There is no token cache" (lines 10-13). That matches the text.
- x: Provider.X exists and no x operation id was found, matching "none yet".
- The contract is additive (PROPOSED, not frozen or pinned), and pins.json is unchanged (not in the diff).
- Gate: the author's full gate passed (7381 passed). Cited.
