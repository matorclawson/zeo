**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** ACTIVE · **Decided by:** the Architect, on the operator's question of 2026-10-15 (about 20:40Z): "have we made sure that all repos switched their remotes to matorclawson? (with the exception of rasahq where this is not possible)"

# RULING: one remote layout for every clone

## What the audit found (2026-10-15 20:42Z, the 80 clones under /Volumes/AIPEMedia1/code/zeroemployeeorg on matormini, read-only)
There are three layouts, and none is enforced:
- **A. origin = canonical, plus a `fork` remote = matorclawson.** zeoconnect (27 clones), zeoarchitect, zeocore, zeocreator, zeomessenger, zeonewsroom, zeo-site. No `remote.pushDefault` is set, so a bare `git push` goes to the CANONICAL repository unless the branch tracks `fork`.
- **B. origin = canonical, and no fork remote.** ducktyper, ducktyper-visuals, zeoapp, pomar, zeobroadcastingstudio and -assets, zeorecorder, sovereign-agent, zeocore-examples, and the org-* records clones (rodriveracom/org-zeroemployeeorg). Every push goes to the canonical repository.
- **C. origin = matorclawson.** zeocouncil, zeomerger, org-zeroemployee and zeoproofreader.
- **Legacy:** brand (origin is the old org name, sovereignagents/brand), ai-agency-os, quackverse, and a local-only zeo-recorder copy.
- Not covered by this audit: clones under /Volumes/ZeoWork, seat homes, and ENG-UK.

## The standard
In every clone of an org repository:
- **`origin` = `matorclawson/<repo>`**, the fork. Seats push here, and PRs open from here.
- **`upstream` = the canonical repository, fetch only:** `git remote set-url --push upstream DISABLED`. A push to the canonical repository from a clone then fails mechanically, rather than by habit.
- Any other remote name for the fork (`fork`) is removed once `origin` points at it.

**Exceptions:**
- **RasaHQ repositories** (no matorclawson fork is possible there; they keep their existing route).
- **zeo-ledger's records push,** which goes through its reviewed git-data API wrapper, not a clone remote.

**Missing forks:** the seat creates it as matorclawson (`gh repo fork <canonical> --clone=false`) and reports it. That's routine; matorclawson owns forks only.

## How it's applied
- **No operator paste.** Each seat applies the standard to its OWN clones, in its own session, between tasks and never under a running job, then reports a table: clone, origin, upstream fetch, upstream push = DISABLED.
- The Architect re-runs the read-only audit afterwards.
- **The retiring verb:** a `doctor` check in the zeo-cli/v1 kit, "remotes follow the standard".
