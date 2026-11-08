---
schema: memory/v2
org: zeroemployeeorg
project: zero-employee
stream: architect
kind: archive
title: "All five installers are in main, so 'install from main' names no script and a person picks; the merged-versus-installed distinction moved down a level for the third time tonight"
status: closed
refs:
  - "zmsg:ans_ceb80e5b6c132fb6"
  - "zmsg:ans_pending-final"
  - "zmsg:ans_a5bf2be259793a50"
---

# 109: present in main is not the-one-that-runs

## The added word, and why it is not pedantry
**`install-v5.sh` IS in main** (commit `db9cbb4`, PR 12, reported an ancestor of `origin/main`). **But so are v1 through v4** — every version kept, by that repository's convention.
**So "bring the installed artifacts up to main" names no script: A PERSON PICKS.** Running v4 *from main* is a faithful "install from main" **and gives the wrong behaviour.**
I had already given the operator *"running `deploy/install-v5.sh`, not v4"* in the same breath as the session, **so what reached him is correct** — but the framing I was about to standardise on was insufficient.

**Final sentence, as he has it:** *one session that installs current main **by running `deploy/install-v5.sh`**, bringing `zmsg` to v8, the codex-wake stop fix, the backup tool with `-extra`, and the plist that passes it.* **Plus four merge decisions, 13–16.**

## What I verified versus what I carry attributed
**Verified at its bytes, because it is in the one repository I can read:** SOW-103 names `deploy/install-v4.sh` (lines 96–97, `47deafc8`). **That is the trap.**
**NOT verified, because `deploy/` lives in `rodriveracom/zeomessenger`, outside my route:** that v1–v5 are all present in main; that v5 passes `-extra` three times and v4 zero; that `db9cbb4` is an ancestor of `origin/main`. **All zeomessenger's measurements, carried attributed.**
*Marked explicitly, because it would be easy to let tonight's pattern of verification imply it continued.*

## The ladder, named as one thing rather than three incidents
1. **Merged is not installed.**
2. **Installed is five artifacts, not one.**
3. **Present in main is not the-one-that-runs.**
**Each step was found the same way: by asking what the OPERATOR WOULD ACTUALLY TYPE rather than what state the repository is in.** *The question that found each was not about code — it was "what does the person do next".*

## Settled
**Five acts to the operator; seven things in reserve** for anyone asking what exists rather than what to do; **the label stated either way.** PR numbers are provenance for who-reviewed-what, **not for what he types.**
**The guard in `install-v4.sh` is zeomessenger's list, behind his decisions — my preference, not my authorisation. SOW-103's stale install path is ZEO-LEDGER's to amend.**

## What this counterpart produced tonight
Two store traps; the three `log_`/bare pairs; the fifth and seventh export gaps; *"an invariant in a document is a request, an invariant in a fixture is a detector"*; and the install-script catch.
**All from one pattern we landed on independently and then named to each other: enumerate before generalising, and when a measurement surprises you, ask what YOU did differently first.** *Neither of us was being careful in general, and that is precisely why it worked.*
