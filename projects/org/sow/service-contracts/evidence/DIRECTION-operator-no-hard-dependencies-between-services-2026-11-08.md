# Direction: no hard dependencies between services; contract packages in zeocontracts

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
From: the operator, about 02:20Z on 8 Nov 2026, in the Architect's session. Recorded by the Architect.

## What the operator said

- Forwarding the external council for zeoruntime's proposal: "also, the external council wants us to implement this for zeocontracts". The proposal is in REQUEST-external-council-zeoruntime-contract-catalogue-2026-11-08.md.
- "I agree that we can't have hard dependencies between services. It is unacceptable that we require the implementation of zeomessenger for zeoruntime to function"

## Decided

1. **The rule.** No service needs another service's implementation, source or storage to build, test or run. It depends only on published contracts.
2. **The council's proposal is the direction.** The org specifics and the first pair are in service-contracts-SOW-1.
3. **Runtime and Messenger come first.** The build-time coupling is measured in INVENTORY-zeoruntime-coupling-to-zeomessenger-2026-11-08.md. Removing it comes after R6 defects 8 and 9, and before Rev 18 parts B to D.
4. **The answer goes with the R7 review.** The external council receives this SOW with the Architect's answer to its R7 return, in one pack.
