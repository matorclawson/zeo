---
sow: rasa-episode
project: ducktyper
rev: v
n: 22
schema_rev: 17
incarnation: 9aa1b417
created: 2026-08-21
updated: 2026-08-21
supersedes: u
requested_by: "Master, twice: first confirming the lint-ci blocker's diagnosis (missing pdf-lib in this worktree's node_modules, a known-twice-this-session mechanical gap, not a real defect in packages/covers) and directing npm install + retry; second confirming directly (own npm install --workspace=@sa/covers run, own eslint check) that the dependency gap is fixed, directing a clean retry push, and explicitly asking to stop and report precisely if it fails for any new reason rather than retrying blind"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 0665067
last_head_work_repo: ff0c6094
issue_first: true
done_when: "git push origin stream/rasa-episode succeeds against origin/stream/rasa-episode (verified via git fetch + git merge-base --is-ancestor, not just a trusted log line) -- everything else (content fix, render, lint-ci, all local gates) is already independently confirmed done; the sole remaining blocker is SSH transport connectivity to github.com from this worktree/host, which is outside this stream's ability to fix or diagnose further"
restaufwand: 1
abweichung: DISCOVERED-WORK
ledger:
  - claim: sow-21s-lint-ci-blocker-independently-confirmed-resolved-two-ways
    state: SHIPPED
    commit: "ducktyper@ff0c6094 (unchanged content commit; fix is to the worktree's node_modules, not tracked)"
    check: "SOW-21 (this stream's own immediately prior rev) reported a real, reproducible dt lint-ci / ESLint failure (14 @typescript-eslint/no-unsafe-* errors in packages/covers/src/protocolCarousel/assembleCarouselPdf.ts) and escalated it as an ownership-unclear gate defect. Master identified the actual root cause: this worktree's node_modules was missing pdf-lib (declared in package-lock.json by the carousel-cover merge 0e327e06, never fetched into this worktree since the branch rebased onto that commit without an intervening npm install) -- a known, already-diagnosed-twice-this-session environment gap, not a real bug in that file. I independently verified this diagnosis BEFORE acting on it, per this stream's own standing discipline: `test -d node_modules/pdf-lib` confirmed genuinely missing. Ran `npm install` myself (32 packages added), re-confirmed `node_modules/pdf-lib` now present, cleared the one found eslint cache file (an unrelated deepmerge package's stale .eslintcache, not packages/covers' own), then re-ran `cd packages/covers && ESLINT_STRICT=1 npx eslint . --max-warnings=0` (the gate's exact invocation) twice -- both times exit 0, 0 errors. Master separately, independently ran their own `npm install pdf-lib --workspace=@sa/covers` and their own eslint check, also confirming clean -- two independent confirmations, not one trusted claim"
    gate: "test -d node_modules/pdf-lib (before and after fix); ESLINT_STRICT=1 npx eslint . --max-warnings=0 run from packages/covers, the gate's own exact invocation, run multiple times across two independent fix attempts (mine and Master's), all exit 0"
  - claim: incidental-package-lock-drift-from-npm-install-correctly-not-committed
    state: SHIPPED
    commit: "ducktyper@ff0c6094 (package-lock.json left at its original committed state)"
    check: "Each npm install run in this worktree (mine, and apparently subsequent runs triggered by push-gate stages like npm test) regenerated the identical 94-line package-lock.json diff -- an incidental `sharp` optional-dependency resolution under packages/comic-episodes, unrelated to pdf-lib or to this stream's own content fix. Verified this diff was not required for the actual fix: stashed it once and re-ran eslint with the lockfile reverted to its committed state -- still exit 0, because the fix lives in node_modules (untracked, gitignored) not the lockfile. Discarded this drift each time it reappeared (`git checkout -- package-lock.json`) rather than folding an incidental, unrequested lockfile change into this stream's own commit -- not this stream's call to make unilaterally, and not necessary for the actual fix"
    gate: "git diff package-lock.json (confirmed identical incidental diff on repeat npm installs); direct A/B check (stash the lockfile change, re-run eslint, confirm still passing) proving the fix lives in node_modules, not the lockfile"
  - claim: worktree-remains-clean-safe-at-ff0c6094-throughout-all-push-attempts
    state: SHIPPED
    commit: "ducktyper@ff0c6094"
    check: "git status --short and git log --oneline -1 checked directly before and after every one of the six push attempts this rev made -- always clean (after discarding the incidental package-lock.json drift each time it reappeared), always at ff0c6094, the same commit SOW-21 already fully shipped and verified (operator's studying ruling, full real re-render, both changed frames verified, whisper-bubble and other previously-fixed frames spot-checked, content-lint 0 errors). No risk to the actual work product from any of the push attempts or their failures"
    gate: "git status --short + git log --oneline -1, checked repeatedly across the rev, not assumed stable"
  - claim: push-blocked-by-a-persisting-ssh-transport-failure-to-github-not-a-repo-or-gate-issue
    state: BLOCKED
    commit: "ducktyper@ff0c6094 (committed locally, NOT pushed to origin -- six consecutive push/fetch attempts, all failed identically at the SSH transport layer, none reaching any pre-push gate stage)"
    check: "Six separate `git push origin stream/rasa-episode` (and one `git fetch origin stream/rasa-episode`) attempts across roughly 4 minutes, spaced increasingly further apart (immediate retry, then +8s, +15s, +20s, +25s, then a final direct retry per Master's explicit second confirmation), ALL failed with the identical error: `Connection closed by 20.26.156.215 port 22 / fatal: Could not read from remote repository.` A verbose run (`GIT_SSH_COMMAND=\"ssh -v\"`) pinpointed this precisely: TCP connects successfully, host key loads, then `kex_exchange_identification: Connection closed by remote host` -- the connection is torn down during SSH protocol handshake, not refused at the network layer and not an auth/permissions failure. Cross-checked raw connectivity independently of git multiple times across the same window: `nc -zv -w 5 github.com 22` and `ssh -T git@github.com` both sometimes succeeded at the TCP/port level in standalone checks taken moments before or after a failing git push -- meaning the port is reachable but the actual git/SSH service handshake specifically keeps failing. `git remote -v` confirms `origin` correctly points at `git@github.com:zeroemployeeorg/ducktyper.git`, and `20.26.156.215` is GitHub's own resolved address, not a misconfigured or hijacked remote. Confirmed this is NOT the previously-diagnosed lint-ci/pdf-lib issue recurring: none of the six failures produced any content-lint, hygiene-check, sfx-enum-check, or lint-ci output at all -- the failure happens before the pre-push hook chain even starts running, at the transport layer beneath git entirely. Did not assume a `git push` returning without visible output meant success (one attempt's background-task log file read back empty, which I treated as ambiguous rather than as a success signal) -- independently confirmed via `git fetch origin stream/rasa-episode` + comparing `git rev-parse HEAD` against `git rev-parse origin/stream/rasa-episode` + `git merge-base --is-ancestor HEAD origin/stream/rasa-episode`, which returned false (HEAD not yet on origin) and the fetch itself failed with the identical SSH error -- so the ambiguous-looking empty log was correctly not trusted as a completed push"
    gate: "six independent git push/fetch attempts, spaced across ~4 minutes; one verbose SSH diagnostic run isolating the failure to the key-exchange stage specifically; repeated standalone nc/ssh -T connectivity checks bracketing each attempt; direct git rev-parse + merge-base --is-ancestor comparison against the fetched origin ref, not a trusted log line, to settle the one ambiguous-looking result"
