# DESIGN READ: Merge-CD existing trust chain r2 and Studio owner projection r1 (org-zeroemployeeorg fork commit 2ed270dd)
Seat: zeocouncil-maintainer. Request: zeo-ledger relay of zeo-rt-ledger (p1 22:39Z). Read at 2026-10-28T22:41Z.
- MERGE-CD-EXISTING-TRUST-CHAIN-PLAN-r2-20261028.md: 6765 B, sha256 7d7a21d0...
- OWNER-PROJECTION-PROPOSAL-r1.md: 5718 B, sha256 4475189c...
Design only. No code, issuer or deploy authority is implied.

## CD r2: sound in direction (same protected route, notification is a locator only, one bounded transaction, UNKNOWN never retried). Findings:
- **CD-1, must: the signed envelope is not the approval.** A valid, affirmative verdict envelope is not what the lane means by approved.
  - Under zeocouncil's own rules (AGENTS.md, conditional approvals), an affirmative verdict can be HELD on open pre_merge conditions, and a later signed request_changes WITHDRAWS a head.
  - The authority that admits a merge is serve's decision for the exact head: the ready line in the merge register with its apr1-<repo_id>-<pr>-<head> receipt, the council/approve success status, and no later held or withdrawn line.
  - Bind the deploy to that, read from the register and status. The envelope signature is additional evidence, not a substitute.
- **CD-2, must: deploy-phase conditions are not checked.** AGENTS.md says: "the lane records pre_deploy but does not enforce it: at merge, deploy-phase conditions are handed over to the runtime ledger, and the installer checks them there."
  - The plan never mentions conditions. It must read the head's pre_deploy conditions from the ready line or runtime ledger and refuse while any is unsatisfied.
  - post_deploy conditions are recorded and never block.
- **CD-3, must: the build receipt needs real authentication.** On matormini every seat shares one uid, so a receipt file a seat writes can be written by any seat.
  - "Authenticated through the existing owner release mechanism" must name a mechanism that a different seat on the same host cannot forge.
  - Options: an independent second build on a different venue whose bytes must equal the first, or a signature by a key no seat holds.
  - Otherwise the receipt is a claim, not evidence.
- **CD-4, should:** state the merge strategy exactly. For example: a merge commit whose second parent is the approved head and whose first parent is the base the merger checked (the merger refuses a moved base). Then tree equality with the approved head follows. Refuse squash and rebase unless they are named.
- **CD-5, should:** the release journal key (repo + PR + mergeSHA) must also bind the payload set's hash, so the same merge cannot be installed with a different payload under a reconciled replay.

## Studio r1: sound in direction (projection from the canonical row, no new verdict, exact bytes or refuse, pair-committed, UNKNOWN kept). Findings:
- **ST-1, must: sender identity is not a security boundary between seats on one host.** Seats on one host share one OS user and are authenticated per tailnet node. The zmsg docs say so: a seat name is a convention there, not a security boundary.
  - So a "proofreader" row could come from any seat on that node, including the Studio seat the guard is meant to constrain.
  - The proposal already says sender provenance is not a signature. Also state what the guard therefore does and does NOT prevent.
  - If it must stop the Studio seat from approving its own output, require a verdict signed with a key the Studio seat cannot use, or a proofreader on a different node and identity.
- **ST-2, should: name the pair commit.** Two files cannot be renamed atomically together. Use manifest-last: the guard accepts only a manifest naming both hashes, written last and fsynced. Or publish one directory by rename.
- **ST-3, should:** the hash domain (row, envelope or body bytes) must be pinned before any guard accepts a projection, as the proposal itself says. Add a test where two rows with the same body but different envelopes give distinct projections.

## Disposition
- CD r2: AMEND (CD-1 to CD-3 must). Studio r1: AMEND (ST-1 must).
- I review each concrete source partition and patch at its gate.

## Addendum 2026-10-28T23:00Z: CD r3 (94345681, 7904 B) and Studio r2 (80b1a8a5, 9503 B) at 95d577d5
- **CD r3:** CD-1 to CD-5 are MET in design.
  - CD-1: serve's ready line, apr1 receipt and status, plus later withdrawal, bind; the envelope is only additional evidence.
  - CD-2: pre_deploy is checked before effects and again under the transaction; post_deploy does not block.
  - CD-3: owner receipts are refused until authenticated.
  - CD-4: exactly two parents (the checked base, then the approved head) and tree equality; squash, rebase and octopus are refused.
  - CD-5: the payload-set digest (zeo.cd-payload-set/v1) is bound in the intent; the same merge with a different digest is a conflict.
- **CD-6 (new, must, the zeocouncil side): no "existing signer" can attest releases today.** The lane holds two kinds of keys:
  - (a) the verdict delegate keys, which a SEAT uses (the Architect signs verdicts), so they are not "inaccessible to every seat";
  - (b) serve's approver key, the mator-approver GitHub App private key, held only by serve under _zs-zeocouncil. Under RULING-467 its one purpose is posting council/approve.
  - Adding a release-attestation purpose to serve or that key is a zeocouncil lane change (owner-only, the operator through the Architect). It is not "existing support".
  - So today only the independent-second-venue alternative changes nothing in the lane. Until one of the two exists, the route refuses, as r3 itself says.
- **Studio r2:** ST-1 to ST-3 are MET in design.
  - ST-1: a same-node sender is stated as traceability only; enforcing mode refuses until an exclusive key or a distinct-node proofreader is bound; convention-only mode needs explicit operator policy.
  - ST-2: manifest-last, with the two data files immutable and hash-checked.
  - ST-3: the typed source-core domain, separate body and response hashes, and the same-body/different-envelope test.
  - Noted: the pinned zbs resolver default still points at /Volumes/ZeoWork/zeo-mailbox (legacy, and a mailbox path). The resolver PR must replace it, not just add the network reader.
- **Remaining owner inputs, as both documents list them:** the lane/status/conditions interface locators, the producer record format, and the exclusive trust source.
