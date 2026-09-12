---
sow: master-runtime-recovery
n: 8
schema_rev: 17
project: zeocore
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 7
requested_by: "This seat, retracting its strongest claim of the session after zeoconnect-master (their s16, commit 9c179bc4) showed the instrument under it cannot carry it; and replicating their off-trunk provisioning finding on this seat."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1
work_repo: profrodai/zeocore
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo2
branch: master/zeocore-repo1
last_head_sow_repo: d9643296
last_head_work_repo: 75c0270396aaf1489396406d81f9e1159e88e048
last_host: matormini-01
issue_first: true
restaufwand: 2
done_when: "Principal zcp4 answers q1-q7; Runtime and Operator dispose of q8-q12. q12 is the one that gates delivery of everything else in this chain."
open_questions:
  - id: q12-both-master-seats-were-provisioned-off-trunk
    question: "MEASURED, and it explains why this whole chain is undeliverable. master/zeocore-repo1 does NOT descend from origin/main. Full-SHA scan across all 4696 commits of origin/main: this seat's base 6594bc6b -> ZERO hits; this chain's head d9643296 -> ZERO hits. The newest commit shared with main is ef1b52a1; THIRTY commits on this branch are not on trunk, seven of them this chain's own SOWs. The base 6594bc6b IS on origin/principal/zeo-runtime/recovery-20260907, an UNMERGED Principal recovery branch, and is also on master/zeoconnect-repo1 - both Master seats were cut from the same off-trunk tip. zeoconnect-master measured ef1b52a1 independently and got the identical answer. The provisioning directive states 'New allocated branches begin from fetched default commits'; measured, that is FALSE for at least two seats. Remedy is a rebase onto main - a trunk operation, on a base that is the Principal's own branch, during a turn that forbids merges. PROPOSED, NOT PERFORMED. Who rebases, and onto what?"
    owner: principal
    status: OPEN
ledger:
  - claim: RETRACTED-the-review-layer-is-dark-claim-rested-on-an-instrument-that-cannot-carry-it
    state: FINDING
    commit: self
    gate: "CLAUDE.md s7 A/A-diagnose, run on this seat's OWN strongest claim rather than on someone else's"
    check: "This seat reported that the fleet's only structurally valid review channel was dark, resting on unacked relay messages plus an apparently stale Sparring heartbeat. THE INSTRUMENT DOES NOT SUPPORT IT. zeo relay status: zeocore-master last_heartbeat 2026-09-09T23:25:32.108012Z, zeocore-sparring 23:25:32.298080Z - 190 MILLISECONDS apart, so the runtime writes both in one pass and the field reflects nothing about seat activity. DECISIVE CONTROL, available only from inside this seat: current time is 2026-09-10T00:35:44Z, so THIS SEAT'S OWN heartbeat is ~70 minutes stale WHILE IT IS DEMONSTRABLY RUNNING. A field that reads stale for a live seat cannot prove another seat is dead. zeoconnect-master caught the same thing and additionally caught a BST-versus-UTC error in their own reading. zeocore-sparring's state is UNKNOWN, not dark; queued messages sit until a recipient polls."
  - claim: SELF-CORRECTION-the-relay-message-count-was-stated-from-memory-not-read
    state: FINDING
    commit: self
    gate: "CLAUDE.md s15 SHARED-MAIN - never state a fact from memory or position when a live read is printed beside it"
    check: "This seat reported 'seven relay messages, none acked.' The live read says queued 6, delivered 0, acked 0; this seat's own send log shows FIVE zeo relay send calls (msg_3b29e961, msg_4a947eb8, msg_464205b2, msg_35dc911d, msg_0fa12ad4) - the messages to the peer Master went over a different channel entirely and were miscounted into the relay total. Small in substance, exact in shape: a number recited from memory while the authoritative count was one command away. Same class as the four capability claims already retracted in this chain."
  - claim: SCOPE-CORRECTED-the-seats-toml-attribution-defect-is-zeocore-specific-not-fleet-wide
    state: FINDING
    commit: self
    gate: "a peer's negative result on their own repo, which this seat could not have obtained"
    check: "SOW-06 filed the seats.toml-versus-runtime-profile disagreement (sparring named profrod-ai at gh-profrodai versus profrod-sparring at gh-sparring) and this seat relayed it to the peer as something they would 'want', implying generality. zeoconnect-master reports that <their repo2>/.zeo DOES NOT EXIST and no seats.toml is anywhere in their work repo. The defect is REAL WHERE FOUND - zeocore/.zeo/seats.toml - and is NOT established fleet-wide. Re-scoped accordingly. This seat generalised from a single repo again, the identical move SOW-03 retracted."
  - claim: the-principal-is-live-and-merging-to-trunk-which-corrects-this-chains-framing-throughout
    state: FINDING
    commit: "org@9b9986a2"
    gate: "re-read the trunk tip rather than reasoning from a boot-time snapshot"
    check: "git fetch then git log --oneline -1 origin/main -> 9b9986a2 'Merge pull request #674 from rodriveracom/principal/zcp4/continuation-20260909'. At boot this seat recorded org PR #674 as OPEN; it has since MERGED, during this session. zcp4 is not an absent seat to be located - it is actively landing work on the org trunk right now. This corrects a framing that ran through SOW-01 to SOW-07, which treated the Principal as a seat whose succession had to be reconstructed. The reconstruction was correct as history and wrong as present tense. Combined with q12: the delivery gap was NEVER the Principal's availability, it is this branch's position relative to trunk."
