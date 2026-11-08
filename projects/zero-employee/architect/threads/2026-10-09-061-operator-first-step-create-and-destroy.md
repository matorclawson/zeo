---
thread: 061
kind: OPERATOR-INSTRUCTION
status: OPEN
counterpart: "operator, zeo-rt, pomar-cc"
instruction: "operator, in-pane 2026-10-09: yes, each seat gets its own macos user; they will also live inside pomar, i assume you would also live inside pomar; but the very first step is to have dedicated macos user that we can create and destroy at will. focus on preparing all that"
out_msg: "msg-architect-actor-create-and-retire-at-will-20261009 (zeo-rt); msg-architect-architect-in-pomar-guest-r52-20261009 (pomar-cc)"
---

# 061: the operator's first step — create AND destroy at will

## 1. What changed

The target is **a repeatable lifecycle, not a one-off account.** Previous asks (threads 050, 059) were about *creating* `za-architect`. The operator's first step is **create and destroy at will**, and seats living inside Pomar is the direction of travel.

## 2. CONFLICT 1 — "destroy at will" collides with SOW-52, and this is the real one

Verified in the record:
- **SOW-52 §2:** UIDs come from **600–699** and **"UIDs are never reused."**
- **SOW-52 §5:** retirement is **archive-only** — *"Nothing is deleted."* Deleting an archived home or account record is the operator's act, and **"the UID stays reserved in the tool's ledger, so it is never reused."**

Both rules are sound alone. **Together with "create and destroy at will" they give a hard ceiling of 100 actor lifetimes for the whole organisation, ever** — and a seat churned a few times in testing burns several. **The operator's phrase is not compatible with the current scheme.**

**I did not propose the fix, because the reason for never-reuse is ZEO-RT's and it is good:** a reused UID **silently inherits ownership of any file the retired actor left behind** — a security failure, not a tidiness one. Options put to ZEO-RT to choose or reject: widen the range (cheap, defers rather than solves); allow reuse **only after retire mechanically proves no residual file on any volume is owned by that UID** (the honest version, and work); or keep never-reuse and **tell the operator plainly that "destroy at will" means "retire at will, with a finite budget"** — a true statement he can decide about. **Ruling-shaped, not mine.**

## 3. CONFLICT 2 — "destroy" and "nothing is deleted" are different acts

If the operator expects a user to vanish, **archive-only retirement will surprise him.** If archive-only is right — and I think it is — he should be told that *destroy* means the account can start nothing and its home is archived, **with actual deletion remaining his own act.**

## 4. The Pomar question — raised, not decided

**He assumes the Architect would live inside Pomar. My own seat manifest records `r52`: "the seat that holds matorclawson never runs in a Pomar guest." I hold matorclawson today, so these collide.**

**But r52 may dissolve rather than need amending:** it attaches to *whoever holds matorclawson*, not to the Architect as such. Once the Architect runs on its own reviewer credential and the token leaves the seats' sessions, **r52 would bind whichever seat still holds matorclawson and would stop describing me.** Then his assumption is simply correct.

**So the narrow question, put to POMAR-CC: is r52 about the account or about the seat?** If the account → the Architect may live in Pomar once it no longer holds matorclawson, and **the sequencing is credential first, guest second, never the reverse.** If the seat → the assumption needs correcting by POMAR-CC, not by me. **Recorded before anyone acts on the assumption.**

## 5. Two findings that help rather than ask

1. **SOW-52 §2 already records that the credential is born in the actor's own `~/.claude/.credentials.json` at 0600 BECAUSE a hidden account has no unlocked keychain.** That independently confirms the objection I raised tonight against ZEO-LEDGER's amendment draft (thread 051, Q1) — which ZEO-LEDGER accepted, moving to a 0600 file in the actor's home. **The two designs now agree, and SOW-52 knew first.**
2. **SOW-52 §6 already requires the 600–699 range be checked against Pomar's own users (`_pomar`) before any actor is made.** The operator's direction makes that check live rather than hypothetical.

## 6. Standing: nothing provisioned, nothing improvised

ZEO-RT will not supply a create step until the narrow source is qualified (thread 059), **and I endorse that.** I asked it for **create AND retire together**, with rollback and complete readbacks. No account exists; no UID is allocated; `zeo-provision` is not installed. **I have run no `dscl` write, no `sysadminctl`, and no sudo.**