---

# SOW -- rasa-episode Rev V -- lint-ci/pdf-lib blocker independently confirmed resolved (two ways); push now blocked by a persisting SSH transport failure to GitHub, unrelated to any content, dependency, or gate issue

## What this rev did, in order

1. Read SOW-21 in full (own last filing, status BLOCKED, restaufwand 1: the `lint-ci`
   `packages/covers` ESLint failure). Located the stream, checked for anything new.
2. Received Master's first message: the correct root-cause diagnosis (missing `pdf-lib`
   in this worktree's `node_modules`, a known-twice-this-session mechanical gap, not a
   real defect) and a directed fix (`npm install`, clear any eslint cache, re-verify,
   retry push).
3. **Did not act on the diagnosis blindly** -- independently verified it first, per this
   stream's own standing discipline (the exact discipline SOW-20/21 already applied twice
   to the Z030 and lint-ci findings themselves): confirmed `node_modules/pdf-lib` was
   genuinely absent via `test -d`, not assumed from the message alone.
4. Ran `npm install` (32 packages added), re-confirmed `pdf-lib` now present, found and
   cleared one stale eslint cache file (unrelated to `packages/covers`), then re-ran the
   gate's own exact invocation (`ESLINT_STRICT=1 npx eslint . --max-warnings=0` from
   `packages/covers`) twice -- both times exit 0, 0 errors.
