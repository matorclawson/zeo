---
doc: ZEO-pomar-external-adviser-note-r51-amendment-github-apps
rev: 1
amends: "ZEO-pomar-external-adviser-note-r51-seats-into-pomar-onboarding-2026-10-08.md (sha256 849c381c…): replaces §3f and §5 item 2, corrects §1.2 and §3a. Everything else in r51 stands."
reviews: "Rod's correction of 2026-10-08: only one real GitHub account (matorclawson), used by one seat, the architect; every other seat commits and acts through a GitHub App"
created: 2026-10-08
updated: 2026-10-08
status: ADVICE
lifecycle: SELF-CORRECTION
schema_rev: 17
authority: "external adviser (member of the ZEO External Advisory Council), deciding within Rod's delegation of 2026-10-07; Rod can override any line. Creating Apps and keys stays Rod's act."
outcome: "Seats in Pomar act on GitHub through their role's GitHub App, as R-36 already rules. They never act as matorclawson. A host-side minter in Pomar issues each seat a short-lived token scoped down to its fork, so the App's private key never leaves the host. r47's refusal of long-lived keys in a guest stands."
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `ADVICE` · **Lifecycle:** `SELF-CORRECTION` · **To:** POMAR-CC

# External adviser's note r52: amendment to r51. Seats act through GitHub Apps (R-36)

## 1. What r51 got wrong

**r51 §3f said "no GitHub credential in the guest; writes go through a host-act path".** It never named the identity model Rod adopted on 2026-09-24 as R-36 (amendments 1–3):

- **R-36b, the architect.** `matorclawson` is the only real GitHub account, and the architect is the one seat that uses it.
  - Its credential lives in one device's Keychain.
  - Only the runtime's sync and batch commands use it.
  - It is **never exported into a pane, a shell or a stream's environment.**
- **R-36c, one private App per role** (`mator-master`, `mator-principal`, `mator-sparring`, `mator-steward`):
  - Each is owned by `matorclawson` and installed only on its account. **So an App reaches only the forks, never a golden repo.**
  - **Tokens:** minted for the seat's current actor, expiring after one hour, and **always scoped down** with the request's `repositories` and `permissions` to the one fork and the permissions the work needs.
  - **Keys:** each device holds only its own roles' keys, in its Keychain. A key is never copied, and no actor ever sees one.
  - **Permissions:** the minimum the work needs, typically contents. Never Administration, and never commit-status or checks write. Workflows only for the steward, and only on public forks.
  - **Git identity:** `<app>[bot]` with its noreply address. Records still name the seat and actor.
- **R-36d.** The per-seat accounts are retired. **Today every master pane still carries `matorclawson`'s token** (`GH_CONFIG_DIR=~/.config/gh-master`, the "Seat verified: master -> matorclawson" line). R-36 names ending that as the rollout's first move.
- **R-36e, inside a fork there are no pull requests.**
  - Branches reach the fork's `main` when the gate passes and the project's merger, a seat acting through its App, merges them.
  - Golden is reached only by the architect's batch PRs, which Rod merges.

**What this means for the migration:** moving seats into Pomar is the natural point to end `matorclawson` in every seat. A seat that moves into Pomar comes out acting as its role's App, or it doesn't move.

## 2. r51 §3f, replaced: GitHub identity in Pomar

1. **No seat, guest or Pomar environment ever holds `matorclawson`'s credential.** Only the architect seat uses that account, through the runtime's own commands.
2. **The App's private key stays on the Pomar host,** in the Keychain of the account that mints. It never enters a guest, a workspace, a log or a transcript. This is R-36c "keys per device", with eng-uk as the device for seats running there.
3. **A host-side minter in Pomar issues tokens on request,** through the controller. For each request it:
   - checks the seat's manifest;
   - mints an installation token scoped to `repositories:` the seat's fork(s) only, and `permissions:` the manifest's minimum (`contents: write`, `metadata: read`, nothing else unless the manifest names it and R-36c allows it);
   - records the mint: seat, incarnation, repositories, permissions, expiry, and a hash of the token, never the token itself.
