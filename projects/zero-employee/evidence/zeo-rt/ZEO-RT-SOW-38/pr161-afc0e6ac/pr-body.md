Watches Woodpecker's GitHub token, as R-36i asks (ZEO-RT-SOW-38).

- **The check.** About hourly, for each server policy, the controller asks Woodpecker for one branch (`/api/repos/{id}/branches?perPage=1`). Woodpecker answers from GitHub with the token it stored for the repo's owner, the same token its clones use. Tested live and read-only against repos 2 and 3; each answered in under half a second.
- **Why hourly.** GitHub replaces that token about daily (SOW-35's security log), so a pipeline would otherwise find it dead only when it tries to clone.
- **On failure.** One sentence (R-31d): "Woodpecker's GitHub link for <repo> has stopped working (<cause>): sign in at <URL> with GitHub as the account that enabled the repo; checks resume by themselves." Sent once per cause, and again after 24 hours.
- **Not a token failure.** A Woodpecker that cannot be asked is recorded, never notified as one. The watch never fails the cycle.

**Gate on zeoci:** PASSED, request `812cb0db…`, log `566ca8ff…`, `make verify` GREEN, the new tests run 5 times under race, retired and published.

Merging is the operator's act (R-36f).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