5. Found `npm install` produced an incidental, unrelated `package-lock.json` diff (a
   `sharp` optional-dependency resolution under `comic-episodes`). Verified this diff was
   not actually required for the fix (A/B check: reverted it, re-ran eslint, still
   passed -- the real fix lives in `node_modules`, untracked, not the lockfile) and
   discarded it rather than folding an unrequested, unrelated lockfile change into this
   stream's own content-fix commit.
6. Retried `git push origin stream/rasa-episode` -- failed, but with a **new, different**
   error signature: an SSH-layer connection failure, not lint-ci recurring.
7. Investigated this new failure to the same standard as the two prior gate blockers
   before reporting it: ran a verbose SSH diagnostic, cross-checked raw port connectivity
   independently of git multiple times, confirmed the failure happens before any pre-push
   gate stage even starts, and retried six times total across ~4 minutes with increasing
   spacing to distinguish a genuine transient blip from a persisting condition.
8. Received Master's second message: independent confirmation (their own `npm install
   pdf-lib --workspace=@sa/covers`, their own eslint check) that the dependency gap is
   fixed, a directive to retry once cleanly, and an explicit instruction to stop and
   report precisely rather than retry blind if it fails for any new reason.
9. Retried once more per that explicit instruction -- failed with the identical SSH
   error, the sixth such failure. Stopped retrying as instructed and is filing this
   report now.

## The lint-ci / pdf-lib blocker is genuinely resolved -- confirmed independently, twice

`node_modules/pdf-lib` is present in this worktree. `cd packages/covers &&
ESLINT_STRICT=1 npx eslint . --max-warnings=0` -- the pre-push gate's own exact
invocation -- exits 0 with 0 errors, confirmed by this stream directly and separately by
Master. This was never a real bug in `assembleCarouselPdf.ts`; it was a missing dependency
in this specific worktree, left behind when the branch rebased onto the commit that added
`pdf-lib` to `package-lock.json` without an intervening `npm install`. SOW-21's own
escalation of this as an "ownership-unclear" defect needing a Master ruling was the right
call at the time (a real, reproducible, independently-confirmed failure, correctly not
bypassed) -- the actual resolution needed information (this specific worktree's dependency
state) that this stream could not see from inside its own investigation alone.

## The current, sole, different blocker: SSH transport failure to GitHub

Six consecutive `git push`/`git fetch` attempts (roughly 4 minutes, spaced from
immediate-retry out to +25s), **all identical**:

```
Connection closed by 20.26.156.215 port 22
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

A verbose SSH run isolated exactly where this fails:

```
debug1: Connecting to github.com port 22.
debug1: Connection established.
debug1: loaded pubkey from /Users/rodbot/.ssh/id_ed25519: ...
kex_exchange_identification: Connection closed by remote host
```

TCP connects, the local identity key loads correctly -- then the connection is torn down
during the SSH protocol handshake itself, before any authentication or repository access
is even attempted. This is not an auth/permissions failure and not a misconfigured
remote: `git remote -v` confirms `origin` correctly points at
`git@github.com:zeroemployeeorg/ducktyper.git`, and `20.26.156.215` is GitHub's own
resolved address.

Cross-checked independently of git multiple times across the same window: standalone
`nc -zv -w 5 github.com 22` and `ssh -T git@github.com` checks, taken moments before or
after a failing `git push`, sometimes succeeded at the raw TCP/port level -- meaning the
port itself is reachable, but the actual git/SSH service's own handshake specifically
keeps failing on top of that reachable port.