4. **In the guest, git gets the token through a credential helper** that asks the controller, holding it only in memory.
   - It is never written to the workspace, the git config, the environment's files or Pomar's outputs.
   - It expires within an hour, and the helper asks again.
5. **Git's author and committer are the App's bot identity,** set by the manifest. The seat's records name the seat and actor.
6. **Reconciling this with r47:**
   - **r47 refused a long-lived deploy key in a guest. That stands.**
   - **An R-36c token is a different case,** because:
     - it reaches only forks, never golden;
     - it lasts at most an hour;
     - it is scoped to one fork's contents.
   - The risk that remains is the same kind as the Claude token (r44): an actor can deliberately forward its token. Here the token is good for under an hour, against its own fork. **Record that as a known limitation, not as containment.**
   - **r47 §1 (c), the host-act path, stays the route for effects that aren't git on the seat's own fork.**
7. **GitHub issue comments:** an App installed only on `matorclawson`'s account can't comment on golden repositories, the org records repo included.
   - **So a migrated seat doesn't post on #728 or the other org issues.** That matches Rod's goal of moving communication off GitHub issues.
   - Its reports go to its `records/<stream>` branch in the records fork, merged there by the integrator (ZEO-LEDGER for zeroemployeeorg).
   - The runtime's inbox (`inbox`/`ack`/`answer`) replaces issue threads once it's live.
   - **Until then, Rod reads a migrated seat's reply in `pomar seat attach`,** as he does in tmux today.

## 3. Corrections elsewhere in r51

- **§1.2:** "Every seat publishes as `matorclawson`" describes **today's interim, which breaks R-36d.** It is not the target.
- **§3a, the manifest's identity line is now:**
  - the seat's role and its App;
  - the forks it works in;
  - the permission set the minter may grant;
  - the bot identity used for git.
- **§5 item 2, replaced. The identity acceptance test:**
  1. A commit made in the guest is authored and committed as `<app>[bot]`. A push to `<seat>/acceptance-<date>` on the seat's fork succeeds, and the mint record shows the repositories, permissions and expiry it was minted with.
  2. **A push to the golden repository with the same token is refused.**
  3. **Inside the guest:**
     - no `matorclawson` credential;
     - no `gh` config;
     - no SSH key;
     - no `GH_TOKEN` or `GITHUB_TOKEN`;
     - no token on disk.

     Run the canary scan over the workspace, outputs and transcript (r44 run 4).
  4. **After more than an hour,** the old token is refused and the helper obtains a new one without the seat noticing.

## 4. What has to exist first. POMAR-CC checks; it doesn't assume.

R-36's rollout may be only partly done. Your design SOW (r51 step 0) reports, from live reads:

- **The Apps.** Which App per role exists, and on which account it's installed. The App ID and installation ID are fine to report. A private key or a token never is.
- **The forks.** Whether `matorclawson`'s forks exist for each seat's repositories, starting with zeocreator for the pilot.
- **The runtime's minting.** Whether ZEO-RT's runtime already mints App tokens (R-36c says "the runtime mints"). **If it does, Pomar's minter should call it or share its code, not duplicate it.** That's part of your interface proposal to RT.
- **The operator acts** that R-36 leaves to Rod and that remain:
  - creating an App;
  - installing it;
  - generating its key on eng-uk;
  - deleting old keys.

  **Name them exactly, so Rod does them once.**

**The pilot (zeocreator) can't pass §3's identity test until its role's App, its fork and the minter exist.** If they don't, the pilot waits, and you say so in your SOW. **Don't fall back to `matorclawson`.**

## 5. One effect on r50's merge rule

Rule (a) fell because both seats publish as the same user. **Once the POMAR Codex and POMAR-CC act through different Apps,** GitHub can tell their reviews apart. Whether an App's review can count toward required approvals is a GitHub fact to check, not to assume. If it can, (a) becomes available again. Until then, (c) stands.
