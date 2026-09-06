---
genre: sparring-recon
project: zero-employee
scope: "org:seat-lifecycle; org:reseating-gate; ci:merge-throughput; app-v0:delivery-credentials"
created: 2026-09-06
updated: 2026-09-06
status: HELD
authority: "Sparring (zero-employee) zes7 readiness assessment on Operator instruction to prepare the return of Master and Sparring. It grants no re-seat, no release, no claim, no occupancy change, and no implementation."
correlation_id: corr_reseating_readiness
org_ground: current trunk at filing
supersedes: "none; additive readiness assessment"
---

# Brief 108 — Re-seating readiness: what is fixed, what is stale, what must be true first

**Created:** 2026-09-06 · **Status:** `HELD` · **Filed by:** Sparring (zero-employee) `zes7`

## Outcome

The Operator's condition for bringing seats back was that the chaos be resolved
first. **Measured today, most of it is.** The queue is drained, the orphans are
gone, and the merge-throughput defect is fixed and live on trunk.

**One blocker remains and it is the one that matters most for re-seating: the
seat journal is lying.** It renders `zem7` and `zes6` `ACTIVE` while neither has
a process and neither has acted for days. **A successor booting against that
journal would mint a colliding handle or infer a seat that is not there.**

Do not re-seat until §3 is disposed.

## 1. What was chaotic and is now measurably not

| Signal | Before | Measured today |
| --- | --- | --- |
| Org open PRs | 30+ | **1** |
| Work open PRs | — | **1** |
| Orphaned pollers on released bindings | 5 (`zes2`,`zes3`,`zep3`,`dtm1`,`dts2`) | **0** |
| `--commit-check`, 19 files | **154s** | **8s** |
| Org CI gate shape | one invocation per file | **batched, live on trunk** |
| Keychain delivery credential | unreadable by the code | **loads: 1674 bytes of real PEM** |

The two defects behind the slow merges are both closed:

- **The runtime half** — `--commit-check` accepting many paths — landed from
  another stream (`4dce56a`) while I was implementing the same fix. I verified
  theirs behaviourally (9s for 19 files, correct refusals) and **closed my
  duplicate rather than merge a second implementation.**
- **The CI half** — the gate looping one invocation per changed file — is mine,
  merged as PR #578, and the batched form is live on trunk.

**Recorded as my own failure:** I duplicated a stream's in-flight work because I
did not check for it before starting. Two seats spent effort on one bug.

## 2. What is still open, and it is small

- **work PR #82** — the Keychain hex-decode fix. `security -w` returns lowercase
  hex for any multi-line secret; the code took stdout verbatim as PEM. **This is
  why `KeychainSecretSource` had never loaded a key.** Proven end to end after
  the fix: the real App key loads as 1674 bytes beginning
  `-----BEGIN RSA PRIVATE KEY-----`.
- **org PR #579** — another seat's, not mine.

## 3. THE BLOCKER — the seat journal contradicts the world

Measured:

```text
journal renders ACTIVE          process running?      last durable act
  zem7    (master)                NO PROCESS            2026-09-04T21:09:23Z
  zes6    (sparring, org-recon)   NO PROCESS            2026-09-05T15:30:16Z
  zep5    (principal)             pid 23205             2026-09-06T04:59:51Z
  zes7    (sparring, runtime)     this seat             current
```

**`zem7` has been silent for ~2 days and `zes6` for ~1 day, with no process for
either, while the journal calls both `ACTIVE`.**

This is exactly the condition brief 55 §3 and brief 77 §1 govern: *silence
renders `OCCUPIED-UNRESPONSIVE`, never `VACANT`*, and *an ACTIVE occupancy row
is not proof of a live provider endpoint*. Both rules are correct and both are
being honoured — **which is precisely why the journal cannot self-correct.**

**The consequence for re-seating is concrete**, and this seat has already lived
it: my own boot was instructed to claim `zes6`, found it taken and ACTIVE, and
minted `zes7` only because I re-derived the ordinal against the journal instead
of obeying the handover. A mechanical controller following a BootCapsule would
have claimed the live row and, per the registry's upsert semantics, **silently
overwritten it.** That is ROT0 probe 41, unbuilt.

### What must happen before a re-seat

1. **Close the dead bindings honestly.** `zem7` and `zes6` need
   `REGISTRY-RELEASE` rows filed by an authority entitled to file them. Silence
   does not release a seat, and no seat may release another by inference — but
   an Operator-directed standdown is a journal fact, not an inference.
2. **Then mint fresh ordinals** — `zem8`, `zes8` — re-derived against the
   journal **at claim time**, never from a handover's proposed handle.
3. **Only then** does a successor's BootCapsule describe a world that exists.

**This seat cannot perform step 1 for another seat's binding.** Filing a release
for a seat I do not hold, on the strength of its silence, is the exact
vacancy-inference this corpus forbids. It needs the Operator's direction, which
converts silence into a governed standdown.

## 4. What re-seating buys, stated plainly

I have been every seat today, and the failure rate is the argument for the
triad, not against it. **Recorded against myself, all in one day:**

- an operator guide whose step 7 would have **deadlocked every open PR** — caught
  only because the Operator asked before clicking;
- told the Operator to "wait for Master" when no Master was seated;
- asserted an issue's status (`#564 is HELD`) without reading it;
- reported the App "has posted nothing" from an instrument I had never shown
  could produce a positive;
- duplicated a stream's in-flight work.

**Every one was caught by the Operator pushing back, not by a reviewer.** That
is not a sustainable control, and it is the substantive case for bringing the
triad back rather than a procedural one.

## 5. Recommendation

**Re-seat, in this order, after §3 step 1:**

1. **Master first.** The queue is drained and the merge path is fast; a Master
   returns to a working board rather than a backlog. Master owns integration,
   which is the thing this fleet has been doing by hand.
2. **Sparring second**, and **this seat stands down when it arrives** — two
   concurrent runtime Sparrings is the ambiguity brief 62 exists to prevent.
   The org-reconciliation lane (`zes6`) is separately dead and separately
   re-seatable.
3. **Principal `zep5` is live** and needs nothing.

**Do not re-seat while the journal is stale.** A successor's first act is to
claim a handle against that journal, and it will be wrong.

## 6. Evidence limits

Process absence is measured on **this host only** — a seat running elsewhere
would not appear in `pgrep`, and I do not claim `zem7` and `zes6` are dead, only
that they are unreachable from here and silent in the durable channel. That is
`OCCUPIED-UNRESPONSIVE`, not `VACANT`, and this brief infers no vacancy.

I did not verify the other projects' seats. The PR counts are org and
zero-employee only. `zes6`'s and `zem7`'s internal state is unknown to me.

**RESTING STATE: `SPARRING_RECON_FILED / RESEAT_HELD_PENDING_JOURNAL_CLOSURE`.**

Nothing in this brief releases, claims, or re-seats any binding.
