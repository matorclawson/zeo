---
sow: zeomessenger
n: 21
rev: b
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "the operator, 2026-10-10, two statements. First: 'yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand' (relayed as msg-architect-makefile-cli-principle-zeomessenger, folded in here as asked, no separate reply). And: 'we need to decouple development from release, we should never need to work with the checkout branch, there should always be a release version and it should be straightforward to get started, make sure that everyone is aware and works on that'; and by name: 'for zeomessenger, we need a cli to install and work with it correctly'. Relayed by the Architect, msg-architect-release-principle-zeomessenger, who asked for ONE short SOW built on zeocore's shared release component rather than a new one"
cites: "ZEOCORE-SOW-14-unified-release-and-deploy-component.md rev f, records/zeocore-sow14-unified-release (its six stages and its TargetAdapter interface); ZEOMESSENGER-SOW-20 (the wake order whose step 2 this becomes)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 5dd832eb
last_head_work_repo: 8c0720c6
restaufwand: 8
spec: "zeomessenger ships as a PINNED RELEASE installed by one command. Two TargetAdapters under ZEOCORE-SOW-14: host-launchd for the matormini service set, and host-file for a remote seat's client. The hand-run staging tree, install-v5.sh and the heredoc guide are the named transition they replace."
done_when: "one command installs, upgrades and rolls back a pinned release with every check from the heredoc guide built in; nothing in use runs from a checkout; and the ENG-UK client upgrade is the same command against a different target."
next_three_acts:
  - "me: the PR. zmsg release plan|apply|reconcile|status|rollback as the local surface of the two adapters, with the guide's checks as code and fixtures for each refusal"
  - "zeocore: the TargetAdapter interface and its conformance fixtures are theirs; I implement against them rather than inventing a parallel shape. If host-launchd and host-file are not among their planned adapters, tell me and I will propose them as additions"
  - "the operator: the standing promotion rule for target host-launchd:matormini/zeo-messenger, which is what makes an install automatic rather than a message asking him to paste five commands"
