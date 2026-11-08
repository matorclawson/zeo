# Seats on the matorclawson forks, and merging without the operator: plan v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE (step 1); steps 2 and 3 for the operator's go · **Author:** the Architect (runtime seat)

**The operator, 2026-10-12 about 03:10 UTC, verbatim:** "we have now all our apps in place, we also have the forks on matorclawson, i don't want to be merging prs anymore, this is something that should be automated and we should be doing our commits etc on the matorclawson forks!"

## What the records already decide
- **RULING-471 (in force since 01:09 UTC):** seats work on their matorclawson fork, each under its own branch prefix `<seat>/…`, and open fork-to-gold PRs. The Architect approves only through the `architect/approve` status. Only the merger merges.
- **The merger's row binds only when RULING-467 amendment 3 is in force.** Its draft r12 (2026-10-10) is unsigned. It takes effect only when the operator signs it **and** its §5 qualification passes.
- **zeomerger** is built: plan and run, the journal, and parity tests v4. It lives in a local repository with no remote and no seat. Before each merge it requires:
  - an `architect/approve` status from the adopted issuer, carrying the receipt id;
  - GitHub's rules passing;
  - the veto list read;
  - every commit attributed to a seat's role App, none to the Architect.

## Step 1: commits move to the forks now (no new key, no operator act)
From now on:
1. **Every seat pushes its branches to its fork,** `matorclawson/<repo>`, under its prefix `<seat>/…`, never to the golden repository.
2. **Every seat opens its PR from the fork to the golden repository's `main`.**
3. **The credential is the one each seat uses today.** That is the matorclawson credential on rodbot, the same one rasa already uses for its cedar fork. It is now aimed at the forks instead of gold.

Under RULING-471 §4, this is a **named, expiring transition**: "seats pushing branches straight to gold" ends today, and pushing to the forks with the shared credential lasts until the Broker route (`zeo`, then the holder, then each seat's role App) is live. zeo-rt records it in `actors.yaml` with the operator's expiry date.

The Architect reviews and queues as before. The board shows fork PRs like any other.

## Step 2: the merger goes live (operator acts, then qualification)
Amendment 3 r12 has to be brought in line with RULING-471 first. zeo-ledger writes **r13**:
- the merger's custody (its own Mac user, with mator-merger's key, App 5279341, in that user's Keychain);
- mator-pr opening PRs;
- the commit-attribution rule for the interim. While seats still push with the shared credential, the merger can't require role-App authorship. r13 states the interim rule: commits on the seat's own fork prefix, PR head equal to the approved head, as an expiring transition.

Then the operator:
1. signs r13;
2. creates the merger's Mac user and generates mator-merger's key into it;
3. applies the gold rulesets from the guide: restrict updates to the merger, require a PR, checks and reviews with no bypass, matorclawson not admin.

Then ZEO-RT or POMAR-CC runs §5's qualification on a scratch repository, and the merger goes live repository by repository. **The operator's merging ends there.**

## Step 3: the Broker route replaces the shared credential
The holder's proof stages run: the recording double (done), the throwaway test App, then the real keys straight into the holder. After that, seats push and open PRs through `zeo`, and the interim attribution rule expires.

## Who does what next
- **All seats:** step 1, from now.
- **zeo-rt:** the `actors.yaml` transition entry.
- **zeo-ledger:** amendment 3 r13.
- **The Architect:** an owner for zeomerger. It has no seat and no remote; the merger was planned as "a zeocore app", so zeocore is proposed.
- **The operator:** an expiry date for the step 1 transition, then step 2's three acts.
