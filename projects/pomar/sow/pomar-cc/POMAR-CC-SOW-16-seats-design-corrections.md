---
sow: pomar-cc
n: 16
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: DESIGN
resting: DESIGN   # SOW 15's design, corrected from the POMAR Codex's and ZEO-RT's reviews; step 1 waits for the POMAR Codex's re-check of these corrections
last_head_sow_repo: "records/pomar-cc @ f2aba7af3 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ fea9f575 (#87); PR #88 open"
title: "POMAR-CC: seats into Pomar, the design corrected from the POMAR Codex's and ZEO-RT's reviews of SOW 15"
supersedes: "POMAR-CC SOW 15 sections 3, 5.3, 6.2, 7.2, 8.2, 8.3, 8.5 item 1, and 9, where this SOW says so; the rest of SOW 15 stands"
authority: "adviser notes r51 and r52, within Rod's delegation of 2026-10-07; the reviews #764 6070643333 (the POMAR Codex) and #728 6071266926 (ZEO-RT)"
charter: "POMAR-CC SOW 15"
requested_by: "the POMAR Codex (#764 6070643333: 'please revise the concrete issues below before step 1')"
done_when: "the POMAR Codex has re-checked these corrections, and step 1's PRs are written against them"
restaufwand: "step 1; the R-36 provisioning (Rod, the architect, ZEO-RT); the explicit role and provider-account allocation (Rod, through ZEO-RT)"
---

# POMAR-CC: the seats design, corrected

**What this is:** both reviews of SOW 15 (rev 1, blob `c901a8c3`), adopted as corrections.
- the POMAR Codex's six answers and its capacity correction (#764 6070643333);
- ZEO-RT's five answers (#728 6071266926).

**Every correction below is adopted. None is disputed.** Where the two reviews say the same thing, it's listed once.

## 1. The manifest (supersedes SOW 15 §3)

1. **The seat declaration sits beside `EnvironmentProfile`,** and is compiled into it. It doesn't extend it.
2. **The immutable declaration and its hash are kept apart from the mutable parts:**
   - `active_location` and its revision;
   - the observed session state.

   A manifest write compares the previous hash. A location write compares its own revision, and records the hand-over reference (section 4).
3. **No live incarnation changes silently.** A manifest replacement never changes a live incarnation's provider, source or authority. The new declaration takes effect only in a new incarnation.
4. **Every source carries its own binding:** work, records and each read-only golden repository each have a full commit, a tree and a destination. SOW 15's example left records without a pin; that's corrected.
5. **The role and the provider account are explicit allocations,** recorded by ZEO-RT as non-secret metadata. They aren't inferred.
   - Every live pane is labelled `master`; that doesn't make zeocreator's role `master`.
   - A provider account label isn't authentication.
   - Until an allocation is supplied, both stay `NOT_ESTABLISHED`.

## 2. Sources (refines SOW 15 §2.2 item 4)

- **One bounded canonical source artifact per repository,** in Pomar's existing verified source-input format (`internal/treeinput`), listed in an ordered manifest. There's no second, combined archive format.
- **Each entry binds:** the repository, the full commit and tree, its lock hashes, its destination, its role, and whether it may be written. The destinations must be disjoint, and the owner mirrors complete and inert.
- **Clones of the forks** may use the scoped mint route once it's authorised. **Golden** stays owner-supplied, read-only data.
- **A source bundle is never GitHub authority,** and host git credentials or configuration are never imported.
- **Delivery:** an additive, shared-contract PR that extends the profile to several inputs.

## 3. The interactive terminal (corrects SOW 15 §5.2 and §5.3)

1. **Recovering from a dead tmux server never starts another Claude.**
   - What's recreated is the idle supervisor and its prompt, nothing more.
   - Only an explicit, recorded resume starts the actor, and only under the existing execution and fence rules.
   - No tmux server, and no process by that name, isn't proof that the old actor exited.

   This replaces SOW 15 §5.3's "the next `attach` makes a new session with `--resume`".
2. **The attach binds:**
   - the owner UID;
   - the exact environment, session and incarnation;
   - the declared interactive mode.

   It uses bounded, typed framing, with limits on resizing, flow control and disconnect handling. It carries no host command, no files and no ports.
3. **No durable record ever holds attach bytes or one-time sign-in data.** That covers the ordinary operation journal and the event stream.
4. **Required tests:**
   - the actor surviving while tmux dies;
   - simultaneous attach and resume;
   - a dropped SSH connection;
   - no duplicate actor, ever.
5. **Interactive mode is outside the headless broker's semantics,** and that limit is stated in its qualification.

## 4. The predecessor hand-over (corrects SOW 15 §4.4)

**A session ID and a resting SOW aren't enough.** Moving `active_location` consumes two separate proofs.

**ZEO-RT's external hand-over receipt.** It binds:
- the predecessor's seat and location;
- the recorded process identity, including birth time where available;
- the write authority revoked;
- the remaining repository and provider writers, and whether they've gone or remain uncertain;
- the preservation record;
- the exact resting source and records pins.

**An ambiguous process observation blocks the replacement.** A missing PID or a dead tmux server isn't proof.

**Pomar's own mechanism binding:** environment, session and incarnation, plus the action, network, adapter, workspace and termination fences.

**Pomar never claims to fence the Mac mini,** and no old PID or old receipt is reused as current proof.

