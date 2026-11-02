**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: the org chart shows every repo, its seats and its actors

Received in the Architect's chat at about 14:48Z, 1 Nov 2026, verbatim:

> also, this means there is here a weakness or error in the org-chart, the org chart in our app.zeo.ac should tell us all the repos that we have, their seats, their actors, etc, and we should see there "oh, this repo is not assigned to any seat, nobody owns it"

## Found

The chart (zeo-rt-seats builds it from the seat registry and a host probe, zeocontrolling publishes it, zeoapp shows it) is built from seats. It has 53 rows and no repo list, so a repo with no seat cannot appear in it at all. That is the weakness he names.

## Decided by the Architect

- The list of repos comes from GitHub, never from the registry: rodriveracom, zeroemployeeorg, ducktyper-ai, profrodai, aipengineer if it exists, and the rasahq repos we forked or own, not Rasa's whole organisation.
- Each repo row: repo, owner seat, other seats working on it, actor and vendor now occupying each seat, last merge, open PRs, and a plain status: OWNED, or NOBODY OWNS THIS.
- A repo may be marked retired by an owner decision, with a reason, and stays visible. Nothing is hidden.
- zeo-rt-seats adds a repo field to the chart data, zeocontrolling supplies last merge and open PRs from its ledger and publishes, zeoapp shows a first-class view with the unowned at the top.
- The Architect assigns or retires each unowned repo; the operator is not asked repo by repo.
- This replaces the separate orphan report asked of zeocontrolling at 14:45Z.

## First list, 14:54Z

zeocontrolling published 54 repos with 28 showing NOBODY OWNS THIS (rodriveracom sources, zeroemployeeorg, profrodai, ducktyper-ai; 118 third-party forks in rodriveracom and the RasaHQ forks are excluded for now). Assigned by the Architect:

| Repo | Owner |
|---|---|
| dt-animationstudio-visuals | dt-comic-slides-maintainer |
| dt-animationstudio-assets, zeroemployeeorg/dt-ffmpeg, zeroemployeeorg/dt-video | dt-animationstudio-maintainer; says keep or retire for the last two |
| dt-broadcastingstudio-assets, zeorecorder | dt-broadcastingstudio-maintainer |
| dt-publication-platform, doorbells | ducktyper-ops |
| zeomerger | zeo-ledger |
| org-zeroemployeeorg, org-ducktyper-ai, org-profrodai, org-rasahq, org-aipengineer | zeo-ledger carries; each project seat writes |
| profrodai-resources | profrod |
| sovereign-agent-resources | sovereign-agent-maintainer |
| aipengineer-site | aipengineer |
| zeocore-examples | zeocore |
| mem-*, .github (three), rodriveracom/rodriveracom | zeo-rt-seats says what they are; retire or assign |
| zeo-rt-ruleset-public-scratch-* | zeo-rt: delete if nothing uses it, on the commit, push, merge, delete rule |

## Addendum, 14:55Z: a stored list of which repos belong to the zeo

Operator, about 14:55Z, verbatim: "the repo list, should not cover all 157 rodriveracom repos, that does not make any sense, or if we are loading by organization, then we must have a way to choose and store which repos belong to the zeo, out of those 157 repos, some of them were created in 2009! obviously they are totally irrelevant for the zeo, or they are forks from other projects, or they are just not important anymore"

Decided: a stored list decides membership, not the GitHub organisation. File: zeocontrolling timeseries/zeo-repos.json. Each repo: zeo, not-zeo, or undecided, with one line of reason, who decided and when. The chart shows only zeo repos, with a count of what is left out and a way to open that list. A repo created later appears as undecided, never silently. Starting list: zeo = every repo a seat works in, including Rasa and aipengineer repos and any fork a seat works in; not-zeo = the operator's old repositories and third-party forks. The Architect rules on undecided rows from evidence; the operator overrides any row by saying so. Changing a row from the app comes with ZEOconnect sign-in.