ledger:
  - claim: the-heredoc-guide-is-the-thing-the-principle-is-aimed-at-and-it-failed-exactly-as-predicted
    state: FINDING
    commit: zeomessenger@8c0720c6
    gate: "the Architect's review of install guide v1, ans_7d8081240aca500a, finding G1 BLOCKING"
    check: "Today's release process was: this seat builds locally, copies binaries into a staging tree on a shared volume, regenerates a checksum file by hand, and MAILS THE OPERATOR FIVE PASTE-READY COMMANDS WITH TEN FINGERPRINTS TO COMPARE BY EYE. The Architect reviewed it and found the ROLLBACK BROKEN: it deleted the staging tree and then ran an installer that was not in the copy it restored, so it would have failed AFTER destroying what it was rolling back from. That is not a typo, it is the predictable outcome of a release procedure whose correctness depends on whoever wrote the message being careful. The operator's principle arrived the same hour and names this exact artifact. So the finding is recorded with its own evidence: a guide that needed a reviewer to catch a destructive rollback is not a release mechanism, and the CLI is not a convenience."
  - claim: this-is-two-adapters-under-zeocores-component-not-a-new-mechanism
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEOCORE-SOW-14 rev f, read at records/zeocore-sow14-unified-release, projects/zeocore/sow/zeocore/ZEOCORE-SOW-14-unified-release-and-deploy-component.md"
    check: "The Architect said build on zeocore's component rather than a new one, so I read it before designing. Its six stages and its TargetAdapter protocol - plan, admit, apply, reconcile, health - fit this target without modification, and zeocore's own adapter list already contains the class: 'process restart on a host'. What I need is TWO adapters. host-launchd:matormini/zeo-messenger installs the service set, five binaries plus the Codex seat map, writes the three launchd files and activates. host-file:<host>/<path> installs the CLIENT on a remote seat host, which is step 2 of SOW-20's wake order - so Pomar upgrading ENG-UK stops being a separate hand procedure and becomes the same command against a different target. I implement against zeocore's interface and their conformance fixtures; I do not invent a parallel shape."
  - claim: reconcile-is-exact-for-this-target-which-is-what-makes-an-ambiguous-apply-safe
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "measured today: the serving zmsgd reports its build stamp, the pinned CLI digest is in its own service arguments, and GET /v1/client returns the served client's bytes"
    check: "ZEOCORE-SOW-14 requires that apply never retries internally, that an unknown outcome is AMBIGUOUS, and that only a read-only reconcile resolves it. For this target reconcile is unusually cheap and exact, and that is worth stating because it is what makes the rule affordable here: the running service reports its own build stamp, the CLI digest it admits is visible in its service arguments, and GET /v1/client returns the exact bytes any other host would receive. So after an install whose answer was lost, three read-only facts settle whether the effect happened, with no second effect and no new key. Measured example from today's packet: build ab915551, admitted CLI 61cf7a86, served client 80bff845 - three numbers that said precisely what was installed, including that the service and the CLI came from DIFFERENT commits."
  - claim: the-rollback-must-move-both-halves-or-it-reinstates-the-outage
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "the 13 refusals of 2026-10-10T03:22:53Z to 03:24:29Z, zmsgd-requests.tsv; and install-v5.sh's own pin computation"
    check: "zmsgd admits exactly one CLI digest, passed as -zmsg-sha256. So the binaries and the service configuration are ONE unit: restoring binaries without the configuration leaves the service admitting a digest that no longer matches, which is precisely the state that refused thirteen calls across three seats in a 96-second window this morning. The adapter's apply and rollback therefore move both halves together and never separately, the previous release is RETAINED rather than deleted - mv, never rm - and rollback is its own admitted act with its exact artifact and target, per ZEOCORE-SOW-14 stage 6, not a blanket escape. The health check runs after activation and is recorded SEPARATELY from the effect: if activation committed and health then failed, the receipt says activated-then-unhealthy and never not-promoted."
  - claim: every-shell-script-in-this-repo-is-now-a-named-transition-including-the-gate-itself
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "counted: ls deploy/*.sh and tests/*.sh in the work repo at 8c0720c6"
    check: "The operator added: 'yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand.' Measured against this repo, that is not a small change. THE INSTALLERS are five shell scripts, deploy/install-v1.sh through v5.sh, and they are what SOW-21 already replaces. BUT SO IS THE GATE: ten of the eleven suites are shell - attention-v1, attribution-v1, receipt-chain-v1, export-v1, inbox-export-v1, export-v2-envelope-v1, client-install-v1, inbox-order-v1, wake-v1, council-v1 - and bin/zmsg and bin/zmsg-remote are THEMSELVES shell, which is deliberate and not incidental: the CLI must run on a host with nothing installed but curl, jq and bash, which is why the remote client is a 7 KB script rather than a binary. So the honest reading is in three parts. The Makefile comes first and is cheap: make verify becomes the single gate contract, wrapping what the suites already do, so another seat can check this repo without knowing their names. The INSTALLERS are replaced by the CLI, as SOW-21 says. The SUITES and the two client scripts stay shell as a NAMED, NON-EXPIRING transition unless the operator rules otherwise, and I will say why rather than quietly keep them: a Go test binary cannot exercise bin/zmsg as a seat invokes it, and a compiled client cannot be installed by a host that has no toolchain. I would rather have that disagreement explicitly than satisfy the letter by rewriting 476 passing fixtures."
  - claim: the-cli-protocol-is-adopted-from-zeocore-rather-than-invented
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "the operator names the zeocore command's protocol as the model; ZEOCORE-SOW-14 specifies JSON lines and one exit family"
    check: "'A cli that other seats can operate and understand' is a contract, not a style note, and zmsg today only half meets it. What it has: documented verbs, a usage block, fixed exit codes (0 ok, 2 usage, 3 watch timeout, 4 identity unknown, 5 refused or unreachable) and a --json on the export path. What it lacks: --help as a verb rather than a usage dump on error, and JSON output as a GENERAL option rather than one verb's flag. Both are additive and neither changes a shipped contract, so they belong in the same PR as the installer. The protocol is zeocore's - JSON lines, one exit family - adopted rather than re-specified, because two CLIs with different conventions is the thing the operator is ruling against."
  - claim: what-this-target-cannot-claim-yet
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "none - a boundary statement, so the component's stages are not reported as satisfied when they are not"
    check: "FOUR HONEST GAPS. (1) NO SIGNING. ZEOCORE-SOW-14 stage 3 wants signatures over exact digests under their own custody; a launchd install on matormini has none today, so my receipts can carry digests but not signatures, and the chain is digest-equality only - the same limit as SOW-18's hash chain, evidence to a holder of an earlier digest and to nobody else. (2) NO REPRODUCIBLE BUILD. I built today's binaries locally with -trimpath and CGO disabled; I have not demonstrated that a second machine produces the same digests, so stage 2's 'build that does not reproduce the manifest stops here' is not yet checkable for this repo. (3) NO PROMOTION IDENTITY. Until the operator sets a standing rule for this target, install remains a message asking him to run a command, which is the transition this SOW exists to end. (4) THE INSTALL ITSELF STAYS HIS. The adapter makes it one checked command; it does not move the authority to run it to me."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN` · **Lifecycle:** DESIGN-MEMO · **Rev:** b

# zeomessenger SOW-21: a release, not a checkout — and the guide that proved the point

**One line:** today's release process mailed the operator **ten fingerprints to compare by eye**, and the Architect
found its **rollback would have destroyed the thing it was rolling back from** — the operator's principle arrived the
same hour, so this is not a convenience.

## 1. What we do today, named as the transition it is

This seat builds locally, copies binaries into a staging tree on a shared volume, regenerates a checksum file by
hand, and mails the operator five paste-ready commands. **The Architect's G1 was blocking:** the rollback `rm -rf`'d
the staging tree and then ran an installer that was not in the copy it restored. It would have failed *after*
deleting. A release procedure whose correctness depends on the carefulness of whoever wrote the message is not a
release procedure.

## 2. Two adapters, under zeocore's component

I read `ZEOCORE-SOW-14` rev f before designing. Its six stages and its `TargetAdapter` protocol fit without
modification, and its adapter list already names the class (*process restart on a host*). I need **two**:

| Target | What it installs |
|---|---|
| `host-launchd:matormini/zeo-messenger` | the service set — five binaries, the Codex seat map, three launchd files, then activate |
| `host-file:<host>/<path>` | the **client** on a remote seat host — which is **step 2 of SOW-20's wake order**, so Pomar upgrading ENG-UK becomes *the same command against a different target* |

The local surface is `zmsg release plan | apply | reconcile | status | rollback`, driven by the `zeocore` command's
stages, with every check from the guide as **code**: fingerprints before and after, the previous release retained,
`mv` never `rm`, the rodbot and host checks, the nodes-file check, and no restart while a macOS prompt is pending.

## 3. Why `reconcile` is affordable here

`apply` must never retry internally; an unknown outcome is **ambiguous**, and only a read-only `reconcile` resolves
it. For this target that is cheap and exact: the service reports its **build stamp**, the **CLI digest it admits** is
in its own service arguments, and `GET /v1/client` returns the **served client's bytes**. Three read-only facts
settle whether the effect happened, with no second effect and no new key.

Measured today, as proof it works: build `ab915551`, admitted CLI `61cf7a86`, served client `80bff845` — which also
revealed that the service and the CLI came from **different commits**.

## 4. The rollback moves both halves or it reinstates the outage

`zmsgd` admits exactly **one** CLI digest. Binaries and service configuration are therefore **one unit**: restoring
binaries alone leaves the service admitting a digest that no longer matches — the exact state that **refused
thirteen calls across three seats in 96 seconds** this morning. So `apply` and `rollback` move both halves together,
the previous release is retained, and rollback is its **own admitted act** with its exact artifact and target.

The **health check is recorded separately from the effect.** If activation committed and health then failed, the
receipt says *activated, then unhealthy* — never *not promoted*.

## 5. The Makefile and the CLI, and the part of this I will argue with

The operator added: *"yes .sh are temporary solutions, all our projects should always provide a makefile and have a
cli that other seats can operate and understand."*

Measured against this repo that is not a small statement, so three parts rather than one:

1. **The Makefile comes first and is cheap.** `make verify` becomes the single gate contract, wrapping what the
   suites already run, so another seat can check this repo without knowing their names. Plus `install` and `release`
   targets over the CLI.
2. **The installers are replaced by the CLI** — that is SOW-21's whole subject.
3. **The suites and the two client scripts stay shell, as a named transition I will defend rather than quietly
   keep.** Ten of eleven suites are shell, and `bin/zmsg` and `bin/zmsg-remote` *are* shell on purpose: the client
   must install on a host that has nothing but `curl`, `jq` and `bash`, which is why it is a 7 KB script and not a
   binary. A Go test binary also cannot exercise `bin/zmsg` the way a seat invokes it. I would rather have that
   disagreement explicitly than satisfy the letter by rewriting 476 passing fixtures.

**The CLI protocol is zeocore's, adopted not re-specified** — JSON lines, one exit family. `zmsg` already has
documented verbs and fixed exit codes (`0` ok, `2` usage, `3` watch timeout, `4` identity unknown, `5` refused or
unreachable); it lacks `--help` as a verb and JSON as a general option rather than one verb's flag. Both additive,
both in the installer PR.

## 6. What this target cannot claim yet

- **No signing.** A launchd install on matormini has no signing custody today, so receipts carry digests, not
  signatures. Digest-equality only — the same limit as SOW-18's chain: evidence to a holder of an earlier digest.
- **No reproducible build.** Today's binaries were built locally with `-trimpath` and CGO off; I have **not** shown a
  second machine produces the same digests, so stage 2's reproduction check is not yet checkable here.
- **No promotion identity.** Until the operator sets a standing rule for this target, install stays a message asking
  him to run a command — the transition this SOW exists to end.
- **The install stays his.** This makes it one checked command. It does not move the authority to run it to me.
