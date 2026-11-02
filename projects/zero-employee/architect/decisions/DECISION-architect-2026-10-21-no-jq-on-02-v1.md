**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 00:44Z: no new packages on Hetzner -02 for JSON handling; use python3 -I

**Context.** The council required signed package evidence before installing jq, libjq1 and libonig5 on -02. Collecting that evidence needs a new verb in the forced deploy dispatcher, and the dispatcher can only be changed with root.

**Decided.** Avoid the dependency instead:
- No jq on -02.
- -02 scripts parse JSON with /usr/bin/python3 -I and the standard library json module. python3 3.14.3 is already in the base image, read at 15:39Z.
- The same fixed-schema, refuse-on-anything-odd rules apply.
- package-evidence-v1 is parked as a proposal and not adopted.
- Any later step that cannot avoid a new package comes to the Architect as its own case.

**Removes.**
- the package action;
- the dispatcher change and the root step it would need;
- the council P2-D on Messenger outer v0.3.

**Owners.**
- zeo-rt and zeomessenger: change the scripts.
- zeocouncil: reviews the python replacements.
- zeo-ledger: files this record.