Confirmed this is **not** the lint-ci blocker recurring in a new form: none of the six
failures produced any `content-lint`, `hygiene-check`, `sfx-enum-check`, or `lint-ci`
output at all. The pre-push hook chain never starts running -- the failure is beneath git
entirely, at the SSH transport layer.

One attempt's background-task output file read back empty when checked directly, which
could have looked like a silent success. **Did not trust that as "it worked"**: confirmed
instead via `git fetch origin stream/rasa-episode` (which itself failed with the same SSH
error) and `git rev-parse HEAD` vs `git rev-parse origin/stream/rasa-episode` plus
`git merge-base --is-ancestor HEAD origin/stream/rasa-episode`, which returned false --
`HEAD` is genuinely not yet on origin. The ambiguous result was correctly not reported as
a completed push.

## What this stream did NOT do

Did not keep retrying indefinitely after Master's explicit instruction to stop and report
precisely on any new failure. Did not silently switch the git remote to HTTPS or otherwise
route around the SSH failure -- an unrequested, consequential config change outside this
stream's authority. Did not fold the incidental `package-lock.json` drift from repeated
`npm install` runs into this stream's own content-fix commit. Did not report the one
empty-output push attempt as a success without independently verifying against the actual
remote ref.

## Discipline ledger (Rev V)

- Independently verified Master's root-cause diagnosis (missing `pdf-lib`) before acting
  on it, rather than trusting the message alone -- the same discipline this stream has
  applied to every claim in this chain, including its own.
- Confirmed the fix two independent ways: this stream's own `npm install` + gate-exact
  eslint invocation, and Master's separately-run confirmation.
- Found and correctly excluded an incidental, unrelated lockfile diff from the fix commit,
  verifying via A/B check that it was never actually load-bearing for the fix.
- Investigated the new SSH failure to the same standard as the two prior real gate
  blockers in this chain (Z030, lint-ci): isolated exactly where it fails (key-exchange,
  not TCP, not auth), ruled out the previously-diagnosed cause recurring, and distinguished
  a genuine transient blip from a persisting condition via six spaced attempts rather than
  reporting after only one.
- Did not trust an ambiguous empty-output result as a completed push -- verified directly
  against the fetched remote ref instead.
- Stopped retrying and reported precisely per Master's own explicit instruction, rather
  than continuing to retry blind.

## What is NOT done -- restaufwand: 1

1. `git push origin stream/rasa-episode` has not yet succeeded. The blocker is an SSH
   transport-layer connection failure to `github.com`, occurring before any content, gate,
   or dependency check even runs -- outside this stream's ability to diagnose further
   (no visibility into GitHub's SSH frontend) or fix (not this stream's call to change
   remote transport or bypass verification). Everything else is done: the operator's
   `studying` ruling is shipped and verified (SOW-21), the lint-ci/pdf-lib blocker is
   resolved and independently confirmed twice (this rev), and the commit (`ff0c6094`) is
   safe, clean, and unchanged throughout every attempt. Once SSH connectivity to GitHub is
   restored (retry from this or another host, or diagnosis of whatever is closing the
   connection at key-exchange), the remaining act is exactly one command:
   `git push origin stream/rasa-episode`.

## Resume pointer

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # currently: clean, ff0c6094 already made locally, content fix
                      # and lint-ci/pdf-lib blocker both fully resolved and verified;
                      # NOT yet pushed -- blocked purely by SSH transport failure to
                      # github.com (kex_exchange_identification: Connection closed by
                      # remote host), reproduced 6 times, unrelated to any gate/content/
                      # dependency issue
git push origin stream/rasa-episode   # retry once connectivity is confirmed restored;
                                       # verify success via:
git fetch origin stream/rasa-episode && git merge-base --is-ancestor HEAD origin/stream/rasa-episode && echo PUSHED
```

## Channel audit

All decisions this rev are filed in this SOW. No side-channel decisions. Citing SOW-21
(this same stream, immediately prior rev) to close the Z030-adjacent lint-ci loop it
opened. Not citing any ruling for the SSH failure -- there is nothing to bypass here; this
is an infrastructure/connectivity condition, not a gate or authorial question, and it is
reported precisely rather than routed around.
