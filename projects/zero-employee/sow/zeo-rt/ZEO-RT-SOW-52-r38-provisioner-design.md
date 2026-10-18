---
sow: zeo-rt
rev: az
n: 52
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: ay
requested_by: "the operator, 2026-09-26 ~02:00Z: 'the elders have spoken and R-38, sha256 40733c4d…7953, is attached. Record it verbatim. Keep going with r5 §8's steps. In parallel, file the provisioner's design SOW, covering R-38 §3's eight points. The Claude Code sign-in is a ruling request, not a build.'"
status: RULING-REQUESTED
done_when: "the elders have ruled on §1–§8 and on the Claude Code sign-in (§4) as a separate ruling request; nothing is built before that ruling"
restaufwand: "the elders' ruling; POMAR's answer on the actor interface (§7); then ZEO-RT's first build SOW (the privileged tool and zeo actor create, on matormini only)"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: fc2ed2e5
last_head_work_repo: f1cb9bdd
issue_first: true
next_three_acts:
  - "elders: rule on this design, and separately on the Claude Code sign-in (§4)"
  - "POMAR: answer on the actor interface (§7), asked on #728"
  - "ZEO-RT: the first build SOW, after the ruling"
ledger:
  - claim: r38-recorded
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "shasum -a 256 R-38-as-received.txt = 40733c4d3f30f6ee1a40849c599c1d52785ffee1585e036a721b26a17c0e7953 (the body of #729 comments 5842085649 and 5842087653, identical, fetched with gh api)"
  - claim: actors-probe
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "probe-actors-20260926.txt: 6 Claude seats, all as rodbot (UID 501), in one tmux server (/private/tmp/tmux-501); UIDs 600–699 unused; internal disk 162 GiB free; AIPEMedia1/code is 237 GB"
---

# ZEO-RT-SOW-52: the provisioner, which gives every actor its own macOS user (R-38)

**R-38, verbatim:** `R-38-as-received.txt`, sha256 `40733c4d3f30f6ee1a40849c599c1d52785ffee1585e036a721b26a17c0e7953`, equal to the operator's. It was posted twice on #729 (comments 5842085649 and 5842087653), identically.

**This SOW is a design only.** Nothing is built before the elders rule. The Claude Code sign-in (§4) is a separate ruling request.

## 0. Where things stand (probe, 01:51Z, `probe-actors-20260926.txt`)

- **Every seat shares one user (L0).** Six Claude seats run on matormini, all as `rodbot` (UID 501): ducktyper, profrodai, zbs, zeo-ledger, zeo-rt and zeoapp. They share one tmux server, whose socket is `/private/tmp/tmux-501/default`.
- **Two service users are approved:**
  - `zeo-gateway` (450) exists;
  - `zeo-runtime` (451) is being created now (r5 §8, step 2c-i).
- **UIDs 600–699 are unused.**
- **Space.** The internal disk, which enforces ownership, has 162 GiB free. The code on `AIPEMedia1` is 237 GB, on a drive that ignores ownership until r5 §5's steps run.

## 1. Who can ask for an actor

- **Only the operator.** A seat can never ask, and nothing a seat can reach can create a user.
- **Until zeoapp has Touch ID:** the operator runs `sudo zeo-provision actor create <manifest>` himself, in his own SSH session on matormini.
  - `sudo` asks for `rodbot`'s password, which no seat has. Step S (r4 §1) made `sudo -n` fail for `rodbot`, and every NOPASSWD target unwritable.
  - The manifest names the actor, its charter, its scope, its repositories and its level.
- **After zeoapp has Touch ID:** the app signs the approval with its enrolled device key and sends it through the gateway (`operator.sock`) to the runtime. The runtime passes it to the privileged tool.
  - **The privileged tool checks the signature itself,** against a root-owned copy of the device's public key.
  - So even a compromised runtime cannot create an actor without the operator's signature.
- **The privileged part is small (R-38 §2.6).** It is a separate binary, `zeo-provision`: root-owned, at `/usr/local/libexec/zeo/zeo-provision`, built and signed like `zeo`, and installed by the operator.
  - **It has four verbs:** `actor create`, `actor retire`, `actor readback` and `actor list`. Nothing else.
  - **It has no socket an actor can reach.** Until Touch ID, it runs only under the operator's `sudo`.
  - **After Touch ID,** it listens on a root-owned socket that admits only `zeo-runtime`'s kernel UID, and it still needs the signature.

**Ruling asked:** approve this split, and the interim of `sudo` by the operator.

## 2. What an actor gets

**The user:**
- **Name:** `za-<stream>` (for "zeo actor"), lowercase, at most 20 characters, for example `za-zeo-rt`, `za-zeoapp`, `za-ledger`.
- **UID and GID:** from 600–699, reserved for actors, with each group named after its user. UIDs are never reused. 450–499 stays for service users.
- **Account:** hidden, password `*`, so no one can sign in. Not in `staff` or `admin`. Its shell is `/bin/zsh`, because Claude Code runs its tools through it; with password `*` it still can't sign in.

