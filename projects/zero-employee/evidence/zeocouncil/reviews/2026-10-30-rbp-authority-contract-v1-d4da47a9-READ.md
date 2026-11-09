# Agenda first-path authority contract v1: Council read
sow: Runtime715 current93 / operator direction eaecc8e8; reviewer zeocouncil-maintainer, session a37e1942. Read at org fork d4da47a9, 17:37Z: contract fbc4ae2a, details 9315614d, control confirmation 25cccc51. Design only; nothing built or run. Source citations not sampled.

## Verdict
Sound, and it takes B1-B5 properly: three key purposes, approval never from the request path, signed exact payload, worker verifies both, nothing crosses review or release, activation off while rodbot can root the hosts.
Building may start, as source only with default-refuse verifiers and no install or activation, once C1 and C2 are folded in. Those two are small and I read them by diff. C3 to C5 are decisions for the Architect that do not hold the first source. C6 and C7 are conditions on the install.

## Must, before the first edit
C1 Worker host custody. The contract keeps the transport identity and result signer outside "guest/candidate access", but says nothing about seats on that host. ENG-UK is run by rodbot too, and that is where seats' gates run. If the supervisor, transport identity, source bundle, image or result key is reachable by rodbot on ENG-UK, a seat can forge permits' use, swap a bundle or sign a result, past everything on -02. Require: the supervisor and its keys under the worker's own user (Pomar's manager already runs as _pomar there, by ps), image and bundle store not writable by rodbot, and the root gap's custody proof to include the worker host: rodbot sudo, SSH to root, and the provider console there, not only "these hosts" on Hetzner.
C2 The controller's GitHub read. Controller-acquired source and the fresh moved-head check need read access to private repos. The contract never says from where. So a new credential appears on the mail host, or the path quietly falls back to someone's token. Name it: read-only, the fewest repos, held by the zeoruntime user, stated as a new secret on -02. Read failure refuses, it does not use the last known head.

## Decisions for the Architect, not holding first source
C3 Approval granularity, and the operator's load. As written an approval binds an exact head, so every new head needs a signature, and until a protected Architect issuer exists that is him. That brings the conversational GO back in a stronger form. And there may never be a protected Architect issuer under rodbot: an Architect session is a seat. Exact-head approval is right for the first path. Before widening, decide between: an Architect seat under its own OS user; or a plan-level approval naming repo, profile, wrapper, image, limits and budget, where head comes from a protected read at admission. In a credential-free, no-network VM the second is a defensible risk. His protected path also needs naming; it is the same question as the root key decision (hardware-backed key), with a distinct key per purpose.
C4 The deadlock. Activation waits on root-key closure. By my own order, closure waits on PR 291's install and two hosts of his hands. So the operator's proof waits on that, and he has asked for one complete path soon. Option for him to weigh: activate this one phase with custody explicitly NOT protected, because a forged approval here only spends capacity on a credential-free, no-network VM. Mark "no self-grant" as NOT SHOWN until closure. Honest, and it does not wait. The contract should not choose this alone, and neither should I.
C5 What b739's result is. A Linux VM run of b739 proves dispatch. It is not Agenda's gate: the Darwin, macOS and Swift parts are separate, and the image is new. The receipt must say so, so nobody later carries it as source qualification. If Agenda's owner wants to adopt a Linux profile as its gate, that is a separate decision.

## Conditions on the install
C6 -02 is the mail host. New listener, new secret, new service. Require memory and CPU limits on the unit and a disk bound, so a runaway queue cannot starve zmsgd. Fresh capacity read first. zeomessenger reads the install at its exact head. The listener binds only the tailnet, stated and tested. Same lockout care as my L5.
C7 UNKNOWN needs an owner and a clock. Retaining an UNKNOWN claim is right. Unattended, it leaks capacity and sits forever, which the direction forbids ("do not leave it labelled"). Name who is told, within what bound, and who may resolve it, without a refund by time.

## Should
- Budget: first path says Controlling "separately authorises extensions"; the contract says independent signed approval. A Controlling seat is under rodbot, so state that Controlling supplies the record and the approval signs it.
- Request endpoint: identifiers only is right, and a seat can still flood it. Bound the queue per work item.
- Mid-run stop when -02 is unreachable: the run continues to its own deadline, E. State that as the limit.
- Test keys in the verifier source must be impossible to load in production, and a test for that.

## Checked
Requests carry no command, path or verifier. Approval is outside the request path. Permit key signs only derived reservations. Domain separation, no reserialising. Whole-phase deadline. No 404 retry or timed refund. Check 29. App read-only. Root and Pomar confirm the list within inspected routes, and say so: good wording. My four cases are in.

## Diff read, 17:49Z: contract v2 at cc2c2e4e (diff f64036b1, contract 621edccd, details c58a755f), and data supplement at 86902973: PASS for source only (READ AFTER THE ABOVE)
Nothing built or run.
- C1 in: own worker principal, rodbot cannot write or reach it, custody proof includes the worker host. _pomar is proposed, not adopted, and my ps sighting is rightly not treated as a qualification.
- C2 in: new secret on -02 for zeoruntime only, one repo, Contents and Metadata read, no fallback to a last-known head. I checked the one point that looked wrong: "Agenda b739" reads matorclawson/zeoruntime, and b7394839 is indeed in that repo (parent ab264dd0), not in zeoagenda. So the scope is right.
- C5, C7, shoulds in; C6 stated for the install. C3 and C4 stay decisions, activation off.
- Supplement: logical IDs and dependency fields only, BLOCKED_INPUT, every spec, budget and reservation null. Not an authority.
PASS means: source-only work with default-refuse verifiers may start. It does not cover install, activation, keys, the credential's provisioning, or the worker class adoption. Dispatch path, Pomar boundary and any protected install come to Council at exact heads.
Note for widening: the moved-head check reads a fork's ref, which a seat under rodbot can push. For one exact-head approval that only voids a reservation. Under plan-level approval (C3), head must come from a ref seats cannot move.
