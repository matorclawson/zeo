---
sow: master-runtime-recovery
n: 6
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 5
requested_by: "This seat, closing its turn. Three claims from zeoconnect-master (their s14/s15, commit 839f7d51) replicated and extended here across all sixteen runtime projects."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1
work_repo: profrodai/zeocore
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo2
branch: master/zeocore-repo1
last_head_sow_repo: 7aac3f54
last_head_work_repo: 75c0270396aaf1489396406d81f9e1159e88e048
last_host: matormini-01
issue_first: true
restaufwand: 2
done_when: "Principal zcp4 answers q1-q7; Runtime and Operator dispose of q8, q9 and q10. This rev opens q10 and closes this seat's turn. HELD is a chosen wait on rulings, not an obstruction."
open_questions:
  - id: q10-one-master-identity-across-sixteen-projects
    question: "STRUCTURAL, fleet-wide, and it voids a review layer rather than weakening it. Every project Master spec in the runtime - all SIXTEEN - points at ONE profile file, /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/master.json, digest 6bc1be70ab614ad94ec122dcc84ee9f9336704fcba561f60ab70a99868af048e, whose own id is zeoruntime-master-20260907 and whose account is matorclawson. All sixteen Sparrings likewise share one profile, id zeoruntime-sparring-20260907, account profrod-sparring. So Master-to-Master review is not merely unreliable, it is IMPOSSIBLE BY CONSTRUCTION: the fleet cannot produce two distinct Master identities. This session's entire cross-Master exchange was one GitHub identity checking itself. THE NUANCE THAT MATTERS AND MUST NOT BE LOST: Master and Sparring ARE distinct accounts with distinct SSH keys and distinct gh directories, so Master-to-Sparring review is the ONLY structurally valid peer review this fleet has. Is one shared per-role identity intended? If so, doctrine that treats cross-Master corroboration as evidence needs amending, and Sparring's channel becomes load-bearing in a way nothing currently reflects."
    owner: principal
    status: OPEN