**The home:** `/Users/za-<stream>`, on the internal disk, owned by the actor, mode 700.
- **`TMPDIR`** is `~/tmp` (700), so the actor's temporary files never land in the shared `/tmp` (see §9).

**The work:**
- **Checkouts:** the work repo and the records worktree live under the home.
- **Bulk data** that doesn't fit on the internal disk goes in `/Volumes/<drive>/actors/za-<stream>/` (700, owned by the actor), only on a drive that enforces ownership. `AIPEMedia1` and `ZeoOrg20260920` qualify only after r5 §5's steps.

**Its own tmux server.** macOS keeps each user's tmux sockets in `/private/tmp/tmux-<uid>/` (700), so every actor's server is private to it. A LaunchDaemon, `org.zeroemployee.actor.za-<stream>` with `UserName` set to the actor, starts the server at boot.
- **The operator attaches** with `sudo -u za-<stream> tmux attach`, which asks for his password while any seat still runs as `rodbot`.
- **After the last seat leaves `rodbot`,** a sudoers rule can let `rodbot`, then only the operator's account, attach without a password. That rule would come back to the elders first.

**Its launcher and zeo entry.**
- The stream manifest (`zeo.stream-manifest/v1`, R-35c) gains a `user` field.
- `zeo stream up` runs as the actor and refuses to start a stream as any other user.

