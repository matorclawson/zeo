# profrod.ai: deploy on merge, no operator line

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Trigger: the operator, 22:06Z, after running the profrod.ai release by hand: "why is it me doing the deploys manually? it should be the seat doing this".

Joint plan from pomar and zeo-rt, 22:21Z: https://github.com/rodriveracom/org-zeroemployeeorg/blob/825a88ca746b2ec5a6b1f89d8ed3eab8b2253762/projects/pomar/evidence/pomar/pg-priority-plan-20261029/PROFROD-CD-ON-MERGE-PLAN-20261104/PLAN-FOR-ARCHITECT.txt

The flow: a merge to main triggers one full native build. That build becomes a signed, immutable release. The ProfRod-owned puller on production pulls it, verifies it and activates it, with no operator line.

Dates, low confidence:
- 5 Nov 09:00Z: bindings checkpoint.
- 5 Nov 12:00Z: feed step 3, trust adoption.
- 5 Nov 18:00Z: source candidates.
- 6 Nov 18:00Z: review packet.
- 7 Nov 12:00Z: the single operator bootstrap line.
- 7 Nov 18:00Z: acceptance, the first unattended release.

Architect rulings (ans_05ad4787):
- A separate profrod-release principal; never the profrod user with sudo.
- Ownership as proposed: ProfRod operates; Runtime owns admission, glue and puller source; Pomar owns the typed feed and the installer.
- The ProfRod descriptor is a new, separately reviewed wire; the ZEOconnect wire stays frozen.
- Exactly one operator bootstrap line, ever, and no line per release.

Open, the operator's call: should notes v02 (PR 339) wait for CD around 7 Nov, or ship sooner through one more manual line?

## Addendum 22:58Z: custodians (ans to zeo-rt binding request)
ENG producer: a new non-human account profrod-ci, created by the bootstrap; Runtime is custodian of admission policy, receipts and the producer service. Signing: the pomar-feed uid 530 stays the only signer; pomar is custodian of keys, trust, revocation and the issuance grant. Production: the profrod-release principal; the profrod seat operates the puller, journal and activation receipts; Runtime owns the puller source; pomar assembles the installer. Host binding owners: ENG is zeo-rt; production is profrod. Exact ids are minted in the bootstrap packet.

## Addendum 23:20Z: A3 reconciled
The Council set the trusted-input versus untrusted-scratch boundary and conditions a to g (msg-zeocouncil-zc-cd-a3-reconciliation-20261104). Architect accepted it as binding for the CD route.