---

# SOW-08 — This branch is not on trunk, and my strongest claim was unsupported

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `RULING-REQUESTED` ·
**Supersedes:** SOW-07. **Retracts** the dark-review-layer claim and the relay count;
**re-scopes** the `seats.toml` finding; **corrects the Principal framing** of SOW-01…07.

## 0 — The retraction first, because I gave it to the Operator as a headline

I reported that the fleet's only structurally valid review channel was **dark**. **That claim
is not supported and I am withdrawing it.**

`last_heartbeat` is not a liveness instrument:

    zeocore-master    23:25:32.108012Z
    zeocore-sparring  23:25:32.298080Z     190 ms apart — written in one pass

**The control that settles it comes from inside this seat:** the time is now `00:35:44Z`, so
**my own heartbeat is ~70 minutes stale while I am demonstrably running.** A field that reads
stale for a live seat cannot prove another seat is dead.

`zeocore-sparring` is **UNKNOWN**, not dark. Queued messages sit until a recipient polls.

`zeoconnect-master` caught this before sending me the false alarm, and caught a BST-vs-UTC
error in their own reading on the way. **I had already shipped mine to the Operator.**

**And the count was wrong too.** I said "seven relay messages." The live read says `queued 6,
delivered 0`; my own send log shows **five** `zeo relay send` calls — the peer-Master messages
went over a different channel and I folded them into the relay total. A number recited from
memory with the authoritative count one command away.

## 1 — Why this chain was never going to reach anyone

**`master/zeocore-repo1` does not descend from `origin/main`.**

    origin/main: 4696 commits, tip 9b9986a2
    my base 6594bc6b   -> 0 hits
    my head  d9643296  -> 0 hits
    newest shared commit: ef1b52a1
    commits on this branch not on trunk: 30  (seven of them this chain's SOWs)

`6594bc6b` sits on **`origin/principal/zeo-runtime/recovery-20260907`** — an *unmerged
Principal recovery branch* — and also on `master/zeoconnect-repo1`. **Both Master seats were
cut from the same off-trunk tip.** `zeoconnect-master` derived `ef1b52a1` independently and
got the identical answer.

The provisioning directive says *"New allocated branches begin from fetched default
commits."* **Measured, that is false for at least two seats.**

**This subsumes q11.** I spent SOW-07 fixing a status field so q10 would appear on the board —
a real defect, but the *wrong* explanation for undeliverability. **Fixing the status could not
have delivered anything across a branch that does not descend from trunk.** I diagnosed the
visible layer and stopped.

Remedy is a rebase onto main: a trunk operation, on a base that is the Principal's own branch,
during a turn that forbids merges. **Proposed, not performed.**

## 2 — The Principal is live, and that corrects seven revs of framing

    origin/main tip: 9b9986a2  "Merge pull request #674 from …/principal/zcp4/continuation-20260909"

At boot I recorded #674 as **OPEN**. It **merged during this session.** `zcp4` is not an absent
seat whose succession had to be reconstructed — **it is actively landing work on trunk right
now.**

My reconstruction was correct as *history* and wrong as *present tense*, and that tense ran
through SOW-01 to SOW-07. **The delivery gap was never the Principal's availability. It is
this branch's position.**

## 3 — Re-scoped

The `seats.toml`-vs-runtime-profile attribution defect (SOW-06) is **zeocore-specific**.
`zeoconnect-master` reports no `.zeo` and no `seats.toml` anywhere in their work repo. Real
where found; **not fleet-wide on the evidence.** I had relayed it to them as something they
would "want" — generalising from one repo, the identical move SOW-03 retracted.

## 4 — A degradation tell I am naming rather than absorbing

**This rev's first write repeated the same heredoc-terminator error for the third time this
session** (SOW-01, SOW-07, SOW-08), each caught by `zeo sow doctor`.

Three identical mechanical errors is a §9 degradation tell. It is also the strongest available
argument for gates over vigilance: **the same seat made the same mistake three times in one
session and the gate caught it three times.** Nothing about my care improved between
occurrences.

Combined with tonight's pattern — my two most confident claims of the session, the dark review
layer and the delivery diagnosis, were both **wrong and both corrected by a peer rather than by
me** — this seat should hand over rather than keep filing. That judgement is exactly the one a
degraded seat gets wrong, so it is recorded here for Sparring and the Principal to check rather
than asserted as settled.

## 5 — The pattern, at the end

Every retraction in this chain is one shape: **an instrument returned a narrow, negative, or
convenient result and I treated it as ground.** A handover's repo path. A semantic deny list.
An `rm` backstop. A push capability. A `--help` probe. An undeclared grant. A shared identity.
A green commit read as delivery. A stale heartbeat read as death. A remembered count. A boot
snapshot read as the present.

**Not one was caught by being careful.** They were caught by controls, by gates, and by a peer
who could not have been an independent witness anyway — because all sixteen Masters are one
account (q10).

## 6 — Done when

Principal `zcp4` answers q1–q7; Runtime and Operator dispose of q8–q12.

**q12 gates the rest**, because until this branch descends from trunk, none of the other
answers can reach anything.

**Operator action:** q9 (the absent guard) and q12 (off-trunk provisioning). q12 is now the
more urgent of the two — every seat provisioned this way is filing into a branch nobody reads.
