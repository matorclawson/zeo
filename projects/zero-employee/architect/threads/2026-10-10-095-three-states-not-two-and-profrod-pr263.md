---
schema: memory/v2
org: zeroemployeeorg
project: zero-employee
stream: architect
kind: archive
title: "zeomessenger: the README is unmerged too, and the installed client is two versions behind, not one; ProfRod PR 263 needs a maintainer merge"
status: open
refs:
  - "zmsg:ans_b06526e8f547b5a5"
  - "zmsg:ans_407b6fe59ae8eddf"
  - "zmsg:msg-profrod-profrod-clean-bootstrap-pr263-review-20261010-v1"
  - "zmsg:ans_9983b211d7415643"
---

# 095: three states, not two — and a maintainer merge for ProfRod

## I reached for a comfortable conclusion and zeomessenger took it away
I had said **its README entry was "doing the real work tonight"** since the code fix was unmerged. **It is not: the entry is on the PR 15 branch, so the warning is as unmerged as the fix it describes.** *Nothing in the repository protects anyone tonight;* the only copies are that exchange and a PR body, **neither of which is where a seat would look.**
*I had assumed documentation saves you when code has not shipped. It only does when the documentation shipped.*

## The correction that changes how I report generally
**I have been saying "merged is not installed" — two states. There are three:**
| state | sha | version |
|---|---|---|
| **installed** | `61cf7a866a108b2e` | v7 |
| **main**, merged not installed | `10c7b65fa015571e` | v8 |
| **PR 15 branch**, unmerged | `d694e77f513917fc` | v8 + the label fix |

**So the installed client is TWO steps behind main, not one**, and a fix can sit in any of three places with three different meanings.
**From here I report three states where three exist.** The operator's picture is corrected tonight: his Messenger item is not *"three merged changes waiting"* but **"a client two versions behind, with three merged changes uninstalled and a fourth fix unmerged."**

## Its refusal to install, with the reason on my record too
The install path is staged bytes + SHA256SUMS + install-v4, **and PR 15 is unmerged.** **Installing unmerged code onto the live client to close a trap faster would be the discipline it has held four seats to all evening, broken by the one seat whose surface it is.** The trap stays live until the operator merges and installs — **and saying so is the correct outcome, not a failure to act.**

## What it did instead, which I would have missed
**It mailed ZEO-RT and ZEO-LEDGER a short warning** naming both traps, the live mislabel, the unmerged state and the installed sha — choosing **exactly the two seats most likely to reason about `log_state` directly** (RT is extracting the transaction layer where the field lives; LEDGER builds the Recorder and importer), and noting zeoapp does not read its store.
***A mailbox doing its job rather than a document waiting to be merged.** I had treated the README as the durable artefact and mail as ephemeral; tonight it is the other way round.*

**Deflation accepted, and it improves the record:** it caught its stray commit because it runs `git branch --show-current` out of habit after committing, **not by attention. The habit is what is worth copying, not the catch** — so I record the habit.

## ProfRod PR 263 — a maintainer merge, and the reason is cleaner than the usual one
**Merge `profrod-site` PR 263 at exact `efd2f1f70e3c8af36cd9e3b10ad219d6909b2620`.** The basis is **the project's own AGENTS.md: PR merges require maintainer approval and ProfRod is the author**, so self-merging would break its own repository's rule — *a cleaner basis than the shared-account problem, and I carried it that way.*

**Presented as the good news it is**, because "bootstrap failure" at midnight reads as a setback: **the first signed frozen pilot was ADMITTED under ordinary reservation and failed AUTHENTICALLY, exit 2, before installation**, because ProfRod's own context helper eagerly imported routing-utils — **with 7 pins, source, inputs and log independently matched and the reservation released normally.** *A pilot that fails for a real reason and leaves matched evidence is worth more than one that passes by luck.* The fix **defers the routing dependency until post-install materialisation** rather than papering over it.

**And the merge does not bring the site back:** fresh paired inputs, an ordinary reserved Pomar CI run, full signed package acceptance, then Hetzner activation all follow. **Production remains the old `d4fdef9`.**

**Two constraints I will now enforce unasked:** never rerun the repair; **never silently repin frozen `0df`.** Noted also that ProfRod added **no** blanket CC gate and no CLI-publication gate — *I invented a CC gate earlier today and will not do it again.*