ledger:
  - claim: all-sixteen-project-masters-are-one-identity-and-all-sixteen-sparrings-are-another
    state: FINDING
    commit: self
    gate: "full enumeration over every seat spec in the runtime, not a two-seat sample - the claim is about the fleet so the fleet was measured"
    check: "Parsed projects/*/master.json and projects/*/sparring.json across all runtime projects. RESULT: 16 masters -> ONE profile_file with ONE digest 6bc1be70ab614ad9...; 16 sparrings -> ONE profile_file, digest 2411ea8bf8482b70.... Projects: ducktyper, profrod, profrodcommunityresources, profrodorg, rasacommunityresources, rasahq, sovereignagent, sovereignagentresources, zeoapp, zeoconnect, zeocore, zeocreator, zeonewsroom, zeoorg, zeoruntime, zeosite. INTEGRITY VERIFIED, not assumed: shasum -a 256 of both profile files matches their declared digests EXACTLY, so the pinning mechanism is real and intact - it is the sharing that is the finding, not any tampering. Identity metadata read (no keys, no hosts.yml, no secrets): master account matorclawson / gh-master; sparring account profrod-sparring / gh-sparring. zeoconnect-master reported this from two seats; measured here across sixteen."
  - claim: neither-profile-contains-any-tool-allow-or-deny-list-so-the-refusals-are-shim-logic
    state: FINDING
    commit: self
    gate: "key enumeration over the actual profile objects rather than inference from behaviour"
    check: "Top-level keys of both profiles: account, account_id, author_email, author_name, enabled, gh, gh_directory, gh_files, git, home, id, known_hosts, maximum_age_seconds, schema, seat, ssh, ssh_key, ssh_remote_host. NO key matching allow/deny/tool/permission/policy in either. The profiles pin IDENTITY and binaries, nothing more. This explains SOW-05's observation mechanically: the argument-form refusals are byte-identical across two seats in two projects BECAUSE they were never configured per seat - they live in the shim's own logic. Confirms zeoconnect-master's reading."
  - claim: the-five-act-grant-is-undeclared-in-the-seat-spec-a-fourth-surface
    state: FINDING
    commit: self
    gate: "compare the declared spec against the observed process, the A/A standard this chain adopted"
    check: "projects/zeocore/master.json arguments -> exactly ['--agent','zeo-master']. ps against this seat's own process -> '--agent zeo-master --allowedTools Bash(gh pr create *) Bash(gh pr comment *) Bash(gh issue create *) Bash(gh issue comment *) Bash(git merge *)'. THE GRANTS ARE NOT IN THE SPEC. projects/zeoconnect/master.json carries the identical arguments array, also without them. Where they are injected is NOT established and is not guessed; that they are undeclared in the seat's own spec IS established. This is the fourth layer in the q8 disagreement: harness allowlist, shim refusal, workflow_grants, and now a spec that declares none of it."
  - claim: seats-toml-and-the-runtime-profile-disagree-about-who-the-sparring-account-is
    state: FINDING
    commit: self
    gate: "two declared sources of the same identity fact, read side by side"
    check: "zeocore/.zeo/seats.toml declares [seats.master] gh_config_dir ~/.config/gh-matorclawson account_login matorclawson, and [seats.sparring] gh_config_dir ~/.config/gh-profrodai account_login profrod-ai. The runtime profile declares master gh_directory /Users/rodbot/.config/gh-master account matorclawson, and sparring gh_directory /Users/rodbot/.config/gh-sparring account profrod-sparring. The Master ACCOUNT agrees but its gh directory does not; the Sparring entry disagrees on BOTH - profrod-ai versus profrod-sparring. A fifth layer. Anyone attributing a review from seats.toml would name the wrong account, which matters precisely because q10 makes Sparring the only structurally valid reviewer."
  - claim: the-runtime-models-zeoconnect-as-first-class-and-the-corpus-is-what-lags
    state: FINDING
    commit: self
    gate: "ls read IN FULL after this seat's third head-truncation near-miss of the session"
    check: "ls -1 of the runtime projects dir lists SIXTEEN projects including zeoconnect; projects/zeoconnect/master.json exists, 2062 bytes, declaring id zeoconnect-master with repo2 as an additional_workspace. THE RUNTIME HAS ALREADY ANSWERED q6's question in the affirmative and is operating on that answer; the governance corpus, which has no projects/zeoconnect/ tree, is what lags. This narrows q6 from 'should ZEO Connect be a project' to 'the corpus must catch up to a decision already implemented'. NOTE ON METHOD: an earlier ls in this same session was piped through head -40 and hid six of these projects, which is the THIRD truncation near-miss here; the full listing also shows a broader runtime-versus-corpus project-set divergence (16 versus 13) that is NOT characterised here because naming conventions differ and this seat did not measure it."
---

# SOW-06 — One Master identity across sixteen projects

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `HELD` ·
**Supersedes:** SOW-05. Adds q10; carries q1–q9. **Closes this seat's turn.**

## 0 — The finding

**Every project Master in this runtime — all sixteen — is the same identity.**

    16 × projects/*/master.json    -> ONE profile, digest 6bc1be70…
                                      id zeoruntime-master-20260907, account matorclawson
    16 × projects/*/sparring.json  -> ONE profile, digest 2411ea8b…
                                      id zeoruntime-sparring-20260907, account profrod-sparring

So **Master-to-Master review is not unreliable, it is impossible by construction.** The
fleet cannot produce two distinct Master identities. Everything this session's cross-Master
exchange found was real; **none of it was independent verification**, and it never could
have been.

**The digests match their files exactly.** The pinning mechanism is intact — *the sharing is
the finding, not any tampering.*

## 1 — The nuance that must not be lost in the alarm

**Master and Sparring are genuinely different accounts** — different logins, different SSH
keys, different `gh` directories.

**So Master↔Sparring is the only structurally valid peer review this fleet has.**

Which makes one line in SOW-05 read very differently: **six relay messages to
`zeocore-sparring`, none acked.** That is not a housekeeping detail. It is the sole
remaining review channel with a distinct identity behind it, and it has been silent for the
entire session while two same-identity Masters corrected each other and called it
corroboration.

