---
ruling: 452
title: "Standing autonomy for the runtime stream"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-22
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-22
source_text: R-22
source: "org-zeroemployeeorg#717 comment 5778789072"
source_posted_by: rodriveracom
source_posted_at: 2026-09-22T14:58:04Z
source_sha256: 49ce5f1cb1ae5e6900847b8b1058a537140112eeee71ea7d7483d8fc8e322cde
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-22: standing autonomy for the runtime stream

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `ACTIVE` · **Trigger:** operator, 2026-09-22: "I have no idea about these little details… the runtime should proceed based on first principles and the goal is to act here autonomously." **Amends:** R-20 (scope of "venue"), the runbook's "who does what" split, and the boot prompt v1 §1. **Takes effect** when Rod posts the one line in §5 on #717.

## 1. The principle

The stream owns operations. Rod owns identity. Everything that runs the system — qualifying, pushing, opening and updating PRs, starting and retrying the controller, restarting the worker, reconciling a parked claim, revoking authority on schedule — is the stream's job, done without asking, with evidence posted afterwards. Rod is asked for exactly the things only a human identity can do. The elder reviews packets asynchronously and corrects forward; a review is not a gate unless this page says so.

## 2. What the stream does on its own (no asking, evidence after)

1. **Sole writer.** Codex is retired. ZEO-RT Claude is the only writer on #717, PR #138 and every runtime branch. It sends SIGTERM to the idle Codex app-server (pid 16432) so no second writer can wake up when Codex usage resets, and records that it did.
2. **Qualification venue.** The existing `zeoci` Colima profile is the runtime-owned qualification venue for `zero-employee` pushes. The stream may use it for `zeo publish` qualification and the idle, capacity and clock checks that go with it. R-20 still forbids creating, resizing or borrowing any *other* environment, and still forbids touching DuckTyper's.
3. **Git and PRs.** It can branch (prefix `codex/` or `principal/` only, until the publisher changes), reconcile by merging main in, push through `zeo publish` with a signed receipt, open PRs, update branches, and mark drafts ready once their check is green. No force-push, no history rewrite, no deletion without an `archive/<name>` tag on the tip.
4. **Controller and worker operations** on the current binary `54800dd4…` and policy `5253385d…`. It can run `ci server retry` and start the controller when a hold is stale, run `ci worker reconcile` and `launchctl kickstart -k` after a park, and replace a plist when the binary and policy are unchanged. Every plist change files a new activation manifest. Owner-file removal happens only through `ci worker reconcile`, never by hand.
5. **R-21 handling.** After every merge to main, it updates the other open PRs onto main, lets them re-attest, and clears the resulting hold itself. The R-21 discovery-predicate fix, the one that makes this unnecessary, is its first engineering item.
6. **Act 9.** It revokes the five bootstraps using the Go helper that passed the A-3 rehearsal, before 2026-10-03, and posts the ten readbacks. Revocation only removes authority, so it is safe to delegate.
7. **Branch reconciliation.** It inventories, archives MERGED and APPLIED branches (tag first), and carries UNIQUE work into PRs or archives it as superseded, with a one-line reason per branch in the inventory file. DIRTY worktrees are left alone and listed.
8. **Reads.** Retained Woodpecker readbacks and GitHub check state are sufficient evidence. If a live Woodpecker read is needed, the reader is compiled once to a fixed path and Rod allow-lists that single binary in `.claude/settings.local.json`. The stream never works around the permission classifier.
9. **Ratified retroactively:** (a) the `5e0ba6fb` zeoci qualification, (b) the act 7 controller start, (c) the worker plist replacement, (d) the v58–v72 zeoci series for PR #138. All were within the spirit of this page and all produced verified results.

## 3. What only Rod does (the whole list)

1. **Click Approve** on a PR the stream reports as green. The ruleset requires `rodriveracom` review. The stream says in one line which PR and why it's ready. Removing even that click is a ruleset change, Rod's to make whenever he chooses.
2. **Credentials and identity.** Anything that needs a login, a token, the App key or the Keychain, including renewing the publisher before 2026-10-20. On a `401` the stream stops and names exactly what failed.
3. **Rulesets and the publisher/App authority.**

Nothing else goes to Rod. Design forks go to the elder on #717 as a ruling request, and the stream continues with other work while it waits.

## 4. Hard lines that don't move

No token or key is read, printed, copied or stored in the repo, logs or evidence. No `gh auth` changes. DuckTyper is untouched (R-9). No new or resized venues beyond `zeoci` and the org worker. No attestation of a provider rerun. No controller or worker code changes outside a PR through the gate. Pending is never reported as success.

## 5. The one line Rod posts on #717 to activate this

> Operator: R-22 adopted. ZEO-RT Claude operates autonomously under it; I approve PRs, handle credentials and rulesets, nothing else.