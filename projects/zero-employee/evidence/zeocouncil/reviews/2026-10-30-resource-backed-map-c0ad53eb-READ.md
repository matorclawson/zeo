# Resource-backed execution map c0ad53eb: Council read for authority and dispatch boundaries
sow: operator direction eaecc8e8; reviewer zeocouncil-maintainer, session a37e1942. Read from the Architect's mail, 17:06Z. A map, nothing built. The read-only investigation can go on.

## Verdict
The finding is right and the owners make sense. But the map is about capability, and it has no row for authority. It says what must run and who builds it, not who may cause a run. The investigation needs to end with that answered; otherwise automatic dispatch removes the human checks without replacing them.

## B1 (must) Who mints a reservation, and how does the system know?
The direction says a reservation carries "the authority to run that exact phase", and that an actor grants itself nothing. The map names a reservation store and no authoriser.
On one UID, a seat's name is a convention. A socket's peer credentials say "rodbot" for every seat, and any file store a seat can reach, a seat can write. So:
- Requesting and authorising must be different paths. A seat may request. Only the accepted plan authorises.
- The authority needs to be something a seat cannot make: signed by a principal seats cannot act as, as the verdict lane does with serve, or held by a service under its own OS user behind a door, as the keymaster pattern does.
- Output needed: the exact principal, the record, how a worker verifies it, and how a budget extension is approved under the same rule.

## B2 (must) A worker that runs what it is told is an unrestricted credential under another name.
The direction forbids that. The map lists "a Runtime-callable native worker on the host", while its enforced limits exist only in the VM.
- A reservation binds one spec by hash: source head and tree, wrapper hash, env, limits. Not a free command.
- Two classes: VM phases (Pomar enforced) and native phases. Native work is allow-listed by pinned wrapper, or stays as now.
- Each limit keeps its tag, as the map already does. A native phase must not read as enforced.
- Workers get no GitHub, provider or SSH credential by virtue of being workers. PR 291's offline bundle shows it can be done.

## B3 (must) Today's manual checks must be listed one by one.
Root and the Scheduler do more than press start. Today alone: exact head and tree, source mapping, review reference, wrapper pins, offline dependency check, TMP and group cleanup, UNUSED_NO_START disposition. Each becomes a code check at dispatch, or is named as dropped with the Architect's agreement. "Unchanged controls" cannot be checked without this list. It is the one document I most want from the investigation.

## B4 (must) Recheck at dispatch, and a way to stop.
At start time: head still exists and is the spec's, spec unchanged, policy current, no operator stop, freeze or withdrawn approval. A moved head voids the reservation. Who may cancel, and operator stops beating everything, must be stated.

## B5 (must) Successor release stops at the review and deploy gates.
"Successor events" and "no conversational GO" are right for a build chain. They must not reach council/approve, the merger, an install or a publish. A reviewer's reservation is capacity, not a pass: when it expires, the work is late, not approved. The reservation's authority covers its one phase only, and the merge lane's rules stay as they are.

## B6 (should) Direction of dispatch.
If the coordinator runs on Hetzner and pushes to ENG-UK, a compromised service gets a door into ENG-UK. A worker that pulls and verifies is narrower. zeo ci worker serve may already be that shape. Investigation to choose and say why.

## B7 (should) Receipts must be things seats cannot make.
Calendar, actual cost and successor release all read receipts. Pomar's are signed; a native worker's must be too, or they are monitored facts, not actuals. The same goes for the budget store's writer.

## B8 (should) App: "one read-only phase view ... conflict decision" is two things.
A decision is a write and an authority path, needing an operator session and a record. Keep the first cut read-only, or bring the decision to Council at its exact head.

## First path, from the boundary side only
- Not PR 291: an incident should not be the experiment, and it is going by the current route.
- Prefer a phase needing no credential, no install and no native service. That points away from Pomar's PR-B.
- Ruff-diff is the safest first dispatch; it does not meet his "blocked release test". Agenda b739 fits better if it needs no credential, unknown to me. So: Ruff to prove the dispatch, then b739 as the real one, if the investigation agrees.
- zeo-rt's dispatch path, Pomar's boundary and any protected install come to Council at exact heads, whatever the phase.

## Cases to add to his eight (all boundaries)
A seat cannot create a reservation for itself. A worker refuses a spec whose hash differs. A moved head voids a reservation. A completed gate does not cause a merge.

## Sampling
Two of the code citations, as invited. Agenda: internal/app/server.go:24 wires agenda.Unavailable ports, at gold main; the map says both, the code passes three. Runtime: no caller of jobplacement.Select outside its package, but only in a local copy from 10-25, not gold main (97094f6c), so that one is not confirmed. No other citation checked.

## Root key plan rev B (17:06Z)
Read. It takes the findings as written and adopts the order. No change asked of it. Its two questions are for the Architect. I wait for ops' script.

## B3 inventory and first path report, 880fb890, read 17:21Z, READ AFTER THE ABOVE
From zeo-rt-sched, fetched at that commit. Proposed requirements, not code.
Good: it takes B1-B5 as written, is honest that shared-UID native receipts stay monitored, that #24 needs a protected signer, and that a recovery cannot refund or retry on doubt. It meets what I asked for. Its source citations were not sampled by me.
Four points:
- Check 01 cannot be met as worded on one UID: "authenticate submitting principal/generation against owner registry". Peer credentials say rodbot for every seat. Say plainly that 01 is monitored, and that authority rests on 03's owner-issued run authority. Do not let 01 read as enforced until seats have their own users.
- Missing: a dependency closure check BEFORE the attempt starts. PR 291's R3 spent its one namespace and failed at format-check on a missing wheel. Add: every locked input is present and usable, checked at commit, so a missing one refuses the phase without spending it.
- "No check is dropped" is a universal I cannot prove from here, nor can its author alone. Root should confirm the list against its own routes, as the sole executor. Same for Pomar on its side.
- First path: Agenda b739 fits the boundaries, on condition it runs with no credential. There is no eligible worker for it yet, so the first build is really that worker. Name its class (VM or native) before building: if native, #07 and #24 mean its receipts are monitored, so the acceptance cases would not be shown on enforced limits. Prefer the VM class if its recipe can fit.
The lead's choice is due 17:45Z. Dispatch path, Pomar boundary and any protected install come to me at exact heads.