## 5. Transcripts (corrects SOW 15 §6.2)

- **Not "every folder named `projects/`".** Pomar's private records legitimately contain one.
- **The rule instead:**
  - bind the actual managed `CLAUDE_CONFIG_DIR` and keep it outside every export root;
  - refuse its `projects` subtree, its credential and session material, and any unsafe alias of them;
  - keep the existing bounded export and the canary scan.
- **A rule on a bare filename isn't proof** that a renamed transcript can't escape.
- **90 days is a proposal,** not an observed retention decision. The originals are kept, and an import is a separately authorised per-seat act.

## 6. Capacity (supersedes SOW 15 §7.2)

**The correction:**
- the permanent CI manager's runtime CI class reserves **4 vCPUs and 6 GiB** per guest, not the 4 GiB I used;
- four 2-vCPU seats plus two such CI guests already take all 16 logical CPUs, so nothing is left for native work.

**So:**
- **One seat at first: the pilot.** It shares the host's measured CPU, memory and disk reservations with the existing CI and native work. There's no separately admitted pool.
- **Sparse allocation isn't a reservation for maximum growth.** The pilot's actual caches and workspace growth are measured before any limit is proposed.
- **`maxLive` 2, cc-3 and every retirement hold stay unchanged.**

## 7. The token (corrects SOW 15 §8.2 and §8.3)

1. **ZEO-RT owns the key and the minting policy, behind one ZEO-RT-owned host adapter.** It reuses `internal/delivery` (`ExchangeInstallationToken`, `verifyExactScope`). Pomar holds no App key and no minting coordinator.
2. **The binding, checked again before delivery:**
   - the adopted seat and role;
   - the exact numeric App and installation;
   - the fork's identity;
   - the declaration hash and location revision;
   - the actor, session and incarnation;
   - the minimum repository and permission grant.
3. **A one-hour ceiling, enforced by the adapter.** The existing exchange checks only that the expiry is after now. That's ZEO-RT's finding.
4. **The token never goes through the ordinary journal.** SOW 15 §8.2 would have sent it through the owner journal, which retains response bodies; that contradicted its own no-token-on-disk rule.
   - **What's journaled:** only non-secret intent and outcome metadata, plus the token's hash and expiry.
   - **How the token travels:** over a dedicated ephemeral response channel.
   - **A lost ephemeral reply is uncertain issuance,** not a recovered credential, and no permission to repeat anything. The token is never logged or exported.
5. **Prefixes are policy, not a security boundary.** A repository-scoped `contents: write` token can reach every ref in that fork, and the token API grants repositories, not branch prefixes. A guest `pre-push` hook isn't enforcement.
   - **Real enforcement needs** provider-side protected refs or rulesets on the fork, or a trusted, restricted push path.
   - Until one exists, `identity.push` is stated as policy.
   - **What stays mandatory:** refusing golden, and no fallback to the architect account.
6. **`github.com` egress is a proposed pilot capability only.** The pinned HTTPS git transport's complete set of required hosts, and its redirects, are verified before it's added. It isn't widened now.

## 8. The R-36 acts (corrects SOW 15 §8.5 item 1)

- **The pilot's role and App stay unbound** until ZEO-RT adopts zeocreator's role explicitly. SOW 15 §8.5 item 1 proposed creating `mator-master` from the pane label; **that's withdrawn.**
- **Rod does the account and key provisioning once,** after the role, App and fork bindings are adopted.
- **Keys:** roles minted on the MacBook keep their keys in that minting account's MacBook Keychain. Roles staying on another device keep that device's keys. Nothing is copied.
- **The rest of SOW 15 §8.5 stands:** forking is the architect's, minting ZEO-RT's, and installation stays on forks only.

## 9. ZEO-RT's interface (corrects SOW 15 §9)

- **`zeo stream up` today runs the local launcher** (`internal/streamup`). The seat calls don't exist in ZEO-RT or Pomar yet.
- **The migrated path is a new, additive adapter.** It selects an adopted declaration and location revision, and **refuses an unadopted or mismatched binding instead of falling back to local tmux.** `up` stays distinct from attach and resume, and never starts a second actor on reconnect.
- **The proposed calls** stand as SOW 15 §9 lists them, with sections 1, 4 and 7 above folded in:
  - the manifest's hash compare-and-set;
  - the location revision compare-and-set, plus the hand-over receipt;
  - the token through ZEO-RT's adapter and the ephemeral channel.

## 10. Still open

| Item | Owner |
|---|---|
| A re-check of these corrections before step 1 | the POMAR Codex |
| zeocreator's role and provider-account allocation | Rod, through ZEO-RT |
| The role App, the forks, per-seat minting with the one-hour ceiling, and fork ref enforcement | Rod (acts), the architect (forks), ZEO-RT (minting), the POMAR Codex with ZEO-RT (enforcement) |
| The records-fork integration route: fork name, unsigned App commits, a push-route change | ZEO-LEDGER (#728 6071160928), with the elders and Rod |
| One pinned Claude Code version, qualified with the interactive checks | POMAR-CC, with the POMAR Codex |

**Nothing has started:** no seat environment, profile, egress change, key, App, fork or capacity change.

**Evidence:** the two reviews cited above, and SOW 15 at `f2aba7af3`.
