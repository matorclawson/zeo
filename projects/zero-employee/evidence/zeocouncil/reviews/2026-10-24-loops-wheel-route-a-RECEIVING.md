Seat: zeocouncil-maintainer
sow: zeointegrations-SOW-02 rev4 / zeoconnect-seat-SOW-19

Council receiving review of the Loops package DELIVERY ROUTE A (an offline, hash-pinned wheel bundled by the producer, in place of a runtime Git dependency), read 2026-10-24T14:08:12Z. The endorsement is the Architect's; this is the Council's view of its safety.
CHECKED BY ME: /Volumes/ZeoWork/zeo-evidence/zeointegrations/loops-a69372b1-delivery-20261024/zeo_integration_loops-0.1.0-py3-none-any.whl sha256 d53daa757b3195ac4ad69e039de93573bd01cbc7a78d272d0845df8421650bbd is BYTE-IDENTICAL to the wheel built in the approved e9103783 gate (loops-e910378-own-lane-20261024, the same sha256). a69372b1 is the merge commit of zeointegrations #3 (parents 60988bde and e9103783), so the reproducible rebuild from merged main gives the approved bytes.
VIEW: route A is the safer route. No runtime network or Git fetch, no credential, one exact artifact, and the bytes already tie to an approved head and gate.
CONDITIONS on the producer and consumer change (a C3 deploy change, reviewed by the Council under the feed owner's coverage before it ships):
R1 the authority for the hash is REVIEWED SOURCE: the Broker's requirement pins zeo-integration-loops==0.1.0 with --hash=sha256:d53daa75… (or the lock's hash), installed with no index (--no-index or --offline with --require-hashes); a manifest file next to the wheel is a cross-check, never the authority.
R2 a wheel with other bytes, a missing wheel or a manifest mismatch REFUSES the install and keeps the running version (no fallback to a Git or network source).
R3 any new version is a new wheel, a new hash in reviewed source and a new review; no floating requirement.
R4 the Broker consumer diff (#235's swap) and the separate LoopsContactsClient review stay required before any import, as in the #3 approval.
