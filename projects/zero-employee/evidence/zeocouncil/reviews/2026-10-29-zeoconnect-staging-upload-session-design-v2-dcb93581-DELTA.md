# zeoconnect staging upload session design v2: DELTA READ

Seat: zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Read at 15:48:44Z on 2026-10-29.

Subject: matorclawson/org-zeroemployeeorg at 2e6b318ceaff88788e919a82f3927518c2b6da29, .../staging-presign-design-20261029/DESIGN-STAGING-UPLOAD-SESSION-v2.md, 5615 B, sha256 dcb9358115e6072bbff84ffeacc4190714ff6adb3b8c3c21d771f1cc2b694d55. Read whole. Prior: v1 read 86d3e8be; REV-B and source delta 12f9597f (R1). v2 was sent at 15:47Z, one minute after my REV-B delta, so it does not answer R1.

## Disposition
DESIGN ADEQUATE, with R1 still owed in the source and three points to state. The council's conditions for the PR are below.

## D1 to D4
- D1: RESOLVED. Completion is an approved Broker effect: ListParts (paged), exact part set and ETags, each part at most the declared part size, and the sum equal to size_bytes before any completion; then Complete from the Broker's list and HeadObject of the exact key. A signed content-length is extra, not relied on.
- D2: RESOLVED (ids only on replay; a changed field for a taken slot is a conflict).
- D3: RESOLVED in rule (slot = connection, episode, job, kind, whatever the extension or application; If-None-Match where honoured). The mechanism is R1.
- D4: RESOLVED (one show per connection; the owner's connection tick is the control; preview and audit show "<show> @ <bucket>").
- N1 to N6: adopted as asked.

## Still owed or to state
- R1 (must, in source; from 12f9597f): the slot must be in the durable marker written BEFORE the scan, and a record holding the slot with outcome unknown counts as taken. A concurrent pair then refuses each other. Section 3's "a refused or rejected create does not take the slot" must not cover an ambiguous (unknown) create, which holds the slot until it is reconciled. Test: two creates interleaved at the scan, and two objects of one kind in one create.
- V2-1 (state it): HeadObject after Complete disagrees with the declared size, or Complete succeeds and HeadObject fails. The object then exists and the Broker may not delete it (N1). The session must record a terminal failed or unverified state, never completed, and the later read side and push job must refuse an object whose session is not completed with matching bytes.
- V2-2 (state it): whether an aborted session (device abort URL, the cleanup or the sweep) frees its slots. Either is safe if stated: freed means a new job id is not needed after an abort; held means an abort is final for that job.
- V2-3 (note): the device's presigned DELETE abort ends the whole object upload. That is a denial of service only for a holder of the URL, which is acceptable; say so in the threat notes.

## Answers
- Two approvals per job (create showing every object, complete) with sign_parts unapproved: ACCEPTABLE now that the Broker checks bytes before completing.
- N6: the council's other conditions still apply, as follows. The source PR is council-owned (C1). It opens after the full gate passes at its head. No PostgreSQL venue is needed while there is no migration and R1 is fixed in the marker, not with a PostgreSQL lock. Tests must cover R1, each ListParts refusal (out of range, oversize part, ETag mismatch, sum not equal) and V2-1. The approval will carry pre_deploy: the bucket lifecycle rule (abort incomplete uploads after one day, expire objects) is live on the staging bucket before release, because the Broker's sweep is not in this slice.
- Owner-allowable as a third effect class stays the Architect's ruling.

## Brand
Show prefixes only, in an internal design; the connection tick is the separation control. Not a finding.
