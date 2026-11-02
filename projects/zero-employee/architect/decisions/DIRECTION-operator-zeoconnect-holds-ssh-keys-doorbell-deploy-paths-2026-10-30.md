**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Operator direction: deployment paths in doorbells, SSH authority in ZEOconnect

Given by the operator in chat to the Architect, 30 Oct 2026 about 19:58Z, verbatim:

> operator here, for profrod-production-01, it is obvious that we deployed via eng-uk, remember that pomar has always run there and we have pomar-cc, pomar, etc. Here, we definitely need also in our doorbells paths for deployment, etc, ideally, this is done by zeoconnect, zeoconnect holds the ssh keys and they authorize if an actor can login to one of the production instances

## What the records show about the route (profrod, 19:58Z, ans_abc1545e20e4d534)

The retained command ran on the Mac mini as rodbot, with key file id_ed25519_profrodai, using ENG-UK (100.125.183.112) as a TCP jump to root@2.31.10.113. The login key stays on the Mac; agent forwarding off. The file exists, checked by metadata only. This recovers the historical route; it does not prove it works today.

## Consequences

- No firewall change is needed for the zeroemployee.org read.
- Target design: no seat holds a production key. ZEOconnect holds the authority and decides which actor may log in to which production instance. Deployment for each property is a doorbell path. Owners and first design are in the mail of 30 Oct 20:00Z. This also answers where the root keys should live, the open question in the root key plan.
