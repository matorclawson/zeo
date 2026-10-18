**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** SUPERSEDED-BY REQUIREMENT-zeo-pr-survey-v2.md (2026-10-15, history and controlling added)

# REQUIREMENT: one read-only verb that shows every open PR and who has to act next

## The operator's words (2026-10-15, about 19:25Z, verbatim)
> "i see many prs still open across all repos, our zeomerger app must offer a command to provide an overview of the situation such that you can call it and see where things stand and can chanse the different stakeholders, we should not need to manually check repos, rather it should be zeo something, where something is a verb and that verb shows an overview of all the projects, number of prs open, status, when were they open and anything else you consider relevant"

This is the first concrete verb under REQUIREMENT-cli-vocabulary-v1.md: the same grammar, `--json`, exit codes and RESULT line.

## Why now (measured 2026-10-15 19:25Z by an ad-hoc loop, the thing this verb replaces)
- There are **42 open PRs** across 21 readable repositories. Two (zeo-site, sovereign-agent) were unreadable through the Architect's read route.
- **org-zeroemployeeorg has 11 open PRs**, against the one-open-PR-per-repository rule.
- RasaHQ/rasa-community-resources has 10, the oldest from **2026-09-15**.
- Today's blocked cases, each of which took a manual chase:
  - org-profrodai #188: its required "zeo" check never ran on that head;
  - zeocreator #34: GitHub says "blocked", and no one with read access can see why;
  - zeocore #129 to #133: approved at heads they've since moved past;
  - org-rasahq #76: merged after its base moved (the base-check defect).

## The verb
**Working name: `zeo survey`.** zeoarchitect fixes the final word in the vocabulary contract. It's served by zeomerger (`zeomerger survey`), which already reads the config, the register and GitHub. The `zeo` front door calls it.

- `zeo survey`: one table per repository, then the totals.
- `zeo survey --repo OWNER/REPO`: one repository in detail.
- `zeo survey --actor SEAT|council|architect|operator`: everything waiting on one stakeholder. This is how the Architect chases.
- `zeo survey --stale 48h`: only PRs with no activity for that long.
- `zeo survey --json`: the same data with a versioned schema (`zeo.survey/v1`) for seats and zeoapp.

**Strictly read-only:** it never merges, comments, labels or posts a status. It uses a read-only credential.

## What it shows
**For each PR:**
- the repository, number and full URL;
- the title;
- the author seat (from the branch prefix; flag a prefix that isn't a listed seat);
- when it was opened, and how long since the last activity;
- whether it's a draft;
- the head (8 characters), and whether it's behind main;
- **CI:** each required check (pass, fail, pending, or **missing**, meaning it never ran on this head);
- **the council:** approved at THIS head, approved at an OLDER head, changes requested, or no verdict;
- the register row's state;
- **the merger's own decision:** the code and reason `plan` would give right now (would merge, waits on a check, HEAD_MOVED, BASE_MOVED, not approved, draft, out of scope);
- GitHub's mergeable_state, with the blocking rule when it can be read;
- **the merge lane:** automatic (the merger) or manual (RasaHQ, with the council's comment; the operator merges);
- **next actor and since when:** author, council, architect or operator.

**For each repository:** open, drafts, ready, blocked, stale, the oldest age, and breaches (more than one open records PR, a seat prefix that isn't listed, an unreadable repository).

**Totals:** one line, plus the `RESULT zeo survey ok repos=N open=N ready=N blocked=N stale=N operator=N` line.

**Scope:** the merger's 18 configured repositories, plus the manual-lane repositories it is told about (RasaHQ, profrodai-resources, ducktyper). It reports, never skips, any repository it can't read.

## Done means
- `make verify` is green on zeomerger.
- Tests cover each "next actor" rule and each merger decision code, including:
  - a missing required check;
  - a stale base.sha with a moved branch;
  - a non-seat branch prefix;
  - an unreadable repository.
- A live run on matormini matches a hand count on 3 repositories.
- The council reviews it; it's installed through the product's own update path, never a paste.
- After that, the Architect's tick runs `zeo survey --json` instead of its own loops, and zeoapp shows the same view to the operator.

## Order
1. zeo-ledger first lands the P1 base-check fix in zeomerger (compare with the live base tip).
2. Then it builds this verb, using the vocabulary contract's grammar where it's settled, and `--json` from day one.
