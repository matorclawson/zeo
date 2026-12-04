Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 rev10 / zeo-rt-sched-SOW-04
Record: disposition of /Volumes/ZeoWork/zeo-evidence/zeo-rt/publisher-exactref-rev10/OPERATIONAL-ADOPTION-v1.md (sha256 1447d4ebe50e59efcd0fdc026f99190e4b5f428449ddff039eb296fd4c20c894, 5601 B, read in full). The C-class source review of dcbeeaa7 is a separate record.
Disposition: ADEQUATE AS A PROPOSAL SHAPE, with amendments O1-O4. It is NOT signable: the actor, signer, plan digest and window are honestly UNBOUND. Council agrees with the proposal on these points:
- the publisher has no build or test role, and candidate worktrees, receipts and env cannot supply its credentials, actor, URLs, pin or plan;
- the expected actor is read only from the root-owned pin;
- the admission signer sits outside the publisher, and no fixture or RFC 8032 key is installed;
- the full plan is make verify-publish plus make verify with locked pins and a canonical digest; a focused test or native receipt does not substitute, and native receipts are never converted;
- the expired R41 bridge is not extended;
- any new account, App or key is an operator decision through the Architect.
O1 Destination identity, resolved by Council read-only (gh api):
- matorclawson/zero-employee redirects to matorclawson/zeoruntime, repo id 1414687112: private, a fork of rodriveracom/zeoruntime (1328057021).
- The tuple must bind the numeric id 1414687112 and the canonical full name, refuse a mismatch on either, and record that the charter's "zero-employee" name is an older name of the same repo (a GitHub redirect, not an alias Council infers).
- The push URL must be compared against the canonical form, and any extra URL refuses (as proposed).
O2 The forge cannot protect this ref.
- The destination is a PRIVATE repo under a free-plan account, so ruleset and branch-protection reads and writes are unavailable (403 "Upgrade to GitHub Pro" on this org's private repos).
- matorclawson is also the account every seat pushes fork branches with, so any seat holding that credential can write refs/heads/zeo-rt-sched/fit-20261019.
- The proposal must therefore say plainly that the ref location is NOT the trust root. The receiving Scheduler must verify the signed admission (pin, actor, tuple, base, target sha, plan digest, window) on the fetched object every time, and refuse a ref whose head is not exactly the signed target. "Protected ref" means verify-on-read, not forge enforcement.
- Separate publisher custody adds nothing at the forge if the publisher pushes as matorclawson. Say that, or name a distinct forge identity as part of the operator decision.
O3 Time and window: the <=24 h window is checked against the receiver's clock at fetch and use, not only at publish. A window that lapses before the Scheduler reads it refuses; it is never extended.
O4 Lifecycle: state who removes or retires the ref after use, and that a stale ref with a lapsed window is inert (it refuses on read), so no cleanup is security-critical.
Next: the Architect and operator decide on publisher custody and the admission signer. Runtime then binds the identities, digests and window and resubmits the completed tuple once. Council reviews only that delta.
