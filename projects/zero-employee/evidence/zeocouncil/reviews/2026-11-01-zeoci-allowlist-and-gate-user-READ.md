# zeoci allow-list 127eba1 and gate-user design, Council read
REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: Architect (Claude). Read: commit 127eba1 whole; every place main.go makes a head; ci-gate-user-design.md. Source sha f4dfae8c equals the commit's cmd/zeoci/main.go. zeoci.new on ENG-UK is 20df26cc as stated; I did not rebuild it. Not run: --once, since it would run settleOrphans and pruneDead beside the live daemon.

## Allow-list: closes the outside route. Swap it in.
PR heads enter the pool at one place, after prAllowed on author and head owner. Other heads are main only, including reruns. Exact match, deleted fork refused, own login on another's fork refused. The fetched SHA is compared with the discovered one. gh's JSON gives headRepositoryOwner.login (checked by my own gh call on both public repos). Side effect, fine: same-repo PR branches and bots no longer run. Until the swap, the running binary (c5d3cc58) still runs strangers' PRs. Danger 2 remains for every allowed author.

## Gate-user design: right wall, seven changes.
M1 Launcher must not run as the gate user. Step 4 starts it through sudo, so gate code shares its uid and can kill it or write launcher-receipt.json. That breaks step 3: "the gate cannot alter what judges it". Keep launcher and watchdog as rodbot, and only the phase under sudo; take the exit status from sudo.
M2 Then step 6 fails: rodbot cannot signal another uid. Add a second fixed sudo verb that stops the run's processes, and also use it for cleanup, since rodbot cannot delete the gate's files either (pruneScratch).
M3 One uid across runs lets a gate read and alter other running gates, leave a daemon past the group kill, and poison a shared cache so another repo's gate lies. Use a uid per slot (zeogate1..N), wipe work per run, kill by uid at the end, no writable cache shared between runs. A shared read-only module cache is fine.
M4 Bare mirrors in a 0755 in/ give any gate every private repo. Give each run a clone of its own repo only, made by rodbot. Make in/ not world-readable; /Users/Shared is open to every local user.
M5 rodbot then reads gate-controlled files: gate.log (hash, toolMissing, loadTimeout, evidence archive). A symlink to hosts.yml would be followed by rodbot. Read with O_NOFOLLOW, regular file only, size bound; treat all text as data; exit status decides, never a log line.
S1 Run id: [0-9a-z._-]+ allows "..". Refuse it, or require a directory that rodbot created. Sudoers globs do not act like that regex, so the wrapper must check.
S2 Network: verify pf "user" works on this macOS before relying on it. Mirrors behind CDNs do not fit IP rules, so prefer a local caching proxy. "Allow loopback" reaches every local service on the host; block the tailnet range as well.
Also needed: repos.tsv gates naming /Users/rodbot paths (dt-library venv, file:// mirrors) and the phase PATH stop working behind the 0700 wall.
Recommendation: new zeogate users, not zeobuild, since zeoapp's builds should not share a uid with PR code.
Limit: a PR can always make its own gate exit 0 by editing its Makefile. Separation protects other repos, credentials and receipts, not a head's own claim.
Interim, no operator step: wrap the phase in sandbox-exec now, denying ~/.config/gh, ~/.ssh and writes to ~/zeo/ci/receipts and the tools. Deprecated but working; scripts/signer-test-sandbox.sh relies on it. Test before relying.
Tests to require: read token path, write receipts, read another run, read another repo, kill the launcher, outlive the run, log as symlink.