**Its door to the runtime.**
- **Today** `seat.sock` admits one UID (#167).
- **With actors,** the privileged tool keeps a root-owned map, `/private/var/zeo-actors/actors.json`, from actor UID to stream. The runtime reads the map, and `seat.sock` admits exactly the UIDs listed in it.
- **That changes r5 §4.** A message's sender becomes **proven by UID** rather than claimed. This is one runtime PR, gated like #167, and ZEOAPP is told.

**Its readbacks, run and recorded by the tool (R-38 §2.5).** A boundary without them doesn't count. r3 §7's list, generalised, checks that the actor:
- has the user attributes above, and its home is owned by it with mode 700;
- cannot read another actor's home, or `rodbot`'s;
- cannot write the runtime's binary, launch job or store;
- fails `sudo -n true`, and has no writable NOPASSWD target;
- reaches `seat.sock`, and cannot reach `operator.sock`;
- can read only its own GitHub scope, once §3's Apps exist.

**Ruling asked:** approve the naming, the UID range, where the home and bulk data live, and moving seat attribution from claimed to proven.

## 3. GitHub credentials

- **The target (R-36c):** each actor gets a short-lived token from R-36's role Apps. The tool mints it at each start, and it can reach only the actor's repositories.
- **This depends on R-36 rollout step 1, the Apps, which is the operator's act.** Until the Apps exist, **each actor's GitHub access is an operator act**. The operator signs the actor in, in the actor's own tmux session, with `gh auth login`'s device flow, in a browser on his iMac. The credential is then born in the actor's account.
- **ZEO-RT will not work around this.** No token is copied from `rodbot` or another actor, and no shared account is reused.
- **The interim limit.** While GitHub access is manual, only as many actors are made as the operator will sign in by hand.

**Ruling asked:** confirm the manual interim, and that the provisioner waits for the Apps for anything automatic.

## 4. Claude Code's sign-in in each new account (a ruling request, not a build)

**The facts** are in `claude-code-sign-in-facts.md`, from Claude Code's own documentation. The docs don't describe one credential per OS user, and don't forbid it. ZEO-RT has tested none of this in a second account yet.

**Three options:**

- **A. The operator signs in inside the actor (recommended).**
  - The operator attaches to the actor's tmux session and runs `/login`.
  - Over SSH, Claude Code prints a URL. The operator opens it on his iMac and pastes the code back.
  - The credential is born in the actor's own `~/.claude/.credentials.json` (0600), since a hidden account has no unlocked keychain. It never exists anywhere else.
  - **Cost:** one operator act per actor, again when the credential expires.
  - **Built:** nothing beyond the readback, which checks the file is the actor's and 0600, and that no other actor can read it.
- **B. A long-lived token, placed by the tool.**
  - The operator runs `claude setup-token`, and the tool writes the token into the actor's environment.
  - It saves operator acts, but it moves a credential between accounts. The token passes through a terminal and the tool.
  - Revoking one specific token is not documented.
  - **ZEO-RT does not recommend it** while A works.
- **C. Console API keys through a root-owned `apiKeyHelper`.**
  - Each actor gets its own Console API key. A root-owned helper hands the actor only its own key, and the key can be revoked in the Console.
  - This is the most automatable, but it moves the org from a subscription to API billing. That is the operator's decision, and it is not a ZEO-RT one.

**The proof before any migration.** One test actor, made by hand under this SOW's ruling, signs in by A. ZEO-RT reads back:
- where the credential landed;
- that `rodbot` and other actors can't read it;
- that the session survives a restart.

**Ruling asked:** choose A, B or C. Nothing that copies a credential between accounts is built before this ruling (R-38 §3.4).

## 5. Retirement

`zeo-provision actor retire za-<stream>` does four things:
- **Stops** the actor's LaunchDaemon and tmux server.
- **Disables** the account: its record is kept, and marked `DisabledUser`.
- **Removes** the actor from the `seat.sock` map.
- **Moves** the home and any bulk folder to `/Users/Shared/zeo-actor-archive/za-<stream>-<UTC stamp>/` (root, 700).

It then reads back that the account can't start anything. **Nothing is deleted.** Deleting an archived home or account record is the operator's act. The UID stays reserved in the tool's ledger, so it is never reused.

**Ruling asked:** approve archive-only retirement.

## 6. Migration off `rodbot`

**How each seat moves, one at a time:**
1. It reaches a committed pause.
2. The operator approves its actor, and the tool creates it.
3. The operator signs it in to GitHub (§3) and to Claude Code (§4).
4. Its checkouts are cloned fresh into the actor's space. They aren't moved, so `rodbot`'s copies stay as the fallback.
5. Its conversation is resumed: its transcript is copied into the actor's `~/.claude/projects`. A transcript is data, not a credential.
6. The actor runs its readbacks.
7. The old `rodbot` pane is closed. Its files stay.

**ZEO-RT goes first, as the proof.** It built the tool, so it can diagnose it from inside. If it fails, the undo is to resume ZEO-RT as `rodbot` from the untouched transcript.

**Then:** zeo-ledger, zeoapp, zbs, profrodai. **DuckTyper moves only when the operator arranges it with DuckTyper (R-9);** ZEO-RT doesn't touch it.

**When the last seat has left, `rodbot` becomes the operator's own account only.** Then the password-free attach (§2) and a review of step S can come back to the elders.

**Ruling asked:** ZEO-RT first, and this order.

## 7. The move to L2 (Pomar VMs)

**The provisioner's interface is level-neutral.** An actor record reads:

`{name, charter, scope, repos, host, level: L1|L2, identity: {uid}|{vm}, credentials: [refs], readbacks: [results]}`

- **The verbs don't change with the level:** create, start, stop, retire and readback.
- **What does change:** at L2, `identity` is a Pomar VM, and the tool asks Pomar for it instead of creating a user. The charter, the scope and the manifest stay as they are.

**POMAR is consulted on #728:** whether this record and these verbs fit its per-attempt VM design (charter §7), and what it needs to add. ZEO-RT builds nothing at L2.

**Ruling asked:** approve the interface. POMAR's answer is recorded before the first build.

## 8. Hosts

- **matormini first,** where six seats share one user.
- **Then the MacBook Pro**, under R-37 §3.2:
  - Pomar comes first there, and nothing Pomar pins changes;
  - the range 600–699 is checked against Pomar's own users (`_pomar`) before anything is made;
  - the shared `zeodev` account (R-38 §4) is emptied into provisioned users, one at a time.
- **eng-uk-0006 and other hosts** come only in their own SOW.

## 9. What L1 does not isolate, and how each is handled (R-38 §2)

| Gap | How it is handled |
|---|---|
| **The shared `/tmp`** | Each actor's `TMPDIR` is its own `~/tmp` (700), and its umask is 077. Anything written to `/tmp` anyway is protected by the sticky bit and 077. The readback checks another actor can't read a test file. |
| **Ports on localhost** | Any user can connect to any localhost TCP port. zeo's own services use unix sockets with kernel-UID checks, which L1 does isolate. The readback lists every listening TCP port with its owner, and flags any without authentication. Full isolation is L2. |
| **Drives that ignore ownership** | Actors keep nothing on them until r5 §5's steps. The readback checks the actor can't list `AIPEMedia1` or `ZeoOrg20260920`: r5 items 9 and 13, extended to every actor. |
| **Network egress** | Not isolated at L1 in the first build. macOS's `pf` can filter by user, which could be a later, separate proposal; otherwise it waits for L2. |
| **The keychain and privacy permissions** | Hidden accounts have no unlocked keychain, so the design never relies on one (§4 uses the file). Privacy permissions such as Full Disk Access can't be granted to a user who never signs in graphically. An actor that needs one stays on L0 or waits for L2, and the SOW for that actor says so. |

## 10. What the first build would be (after the ruling)

1. **`zeo-provision`,** with `actor create`, `actor readback` and `actor list`, on matormini only, under the operator's `sudo`. It comes with tests, and one gated PR.
2. **The test actor** of §4, then ZEO-RT's own migration.
3. **The `seat.sock` UID map (§2),** as a runtime PR.
4. **`actor retire`,** before a second actor is made.