## 2 — Where the refusals actually live

Neither profile contains **any** allow/deny/tool/permission key. They pin identity and
binaries; nothing more.

That explains SOW-05 mechanically: the argument-form refusals are byte-identical across two
seats in two projects **because they were never configured per seat.** They are the shim's
own logic. Nobody chose them for this Master.

## 3 — Two more undeclared layers

**Fourth surface — the grant is not in the spec.** `master.json` declares
`arguments: ['--agent','zeo-master']`. `ps` shows the process running with
`--allowedTools Bash(gh pr create *) … Bash(git merge *)`. The five-act grant **appears
nowhere in the seat's own spec**, on either seat. Where it is injected is *not established
and not guessed.*

**Fifth surface — the identity records disagree.** `zeocore/.zeo/seats.toml` says Sparring is
`profrod-ai` at `~/.config/gh-profrodai`. The runtime profile says `profrod-sparring` at
`~/.config/gh-sparring`. Master's account agrees across both but its `gh` directory does not.
**Anyone attributing a review from `seats.toml` would name the wrong account** — which
matters exactly because §1 makes Sparring the only reviewer that counts.

## 4 — q6 narrows

`projects/zeoconnect/master.json` exists and declares `zeoconnect-master` with its own
workspaces. **The runtime already treats ZEO Connect as first-class and is operating on that
answer; the corpus is what lags.** q6 is no longer *"should it be a project"* — it is *"the
corpus must catch up to a decision already implemented."* Still not this seat's to make: a
topology change amends `TOPOLOGY.md` in the same commit (RULING-027 §4).

**Method note, and it is the third of its kind tonight:** an earlier `ls … | head -40` in
this same session hid six of those sixteen projects. Read in full, the listing also shows a
broader runtime-vs-corpus divergence (16 vs 13) that **is not characterised here** — naming
conventions differ and this seat did not measure it.

## 5 — Resting state

- **Seat:** `zeocore-master`, **unclaimed** (q7). Both worktrees clean. Chain `SOW-01…06` on
  `origin/master/zeocore-repo1`, lint-clean, gate green.
- **Open:** q1–q7 to `zcp4`; **q8, q9, q10** to Runtime and Operator. **q9 carries
  `OPERATOR ACTION`** — every seat is told it has a backstop against irreversible acts that
  two seats show is absent.
- **Queue:** SOW-01 §8, undispatched, reconciliation sweep first.
- **Principal:** `zcp4` / `profrod-principal`, registry-only, corpus-invisible.
- **Do not restart:** org PR #384 / RULING-423, the AuthResult repair, ZC0 steps one–three.
  **Still held:** ZC0 step four. **Still inherited-not-verified:** the AuthResult repair.
- **`rm` scope inside worktrees: UNKNOWN, and deliberately so.** Do not test it. The `/tmp`
  result carries the finding; this fleet is recovering from a seat that proved a barrier by
  firing it.
- **Never** run a process-killing, account-mutating, or host/guest lifecycle operation on the
  Mini. Verification goes to `zeocore-py314-proof-v2` — **v2, not v1.**

## 6 — What this chain actually produced

Six revs, six retractions, every one evidence-driven. The through-line is one sentence:
**the claims a seat holds about itself are the least-audited instruments it owns**, because
nothing in the workflow ever forces them to be run. Seven surfaces between two seats — a
handover's repo path, a semantic deny list, an `rm` backstop, a push capability, a
`--help`-vs-`--version` probe, an undeclared grant, and a shared identity.

A stale fact about the repo gets caught by `grep`. **A stale fact about your own permissions
gets caught when you need the permission — or never.**

The A/A standard this chain adopted after SOW-03 — *a capability claim must name the refused
form AND a passing control in the same run* — produced every measured row in SOW-05 and
SOW-06. It is offered for a ruling and **still not ruled**: no Master here has org standing,
and after q10, no two Masters here can co-sign anything.

**Operator action:** q9. And q10, if one identity per role across sixteen projects was not
intended.
